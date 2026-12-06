//! Visible SCM companion for the user-authorized thirty-second recovery policy.
use super::*;
use std::{collections::{HashMap, HashSet}, sync::{Arc, atomic::{AtomicBool, Ordering}}, time::{SystemTime, UNIX_EPOCH}};
use windows_service::{
    define_windows_service,
    service::{ServiceControl, ServiceControlAccept, ServiceExitCode, ServiceStatus},
    service_control_handler::{self, ServiceControlHandlerResult},
};

const ARGUMENT: &str = "--portable-watchdog-service";
const RECOVERY_DELAY: Duration = Duration::from_secs(30);

fn name() -> String { format!("{}Watchdog", crate::get_app_name()) }

fn service_info(exe: &Path, start_type: ServiceStartType) -> ServiceInfo {
    let mut value = info(exe, start_type);
    value.name = name().into();
    value.display_name = "开放世界运行守护".into();
    value.launch_arguments = vec![ARGUMENT.into()];
    value
}

fn open_guard(manager: &ServiceManager) -> ResultType<Option<Service>> {
    let access = ServiceAccess::QUERY_CONFIG | ServiceAccess::QUERY_STATUS | ServiceAccess::CHANGE_CONFIG
        | ServiceAccess::START | ServiceAccess::STOP | ServiceAccess::DELETE;
    match manager.open_service(name(), access) {
        Ok(service) => Ok(Some(service)),
        Err(windows_service::Error::Winapi(error)) if error.raw_os_error() == Some(1060) => Ok(None),
        Err(error) => Err(error.into()),
    }
}

pub(super) fn install(exe: &Path) -> ResultType<()> {
    let manager = manager(true)?;
    if let Some(service) = open_guard(&manager)? {
        let config = service.query_config()?;
        let previous = runtime_directory::validate_exe(&binary_with_argument(&config, ARGUMENT)?)?;
        if previous == exe && config.start_type == ServiceStartType::AutoStart {
            return start(&service);
        }
        let was_running = service.query_status()?.current_state != ServiceState::Stopped;
        let mut old = service_info(&previous, config.start_type);
        old.dependencies = config.dependencies.clone();
        let mut updated = service_info(exe, ServiceStartType::AutoStart);
        updated.dependencies = config.dependencies;
        stop(&service)?;
        let result: ResultType<()> = (|| {
            service.change_config(&updated)?;
            start(&service)
        })();
        if let Err(error) = result {
            service.change_config(&old).context("恢复原守护配置失败")?;
            if was_running { start(&service).context("恢复原守护进程失败")?; }
            return Err(error);
        }
    } else {
        let service = manager.create_service(&service_info(exe, ServiceStartType::AutoStart),
            ServiceAccess::QUERY_STATUS | ServiceAccess::START | ServiceAccess::STOP | ServiceAccess::DELETE)?;
        if let Err(error) = start(&service) {
            stop(&service)?;
            service.delete()?;
            return Err(error);
        }
    }
    Ok(())
}

pub(super) fn remove() -> ResultType<()> {
    if let Some(service) = open_guard(&manager(false)?)? {
        let config = service.query_config()?;
        let exe = runtime_directory::validate_exe(&binary_with_argument(&config, ARGUMENT)?)?;
        service.change_config(&service_info(&exe, ServiceStartType::Disabled))?;
        stop(&service)?;
        service.delete()?;
    }
    Ok(())
}

pub(super) fn now() -> u64 {
    SystemTime::now().duration_since(UNIX_EPOCH).unwrap_or_default().as_millis() as u64
}

pub(super) fn recovery_enabled() -> bool {
    let Ok(key) = RegKey::predef(HKEY_LOCAL_MACHINE).open_subkey(STATE_KEY) else { return false; };
    key.get_value::<u32, _>("Removed").ok() == Some(0)
}

define_windows_service!(ffi_main, service_main);

pub(super) fn dispatch() {
    if !super::super::is_root() || !available() { return; }
    if let Err(error) = windows_service::service_dispatcher::start(name(), ffi_main) {
        hbb_common::log::error!("Cannot dispatch portable watchdog: {error}");
    }
}

fn service_main(_: Vec<OsString>) {
    if let Err(error) = run() { hbb_common::log::error!("Portable watchdog stopped: {error}"); }
}

fn status(state: ServiceState) -> ServiceStatus {
    ServiceStatus {
        service_type: ServiceType::OWN_PROCESS,
        current_state: state,
        controls_accepted: if state == ServiceState::Running {
            ServiceControlAccept::STOP | ServiceControlAccept::SHUTDOWN
        } else { ServiceControlAccept::empty() },
        exit_code: ServiceExitCode::Win32(0), checkpoint: 0,
        wait_hint: Duration::ZERO, process_id: None,
    }
}

fn run() -> ResultType<()> {
    let stopping = Arc::new(AtomicBool::new(false));
    let stop_signal = stopping.clone();
    let handle = service_control_handler::register(name(), move |event| match event {
        ServiceControl::Stop | ServiceControl::Shutdown => {
            stop_signal.store(true, Ordering::SeqCst);
            ServiceControlHandlerResult::NoError
        }
        ServiceControl::Interrogate => ServiceControlHandlerResult::NoError,
        _ => ServiceControlHandlerResult::NotImplemented,
    })?;
    handle.set_service_status(status(ServiceState::Running))?;
    let mut missing_service = None;
    let mut missing_trays = HashMap::new();
    let mut consumed_pause = 0;
    while !stopping.load(Ordering::SeqCst) && recovery_enabled() {
        if let Err(error) = tick(&mut missing_service, &mut missing_trays, &mut consumed_pause) {
            hbb_common::log::warn!("Portable recovery deferred: {error}");
        }
        std::thread::sleep(Duration::from_secs(1));
    }
    handle.set_service_status(status(ServiceState::Stopped))?;
    Ok(())
}

fn tick(missing_service: &mut Option<Instant>, missing_trays: &mut HashMap<u32, Instant>, consumed_pause: &mut u64) -> ResultType<()> {
    let key = RegKey::predef(HKEY_LOCAL_MACHINE).open_subkey(STATE_KEY)?;
    let resume_at = key.get_value::<u64, _>("RestartNotBefore").unwrap_or(0);
    if now() < resume_at {
        *missing_service = None;
        missing_trays.clear();
        return Ok(());
    }
    let explicit_resume = resume_at != 0 && resume_at != *consumed_pause;
    if explicit_resume { *consumed_pause = resume_at; }
    let mut recovered_service = false;
    match stopped() {
        Some(true) => {
            let since = missing_service.get_or_insert_with(Instant::now);
            if explicit_resume || since.elapsed() >= RECOVERY_DELAY {
                // Nonblocking registration lock avoids deadlocking an uninstall
                // that is already stopping this watchdog while holding the lock.
                *since = Instant::now();
                prepare_inner(true, true)?;
                recovered_service = true;
                *missing_service = None;
            }
        }
        Some(false) => *missing_service = None,
        None => return Ok(()), // Access/query errors are never "missing".
    }
    if !recovery_enabled() { return Ok(()); }
    let exe: String = key.get_value("Executable")?;
    let exe = runtime_directory::validate_exe(Path::new(&exe))?;
    let mut system = hbb_common::sysinfo::System::new();
    system.refresh_processes();
    let mut desktop_sessions = HashSet::new();
    let mut tray_sessions = HashSet::new();
    for (pid, process) in system.processes() {
        let Some(session) = super::super::get_session_id_of_process(pid.as_u32()) else { continue; };
        if session == 0 { continue; }
        if process.name().eq_ignore_ascii_case("explorer.exe") { desktop_sessions.insert(session); }
        if process.cmd().get(1).map(|arg| arg == "--tray").unwrap_or(false)
            && runtime_directory::validate_exe(process.exe()).is_ok() {
            tray_sessions.insert(session);
        }
    }
    missing_trays.retain(|session, _| desktop_sessions.contains(session));
    for session in desktop_sessions {
        if tray_sessions.contains(&session) { missing_trays.remove(&session); continue; }
        let since = missing_trays.entry(session).or_insert_with(Instant::now);
        if explicit_resume || recovered_service || since.elapsed() >= RECOVERY_DELAY {
            *since = Instant::now();
            // Serialize with removal so no tray can be spawned after revocation.
            let _lock = runtime_directory::lock_for(Duration::ZERO)?;
            if !recovery_enabled() { return Ok(()); }
            super::super::run_exe_in_session(&exe.to_string_lossy(), vec!["--tray"], session, false)?;
        }
    }
    Ok(())
}

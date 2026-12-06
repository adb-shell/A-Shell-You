//! SCM registration for the elevated, single-EXE portable distribution.
use std::{ffi::OsString, fs, path::{Path, PathBuf}, time::{Duration, Instant}};
use hbb_common::{anyhow::{anyhow, Context}, bail, config::{self, Config, Config2}, ResultType};
use windows_service::{
    service::{Service, ServiceAccess, ServiceAction, ServiceActionType, ServiceConfig, ServiceErrorControl,
        ServiceFailureActions, ServiceFailureResetPeriod, ServiceInfo, ServiceStartType, ServiceState, ServiceType},
    service_manager::{ServiceManager, ServiceManagerAccess},
};
use winreg::{enums::*, RegKey};

#[path = "../../libs/portable/src/runtime_directory.rs"]
mod runtime_directory;
#[path = "windows_portable_watchdog.rs"]
mod watchdog;

const STATE_KEY: &str = r"Software\OpenWorld\PortableService";
const UNINSTALL_KEY: &str = r"Software\Microsoft\Windows\CurrentVersion\Uninstall\OpenWorldPortableService";
const RUN_KEY: &str = r"Software\Microsoft\Windows\CurrentVersion\Run";
const TRAY_VALUE: &str = "OpenWorldPortableTray";

fn state() -> ResultType<RegKey> {
    Ok(RegKey::predef(HKEY_LOCAL_MACHINE).create_subkey(STATE_KEY)?.0)
}

fn flag(name: &str) -> bool {
    RegKey::predef(HKEY_LOCAL_MACHINE).open_subkey(STATE_KEY)
        .and_then(|key| key.get_value::<u32, _>(name)).unwrap_or(0) == 1
}

pub fn available() -> bool {
    std::env::current_exe().ok().and_then(|path| runtime_directory::validate_exe(&path).ok()).is_some()
}

pub fn install_info() -> Option<(String, String, String, String)> {
    if flag("Removed") { return None; }
    let key = RegKey::predef(HKEY_LOCAL_MACHINE).open_subkey(STATE_KEY).ok()?;
    let exe: String = key.get_value("Executable").ok()?;
    let path = runtime_directory::validate_exe(Path::new(&exe)).ok()?;
    Some((format!("HKEY_LOCAL_MACHINE\\{UNINSTALL_KEY}"), path.parent()?.to_string_lossy().into_owned(), String::new(), exe))
}

pub fn stopped() -> Option<bool> {
    let manager = manager(false).ok()?;
    let access = ServiceAccess::QUERY_STATUS;
    match manager.open_service(crate::get_app_name(), access) {
        Ok(service) => match service.query_status().ok()?.current_state {
            ServiceState::Stopped => Some(true),
            ServiceState::Running => Some(false),
            _ => None,
        },
        Err(windows_service::Error::Winapi(error)) if error.raw_os_error() == Some(1060) => Some(true),
        _ => None,
    }
}

fn manager(create: bool) -> ResultType<ServiceManager> {
    let access = ServiceManagerAccess::CONNECT | if create { ServiceManagerAccess::CREATE_SERVICE } else { ServiceManagerAccess::empty() };
    Ok(ServiceManager::local_computer(None::<&str>, access)?)
}

fn open(manager: &ServiceManager) -> ResultType<Option<Service>> {
    let access = ServiceAccess::QUERY_CONFIG | ServiceAccess::QUERY_STATUS | ServiceAccess::CHANGE_CONFIG
        | ServiceAccess::START | ServiceAccess::STOP | ServiceAccess::DELETE;
    match manager.open_service(crate::get_app_name(), access) {
        Ok(service) => Ok(Some(service)),
        Err(windows_service::Error::Winapi(error)) if error.raw_os_error() == Some(1060) => Ok(None),
        Err(error) => Err(error.into()),
    }
}

fn binary(config: &ServiceConfig) -> ResultType<PathBuf> {
    binary_with_argument(config, "--service")
}

fn binary_with_argument(config: &ServiceConfig, argument: &str) -> ResultType<PathBuf> {
    let command = config.executable_path.to_str().ok_or_else(|| anyhow!("Invalid service command"))?;
    let suffix = format!(" {argument}");
    let executable = command.trim().strip_suffix(suffix.as_str()).ok_or_else(|| anyhow!("Unexpected existing service arguments"))?;
    let executable = if executable.len() >= 2 && executable.starts_with('"') && executable.ends_with('"') {
        &executable[1..executable.len() - 1]
    } else if !executable.contains(' ') { executable } else { bail!("Unquoted service path"); };
    if config.service_type != ServiceType::OWN_PROCESS || executable.is_empty() || executable.contains('"') {
        bail!("Unexpected existing service configuration");
    }
    Ok(PathBuf::from(executable))
}

fn info(exe: &Path, start_type: ServiceStartType) -> ServiceInfo {
    ServiceInfo {
        name: crate::get_app_name().into(), display_name: "开放世界后台服务".into(),
        service_type: ServiceType::OWN_PROCESS, start_type, error_control: ServiceErrorControl::Normal,
        executable_path: exe.to_owned(), launch_arguments: vec!["--service".into()],
        dependencies: vec![], account_name: None, account_password: None,
    }
}

struct RecoveryPolicy {
    actions: ServiceFailureActions,
    non_crash: bool,
}

impl RecoveryPolicy {
    fn read(service: &Service) -> ResultType<Self> {
        Ok(Self { actions: service.get_failure_actions()?,
            non_crash: service.get_failure_actions_on_non_crash_failures()? })
    }

    fn restore(&self, service: &Service) -> ResultType<()> {
        // None means "leave unchanged" to SCM; use empty values to restore absence.
        let mut actions = self.actions.clone();
        actions.actions = Some(actions.actions.unwrap_or_default());
        actions.command = Some(actions.command.unwrap_or_default());
        actions.reboot_msg = Some(actions.reboot_msg.unwrap_or_default());
        service.update_failure_actions(actions)?;
        service.set_failure_actions_on_non_crash_failures(self.non_crash)?;
        Ok(())
    }
}

fn configure_recovery(service: &Service, enabled: bool) -> ResultType<RecoveryPolicy> {
    let previous = RecoveryPolicy::read(service)?;
    let policy = ServiceFailureActions {
        reset_period: ServiceFailureResetPeriod::After(Duration::from_secs(86_400)),
        reboot_msg: Some(OsString::new()), command: Some(OsString::new()),
        // SCM repeats the last action for all subsequent failures.
        actions: Some(vec![ServiceAction {
            action_type: if enabled { ServiceActionType::Restart } else { ServiceActionType::None },
            delay: if enabled { Duration::from_secs(30) } else { Duration::ZERO },
        }; 3]),
    };
    let configured = (|| -> ResultType<()> {
        service.set_failure_actions_on_non_crash_failures(false)?;
        service.update_failure_actions(policy.clone())?;
        let actual = RecoveryPolicy::read(service)?;
        if actual.non_crash || actual.actions.actions != policy.actions
            || actual.actions.reset_period != policy.reset_period
            || actual.actions.command.as_ref().map(|s| !s.is_empty()).unwrap_or(false)
            || actual.actions.reboot_msg.as_ref().map(|s| !s.is_empty()).unwrap_or(false) {
            bail!("服务故障恢复配置校验失败");
        }
        Ok(())
    })();
    if let Err(error) = configured {
        previous.restore(service).context("恢复原服务故障策略失败")?;
        return Err(error);
    }
    Ok(previous)
}

fn wait(service: &Service, desired: ServiceState) -> ResultType<()> {
    let deadline = Instant::now() + Duration::from_secs(20);
    loop {
        let status = service.query_status()?;
        if status.current_state == desired { return Ok(()); }
        if Instant::now() >= deadline { bail!("等待后台服务状态超时：{:?}", status.current_state); }
        std::thread::sleep(Duration::from_millis(100));
    }
}

fn start(service: &Service) -> ResultType<()> {
    match service.query_status()?.current_state {
        ServiceState::Running => return Ok(()),
        ServiceState::StartPending => (),
        ServiceState::Stopped => service.start::<OsString>(&[])?,
        ServiceState::StopPending => { wait(service, ServiceState::Stopped)?; service.start::<OsString>(&[])?; }
        other => bail!("后台服务当前状态不能启动：{other:?}"),
    }
    wait(service, ServiceState::Running)
}

fn stop(service: &Service) -> ResultType<()> {
    let send_stop = || -> ResultType<()> {
        if let Err(error) = service.stop() {
            if service.query_status()?.current_state != ServiceState::Stopped {
                return Err(error.into());
            }
        }
        Ok(())
    };
    match service.query_status()?.current_state {
        ServiceState::Stopped => return Ok(()),
        ServiceState::StopPending => (),
        ServiceState::StartPending => { wait(service, ServiceState::Running)?; send_stop()?; }
        _ => { send_stop()?; }
    }
    wait(service, ServiceState::Stopped)
}

fn register(exe: &Path) -> ResultType<()> {
    let key = state()?;
    key.set_value("Executable", &exe.to_string_lossy().as_ref())?;
    key.set_value("Removed", &0u32)?;
    key.set_value("RecoveryDisabled", &0u32)?;
    let uninstall = RegKey::predef(HKEY_LOCAL_MACHINE).create_subkey(UNINSTALL_KEY)?.0;
    uninstall.set_value("DisplayName", &"开放世界便携版后台服务")?;
    uninstall.set_value("DisplayVersion", &crate::VERSION)?;
    uninstall.set_value("Publisher", &"OpenWorld")?;
    uninstall.set_value("InstallLocation", &exe.parent().ok_or_else(|| anyhow!("Missing directory"))?.to_string_lossy().as_ref())?;
    uninstall.set_value("DisplayIcon", &exe.to_string_lossy().as_ref())?;
    uninstall.set_value("UninstallString", &format!("\"{}\" --portable-service-uninstall", exe.display()))?;
    uninstall.set_value("NoModify", &1u32)?;
    uninstall.set_value("NoRepair", &1u32)?;
    // The existing watchdog starts trays in logged-in desktop sessions.
    // Remove the legacy login entry instead of registering a second path.
    remove_tray_startup()
}

fn remove_tray_startup() -> ResultType<()> {
    // Only this product's legacy value is removed; never create the Run key.
    let root = RegKey::predef(HKEY_LOCAL_MACHINE);
    match root.open_subkey_with_flags(RUN_KEY, KEY_SET_VALUE) {
        Ok(key) => match key.delete_value(TRAY_VALUE) {
            Ok(()) => Ok(()),
            Err(error) if error.kind() == std::io::ErrorKind::NotFound => Ok(()),
            Err(error) => Err(error.into()),
        },
        Err(error) if error.kind() == std::io::ErrorKind::NotFound => Ok(()),
        Err(error) => Err(error.into()),
    }
}

pub fn ensure_tray() -> ResultType<()> {
    // The session-local mutex inside --tray handles duplicates. A process scan
    // by user ID would incorrectly suppress the tray in another RDP session.
    crate::run_me(vec!["--tray"])?;
    Ok(())
}

pub struct TrayInstance(winapi::shared::ntdef::HANDLE);

impl Drop for TrayInstance {
    fn drop(&mut self) {
        unsafe { winapi::um::handleapi::CloseHandle(self.0); }
    }
}

pub fn tray_instance() -> ResultType<Option<TrayInstance>> {
    let name: Vec<u16> = r"Local\OpenWorldPortableTray".encode_utf16().chain(Some(0)).collect();
    let handle = unsafe { winapi::um::synchapi::CreateMutexW(std::ptr::null_mut(), 0, name.as_ptr()) };
    if handle.is_null() { return Err(std::io::Error::last_os_error().into()); }
    let existed = unsafe { winapi::um::errhandlingapi::GetLastError() } == 183;
    let instance = TrayInstance(handle);
    if existed { return Ok(None); }
    Ok(Some(instance))
}

fn seed_configuration() -> ResultType<()> {
    let directory = runtime_directory::root()?.join("configuration");
    runtime_directory::protect_directory(&directory, true)?;
    config::store_path(directory.join("client.toml"), Config::get())?;
    let mut options = Config2::get();
    options.options.remove("stop-service");
    config::store_path(directory.join("options.toml"), options)?;
    state()?.set_value("ImportPending", &1u32)?;
    Ok(())
}

fn clear_configuration_handoff() -> ResultType<()> {
    let directory = runtime_directory::root()?.join("configuration");
    runtime_directory::check_directory(&directory)?;
    state()?.set_value("ImportPending", &0u32)?;
    for file in ["client.toml", "options.toml"] {
        match fs::remove_file(directory.join(file)) {
            Ok(()) => (), Err(e) if e.kind() == std::io::ErrorKind::NotFound => (), Err(e) => return Err(e.into()),
        }
    }
    Ok(())
}

pub fn import_configuration() -> ResultType<()> {
    if !super::is_root() || !available() || !flag("ImportPending") { return Ok(()); }
    let directory = runtime_directory::root()?.join("configuration");
    runtime_directory::check_directory(&directory)?;
    // Config::load may already have created a fresh ID. Preserve an established
    // SYSTEM key pair, but seed a new service from the consenting user's config.
    if Config::get().is_empty() {
        let imported: Config = hbb_common::toml::from_str(&fs::read_to_string(directory.join("client.toml"))?)?;
        imported.store_result()?;
        Config::set(imported);
    }
    if Config2::get() == Config2::default() {
        let imported: Config2 = hbb_common::toml::from_str(&fs::read_to_string(directory.join("options.toml"))?)?;
        imported.store_result()?;
        Config2::set(imported);
    }
    clear_configuration_handoff()
}

pub fn prepare(explicit_start: bool) -> ResultType<()> {
    prepare_inner(explicit_start, false)
}

fn prepare_inner(explicit_start: bool, from_watchdog: bool) -> ResultType<()> {
    if !super::is_elevated(None)? { bail!("需要通过UAC授权后配置后台服务"); }
    if config::is_outgoing_only() || config::is_disable_installation() { bail!("当前配置禁止安装被控服务"); }
    let mut exe = runtime_directory::validate_exe(&std::env::current_exe()?)?;
    let _lock = if from_watchdog {
        runtime_directory::lock_for(Duration::ZERO)?
    } else {
        runtime_directory::lock()?
    };
    if from_watchdog {
        if !watchdog::recovery_enabled() { return Ok(()); }
        let resume_at = state()?.get_value::<u64, _>("RestartNotBefore").unwrap_or(0);
        if resume_at == 0 || watchdog::now() < resume_at { return Ok(()); }
        // Only an explicit temporary Exit may be resumed here. SCM owns crash
        // recovery; a manual Disabled/deleted service must never be recreated.
        let existing = open(&manager(false)?)?;
        if existing.as_ref().map(|s| s.query_config()).transpose()?
            .map(|c| c.start_type == ServiceStartType::Disabled).unwrap_or(true) {
            state()?.set_value("RestartNotBefore", &0u64)?;
            return Ok(());
        }
    }
    let manager = manager(!from_watchdog)?;
    let mut rollback = None;
    let mut created = false;
    let service = if let Some(service) = open(&manager)? {
        let config = service.query_config()?;
        let previous = binary(&config)?;
        let previous_managed = runtime_directory::validate_exe(&previous).is_ok();
        if from_watchdog && (!previous_managed || config.start_type == ServiceStartType::Disabled) {
            state()?.set_value("RestartNotBefore", &0u64)?;
            return Ok(());
        }
        if !previous_managed {
            let installed = PathBuf::from(super::get_install_info_with_subkey(super::get_valid_subkey()).3);
            if fs::canonicalize(&previous)? != fs::canonicalize(installed)? {
                bail!("已存在同名服务，但路径不属于当前产品；未覆盖");
            }
            // Reuse the existing SCM object with the current protected payload;
            // do not overwrite or remove files belonging to its old installer.
        }
        // A Start click from an older open window must not downgrade the service.
        // Only launching a portable package selects a different payload version.
        if explicit_start && previous_managed { exe = previous.clone(); }
        // Automatic Exit recovery only starts the existing service; never
        // rewrite its start type and race an administrator disabling it.
        let start_type = if from_watchdog { config.start_type } else { ServiceStartType::AutoStart };
        if previous != exe || config.start_type != start_type {
            let was_running = service.query_status()?.current_state != ServiceState::Stopped;
            stop(&service)?;
            let mut updated = info(&exe, start_type);
            updated.dependencies = config.dependencies.clone();
            if let Err(error) = service.change_config(&updated) {
                if was_running { let _ = start(&service); }
                return Err(error.into());
            }
            let mut previous_info = info(&previous, config.start_type);
            previous_info.dependencies = config.dependencies;
            rollback = Some((previous_info, was_running, previous_managed));
        }
        service
    } else {
        if from_watchdog {
            state()?.set_value("RestartNotBefore", &0u64)?;
            return Ok(());
        }
        seed_configuration()?;
        let service = match manager.create_service(&info(&exe, ServiceStartType::AutoStart),
            ServiceAccess::QUERY_CONFIG | ServiceAccess::QUERY_STATUS | ServiceAccess::START | ServiceAccess::CHANGE_CONFIG | ServiceAccess::STOP | ServiceAccess::DELETE) {
            Ok(service) => service,
            Err(error) => {
                clear_configuration_handoff().context("清理服务配置交接文件失败")?;
                return Err(error.into());
            }
        };
        created = true;
        service
    };
    let mut previous_recovery = None;
    let configured = (|| -> ResultType<bool> {
        register(&exe)?;
        previous_recovery = Some(configure_recovery(&service, true)?);
        let disabled = service.query_config()?.start_type == ServiceStartType::Disabled;
        if !disabled { start(&service).context("后台服务启动失败")?; }
        if !from_watchdog {
            watchdog::install(&exe)?;
        }
        state()?.set_value("RestartNotBefore", &0u64)?;
        Ok(disabled)
    })();
    let disabled = match configured {
        Ok(disabled) => disabled,
        Err(error) => {
            let restored = (|| -> ResultType<()> {
                if let Some(previous) = previous_recovery {
                    previous.restore(&service).context("恢复原主服务故障策略失败")?;
                }
                if created {
                    state()?.set_value("Removed", &1u32)?;
                    service.change_config(&info(&exe, ServiceStartType::Disabled))?;
                    stop(&service)?;
                    service.delete()?;
                    state()?.delete_value("Executable").ok();
                    RegKey::predef(HKEY_LOCAL_MACHINE).delete_subkey_all(UNINSTALL_KEY).ok();
                    remove_tray_startup()?;
                    clear_configuration_handoff()?;
                } else if let Some((previous, was_running, previous_managed)) = rollback {
                    stop(&service)?;
                    service.change_config(&previous)?;
                    if previous_managed {
                        register(&previous.executable_path)?;
                        if previous.start_type == ServiceStartType::Disabled { remove_tray_startup()?; }
                    } else {
                        state()?.set_value("Removed", &1u32)?;
                        state()?.delete_value("Executable").ok();
                        RegKey::predef(HKEY_LOCAL_MACHINE).delete_subkey_all(UNINSTALL_KEY).ok();
                        remove_tray_startup()?;
                    }
                    if was_running { start(&service)?; }
                }
                Ok(())
            })();
            return match restored {
                Ok(()) => Err(error),
                Err(restore_error) => Err(anyhow!("{error}; 恢复原服务失败：{restore_error}")),
            };
        }
    };
    Config::set_option("stop-service".into(), if disabled { "Y" } else { "" }.into());
    Ok(())
}

fn action(action: &str) -> ResultType<()> {
    if action == "start" { prepare(true)?; ensure_tray()?; return Ok(()); }
    let _lock = runtime_directory::lock()?;
    let permanent_stop = action == "stop" || action == "uninstall";
    if permanent_stop {
        // Publish revocation before stopping either service. The watchdog checks
        // it again under the same lock before any recovery operation.
        state()?.set_value("RecoveryDisabled", &1u32)?;
        state()?.set_value("RestartNotBefore", &0u64)?;
        if action == "uninstall" { state()?.set_value("Removed", &1u32)?; }
        watchdog::deactivate(action == "uninstall")?;
    }
    let manager = manager(false)?;
    if let Some(service) = open(&manager)? {
        let config = service.query_config()?;
        let exe = runtime_directory::validate_exe(&binary(&config)?)?;
        if permanent_stop {
            // Disabling also blocks a restart already queued by SCM.
            let mut disabled = info(&exe, ServiceStartType::Disabled);
            disabled.dependencies = config.dependencies;
            service.change_config(&disabled)?;
            configure_recovery(&service, false)?;
        }
        stop(&service)?;
        if action == "uninstall" {
            state()?.set_value("Removed", &1u32)?;
            service.delete()?;
        }
    }
    remove_tray_startup()?;
    Config::set_option("stop-service".into(), "Y".into());
    if action == "exit" {
        state()?.set_value("RestartNotBefore", &(watchdog::now() + 30_000))?;
    }
    if action == "exit" { close_main_window()?; }
    if action == "uninstall" {
        state()?.set_value("Removed", &1u32)?;
        match RegKey::predef(HKEY_LOCAL_MACHINE).delete_subkey_all(UNINSTALL_KEY) {
            Ok(()) => (), Err(e) if e.kind() == std::io::ErrorKind::NotFound => (), Err(e) => return Err(e.into()),
        }
    }
    Ok(())
}

pub fn request(action_name: &str) -> ResultType<()> {
    if !["start", "stop", "exit", "uninstall"].contains(&action_name) { bail!("Unknown service action"); }
    if !available() { bail!("当前程序不是受保护的便携运行版本"); }
    if !super::is_elevated(None)? {
        elevated_action(action_name)?;
        Config::set_option("stop-service".into(), if action_name == "start" { "" } else { "Y" }.into());
        return Ok(());
    }
    action(action_name)
}

pub fn start_watchdog() {
    watchdog::dispatch();
}

fn close_main_window() -> ResultType<()> {
    use winapi::um::winuser::{FindWindowW, PostMessageW, RegisterWindowMessageW};
    let class: Vec<u16> = super::FLUTTER_RUNNER_WIN32_WINDOW_CLASS.encode_utf16().chain(Some(0)).collect();
    let title: Vec<u16> = crate::common::get_display_app_name().encode_utf16().chain(Some(0)).collect();
    let event: Vec<u16> = "OpenWorld.ManagedExit".encode_utf16().chain(Some(0)).collect();
    unsafe {
        let window = FindWindowW(class.as_ptr(), title.as_ptr());
        if window.is_null() { return Ok(()); }
        let message = RegisterWindowMessageW(event.as_ptr());
        if message == 0 || PostMessageW(window, message, 0, 0) == 0 {
            return Err(std::io::Error::last_os_error().into());
        }
    }
    Ok(())
}

fn elevated_action(action: &str) -> ResultType<()> {
    use std::os::windows::ffi::OsStrExt;
    use winapi::um::{shellapi::{ShellExecuteExW, SHELLEXECUTEINFOW, SEE_MASK_NOCLOSEPROCESS},
        handleapi::CloseHandle, processthreadsapi::GetExitCodeProcess, synchapi::WaitForSingleObject};
    let exe: Vec<u16> = std::env::current_exe()?.as_os_str().encode_wide().chain(Some(0)).collect();
    let verb: Vec<u16> = "runas".encode_utf16().chain(Some(0)).collect();
    let arguments: Vec<u16> = format!("--portable-service-{action}").encode_utf16().chain(Some(0)).collect();
    let mut parameters: SHELLEXECUTEINFOW = unsafe { std::mem::zeroed() };
    parameters.cbSize = std::mem::size_of::<SHELLEXECUTEINFOW>() as u32;
    parameters.fMask = SEE_MASK_NOCLOSEPROCESS;
    parameters.lpVerb = verb.as_ptr(); parameters.lpFile = exe.as_ptr();
    parameters.lpParameters = arguments.as_ptr(); parameters.nShow = 1;
    if unsafe { ShellExecuteExW(&mut parameters) } == 0 { return Err(std::io::Error::last_os_error().into()); }
    if parameters.hProcess.is_null() { bail!("未获得服务管理进程句柄"); }
    let waited = unsafe { WaitForSingleObject(parameters.hProcess, 45000) };
    let mut code = 1;
    let read = unsafe { GetExitCodeProcess(parameters.hProcess, &mut code) };
    unsafe { CloseHandle(parameters.hProcess) };
    if waited != 0 { bail!("服务管理操作未在时限内结束，请检查实际服务状态"); }
    if read == 0 || code != 0 { bail!("服务管理操作失败，退出码{code}"); }
    Ok(())
}

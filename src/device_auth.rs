//! Product API device identity. Private keys remain in the Windows CNG KSP.
mod policy;
use hbb_common::{
    anyhow::anyhow,
    base64::{engine::general_purpose::URL_SAFE_NO_PAD, Engine as _},
    ResultType,
};
use policy::Provider;
use sha2::{Digest, Sha256};
use std::{
    ffi::{c_char, c_void, CStr, CString},
    fs::{self, File, OpenOptions},
    io::Write,
    os::windows::fs::OpenOptionsExt,
    path::Path,
    ptr,
    sync::Mutex,
};

#[link(name = "ncrypt")]
extern "system" {
    fn NCryptOpenStorageProvider(provider: *mut usize, name: *const u16, flags: u32) -> i32;
    fn NCryptOpenKey(
        provider: usize,
        key: *mut usize,
        name: *const u16,
        spec: u32,
        flags: u32,
    ) -> i32;
    fn NCryptCreatePersistedKey(
        provider: usize,
        key: *mut usize,
        algorithm: *const u16,
        name: *const u16,
        spec: u32,
        flags: u32,
    ) -> i32;
    fn NCryptSetProperty(
        key: usize,
        property: *const u16,
        data: *const u8,
        size: u32,
        flags: u32,
    ) -> i32;
    fn NCryptFinalizeKey(key: usize, flags: u32) -> i32;
    fn NCryptExportKey(
        key: usize,
        export: usize,
        kind: *const u16,
        params: *mut c_void,
        output: *mut u8,
        length: u32,
        written: *mut u32,
        flags: u32,
    ) -> i32;
    fn NCryptSignHash(
        key: usize,
        padding: *const c_void,
        hash: *const u8,
        hash_len: u32,
        output: *mut u8,
        length: u32,
        written: *mut u32,
        flags: u32,
    ) -> i32;
    fn NCryptFreeObject(object: usize) -> i32;
}

const SILENT: u32 = 0x40;
static KEY_ACCESS: Mutex<()> = Mutex::new(());
static ACTIVATION_CODE: Mutex<String> = Mutex::new(String::new());

pub fn take_activation_code() -> String {
    ACTIVATION_CODE
        .lock()
        .map(|mut code| std::mem::take(&mut *code))
        .unwrap_or_default()
}

#[no_mangle]
pub unsafe extern "C" fn openworld_device_activation(code: *const c_char) {
    if let Ok(mut current) = ACTIVATION_CODE.lock() {
        *current = if code.is_null() {
            String::new()
        } else {
            CStr::from_ptr(code).to_string_lossy().into_owned()
        };
    }
}
static ACCOUNT_LEASE: Mutex<Option<(std::time::Instant, String, u64)>> = Mutex::new(None);
static LEASE_WATCHER: std::sync::Once = std::sync::Once::new();

pub fn session_authorized() -> bool {
    ACCOUNT_LEASE
        .lock()
        .ok()
        .and_then(|lease| {
            lease.as_ref().map(|(time, token, generation)| {
                time.elapsed() < std::time::Duration::from_secs(60)
                    && *generation == hbb_common::server_profiles::generation()
                    && *token == hbb_common::config::LocalConfig::get_option("access_token")
            })
        })
        .unwrap_or(false)
}

/// Local outgoing-session eligibility, not product API or remote endpoint authentication.
/// The password-unlocked developer mode has always provided a process-only account bypass.
pub fn controller_session_authorized() -> bool {
    crate::developer_mode::enabled() || session_authorized()
}

#[no_mangle]
pub unsafe extern "C" fn openworld_account_lease(token: *const c_char) {
    let value = if token.is_null() {
        String::new()
    } else {
        CStr::from_ptr(token).to_string_lossy().into_owned()
    };
    if let Ok(mut lease) = ACCOUNT_LEASE.lock() {
        *lease = if value.is_empty() {
            None
        } else {
            Some((
                std::time::Instant::now(),
                value,
                hbb_common::server_profiles::generation(),
            ))
        };
    }
    #[cfg(feature = "flutter")]
    LEASE_WATCHER.call_once(|| {
        std::thread::spawn(|| loop {
            std::thread::sleep(std::time::Duration::from_secs(1));
            if !controller_session_authorized() {
                for session in crate::flutter::sessions::get_sessions() {
                    // Unlock may happen after the snapshot above; do not keep closing windows.
                    if controller_session_authorized() {
                        break;
                    }
                    session.close();
                }
            }
        });
    });
}

struct Handle(usize);
impl Drop for Handle {
    fn drop(&mut self) {
        if self.0 != 0 {
            unsafe {
                NCryptFreeObject(self.0);
            }
        }
    }
}
fn wide(value: &str) -> Vec<u16> {
    value.encode_utf16().chain(Some(0)).collect()
}
fn check(status: i32) -> ResultType<()> {
    if status != 0 {
        return Err(anyhow!(
            "Windows device key unavailable ({:08x})",
            status as u32
        ));
    }
    Ok(())
}
fn hex_hash(value: &[u8]) -> String {
    format!("{:x}", Sha256::digest(value))
}

#[derive(serde::Serialize, serde::Deserialize)]
#[serde(deny_unknown_fields)]
struct KeyPin {
    version: u32,
    provider: String,
    fingerprint: String,
}

// share_mode(0) is enforced across processes and Windows sessions for this user.
// Keep the file handle alive through selection, CNG creation and durable pinning.
fn lock_identity(path: &Path) -> ResultType<File> {
    for _ in 0..300 {
        match OpenOptions::new()
            .read(true)
            .write(true)
            .create(true)
            .share_mode(0)
            .open(path)
        {
            Ok(file) => return Ok(file),
            Err(err) if matches!(err.raw_os_error(), Some(32) | Some(33)) => {
                std::thread::sleep(std::time::Duration::from_millis(50));
            }
            Err(_) => return Err(anyhow!("DEVICE_KEY_STORAGE_UNAVAILABLE")),
        }
    }
    Err(anyhow!("DEVICE_KEY_BUSY"))
}

fn open_provider(kind: Provider) -> ResultType<Handle> {
    let mut provider = Handle(0);
    unsafe {
        check(NCryptOpenStorageProvider(
            &mut provider.0,
            wide(kind.name()).as_ptr(),
            0,
        ))?;
    }
    Ok(provider)
}

fn existing_key(provider: &Handle, name: &[u16]) -> ResultType<Option<Handle>> {
    let mut key = Handle(0);
    let status = unsafe { NCryptOpenKey(provider.0, &mut key.0, name.as_ptr(), 0, SILENT) };
    if status as u32 == 0x80090016 {
        return Ok(None);
    }
    check(status)?;
    Ok(Some(key))
}

fn legacy_key(name: &[u16]) -> ResultType<Option<(Handle, Handle)>> {
    let mut provider = Handle(0);
    let status = unsafe {
        NCryptOpenStorageProvider(&mut provider.0, wide(Provider::Platform.name()).as_ptr(), 0)
    };
    if policy::legacy_unavailable(status as u32) {
        return Ok(None);
    }
    check(status)?;
    let mut key = Handle(0);
    let status = unsafe { NCryptOpenKey(provider.0, &mut key.0, name.as_ptr(), 0, SILENT) };
    if status as u32 == 0x80090016 || policy::legacy_unavailable(status as u32) {
        return Ok(None);
    }
    check(status)?;
    Ok(Some((provider, key)))
}

fn create_software_key(provider: &Handle, name: &[u16]) -> ResultType<Handle> {
    let mut key = Handle(0);
    unsafe {
        let status = NCryptCreatePersistedKey(
            provider.0,
            &mut key.0,
            wide("RSA").as_ptr(),
            name.as_ptr(),
            0,
            0,
        );
        if status as u32 == 0x8009000f {
            // Never overwrite an existing key, including an outside-process race.
            return existing_key(provider, name)?.ok_or_else(|| anyhow!("DEVICE_KEY_MISSING"));
        }
        check(status)?;
        check(NCryptSetProperty(
            key.0,
            wide("Length").as_ptr(),
            2048u32.to_le_bytes().as_ptr(),
            4,
            0,
        ))?;
        check(NCryptSetProperty(
            key.0,
            wide("Export Policy").as_ptr(),
            0u32.to_le_bytes().as_ptr(),
            4,
            0,
        ))?;
        check(NCryptFinalizeKey(key.0, SILENT))?;
    }
    Ok(key)
}

fn save_pin(path: &Path, pin: &KeyPin) -> ResultType<()> {
    let nonce = std::time::SystemTime::now()
        .duration_since(std::time::UNIX_EPOCH)?
        .as_nanos();
    let temporary = path.with_extension(format!("{}.{}.tmp", std::process::id(), nonce));
    let result = (|| -> ResultType<()> {
        let mut file = OpenOptions::new()
            .write(true)
            .create_new(true)
            .open(&temporary)?;
        file.write_all(&serde_json::to_vec(pin)?)?;
        file.sync_all()?;
        drop(file);
        // The identity lock guarantees absence; never intentionally replace a pin.
        if path.exists() {
            return Err(anyhow!("Device pin already exists"));
        }
        fs::rename(&temporary, path)?;
        Ok(())
    })();
    if result.is_err() {
        let _ = fs::remove_file(&temporary);
        return Err(anyhow!("DEVICE_KEY_STORAGE_UNAVAILABLE"));
    }
    Ok(())
}

fn open_key(server: &str) -> ResultType<(Handle, Handle)> {
    let url = url::Url::parse(server)?;
    if url.scheme() != "https" {
        return Err(anyhow!("HTTPS_API_REQUIRED"));
    }
    if url.host_str().is_none() {
        return Err(anyhow!("Invalid API URL"));
    }
    let origin_hash = hex_hash(url.origin().ascii_serialization().as_bytes());
    let name = wide(&format!("OpenWorld.ApiDevice.v1.{}", origin_hash));
    let directory = hbb_common::config::Config::path("device-keys");
    if !directory.is_absolute() {
        return Err(anyhow!("DEVICE_KEY_STORAGE_UNAVAILABLE"));
    }
    fs::create_dir_all(&directory).map_err(|_| anyhow!("DEVICE_KEY_STORAGE_UNAVAILABLE"))?;
    let _lock = lock_identity(&directory.join(format!("{}.lock", origin_hash)))?;
    let path = directory.join(format!("{}.json", origin_hash));
    match fs::read(&path) {
        Ok(bytes) => {
            let pin: KeyPin =
                serde_json::from_slice(&bytes).map_err(|_| anyhow!("DEVICE_KEY_PIN_INVALID"))?;
            let kind = Provider::from_name(&pin.provider)
                .ok_or_else(|| anyhow!("DEVICE_KEY_PIN_INVALID"))?;
            if pin.version != 1
                || pin.fingerprint.len() != 64
                || !pin.fingerprint.bytes().all(|b| b.is_ascii_hexdigit())
            {
                return Err(anyhow!("DEVICE_KEY_PIN_INVALID"));
            }
            let provider = open_provider(policy::select(Some(kind), false))?;
            let key =
                existing_key(&provider, &name)?.ok_or_else(|| anyhow!("DEVICE_KEY_MISSING"))?;
            if hex_hash(&public_blob(&key)?) != pin.fingerprint {
                return Err(anyhow!("DEVICE_KEY_CHANGED"));
            }
            return Ok((provider, key));
        }
        Err(err) if err.kind() == std::io::ErrorKind::NotFound => {}
        Err(_) => return Err(anyhow!("DEVICE_KEY_STORAGE_UNAVAILABLE")),
    }
    let legacy = legacy_key(&name)?;
    let kind = policy::select(None, legacy.is_some());
    let (provider, key) = if let Some(handles) = legacy {
        handles
    } else {
        let provider = open_provider(kind)?;
        let key = match existing_key(&provider, &name)? {
            Some(key) => key,
            None => create_software_key(&provider, &name)?,
        };
        (provider, key)
    };
    save_pin(
        &path,
        &KeyPin {
            version: 1,
            provider: kind.name().to_owned(),
            fingerprint: hex_hash(&public_blob(&key)?),
        },
    )?;
    Ok((provider, key))
}

fn public_blob(key: &Handle) -> ResultType<Vec<u8>> {
    let mut blob = vec![0u8; 512];
    let mut written = 0;
    unsafe {
        check(NCryptExportKey(
            key.0,
            0,
            wide("RSAPUBLICBLOB").as_ptr(),
            ptr::null_mut(),
            blob.as_mut_ptr(),
            blob.len() as u32,
            &mut written,
            0,
        ))?;
    }
    if written != 283 {
        return Err(anyhow!("Unsupported device public key"));
    }
    blob.truncate(written as usize);
    Ok(blob)
}

pub fn identity(server: &str) -> ResultType<serde_json::Value> {
    let _guard = KEY_ACCESS
        .lock()
        .map_err(|_| anyhow!("Device key lock failed"))?;
    let (_provider, key) = open_key(server)?;
    let blob = public_blob(&key)?;
    Ok(
        serde_json::json!({"public_key": URL_SAFE_NO_PAD.encode(&blob), "fingerprint": hex_hash(&blob)}),
    )
}

fn sign(server: &str, message: &str) -> ResultType<serde_json::Value> {
    if !message.starts_with("OpenWorld-Device-v1\n") || message.len() > 8192 {
        return Err(anyhow!("Invalid device proof request"));
    }
    let _guard = KEY_ACCESS
        .lock()
        .map_err(|_| anyhow!("Device key lock failed"))?;
    let (_provider, key) = open_key(server)?;
    let blob = public_blob(&key)?;
    let algorithm = wide("SHA256");
    #[repr(C)]
    struct Padding {
        algorithm: *const u16,
    }
    let padding = Padding {
        algorithm: algorithm.as_ptr(),
    };
    let hash = Sha256::digest(message.as_bytes());
    let mut signature = vec![0u8; 256];
    let mut written = 0;
    unsafe {
        check(NCryptSignHash(
            key.0,
            &padding as *const _ as *const c_void,
            hash.as_ptr(),
            32,
            signature.as_mut_ptr(),
            signature.len() as u32,
            &mut written,
            2 | SILENT,
        ))?;
    }
    if written != 256 {
        return Err(anyhow!("Invalid device signature length"));
    }
    Ok(
        serde_json::json!({"public_key": URL_SAFE_NO_PAD.encode(blob), "signature": URL_SAFE_NO_PAD.encode(signature)}),
    )
}

// Native callers own returned UTF-8 strings and must release them with the
// matching function. Inputs are borrowed only for this synchronous call.
#[no_mangle]
pub unsafe extern "C" fn openworld_device_auth(
    server: *const c_char,
    message: *const c_char,
) -> *mut c_char {
    let result = std::panic::catch_unwind(|| -> ResultType<serde_json::Value> {
        if server.is_null() {
            return Err(anyhow!("Missing API server"));
        }
        let server = CStr::from_ptr(server).to_str()?;
        if message.is_null() {
            identity(server)
        } else {
            sign(server, CStr::from_ptr(message).to_str()?)
        }
    });
    let value = match result {
        Ok(Ok(value)) => value,
        Ok(Err(err)) => serde_json::json!({"error": err.to_string()}),
        Err(_) => serde_json::json!({"error": "Device key operation failed"}),
    };
    CString::new(value.to_string())
        .map(|s| s.into_raw())
        .unwrap_or(ptr::null_mut())
}

#[no_mangle]
pub unsafe extern "C" fn openworld_device_auth_free(value: *mut c_char) {
    if !value.is_null() {
        drop(CString::from_raw(value));
    }
}

pub fn signed_request(
    client: &reqwest::blocking::Client,
    server: &str,
    method: &str,
    url: url::Url,
    body: String,
) -> ResultType<reqwest::blocking::RequestBuilder> {
    if url.scheme() != "https" || url::Url::parse(server)?.scheme() != "https" {
        return Err(anyhow!("HTTPS_API_REQUIRED"));
    }
    let nonce: serde_json::Value = client
        .get(format!(
            "{}/api/session/challenge",
            server.trim_end_matches('/')
        ))
        .timeout(std::time::Duration::from_secs(10))
        .send()?
        .error_for_status()?
        .json()?;
    let challenge = nonce
        .get("challenge")
        .and_then(|v| v.as_str())
        .ok_or_else(|| anyhow!("Device challenge unavailable"))?;
    let target = &url[url::Position::BeforePath..url::Position::AfterQuery];
    let message = format!(
        "OpenWorld-Device-v1\n{}\n{}\n{}\n{}\n{}",
        challenge,
        method,
        target,
        hex_hash(body.as_bytes()),
        hex_hash(b"")
    );
    let mut proof = sign(server, &message)?;
    proof["challenge"] = serde_json::json!(challenge);
    Ok(client
        .request(method.parse()?, url)
        .header(
            "X-OpenWorld-Proof",
            URL_SAFE_NO_PAD.encode(serde_json::to_vec(&proof)?),
        )
        .header("Content-Type", "application/json")
        .body(body))
}

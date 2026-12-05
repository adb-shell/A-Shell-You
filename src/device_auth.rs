//! Product API device identity. Private keys remain in the Windows TPM KSP.
use hbb_common::{
    anyhow::anyhow,
    base64::{engine::general_purpose::URL_SAFE_NO_PAD, Engine as _},
    ResultType,
};
use sha2::{Digest, Sha256};
use std::{
    ffi::{c_char, c_void, CStr, CString},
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
            if !session_authorized() {
                for session in crate::flutter::sessions::get_sessions() {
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
            "Windows TPM device key unavailable ({:08x})",
            status as u32
        ));
    }
    Ok(())
}
fn hex_hash(value: &[u8]) -> String {
    format!("{:x}", Sha256::digest(value))
}

fn open_key(server: &str) -> ResultType<(Handle, Handle)> {
    let url = url::Url::parse(server)?;
    if url.scheme() != "https" {
        return Err(anyhow!("HTTPS_API_REQUIRED"));
    }
    if url.host_str().is_none() {
        return Err(anyhow!("Invalid API URL"));
    }
    let name = wide(&format!(
        "OpenWorld.ApiDevice.v1.{}",
        hex_hash(url.origin().ascii_serialization().as_bytes())
    ));
    let mut provider = Handle(0);
    let mut key = Handle(0);
    unsafe {
        check(NCryptOpenStorageProvider(
            &mut provider.0,
            wide("Microsoft Platform Crypto Provider").as_ptr(),
            0,
        ))?;
        let status = NCryptOpenKey(provider.0, &mut key.0, name.as_ptr(), 0, SILENT);
        if status as u32 == 0x80090016 {
            let created = NCryptCreatePersistedKey(
                provider.0,
                &mut key.0,
                wide("RSA").as_ptr(),
                name.as_ptr(),
                0,
                0,
            );
            if created as u32 == 0x8009000f {
                check(NCryptOpenKey(
                    provider.0,
                    &mut key.0,
                    name.as_ptr(),
                    0,
                    SILENT,
                ))?;
            } else {
                check(created)?;
                check(NCryptSetProperty(
                    key.0,
                    wide("Length").as_ptr(),
                    2048u32.to_le_bytes().as_ptr(),
                    4,
                    0,
                ))?;
                // No export policy flags are granted. The platform KSP owns the private key.
                check(NCryptFinalizeKey(key.0, SILENT))?;
            }
        } else {
            check(status)?;
        }
    }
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
        return Err(anyhow!("Unsupported TPM public key"));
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

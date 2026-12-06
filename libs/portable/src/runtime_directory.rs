//! Shared by the elevated portable launcher and the Windows service manager.
use std::{
    ffi::OsString,
    fs::{self, File, OpenOptions},
    io,
    os::windows::{ffi::{OsStrExt, OsStringExt}, fs::{MetadataExt, OpenOptionsExt}},
    path::{Path, PathBuf},
    ptr::null_mut,
    time::{Duration, Instant},
};
use winapi::um::{
    securitybaseapi::SetFileSecurityW,
    shlobj::{SHGetFolderPathW, CSIDL_PROGRAM_FILES},
    winbase::LocalFree,
};

#[link(name = "advapi32")]
extern "system" {
    fn ConvertStringSecurityDescriptorToSecurityDescriptorW(
        text: *const u16, revision: u32, descriptor: *mut *mut std::ffi::c_void,
        size: *mut u32,
    ) -> i32;
}

pub fn root() -> io::Result<PathBuf> {
    let mut buffer = [0u16; 260];
    let result = unsafe {
        SHGetFolderPathW(null_mut(), CSIDL_PROGRAM_FILES, null_mut(), 0, buffer.as_mut_ptr())
    };
    if result < 0 { return Err(io::Error::new(io::ErrorKind::Other, "Program Files unavailable")); }
    let length = buffer.iter().position(|c| *c == 0).unwrap_or(buffer.len());
    let base = PathBuf::from(OsString::from_wide(&buffer[..length]));
    check_directory(&base)?;
    Ok(base.join("OpenWorldPortable"))
}

pub fn check_directory(path: &Path) -> io::Result<()> {
    let metadata = fs::symlink_metadata(path)?;
    if !metadata.is_dir() || metadata.file_attributes() & 0x400 != 0 {
        return Err(io::Error::new(io::ErrorKind::PermissionDenied, "Runtime directory is a link or not a directory"));
    }
    Ok(())
}

pub fn protect_directory(path: &Path, private: bool) -> io::Result<()> {
    match fs::create_dir(path) {
        Ok(()) => (),
        Err(e) if e.kind() == io::ErrorKind::AlreadyExists => (),
        Err(e) => return Err(e),
    }
    check_directory(path)?;
    // System/administrators may write. Ordinary users can only read the runtime;
    // the one-time configuration handoff has no ordinary-user access.
    let acl = if private { "D:P(A;OICI;FA;;;SY)(A;OICI;FA;;;BA)" }
        else { "D:P(A;OICI;FA;;;SY)(A;OICI;FA;;;BA)(A;OICI;GRGX;;;BU)" };
    let text: Vec<u16> = acl.encode_utf16().chain(Some(0)).collect();
    let name: Vec<u16> = path.as_os_str().encode_wide().chain(Some(0)).collect();
    let mut descriptor = null_mut();
    if unsafe { ConvertStringSecurityDescriptorToSecurityDescriptorW(text.as_ptr(), 1, &mut descriptor, null_mut()) } == 0 {
        return Err(io::Error::last_os_error());
    }
    let result = unsafe { SetFileSecurityW(name.as_ptr(), 0x80000004, descriptor as _) };
    let error = if result == 0 { Some(io::Error::last_os_error()) } else { None };
    unsafe { LocalFree(descriptor as _) };
    if let Some(error) = error { return Err(error); }
    Ok(())
}

pub fn lock() -> io::Result<File> {
    lock_for(Duration::from_secs(20))
}

pub fn lock_for(timeout: Duration) -> io::Result<File> {
    let directory = root()?;
    protect_directory(&directory, false)?;
    let path = directory.join("setup.lock");
    if let Ok(metadata) = fs::symlink_metadata(&path) {
        if !metadata.is_file() || metadata.file_attributes() & 0x400 != 0 {
            return Err(io::Error::new(io::ErrorKind::PermissionDenied, "Invalid setup lock"));
        }
    }
    let started = Instant::now();
    loop {
        match OpenOptions::new().read(true).write(true).create(true).share_mode(0).open(&path) {
            Ok(file) => return Ok(file),
            Err(e) if e.raw_os_error() == Some(32) && started.elapsed() < timeout => {
                std::thread::sleep(Duration::from_millis(100));
            }
            Err(e) => return Err(e),
        }
    }
}

pub fn validate_exe(path: &Path) -> io::Result<PathBuf> {
    let base = root()?;
    check_directory(&base)?;
    let directory = path.parent().ok_or_else(|| io::Error::new(io::ErrorKind::InvalidInput, "Missing runtime directory"))?;
    check_directory(directory)?;
    let build = directory.file_name().and_then(|s| s.to_str()).unwrap_or("");
    let parent = directory.parent().ok_or_else(|| io::Error::new(io::ErrorKind::InvalidInput, "Missing runtime root"))?;
    if fs::canonicalize(parent)? != fs::canonicalize(&base)? || !build.starts_with("build-")
        || build[6..].parse::<u64>().ok().filter(|n| *n > 0).is_none()
        || !path.file_name().and_then(|s| s.to_str()).unwrap_or("").eq_ignore_ascii_case("openworld.exe") {
        return Err(io::Error::new(io::ErrorKind::PermissionDenied, "Unexpected portable service path"));
    }
    let metadata = fs::symlink_metadata(path)?;
    if !metadata.is_file() || metadata.file_attributes() & 0x400 != 0 {
        return Err(io::Error::new(io::ErrorKind::PermissionDenied, "Invalid service executable"));
    }
    Ok(path.to_owned())
}

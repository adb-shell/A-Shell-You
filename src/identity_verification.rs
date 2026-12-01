//! App-owned, manually compared session code. Never log or persist payloads.
use hbb_common::message_proto::{Message, Misc};
use serde_json::{json, Value};

const MAX_PACKET: usize = 1024;
const REQUEST_SECONDS: u64 = 300;

fn message(payload: String) -> Message {
    let mut misc = Misc::new();
    misc.set_identity_verification(payload);
    let mut msg = Message::new();
    msg.set_misc(misc);
    msg
}

fn reply(id: &str, state: &str, code: &str) -> Value {
    let mut value = json!({"v":2,"kind":"reply","id":id,"state":state});
    if state == "submitted" { value["code"] = json!(code); }
    value
}

fn pending(state: &str) -> bool {
    matches!(state, "requesting" | "waiting_app" | "presented")
}

fn valid_code(code: &str) -> bool {
    code.len() == 6 && code.bytes().all(|b| b.is_ascii_digit())
}

fn valid_mode(mode: &str) -> bool {
    matches!(mode, "normal" | "accessibility" | "adb")
}

#[cfg(any(target_os = "android", target_os = "ios", feature = "flutter"))]
pub mod pc {
    use super::*;
    use crate::{client::Data, flutter::sessions, ui_session_interface::{InvokeUiSession, Session}};
    use std::{collections::HashMap, sync::{Arc, Mutex, RwLock}, time::{Duration, Instant}};
    use uuid::Uuid;

    const RESULT_SECONDS: u64 = 300;

    type Sender = Arc<RwLock<Option<hbb_common::tokio::sync::mpsc::UnboundedSender<Data>>>>;
    struct Entry {
        id: String,
        sender: Sender,
        since: Instant,
        expires_at: Instant,
        state: String,
        code: Option<String>,
        mode: String,
    }
    lazy_static::lazy_static! { static ref ENTRIES: Mutex<HashMap<Uuid, Entry>> = Mutex::new(HashMap::new()); }

    fn send(entry: &Entry, action: &str) -> bool {
        entry.sender.read().ok().and_then(|s| s.clone()).map(|s| s.send(Data::Message(message(
            json!({"v":2,"kind":"request","id":entry.id,"action":action,"launchMode":entry.mode}).to_string()))).is_ok()).unwrap_or(false)
    }

    pub fn controller(session_id: Uuid, param: &str) -> Option<String> {
        if param.len() > MAX_PACKET { return None; }
        let value: Value = serde_json::from_str(param).ok()?;
        let action = value["action"].as_str()?;
        let mut entries = ENTRIES.lock().ok()?;
        // Abandoned UI sessions must not retain a result or a live sender.
        let now = Instant::now();
        entries.retain(|_, e| now < e.expires_at);
        if action == "start" {
            let mode = value["launchMode"].as_str().filter(|mode| valid_mode(mode))?;
            if entries.contains_key(&session_id) {
                // A second window must not become a consumer of the first window's code.
                return Some(reply("", "busy", "").to_string());
            }
            if entries.len() >= 32 { return Some(reply("", "busy", "").to_string()); }
            let Some(session) = sessions::get_session_by_session_id(&session_id) else {
                return Some(reply("", "offline", "").to_string());
            };
            let since = Instant::now();
            // Keep the entry long enough to report a request timeout. A received
            // result gets its own display deadline without extending the request.
            let entry = Entry { id: Uuid::new_v4().to_string(), sender: session.sender.clone(),
                since, expires_at: since + Duration::from_secs(REQUEST_SECONDS + RESULT_SECONDS),
                state: "requesting".into(), code: None, mode: mode.into() };
            if !send(&entry, "start") { return Some(reply("", "offline", "").to_string()); }
            let result = reply(&entry.id, &entry.state, "").to_string();
            entries.insert(session_id, entry);
            return Some(result);
        }
        let Some(e) = entries.get_mut(&session_id) else {
            return Some(reply("", "closed", "").to_string());
        };
        // A stale dialog can never cancel a later request. The menu's explicit close
        // targets this UI session's current entry, without accepting a peer-supplied id.
        if action != "close_current" && value["id"].as_str() != Some(e.id.as_str()) { return None; }
        if action == "close" || action == "close_current" {
            send(e, "cancel");
            entries.remove(&session_id);
            return Some(reply("", "closed", "").to_string());
        }
        if action != "poll" { return None; }
        let elapsed = e.since.elapsed().as_secs();
        if pending(&e.state) && (elapsed >= REQUEST_SECONDS || (e.state == "requesting" && elapsed >= 12)) {
            send(e, "cancel");
            e.state = if e.state == "requesting" { "unsupported" } else { "timeout" }.into();
            e.code = None;
        }
        // Transfer the code once to the owning dialog; Rust keeps only status.
        let code = e.code.take().unwrap_or_default();
        Some(reply(&e.id, &e.state, &code).to_string())
    }

    pub fn receive<T: InvokeUiSession>(session: &Session<T>, payload: &str) {
        if payload.len() > MAX_PACKET { return; }
        let Ok(value) = serde_json::from_str::<Value>(payload) else { return; };
        if value["v"] != 2 || value["kind"] != "reply" { return; }
        let Some(id) = value["id"].as_str() else { return; };
        let Some(state) = value["state"].as_str() else { return; };
        if !matches!(state, "waiting_app" | "presented" | "submitted" | "cancelled" | "timeout"
            | "denied" | "busy" | "unavailable" | "unsupported" | "closed" | "offline"
            | "accessibility_unavailable" | "adb_unavailable" | "launch_failed" | "launch_blocked" | "device_locked") { return; }
        let Ok(mut entries) = ENTRIES.lock() else { return; };
        let Some(e) = entries.values_mut().find(|e| e.id == id && Arc::ptr_eq(&e.sender, &session.sender)) else { return; };
        if !pending(&e.state) || e.since.elapsed().as_secs() >= REQUEST_SECONDS { return; }
        let code = value["code"].as_str().unwrap_or("");
        if state == "submitted" && !valid_code(code) { return; }
        e.state = state.into();
        e.code = if state == "submitted" { Some(code.into()) } else { None };
        if state == "submitted" {
            e.expires_at = Instant::now() + Duration::from_secs(RESULT_SECONDS);
        }
    }

    pub fn disconnected<T: InvokeUiSession>(session: &Session<T>) {
        if let Ok(mut entries) = ENTRIES.lock() {
            for e in entries.values_mut().filter(|e| Arc::ptr_eq(&e.sender, &session.sender)) {
                e.state = "offline".into();
                e.code = None;
            }
        }
    }
}

#[cfg(not(target_os = "ios"))]
fn send_reply(tx: &crate::server::Sender, version: u64, id: &str, state: &str, code: &str) -> bool {
    // Legacy collectors only know the original terminal states.
    let state = if version == 1 && matches!(state, "accessibility_unavailable" | "adb_unavailable"
        | "launch_failed" | "launch_blocked" | "device_locked") { "unavailable" } else { state };
    let mut value = reply(id, state, code);
    value["v"] = json!(version);
    tx.send((hbb_common::tokio::time::Instant::now(), std::sync::Arc::new(message(
        value.to_string())))).is_ok()
}

#[cfg(not(target_os = "ios"))]
pub fn dispatch(owner: i32, allowed: bool, payload: &str, tx: crate::server::Sender) {
    if payload.len() > MAX_PACKET { return; }
    let Ok(value) = serde_json::from_str::<Value>(payload) else { return; };
    let Some(id) = value["id"].as_str().filter(|s| uuid::Uuid::parse_str(s).is_ok()) else { return; };
    let Some(version @ (1 | 2)) = value["v"].as_u64() else { return; };
    if value["kind"] != "request" { return; }
    let action = value["action"].as_str().unwrap_or("");
    if action != "start" && action != "cancel" { return; }
    // v1 is normal-only. Older APKs ignore v2, so a privileged request can never
    // silently turn into a normal start on a peer that lacks launch-mode support.
    let mode = if version == 1 && value.get("launchMode").is_none() { "normal" }
        else { value["launchMode"].as_str().unwrap_or("") };
    if !valid_mode(mode) || (version == 1 && mode != "normal") {
        send_reply(&tx, version, id, "unsupported", ""); return;
    }
    if action == "start" && !allowed { send_reply(&tx, version, id, "denied", ""); return; }
    #[cfg(target_os = "android")]
    android::dispatch(owner, version, id, action, mode, tx);
    #[cfg(not(target_os = "android"))]
    { let _ = owner; send_reply(&tx, version, id, "unsupported", ""); }
}

#[cfg(target_os = "android")]
pub mod android {
    use super::*;
    use jni::{objects::{GlobalRef, JClass, JObject, JString, JValue}, sys::jboolean, JNIEnv, JavaVM};
    use std::{sync::Mutex, time::Instant};

    struct Bridge { vm: JavaVM, manager: GlobalRef }
    struct Lease { owner: i32, version: u64, id: String, token: String, tx: crate::server::Sender, since: Instant }
    lazy_static::lazy_static! {
        static ref BRIDGE: Mutex<Option<Bridge>> = Mutex::new(None);
        static ref LEASE: Mutex<Option<Lease>> = Mutex::new(None);
    }

    // The Java singleton owns application context, never an Activity. This process-lifetime
    // GlobalRef is registered from its own class loader. JNI only enqueues main-looper work.
    #[no_mangle]
    pub extern "system" fn Java_com_openworld_me_identity_IdentityVerificationNative_register(
        env: JNIEnv, _class: JClass, manager: JObject,
    ) {
        if let (Ok(vm), Ok(manager)) = (env.get_java_vm(), env.new_global_ref(manager)) {
            if let Ok(mut bridge) = BRIDGE.lock() { *bridge = Some(Bridge { vm, manager }); }
        }
    }

    fn invoke(method: &str, token: &str, mode: Option<&str>) -> bool {
        let Ok(bridge) = BRIDGE.lock() else { return false; };
        let Some(bridge) = bridge.as_ref() else { return false; };
        let Ok(mut env) = bridge.vm.attach_current_thread() else { return false; };
        let result = env.with_local_frame(4, |env| -> jni::errors::Result<()> {
            let token: JObject = env.new_string(token)?.into();
            if let Some(mode) = mode {
                let mode: JObject = env.new_string(mode)?.into();
                env.call_method(bridge.manager.as_obj(), method, "(Ljava/lang/String;Ljava/lang/String;)V",
                    &[JValue::Object(&token), JValue::Object(&mode)])?;
            } else {
                env.call_method(bridge.manager.as_obj(), method, "(Ljava/lang/String;)V", &[JValue::Object(&token)])?;
            }
            Ok(())
        });
        if result.is_err() { let _ = env.exception_clear(); }
        result.is_ok()
    }

    pub fn dispatch(owner: i32, version: u64, id: &str, action: &str, mode: &str, tx: crate::server::Sender) {
        let token;
        {
            let Ok(mut lease) = LEASE.lock() else { send_reply(&tx, version, id, "busy", ""); return; };
            if action == "cancel" {
                if lease.as_ref().map(|l| l.owner == owner && l.id == id && l.version == version) != Some(true) {
                    send_reply(&tx, version, id, "closed", ""); return;
                }
                token = lease.take().unwrap().token;
            } else {
                if let Some(l) = lease.as_ref() {
                    if l.since.elapsed().as_secs() < REQUEST_SECONDS {
                        send_reply(&tx, version, id, if l.owner == owner && l.id == id && l.version == version { "waiting_app" } else { "busy" }, "");
                        return;
                    }
                    send_reply(&l.tx, l.version, &l.id, "timeout", "");
                }
                token = uuid::Uuid::new_v4().to_string();
                *lease = Some(Lease { owner, version, id: id.into(), token: token.clone(), tx: tx.clone(), since: Instant::now() });
            }
        }
        if action == "cancel" {
            invoke("stopRemote", &token, None);
            send_reply(&tx, version, id, "closed", "");
        } else if !invoke("startRemote", &token, Some(mode)) {
            let failed = LEASE.lock().ok().and_then(|mut lease| {
                if lease.as_ref().map(|l| l.token.as_str()) == Some(token.as_str()) { lease.take() } else { None }
            });
            if let Some(l) = failed { send_reply(&l.tx, l.version, &l.id, "unavailable", ""); }
        }
    }

    pub fn cancel_owner(owner: i32, state: &str) {
        let lease = LEASE.lock().ok().and_then(|mut lease| {
            if lease.as_ref().map(|l| l.owner) == Some(owner) { lease.take() } else { None }
        });
        if let Some(l) = lease {
            send_reply(&l.tx, l.version, &l.id, state, "");
            invoke("stopRemote", &l.token, None);
        }
    }

    #[no_mangle]
    pub extern "system" fn Java_com_openworld_me_identity_IdentityVerificationNative_isActive(
        mut env: JNIEnv, _class: JClass, token: JString,
    ) -> jboolean {
        let Ok(token) = env.get_string(&token).map(|s| s.to_string_lossy().into_owned()) else { return 0; };
        let owner = LEASE.lock().ok().and_then(|lease| lease.as_ref().filter(|l|
            l.token == token && l.since.elapsed().as_secs() < REQUEST_SECONDS).map(|l| l.owner));
        owner.map(crate::developer_mode::video_allowed).unwrap_or(false) as jboolean
    }

    #[no_mangle]
    pub extern "system" fn Java_com_openworld_me_identity_IdentityVerificationNative_report(
        mut env: JNIEnv, _class: JClass, token: JString, state: JString, code: JString,
    ) -> jboolean {
        let Ok(token) = env.get_string(&token).map(|s| s.to_string_lossy().into_owned()) else { return 0; };
        let Ok(state) = env.get_string(&state).map(|s| s.to_string_lossy().into_owned()) else { return 0; };
        let Ok(code) = env.get_string(&code).map(|s| s.to_string_lossy().into_owned()) else { return 0; };
        if !matches!(state.as_str(), "waiting_app" | "presented" | "submitted" | "cancelled" | "timeout" | "unavailable" | "busy"
            | "accessibility_unavailable" | "adb_unavailable" | "launch_failed" | "launch_blocked" | "device_locked") { return 0; }
        if state == "submitted" && !valid_code(&code) { return 0; }
        // Do not acquire the developer registry under LEASE: keep lock ordering independent.
        let owner = LEASE.lock().ok().and_then(|lease| lease.as_ref().filter(|l| l.token == token).map(|l| l.owner));
        let Some(owner) = owner else { return 0; };
        let allowed = crate::developer_mode::video_allowed(owner);
        let Ok(mut lease) = LEASE.lock() else { return 0; };
        let Some(l) = lease.as_ref().filter(|l| l.token == token) else { return 0; };
        let state = if !allowed { "denied" } else if l.since.elapsed().as_secs() >= REQUEST_SECONDS { "timeout" } else { &state };
        let accepted = send_reply(&l.tx, l.version, &l.id, state, if state == "submitted" { &code } else { "" });
        if !pending(state) || !accepted { lease.take(); }
        accepted as jboolean
    }
}

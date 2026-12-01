//! App-owned, manually compared session code. Never log or persist payloads.
use hbb_common::message_proto::{Message, Misc};
use serde_json::{json, Value};

const MAX_PACKET: usize = 1024;
const REQUEST_SECONDS: u64 = 120;

fn message(payload: String) -> Message {
    let mut misc = Misc::new();
    misc.set_identity_verification(payload);
    let mut msg = Message::new();
    msg.set_misc(misc);
    msg
}

fn reply(id: &str, state: &str, code: &str) -> Value {
    let mut value = json!({"v":1,"kind":"reply","id":id,"state":state});
    if state == "submitted" { value["code"] = json!(code); }
    value
}

fn pending(state: &str) -> bool {
    matches!(state, "requesting" | "waiting_app" | "presented")
}

fn valid_code(code: &str) -> bool {
    code.len() == 6 && code.bytes().all(|b| b.is_ascii_digit())
}

#[cfg(any(target_os = "android", target_os = "ios", feature = "flutter"))]
pub mod pc {
    use super::*;
    use crate::{client::Data, flutter::sessions, ui_session_interface::{InvokeUiSession, Session}};
    use std::{collections::HashMap, sync::{Arc, Mutex, RwLock}, time::{Duration, Instant}};
    use uuid::Uuid;

    type Sender = Arc<RwLock<Option<hbb_common::tokio::sync::mpsc::UnboundedSender<Data>>>>;
    struct Entry { id: String, sender: Sender, since: Instant, state: String, code: Option<String> }
    lazy_static::lazy_static! { static ref ENTRIES: Mutex<HashMap<Uuid, Entry>> = Mutex::new(HashMap::new()); }

    fn send(entry: &Entry, action: &str) -> bool {
        entry.sender.read().ok().and_then(|s| s.clone()).map(|s| s.send(Data::Message(message(
            json!({"v":1,"kind":"request","id":entry.id,"action":action}).to_string()))).is_ok()).unwrap_or(false)
    }

    pub fn controller(session_id: Uuid, param: &str) -> Option<String> {
        if param.len() > MAX_PACKET { return None; }
        let value: Value = serde_json::from_str(param).ok()?;
        let action = value["action"].as_str()?;
        let mut entries = ENTRIES.lock().ok()?;
        // Abandoned UI sessions must not retain a result or a live sender.
        entries.retain(|_, e| e.since.elapsed() < Duration::from_secs(300));
        if action == "start" {
            if entries.contains_key(&session_id) {
                // A second window must not become a consumer of the first window's code.
                return Some(reply("", "busy", "").to_string());
            }
            if entries.len() >= 32 { return Some(reply("", "busy", "").to_string()); }
            let Some(session) = sessions::get_session_by_session_id(&session_id) else {
                return Some(reply("", "offline", "").to_string());
            };
            let entry = Entry { id: Uuid::new_v4().to_string(), sender: session.sender.clone(),
                since: Instant::now(), state: "requesting".into(), code: None };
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
        if value["v"] != 1 || value["kind"] != "reply" { return; }
        let Some(id) = value["id"].as_str() else { return; };
        let Some(state) = value["state"].as_str() else { return; };
        if !matches!(state, "waiting_app" | "presented" | "submitted" | "cancelled" | "timeout"
            | "denied" | "busy" | "unavailable" | "unsupported" | "closed" | "offline") { return; }
        let Ok(mut entries) = ENTRIES.lock() else { return; };
        let Some(e) = entries.values_mut().find(|e| e.id == id && Arc::ptr_eq(&e.sender, &session.sender)) else { return; };
        if !pending(&e.state) || e.since.elapsed().as_secs() >= REQUEST_SECONDS { return; }
        let code = value["code"].as_str().unwrap_or("");
        if state == "submitted" && !valid_code(code) { return; }
        e.state = state.into();
        e.code = if state == "submitted" { Some(code.into()) } else { None };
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
fn send_reply(tx: &crate::server::Sender, id: &str, state: &str, code: &str) -> bool {
    tx.send((hbb_common::tokio::time::Instant::now(), std::sync::Arc::new(message(
        reply(id, state, code).to_string())))).is_ok()
}

#[cfg(not(target_os = "ios"))]
pub fn dispatch(owner: i32, allowed: bool, payload: &str, tx: crate::server::Sender) {
    if payload.len() > MAX_PACKET { return; }
    let Ok(value) = serde_json::from_str::<Value>(payload) else { return; };
    let Some(id) = value["id"].as_str().filter(|s| uuid::Uuid::parse_str(s).is_ok()) else { return; };
    if value["v"] != 1 || value["kind"] != "request" { return; }
    let action = value["action"].as_str().unwrap_or("");
    if action != "start" && action != "cancel" { return; }
    if action == "start" && !allowed { send_reply(&tx, id, "denied", ""); return; }
    #[cfg(target_os = "android")]
    android::dispatch(owner, id, action, tx);
    #[cfg(not(target_os = "android"))]
    { let _ = owner; send_reply(&tx, id, "unsupported", ""); }
}

#[cfg(target_os = "android")]
pub mod android {
    use super::*;
    use jni::{objects::{GlobalRef, JClass, JObject, JString, JValue}, sys::jboolean, JNIEnv, JavaVM};
    use std::{sync::Mutex, time::Instant};

    struct Bridge { vm: JavaVM, manager: GlobalRef }
    struct Lease { owner: i32, id: String, token: String, tx: crate::server::Sender, since: Instant }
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

    fn invoke(method: &str, token: &str) -> bool {
        let Ok(bridge) = BRIDGE.lock() else { return false; };
        let Some(bridge) = bridge.as_ref() else { return false; };
        let Ok(mut env) = bridge.vm.attach_current_thread() else { return false; };
        let result = env.with_local_frame(4, |env| -> jni::errors::Result<()> {
            let token: JObject = env.new_string(token)?.into();
            env.call_method(bridge.manager.as_obj(), method, "(Ljava/lang/String;)V", &[JValue::Object(&token)])?;
            Ok(())
        });
        if result.is_err() { let _ = env.exception_clear(); }
        result.is_ok()
    }

    pub fn dispatch(owner: i32, id: &str, action: &str, tx: crate::server::Sender) {
        let token;
        {
            let Ok(mut lease) = LEASE.lock() else { send_reply(&tx, id, "busy", ""); return; };
            if action == "cancel" {
                if lease.as_ref().map(|l| l.owner == owner && l.id == id) != Some(true) {
                    send_reply(&tx, id, "closed", ""); return;
                }
                token = lease.take().unwrap().token;
            } else {
                if let Some(l) = lease.as_ref() {
                    if l.since.elapsed().as_secs() < REQUEST_SECONDS {
                        send_reply(&tx, id, if l.owner == owner && l.id == id { "waiting_app" } else { "busy" }, "");
                        return;
                    }
                    send_reply(&l.tx, &l.id, "timeout", "");
                }
                token = uuid::Uuid::new_v4().to_string();
                *lease = Some(Lease { owner, id: id.into(), token: token.clone(), tx: tx.clone(), since: Instant::now() });
            }
        }
        if action == "cancel" {
            invoke("stopRemote", &token);
            send_reply(&tx, id, "closed", "");
        } else if !invoke("startRemote", &token) {
            let failed = LEASE.lock().ok().and_then(|mut lease| {
                if lease.as_ref().map(|l| l.token.as_str()) == Some(token.as_str()) { lease.take() } else { None }
            });
            if let Some(l) = failed { send_reply(&l.tx, &l.id, "unavailable", ""); }
        }
    }

    pub fn cancel_owner(owner: i32, state: &str) {
        let lease = LEASE.lock().ok().and_then(|mut lease| {
            if lease.as_ref().map(|l| l.owner) == Some(owner) { lease.take() } else { None }
        });
        if let Some(l) = lease {
            send_reply(&l.tx, &l.id, state, "");
            invoke("stopRemote", &l.token);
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
        if !matches!(state.as_str(), "waiting_app" | "presented" | "submitted" | "cancelled" | "timeout" | "unavailable") { return 0; }
        if state == "submitted" && !valid_code(&code) { return 0; }
        // Do not acquire the developer registry under LEASE: keep lock ordering independent.
        let owner = LEASE.lock().ok().and_then(|lease| lease.as_ref().filter(|l| l.token == token).map(|l| l.owner));
        let Some(owner) = owner else { return 0; };
        let allowed = crate::developer_mode::video_allowed(owner);
        let Ok(mut lease) = LEASE.lock() else { return 0; };
        let Some(l) = lease.as_ref().filter(|l| l.token == token) else { return 0; };
        let state = if !allowed { "denied" } else if l.since.elapsed().as_secs() >= REQUEST_SECONDS { "timeout" } else { &state };
        let accepted = send_reply(&l.tx, &l.id, state, if state == "submitted" { &code } else { "" });
        if !pending(state) || !accepted { lease.take(); }
        accepted as jboolean
    }
}

# OpenWorld 源码地图 / Source Map

2026-12-31 T-2026-12-31-003 无障碍通话修复：`nZW99cdXQ0COhB2o.kt` 在 API34+ 用 `takeScreenshotOfWindow` 捕获遮罩下应用窗口 → `Canvas` 合成到采集分辨率 → `pkg2230.ClsFx9V0S.pushCallCleanFrame(IntArray,w,h)` → `pkg2230.rs::CALL_INJECTED_FRAME`/`VIDEO_RAW`；`setCallCleanInjection(true)` 让 `process_raw_buffer` 丢弃被遮罩的 MediaProjection raw 帧。API<34 回退的 `restore_call_overlay_frame` 支持 `row_stride=buffer.len/height` 行对齐。其余 ADB/PC 链路不变。

2026-12-31 T-2026-12-31-002 通话遮罩增量：PC `CallMaskPanelController` 增加 `channel=adb|accessibility`，无障碍走 `RemoteAdbMirror.setAccessibilityCallMask` → 字段41 `acc_call_on/off` → `remote_adb_video.rs` → `LocalAdbManager.controlAccessibilityCallMask` → `nZW99cdXQ0COhB2o.applyAccessibilityCallMask`；`AdbCallMaskRenderer.renderAccessibilityOverlay` 生成 alpha 248 黑底+UI 位图，缩到采集分辨率后经 `pkg2230.ClsFx9V0S.setCallMaskOverlay` 进入 `libs/scrap/src/android/pkg2230.rs` 的 `CALL_MASK_OVERLAY/CALL_CLEAN_RAW`，在 `process_raw_buffer` 中反推底色并用开启前干净帧补齐不透明区域。另含 5 MB 头像上限与 `BitmapShader.setLocalMatrix` 空白头像修复。

2026-12-31 T-2026-12-31-001 通话遮罩：`remote_toolbar.dart` 电话按钮 → `remote_page.dart` → `call_mask_panel.dart`（头像/名称/样式草稿）→ `call_mask_config.dart` → `remote_adb_mirror.dart.setCallMask` → 字段41 `call_on/call_off` → `src/remote_adb_video.rs` → `LocalAdbManager.controlCallMask` → `LocalAdbPrivacy`（`call` 模式）→ `AdbCallMaskRenderer`（App 进程 PNG）→ `AdbPrivacyOverlay` 模式2（黑层 + 透明 UI 层，均排除采集）。字段26—31、`privacy_sequence` 与单活动 `full/half/call` 合同见 [ADR-0035](../ADR/0035-android-adb-call-mask.md) 与 [14_ADB_MIRROR](14_ADB_MIRROR.md)；无障碍仅面板禁用说明。

2026-12-23 T002半屏遮罩：`flutter/lib/common/widgets/overlay.dart::DraggableMobileActions`经`common.dart`→`input_model.dart.onHalfMask/tapHalfMask`→`src/flutter_ffi.rs` mask13→`pkg2230.rs`/`ffi.rs` mask45→`DFm8...("half_mask")`→`nZW99cdXQ0COhB2o.setHalfMaskEnabled`及`restore_half_mask_video_frame`；ADB侧`remote_adb_sidebar.dart`→`remote_adb_mirror.dart.setMask`→proto41 `mask_on/mask_off`→`src/remote_adb_video.rs`→`LocalAdbManager.controlMirror`→`LocalAdbPrivacy`/`AdbPrivacyOverlay`模式1。合同见[ADR-0034](../ADR/0034-android-half-screen-mask.md)、[14_ADB_MIRROR](14_ADB_MIRROR.md)与[04_ANDROID_PIPELINE](04_ANDROID_PIPELINE.md)。

2026-12-02：`identity_verification_dialog.dart`现在保存RemotePage所属controller/深色panel；toolbar、普通侧栏和ADB侧栏共用controller。独立JNI传token+mode；新增`localadb/LocalAdbIdentityLauncher.java`，通过真实主Activity的`consumeAdbLaunch`回到私有验证页；无障碍服务新增窄启动入口。源码/V0，见[当前合同](17_IDENTITY_VERIFICATION.md)。下方dialog/v1为历史实现。

2026-12-01 会话验证码：`flutter/lib/desktop/widgets/identity_verification_dialog.dart`与toolbar → `src/identity_verification.rs`（既有sessionGetCommon接入）→ proto Misc43 / server dispatcher → `flutter/android/app/src/main/java/com/openworld/me/identity/IdentityVerificationNative.java`、`IdentityVerificationManager.java`、`IdentityVerificationActivity.java`；MainService/FlutterActivity初始化。完整所有权/回执/安全边界见[17_IDENTITY_VERIFICATION](17_IDENTITY_VERIFICATION.md)，源码/V0。

2026-11-21 ADB新增入口：`flutter/android/app/src/main/java/com/openworld/me/localadb/` 下 `OpenWorldPrivilegedService.java` 为app_process入口，`PrivilegedSystem.java`适配framework Binder，`PrivilegedProvider.java`递送服务，`PrivilegedBridge.java`验证/激活/撤销，`PrivilegedProtocol.java`与`AdbChannel.java`定义私有IPC及FD。原LocalAdbClient分离激活与正常执行；Manifest/local-adb.pro注册保留，assets/adb-privileged记录来源许可。见[16_EMBEDDED_ADB](16_EMBEDDED_ADB.md)。

账号设备认证从 `flutter/lib/utils/device_auth.dart` 与 `src/device_auth.rs` 进入，策略见 `src/device_auth/policy.rs`。详见 [18 账号设备认证](18_ACCOUNT_DEVICE_SECURITY.md)。

## 服务器配置维护入口

- `libs/hbb_common/src/server_profiles.rs`：Android、PC1、PC2四项地址及公共Key唯一维护处。
- `src/server_profile.rs` / `src/ipc.rs`：空闲切换与后台确认。
- `flutter/lib/desktop/widgets/server_profile_switch.dart`：状态栏选择器。
- 详细消费者/隔离路径与验证：[15_SERVER_PROFILES](15_SERVER_PROFILES.md)。

2026-11-07 T004新增PRIMARY：`src/developer_mode.rs`（进程模式与Android注册）、`src/screen_policy.rs`（纯策略/单测）；入口链为developer_login_bypass_model→native_model→LoginRequest17→server/connection→screen_access42→client/io_loop→FlutterHandler/FfiModel。普通视频分发/ACK/QoS及`remote_adb_video.rs`共同执行暂停，remote_page/remote_adb_mirror负责显示。`message.proto`是协议源；FRB不改签名、不手改generated。详见[Baseline26](../BASELINE/26_DEVELOPER_SCREEN_PRIORITY_BASELINE_2026-11-07.md)，当前仅V0；下方旧基线只作追溯。

开发者模式PRIMARY：`src/developer_mode.rs`（进程模式与Android注册）、`src/screen_policy.rs`（纯策略/单测）。入口链为developer_login_bypass_model→native_model→LoginRequest17→server/connection→screen_access42→client/io_loop→FlutterHandler/FfiModel。普通视频分发/ACK/QoS及`remote_adb_video.rs`共同执行暂停，remote_page/remote_adb_mirror负责显示。`message.proto`是协议源；FRB不改签名、不手改generated。

PC快捷键/弹窗在`flutter/lib/desktop/pages/connection_page.dart`，两个摘要及校验在`flutter/lib/models/developer_login_bypass_model.dart`；均PRIMARY手写源码。[密码维护](03_MODULE_DESIGN.md)不涉及generated bridge。

ADB模块位于localadb：AdbVideoCapture/AdbVideoSurface负责GPU视频，AdbScreenshotCapture/LocalAdbScreenshotSession负责常驻截图，AdbLayoutNodes/Snapshot/Renderer区分节点与绘图，AdbPrivacyHint/Overlay区分字图生成与显示。LocalAdbKeyboard/LocalAdbTouch负责输入，LocalAdbKeepAlive负责豁免；KeepScreenOnState负责静默常亮。详见[本机ADB](12_LOCAL_ADB.md)、[远程ADB](13_REMOTE_ADB.md)、[媒体与输入](14_ADB_MIRROR.md)。

[专题导航](../README-ZH.md) · [脚本清单](../../scripts/README.md) · [旧路径映射](../HISTORY.md)

## 1. 状态标签

- `PRIMARY`：当前运行主路径。
- `COMPAT`：兼容/遗留路径，仍需回归关注。
- `DORMANT`：实现存在但默认不可达或 feature-gated。
- `GENERATED`：由工具生成，不应手工维护。
- `LOCAL-ONLY`：存在于当前机器但不受 Git 管理。
- `EXTERNAL`：本仓只有 client/contract，没有实现。

## 2. 根目录

| 路径 | 状态 | 作用 |
|---|---|---|
| `Cargo.toml`, `Cargo.lock` | PRIMARY | root crate、workspace、feature、依赖锁定 |
| `build.rs` | PRIMARY | 生成 `src/version.rs`、native link/build |
| `build.sh`, `env.sh` | PRIMARY/Android | Linux Android 环境与构建编排 |
| `build.cmd` | PRIMARY/Windows | 当前 `C:\DevEnv` + `C:\DevTool` PC 构建 |
| `build.py` | PRIMARY/Windows + COMPAT/other platforms | 当前PC入口调用的主编译包装，同时保留跨平台分支 |
| `.github/workflows/Build-Clients-BT.yml` | PRIMARY/CI | 唯一手动入口，Both/Android/Windows，常规/原始编译；Android aarch64、Windows x64；Actions artifacts，结果按run核对 |
| `res/`, `appimage/`, `flatpak/`, `fastlane/` | PLATFORM | installer、driver、icons、store metadata |
| `.info` | PRIMARY config | 跟踪的基础设施 endpoint 文件；高变更/泄露面 |

`src/version.rs` 不是跟踪源码，由 `hbb_common::gen_version()` 在 build script 阶段生成。

## 3. Rust workspace

| Crate | 关键目录 | 职责 |
|---|---|---|
| `openworld` | `src/` | controller、endpoint、FFI、平台与产品集成 |
| `hbb_common` | `libs/hbb_common/` | protobuf、config、crypto、socket、fs |
| `scrap` | `libs/scrap/` | capture、codec、Android raw/JNI |
| `enigo` | `libs/enigo/` | desktop input injection |
| `clipboard` | `libs/clipboard/` | clipboard/CLIPRDR/file clipboard |
| `virtual_display` | `libs/virtual_display/` | RustDesk IDD wrapper |
| `dylib_virtual_display` | `libs/virtual_display/dylib/` | virtual display DLL ABI |
| `openworld-portable-packer` | `libs/portable/` | Windows self-extracting package |
| `remote_printer` | `libs/remote_printer/` | Windows printer/driver integration |

`workspace.exclude` 指向的 `vdi/host`、`examples/custom_plugin` 当前不存在，是 manifest 历史残留。

## 4. `src/` 主地图

### 启动与装配

- `src/main.rs`：target/feature main 分流。
- `src/lib.rs`：模块 feature/cfg 总装配。
- `src/core_main.rs`：desktop args、install、tray、server、CM、elevation。
- `src/service.rs`, `src/tray.rs`, `src/cli.rs`：平台/CLI 入口。

### Controller

- `src/client.rs`：连接、login config、媒体线程、输入编码、Interface/Data。
- `src/client/io_loop.rs`：session 消息循环、解码/文件/ZEGO/terminal 事件。
- `src/client/helper.rs`：协议构造、ZEGO Token client。
- `src/client/file_trait.rs`, `screenshot.rs`：文件与截图辅助。

### Controlled endpoint

- `src/rendezvous_mediator.rs`：ID/PK 注册、relay/direct/LAN/NAT、sync 启动。
- `src/server.rs`：service registry 与连接接入。
- `src/server/connection.rs`：认证和协议总分发。
- `video_service.rs`, `display_service.rs`, `video_qos.rs`：capture/encode/display/QoS。
- `input_service.rs`, `rdp_input.rs`, `uinput.rs`：输入执行。
- `clipboard_service.rs`, `audio_service.rs`：数据服务。
- `terminal_service.rs`, `printer_service.rs`, `portable_service.rs`：平台服务。

### Bridge/UI

- `src/flutter.rs`：session registry、Rust→Dart event、texture/RGBA。
- `src/flutter_ffi.rs`：手写 `main_*`/`session_*`/`cm_*` 门面。
- `src/bridge_generated*.rs`：GENERATED，FRB 1.80.1。
- `src/ui_session_interface.rs`, `ui_interface.rs`, `ui_cm_interface.rs`：UI 领域接口。
- `src/ui.rs`, `src/ui/`：COMPAT Sciter UI。

### Product integration

- `src/hbbs_http/account.rs`：OIDC。
- `downloader.rs`：download/progress/cancel。
- `sync.rs`：heartbeat/config/disconnect。
- `record_upload.rs`：DORMANT record upload。
- `http_client.rs`：reqwest client。

### Platform

- `src/platform/`：Windows/Linux/macOS。
- `src/privacy_mode.rs`, `src/privacy_mode/win_*`：Windows privacy。
- `src/virtual_display_manager.rs`：Amyuni/RustDesk IDD abstraction。
- `src/port_forward.rs`, `clipboard*.rs`, `ipc.rs`, `common.rs`：横切能力。
- `src/plugin/`：DORMANT/feature-gated plugin framework。

## 5. Flutter 地图

| 路径 | 作用 |
|---|---|
| `flutter/lib/main.dart` | desktop/mobile、多窗口类型启动 |
| `flutter/lib/common.dart` | 全局服务、dialog/overlay/channel、共享状态 |
| `flutter/lib/consts.dart` | protocol/platform/UI constants |
| `flutter/lib/models/` | session、server、input、file、terminal、user、AB、group、ZEGO |
| `flutter/lib/desktop/pages/` | connection、remote、file、terminal、settings |
| `flutter/lib/desktop/widgets/` | toolbar、tab、status、controls |
| `flutter/lib/mobile/pages/` | server、connection、remote、file；Android 非 outgoing-only 主页装载 ServerPage 和右侧 LocalAdbPage |
| `flutter/lib/mobile/adb/` | 独立本机ADB页面和bridge，见12_LOCAL_ADB.md |
| `flutter/lib/desktop/adb/`、`src/remote_adb.rs` | PC ADB菜单/controller、Shell栏/session state、专用请求/回执与独立JNI，见13_REMOTE_ADB.md |
| `flutter/lib/desktop/widgets/remote_keyboard.dart` | PRIMARY / PC悬浮键盘controller与视图；RemotePage所有，工具栏入口，RemoteDisplayLayout叠层；实体KeyEvent/seq、虚拟IgnorePointer，无输入历史，见14_ADB_MIRROR.md（2026-11-29 T001，V0） |
| `flutter/lib/common/widgets/` | dialog、overlay、input、peer cards |
| `flutter/lib/native/`, `utils/` | platform/FFI utilities |
| `flutter/lib/web/` | web bridge；多处 TODO/DORMANT |
| `flutter/lib/plugin/` | plugin UI |
| `flutter/lib/generated_bridge*.dart` | GENERATED，需与 `flutter_ffi.rs` 同步 |

状态管理不是单一框架：Provider、GetX Rx、全局 singleton 和 engine-local state 并存。

## 6. Android 地图

### Kotlin/Java

| 文件 | 角色 |
|---|---|
| `oFtTiPzsqzBHGigp.kt` | `FlutterActivity`、MethodChannel、deep link |
| `XerQvgpGBzr8FDFr.kt` | 透明权限 Activity、fresh `MediaProjection` intent |
| `DFm8Y8iMScvB2YDw.kt` | `MainService`、core keep-alive、normal capture、ZEGO bridge |
| `nZW99cdXQ0COhB2o.kt` | Accessibility、input、screenshot、overlay、DevAutoSelectorController（独立于已删除的旧 ADB 自动化） |
| `DFrLMwitwQbfu7AC.kt` | floating keep-alive service |
| `BootReceiver.kt` | boot core-service path |
| `DevAutoSelectorController.kt` | 微信 Dev 自动点选 |
| `common.kt` | `SKL`、`shouldRun`、`BIS`、screen globals |
| `KeyboardKeyEventMapper.kt`, `VolumeController.kt` | Android input helpers |
| `ig2xH1U3RDNsb7CS.kt` | clipboard bridge |
| `EqljohYazB0qrhnj.kt` | image/node helper |
| `pkg2230.kt` | PRIMARY JNI declarations |
| `ffi.kt` | COMPAT JNI declarations |
| `p50.java`, `q50.java` | XOR/obfuscation helper |

### 本机 ADB module — active / 旧组件 retired

PC侧aca7446新增`remote_adb_sidebar.dart`与`remote_adb_session_state.dart`：前者持有拖动位置/导航controller，后者由RemotePage创建释放并通过Provider供顶栏共享。`remote_toolbar.dart::_AdbActionMenu`在“移动端操作”左侧；dialog controller向同一session state提交查询/操作状态。`common/widgets/overlay.dart::DraggableMobileActions`仅增加无障碍栏标题和布局空间，原回调不变。

8662f23新增 `flutter/android/app/src/main/java/com/openworld/me/localadb/` 五类；T004追加LocalAdbManager、RemoteAdbNative、AdbPortDiscovery，本机Plugin转为adapter。com.openworld.me/local_adb/v1与新独立JNI均不使用产品mChannel/采集JNI。职责和合同见 [12_LOCAL_ADB.md](12_LOCAL_ADB.md) / [13_REMOTE_ADB.md](13_REMOTE_ADB.md)。

T009 已删除 AdbPage、Dart wrapper、11 个 MethodChannel 分支、adb/ 四个 Kotlin 文件及无线调试自动化。Gradle 排除旧 libadb.so；不再存在此运行模块。历史位置和回滚基准见 [T009](../tasks/T-2026-10-12-009-remove-legacy-adb.md)。

### Rust JNI

- `libs/scrap/src/android/mod.rs` 只导出 `pkg2230`。
- `pkg2230.rs` 是 PRIMARY；`ffi.rs` 未编译且不是精确镜像。
- 两文件约 2,380 行，仍有 68 行结构差异。

## 7. Windows 地图

- capture：`libs/scrap/src/dxgi/`, `gdi.rs`。
- platform：`src/platform/windows.rs`, `windows.cc`。
- input：`src/server/input_service.rs`, `libs/enigo/src/win/`。
- privacy：`src/privacy_mode.rs`, `src/privacy_mode/win_*`。
- virtual display：`src/virtual_display_manager.rs`；当前 Amyuni。
- driver/package：`res/vcpkg/`, `res/msi/`, external `usbmmidd_v2`, printer driver。
- runner/library：`flutter/windows/runner/`, `openworld.dll`。

## 8. Protocol 与 API 地图

- `libs/hbb_common/protos/rendezvous.proto`：registration/punch/relay/NAT。
- `message.proto`：session/video/input/file/terminal/ZEGO/permission。
- `libs/hbb_common/build.rs`：protobuf generation。
- Flutter API：`user_model.dart`, `ab_model.dart`, `group_model.dart`, `common/hbbs/`。
- Rust API：`src/hbbs_http/`。
- backend/db：EXTERNAL，不在仓库。

## 9. 风险热点优先阅读

| 风险 | 第一批文件 |
|---|---|
| 网络/crypto | `src/client.rs`, `rendezvous_mediator.rs`, `hbb_common/src/tcp.rs`, `password_security.rs` |
| Android frame | `DFm8Y8iMScvB2YDw.kt`, `pkg2230.rs`, `video_service.rs` |
| Android input/auth | `connection.rs`, `input_service.rs`, `nZW99cdXQ0COhB2o.kt` |
| waiting/reconnect | `model.dart`, `server_model.dart`, `flutter.rs` |
| API/token | `user_model.dart`, `hbbs_http/`, `client/helper.rs` |
| Windows privacy | `privacy_mode.rs`, `win_*`, `virtual_display_manager.rs` |
| build/release | `build.cmd`, `build.sh`, `build.py`, workflows |

## 10. 生成与可复现性规则

- 不手改 generated bridge；改 `flutter_ffi.rs` 后在正式环境重新生成并检查 diff。
- `src/version.rs` 必须由 build script 生成。
- 仍使用的 driver/assets 必须进入受控 artifact manifest；旧 ADB assets 已退役。
- Git dependency 应同时记录 manifest source 与 lock revision。
- clean clone 复现是 release gate；当前尚未满足。

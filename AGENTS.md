# AGENTS.md — 开放世界 / OpenWorld v2.0.26

2026-12-08 T006：手动IP更新已提交57b4178并合main/test推送，main单次Both常规编译run47848533706全SUCCESS。双端产物/构建信息来源摘要通过，Windows密钥14项PASS；新服务器/设备联调待验。最终纯Markdown回执继续两支同步，停test等待工作，保护日志与WEB既有删除；不二次编译/部署，版本保持。[任务](docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T005：HTTPS v7清除恢复已提交client/d83cf51及API/8d2d240，分别快进合main并atomic推送main/test；首轮各四refs一致、0/0，最终client纯Markdown回执继续同步。两个主工作区保留test等待工作，用户清理日志原样未跟踪，不编译/监控/部署，版本保持。[任务](docs/tasks/T-2026-12-07-005-https-main-sync.md)。下方未提交为历史时点。

2026-12-07 T004：两仓test工作区HTTPS v7增加菜单3清除并恢复/IP域名选择，完整历史备份恢复、专属资源清理、现场保险副本和失败回滚；58项隔离检查PASS，真实宝塔待验。未提交推送/编译/部署，main/版本和既有用户日志保持。[任务](docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-06 T015：已确认win所有提交及9个历史tip均在本地/远端main/test后，删除两端win并切换test。原tip721120a及Windows/HTTPS/清理脚本历史保留，回执只改Markdown并同步main/test；后续在test工作，产品/版本不变，不编译/监控。[任务](docs/tasks/T-2026-12-06-015-remove-win-branch.md)。下方保留win为历史时点。

2026-12-06 T014：win已有Windows功能与独立清理工具、当前仓库HTTPS v6已完整快进合main并同步test/win；首轮三支本地远端同44462cc、0/0、两工作区clean。回执仅Markdown补交，三支继续对齐，主工作区保留win；版本保持，不编译/监控/部署，API/WEB未操作，旧CI unknown。[合并任务](docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。以下为历史时点。

2026-12-02 T009：按用户要求通过正常恢复提交8de8784回到f777f7e产品基线，main快进合入并与test原子推送；首轮远端两支同8de8784、本地0/0、两工作区clean。回执纯Markdown补交，两支继续对齐，主工作区test等待工作。历史/版本保持，不编译/监控/设备，旧构建仍unknown。[合并任务](docs/tasks/T-2026-12-02-009-identity-main-merge.md)。以下为历史时点。

2026-12-02 T002：验证码深色侧面板及三方式拉起已提交推送test/1f1be97；00:25:25 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控、最终unknown。纯Markdown回执补交，不二次编排，main/版本保持，设备待验。[交付任务](docs/tasks/T-2026-12-02-002-identity-launch-build.md)。以下未提交/未编译为历史观察。

2026-12-02 T001：验证码收集改为PC状态组左侧深色面板，菜单普通/无障碍/ADB/关闭，两侧开验证分别走无障碍/ADB。Misc43 v2显式模式/v1 normal兼容、真实组件/UID/user/token与实际presented，取消/错误明确。test/a6dca93工作区11产品文件/V0，未提交/编译/监控，main/版本保持，IDV-01—13待验。见[当前合同](docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)与[任务](docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。以下为历史时点。

2026-12-01 T002：身份验证码功能已提交推送test/51c3269；23:21:41 Asia/Tokyo单次Both/常规编译HTTP204，用户要求不监控，最终结果unknown。回执纯Markdown补交、不二次编排，main/版本保持，IDV-01—08待验。见[交付任务](docs/tasks/T-2026-12-01-002-identity-verification-build.md)。以下为历史时点。

2026-12-01 T001：test/fc1e930工作区实现PC菜单“验证身份”与App应用内全屏六位数字页，满位一次回传并关闭，PC人工核对；独立Misc43/JNI/Activity、请求隔离/取消/超时/断线清理，不依赖ADB、不自动授权。源码/V0，未提交/编译/监控/设备，最新键盘保持，main/版本不变。见[会话验证码](docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)与[任务](docs/tasks/T-2026-12-01-001-identity-verification.md)。以下为历史时点。

2026-11-28 T001：test的ADB包名/取消竞态修复已完整合入main，合并提交3c520c7，说明“修复ADB的包名问题”。main/test已原子推送并对齐，首轮同SHA/0-0；回执纯文档补交两支保持同步，主工作区test等待工作。版本不变，不编译/监控，设备待验。见[合并任务](docs/tasks/T-2026-11-28-001-adb-package-main-merge.md)。以下为历史时点。

2026-11-27 T002：T001改包/切网取消修复已提交推送test/e1526fa；23:21:49 Asia/Tokyo单次Both/常规编译HTTP204，按要求不监控，最终结果unknown。回执仅文档补交，不二次编排；main/版本不变，真机待验。见[交付任务](docs/tasks/T-2026-11-27-002-adb-package-build.md)。以下为历史观察时点。

2026-11-27 T001：test/e3fd784工作区完成内置ADB真实ProviderInfo/component/authority及类入口适配、激活ready后取消免误停、分阶段错误与双端提示。private Binder v2 / status apiVersion7；源码/V0，未提交/编译/监控，改包/蜂窝/OEM待真机。main/版本保持，详见[修复任务](docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)与[执行合同](docs/AI_ENGINEERING/16_EMBEDDED_ADB.md)。以下为历史回执。

2026-11-21 T005：test的内置ADB、保活和界面文案已完整快进合入main并推送，首轮远端两支同e82f8df、本地0/0；本批回执仅文档补交两支并保持对齐，主工作区保留test。版本不变，不触发/监控编译，b12cbdb最终结果仍unknown。见[main合并任务](docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md)。以下“尚未合main”等为历史时点。

2026-11-21 T004：T002内置ADB保活续修与T003界面文案已一并提交推送test/b12cbdb；Both/常规编译run44890553076已启动、精确匹配源码。用户补充不监控，已停止查询，最终结果未知；旧成功CI不覆盖本批。回执只改文档、不二次编排；见[交付任务](docs/tasks/T-2026-11-21-004-adb-resilience-build.md)/[当前工作](.codex/CURRENT_WORK.md)。下方为历史回执。

2026-11-21当前源码：test/febf7f0已推送本应用专属[内置ADB服务](docs/AI_ENGINEERING/16_EMBEDDED_ADB.md)，无线调试只用于显式激活，运行时Binder/FD执行；版本2.0.26。main仍956ecf4，本次新功能尚未合main；双端常规编译run44883517881全部SUCCESS，设备/蜂窝/OEM存活仍待验，产物与使用步骤见[任务](docs/tasks/T-2026-11-21-001-embedded-adb.md)/[STATE](.codex/PROJECT_STATE.md)。用户长期要求：每次test合main后，返回test作业前先对齐最新main并保全未完成改动，不能只切分支；详见[开发流程](DEVELOPMENT_WORKFLOW.md)。下方为历史。

当前主分支合并输入为main/5d2d2e9与test/a8abdd4：保留Rust/portable 2.0.26、Flutter 2.0.26+59，纳入集中服务器配置、PC空闲切换、Windows编译修复与Android APT续修。三套地址以test最新源码为准，Android与PC1分别配置，共用ID公钥。见[Baseline28](docs/BASELINE/28_UNIFIED_CONFIG_MAIN_BASELINE_2026-11-12.md)、[当前任务](docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)及[当前状态](.codex/PROJECT_STATE.md)。本轮仅合并推送，不触发或监控编译；此前c788e8d双端编排仅有HTTP204受理，最终结果未知。

PC主窗口Ctrl+Shift+H双密码验证保持；成功后增加进程native模式，新建/重连携带角色。Android有已认证开发者连接时，普通连接暂停普通/截图/ADB画面及盲输入/采集控制，保留会话与ZEGO；最后开发者离开恢复。角色是协作声明而非抗伪造凭证，见ADR-0028。历史任务/基线只供追溯，不继承旧授权或构建结论；新会话先核对HEAD/status。

当前ADB包含远程配对/独立Shell、投屏/无视/节点穿透、独立白字黑屏、全局优先触摸、键盘/远程输入/剪贴板同步和本应用电池优化豁免。Android默认连接服务运行期间静默常亮。详细实现、参数和待验边界见[12本机ADB](docs/AI_ENGINEERING/12_LOCAL_ADB.md)、[13远程ADB](docs/AI_ENGINEERING/13_REMOTE_ADB.md)、[14媒体与输入](docs/AI_ENGINEERING/14_ADB_MIRROR.md)。

> 本文件是 **Codex** 的项目入口说明。
> 它是补充导航，不是最终真相层。
> 每次会话开始时请优先阅读：
>
> 1. `PROJECT_START_HERE.md`
> 2. `.codex/AI_RULES.md`
> 3. `docs/AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md`
> 4. 开发任务建立 `TASK_TEMPLATE.md` 并引用 `docs/BASELINE/BASELINE_INDEX.md`
> 5. `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`、`01_ARCHITECTURE.md`、`02_SOURCE_MAP.md` 和对应领域文档
> 6. 长期决定读 `docs/ADR/README.md`；验证读 `TEST_MATRIX.md`
> 7. 开发任务再读 `DEVELOPMENT_WORKFLOW.md`；仓外依赖再读 `EXTERNAL_ASSET_REGISTRY.md`
> 8. `docs/ENGINEERING_*` 与 `docs/TASK_ENTRYPOINTS.md` 只作 2026-07-12 前的旧主套件和历史细节
>
> 本文件中的中文用于解释；**代码路径、类名、函数名、常量、构建产物名一律保留英文原文**，以避免检索歧义。

---

## 1. 项目身份（Project Identity）

- 产品显示名：`开放世界`；runtime 标识：`OpenWorld`
- Android application/后台/launcher 名称：`开放世界`
- 基础：RustDesk 深度二次开发
- Rust crate：`openworld`
- Rust library：`openworld`
- Flutter package：`flutter_hbb`（保留上游内部包名；产品身份使用 OpenWorld/openworld）
- Android package/applicationId：`com.openworld.me`
- Android deep link scheme：`openworld`
- Runtime `APP_NAME`：`OpenWorld`（`libs/hbb_common/src/config.rs` / `hbb_common::config::APP_NAME`）
- Runtime `ORG`：`com.openworld`（macOS配置）；Android/macOS/iOS bundle 标识：`com.openworld.me`
- 当前版本：Rust `2.0.26`，Flutter `2.0.26+59`

---

## 2. 先建立的心智模型（Mental Model First）

这个项目不是单一路径应用，而是多层并存：

1. Rust core：`src/`
2. Shared protocol/config：`libs/hbb_common/`
3. Android JNI / raw frame：`libs/scrap/src/android/`
4. Flutter UI：`flutter/lib/`
5. Android Kotlin runtime：`flutter/android/app/src/main/kotlin/com/openworld/me/`
6. Legacy desktop UI：`src/ui/`
7. Account / HTTP / sync / upload：`src/hbbs_http/`
8. Windows privacy mode / virtual display：`src/privacy_mode.rs` + `src/virtual_display_manager.rs`
9. 旧Android本地ADB/LADB仍退役；新LocalAdbManager归Android进程，字段40承担请求/回执/状态推送，字段41承担独立媒体与触摸。PC Shell栏包含导航、投屏/无视/穿透/黑屏、网址和点亮屏；键盘、Ctrl+V及单向文本剪贴板同步已实现；主界面普通左/ADB右，单源居中。命令、媒体、触摸、遮罩各自连接，详见12_LOCAL_ADB、13_REMOTE_ADB和14_ADB_MIRROR。
10. ZEGO voice call：Flutter RTC side path + Rust control-channel invitation state

不要把项目误读成：

- 只有 Flutter，没有旧 UI
- 只有远控，没有账号/同步链
- Android 只有 Kotlin，没有 Rust JNI 主链
- 旧 ADB/LADB 仍在运行；它已退役，历史实现只作参考，不能恢复旧桥接/打包依赖
- ZEGO 语音走 RustDesk 原 `audio_service`；当前媒体只走 ZEGO SDK
- 品牌/运行名已经迁移到 OpenWorld，但上游文档、翻译、兼容判断和第三方依赖中仍会有历史 RustDesk 字样

---

## 3. Android 类名映射（Android Class Map）

- `oFtTiPzsqzBHGigp.kt` = `FlutterActivity`
- `XerQvgpGBzr8FDFr.kt` = 权限 / 透明 Activity
- `DFm8Y8iMScvB2YDw.kt` = `MainService`（`MediaProjection`, keep-alive）
- `nZW99cdXQ0COhB2o.kt` = `AccessibilityService`（输入 / fallback / overlay）
- `DFrLMwitwQbfu7AC.kt` = `FloatWindowService`
- `BootReceiver.kt` = 开机启动
- `ig2xH1U3RDNsb7CS.kt` = 剪贴板桥
- `EqljohYazB0qrhnj.kt` = 图像辅助
- `common.kt` = Android 全局状态
- `KeyboardKeyEventMapper.kt` = 键盘映射
- `VolumeController.kt` = 音量控制
- 旧ADB四个Kotlin模块和自动化已移除；DevAutoSelectorController、输入/采集保持。新ADB位于 `flutter/android/app/src/main/java/com/openworld/me/localadb/`，本机 `com.openworld.me/local_adb/v1` 和远端独立 `RemoteAdbNative` JNI共用LocalAdbManager，不走产品采集JNI。详见12_LOCAL_ADB.md与13_REMOTE_ADB.md。
- `pkg2230.kt` = 主 JNI bridge
- `ffi.kt` = 兼容 JNI bridge
- `p50.java` + `q50.java` = XOR / 混淆辅助

---

## 4. 关键工程真相（High-Value Facts）

### 4.1 Android JNI 主路由

- 当前生效模块：`libs/scrap/src/android/pkg2230.rs`
- 兼容模块：`libs/scrap/src/android/ffi.rs`
- `libs/scrap/src/android/mod.rs` 当前只导出 `pkg2230`

结论：

- 修改 Android JNI 时，以 `pkg2230.rs` 为主
- `ffi.rs` 不能假设与其完全相同，但改动后应有意识检查

### 4.2 Android 三条采集/显示路径

- 正常共享路径（`normal MediaProjection video path`）
- 穿透路径（`SKL pass-through path`）
- 无视回退路径（`ignore-capture fallback path`）

关键状态：

- Kotlin：`SKL`, `shouldRun`, `gohome`, `BIS`, `SCREEN_INFO`
- Rust JNI：`VIDEO_RAW`, `PIXEL_SIZEBack`, `PIXEL_SIZEBack8`, `force_next`

### 4.3 waiting-for-image 不是等于 Android 服务状态

PC 侧关键状态在：

- `flutter/lib/models/model.dart`
  - `waitForFirstImage`
  - `waitForImageTimer`
  - `showConnectedWaitingForImage()`
  - `onEvent2UIRgba()`

要点：

- 服务活着 != 已经有首帧
- Android core connection/id service != Android screen sharing；`Start service` / `Stop service` 只控制 `MediaProjection` 屏幕共享。
- Android 14+ `MediaProjection` token / `createVirtualDisplay()` is one-shot. Android 15 QPR1+ may stop projection on lock screen. Treat projection stop as screen-share loss only: release projection resources, clear stale saved intent on Android 14+, keep `MainService` / Rust JNI context / relay connection alive.
- Current source truth: `DFm8Y8iMScvB2YDw.createOrSetVirtualDisplay(...)` treats `SecurityException` / virtual-display creation failure as screen-share loss only and must not call `requestMediaProjection()` from that failure path. Only explicit `start_screen_share` / side-button `开共享` may request `MediaProjection`.
- Current source truth: `ACT_INIT_MEDIA_PROJECTION_AND_SERVICE` without `EXT_MEDIA_PROJECTION_RES_INTENT` is core-service only and must not request screen-share authorization. `BootReceiver.kt` still uses this action, but it no longer opens the projection dialog without a real permission result.
- Legacy `init_service` and legacy Flutter `start_capture` are non-authorizing compatibility entries. They must never request `MediaProjection`; only explicit Android UI `start_screen_share` and side-button `开共享` / `start_capture2` may do so.
- Repeated `start_screen_share` while `_isStart == true` is a no-op. Legacy `start_capture` may only refresh an already-active normal video path and return the current state; it must not call `restoreMediaProjection()`, reuse an Android 14+ token, or reopen the screen-share authorization dialog.
- `restoreMediaProjection(...)` defaults to `allowPermissionPrompt = false`. Hidden PC connect/reconnect/first-frame paths may reuse an existing live/saved projection when possible, but they must not open a new Android screen-share prompt. Only explicit Android UI start or side-button `开共享` may pass `allowPermissionPrompt = true`.
- `updateScreenInfo(...)` must not call `stopCapture()` + `startCapture()` while normal screen sharing is active. Screen metric changes may resize/rebind the existing `VirtualDisplay` surface, but must not release the active `MediaProjection` token or reopen authorization.
- Remote `start_capture2` open/close commands received during the short authorized-connection settle window are ignored only when a live/starting/in-flight screen share already exists. This protects PC first-connect from accidentally closing/reopening an already authorized projection while keeping normal side-button operations available after the settle window.
- Screen-share permission in-flight only blocks duplicate prompts while the Android authorization dialog is active. It must not add a post-result cooldown; explicit close-share then open-share should be allowed immediately.
- `MainService.onDestroy()` clears Rust JNI context only on explicit app/service destroy. Non-explicit service destruction keeps JNI context while the app process is alive and requests a guarded `ACT_ENSURE_CORE_SERVICE` restart; network, lock-screen, memory, status, and screen-share changes must not trigger core-service restart.
- PC waiting-for-image 不得自动发送"开无视"或截屏 fallback；允许补发正常 `sessionRefreshVideo(...)` 请求来唤醒已授权的正常屏幕共享首帧，不能自动切无视/截屏。
- 侧按钮 `开共享`/`关共享` 是 Android runtime 的主动操作：`开共享` 可临时无视兜底并在共享恢复后一次性清无视，`关共享` 可在无障碍存在时自动切无视保画面。
- Android 掉线自动重连是 2.5s 单 timer、不可堆叠；启动后允许一次带存活判断的短延迟首试；前 60 秒静默后台重试并保持最后画面，超过 60 秒仍未恢复才显示连接提示。
- Android 授权 `add_connection` 且正常屏幕共享已完整开启时，会通过 `forceVideoFrameRefresh(...)` 补正常视频首帧；PC waiting 状态也可补发正常 `sessionRefreshVideo(...)` 请求。二者都只能刷新正常视频，不能在共享未完整活跃时启动 Rust video refresh，不能自动切无视/截屏 fallback，也不能重绑 `VirtualDisplay` surface 或重新请求屏幕共享授权。
- `startCapture()` has a short `captureStarting` first-frame acceptance window while `VirtualDisplay` is being created. It protects fast initial `ImageReader` frames on static Huawei Android 10-13 screens; all stop/failure/projection-loss paths must clear it.
- Android 授权成功后必须立即向 PC 推送一次真实 JNI 状态包，之后再回到 2s 节流状态推送；不得伪造就绪、共享、无视或黑屏状态。
- 连接必须是 strict relay-only：PC 侧 `sessionReconnect(..., forceRelay: true)`，Rust `LoginConfigHandler.initialize(...)` 默认 `force_relay = true`；force relay 下不得启动 UDP/IPv6/direct 连接候选，显式 IP/domain:port 直连入口也必须拒绝。
- Android 自动重连期间如果底层出现 `input-password` / `re-input-password`，优先复用本次 PC 进程缓存的远端密码；缓存为空时可读取构建内置 `default-connect-password` 作为与首次连接同源的固定密码。仍然不能用本机 `mainGetPermanentPassword()` 冒充远端密码。
- `src/ui_cm_interface.rs::remove_connection(...)` 不能因为最后一个 PC 连接移除就向 Android 发送 `"stop_capture"`；PC 断开/重连/关闭窗口不等于停止 Android 屏幕共享。
- Android `connectStatus` 必须保持官方 RustDesk 风格的真实 rendezvous 注册状态：`mainGetConnectStatus()` 的 `status_num` 直接写入 `_connectStatus`，不得做 UI 防抖或假就绪；它也不是核心服务存活证明。
- PC ZEGO 语音入口和 `src/client/io_loop.rs::Data::NewVoiceCall` 不再依赖 `PeerInfo.platform == Android`；对当前已连接会话直接尝试 ZEGO 邀请，避免平台字符串未识别的 Android 无法发起通话。
- Android ZEGO 忙状态只以仍被客户端跟踪的 `inVoiceCall` / `incomingVoiceCall` 为准；断开的旧客户端或陈旧 `ZegoVoiceCallModel.active` 不能阻止下一台 PC 发起通话。
- 任何真实 RGBA 帧到达 UI 时都应清理 waiting

### 4.4 登录逻辑要分两层看

- Rust：`src/common.rs::verify_login()`（当前近似绕过）
- 产品账号：`flutter/lib/models/user_model.dart`
  - `ChinaNetworkTimeService`
  - `validateUser()`
  - `mainGetUuid()`

### 4.5 账号 / 下载 / 上传不是边角料

以下是真实子系统：

- `src/hbbs_http/account.rs`
- `src/hbbs_http/downloader.rs`
- `src/hbbs_http/record_upload.rs`
- `src/hbbs_http/sync.rs`

### 4.6 Windows 平台还包含独立维护面

- `src/privacy_mode.rs`
- `src/privacy_mode/win_virtual_display.rs`
- `src/virtual_display_manager.rs`

---

## 5. 命令协议速查（Android Command Quick Map）

Flutter / Rust 命令字符串：

- `wheelblank`
- `wheelbrowser`
- `wheelanalysis`
- `wheelback`
- `wheelstart`
- `wheelstop`

Rust 映射：

- `MOUSE_TYPE_BLANK = 5`
- `MOUSE_TYPE_BROWSER = 6`
- `MOUSE_TYPE_Analysis = 7`
- `MOUSE_TYPE_GoBack = 8`
- `MOUSE_TYPE_START = 9`
- `MOUSE_TYPE_STOP = 10`

主链路：

`overlay.dart`  
→ `input_model.dart`  
→ `src/flutter_ffi.rs`  
→ `src/ui_session_interface.rs`  
→ `src/client.rs`  
→ `message.proto`  
→ `src/server/connection.rs`  
→ `pkg2230.rs`  
→ Kotlin services

---

## 6. 构建命令（Build Commands）

> 以下命令只记录正式环境入口，不构成 AI 执行授权。默认禁止自动 build/test/analyze/codegen；需要验证时先遵守 `.codex/AI_RULES.md`，并按 `docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md` 输出《编译验证需求》。构建事实以 `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md` 为准。

### Android（Linux 构建机）

```bash
./build.sh 1
./build.sh 2
```

### Windows / PC（Windows Server 构建机）

```bat
build.cmd
```

说明：

- `build.cmd` 适配 `PC-Build.md` 中的 `C:\DevEnv` + `C:\DevTool` 环境。
- 生成的自解压产物输出到：`PC-Bulid\openworld.exe`。
- 2026-10-12 T005：仅保留 `build.cmd`，沿用原新环境入口；自解压只包含本次编译的Release目录，不再附加外部DLL/驱动。

### Desktop / Flutter（通用）

```bash
python3 build.py --flutter --release
cd flutter && flutter pub get
cd flutter && flutter build apk --release
```

### Rust

```bash
cargo build --release --features flutter
cargo test
```

---

## 7. 构建产物与命名现实（Artifact Naming Reality）

### Android

- Rust 输出：`libopenworld.so`
- `build.sh` 复制到：`flutter/android/app/src/main/jniLibs/<abi>/libopenworld.so`
- Kotlin 加载：`System.loadLibrary("openworld")`
- Dart Android 打开：`DynamicLibrary.open('libopenworld.so')`
- Android 可见应用名：`开放世界`

### Windows

- Runner 加载：`openworld.dll`
- Dart Windows 打开：`DynamicLibrary.open('openworld.dll')`
- `flutter/windows/CMakeLists.txt` 从 `target/<profile>/openworld.dll` 安装为 `openworld.dll`

### Deep Link

请不要再把 deep link 简化成唯一真相。

当前要区分：

- Android manifest scheme：`openworld`
- Rust `get_uri_prefix()`：由 `APP_NAME = OpenWorld` 推导，必须与 `openworld://` 保持一致

因此，任何 deep-link 任务都必须同时核对 manifest 与 Rust helper。

---

## 8. 常用入口文件（Common Entrypoints）

| 主题 | 文件 |
|---|---|
| 启动分流 | `src/main.rs`, `src/core_main.rs`, `flutter/lib/main.dart` |
| 自定义 Android 命令 | `overlay.dart`, `input_model.dart`, `src/flutter_ffi.rs`, `src/server/connection.rs`, `pkg2230.rs`, Kotlin services |
| Android runtime | `DFm8Y8iMScvB2YDw.kt`, `nZW99cdXQ0COhB2o.kt`, `common.kt`, `pkg2230.rs` |
| waiting/reconnect | `flutter/lib/models/model.dart`, `flutter/lib/common.dart`, `src/server/connection.rs` |
| 登录/账号 | `flutter/lib/models/user_model.dart`, `src/common.rs`, `src/hbbs_http/account.rs` |
| 终端 | `src/server/terminal_service.rs`, `src/server/connection.rs`, `flutter/lib/models/terminal_model.dart` |
| ZEGO 语音 | `docs/ZEGO_VOICE_CALL_ARCHITECTURE.md`, `docs/ZEGO_VOICE_CALL_INTEGRATION.md`, `docs/ZEGO_TOKEN_SERVICE_DEPLOYMENT.md`, `flutter/lib/models/zego_voice_call_model.dart` |
| 插件 | `src/plugin/`, `flutter/lib/plugin/` |
| 隐私模式/虚拟显示 | `src/privacy_mode.rs`, `src/privacy_mode/win_*`, `src/virtual_display_manager.rs` |
| 构建/命名 | `build.sh`, `Cargo.toml`, `config.rs`, `native_model.dart`, `main.cpp` |
| AI 工程入口/规则 | `PROJECT_START_HERE.md`, `.codex/AI_RULES.md`, `docs/AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md`, `TASK_TEMPLATE.md`, `DEVELOPMENT_WORKFLOW.md` |
| 决策/基线/测试 | `docs/ADR/README.md`, `docs/BASELINE/BASELINE_INDEX.md`, `TEST_MATRIX.md` |
| 旧文档/结构审计 | `docs/ENGINEERING_INDEX.md`, `docs/DOCUMENT_AUDIT.md`, `docs/TASK_ENTRYPOINTS.md`, `docs/REPO_TRUE_STRUCTURE_MAP.md` |

---

## 9. 修改注意事项（Mutation Rules）

1. **先读 `PROJECT_START_HERE.md`、`AI_RULES` 和 Task Protocol，通过确认门后再改代码**
2. **保持中文解释 + English anchor 写法**
3. **改 Android JNI 后主动检查 `ffi.rs`**
4. **改命令链必须检查完整跨层链路**
5. **改品牌 / 命名 / deep link / SO / DLL 时做全链路核对**
6. **改 terminal 时不要再直接相信 `terminal.md`**
7. **改 Android runtime 时不要把 service state 与 frame state 混为一谈**
8. **获准修改且事实发生变化后，按 Task Protocol 同步 `docs/AI_ENGINEERING/`、Decision Log、Task History 和 External Asset Registry**

---

## 10. 本文件与其他文档的关系

- 唯一第一入口：`PROJECT_START_HERE.md`
- AI 行为与权限：`.codex/AI_RULES.md`
- 逐任务状态机：`docs/AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md`
- 当前工程真相层：源码 + `docs/AI_ENGINEERING/`
- 架构决策：`docs/ADR/README.md`
- 工程基线：`docs/BASELINE/BASELINE_INDEX.md`
- 任务模板：`TASK_TEMPLATE.md`
- 测试矩阵：`TEST_MATRIX.md`
- 开发流程：`DEVELOPMENT_WORKFLOW.md`
- 仓外资产：`EXTERNAL_ASSET_REGISTRY.md`
- 原 `docs/ENGINEERING_*` / `TASK_ENTRYPOINTS.md` / structure map：历史细节和 no-regression 参考
- 本文件：Codex 的补充速查表，不提供额外权限

若本文件与新入口、规则、当前工程文档或源码冲突，按 `PROJECT_START_HERE.md` 定义的层级处理，源码仍是实现真相。

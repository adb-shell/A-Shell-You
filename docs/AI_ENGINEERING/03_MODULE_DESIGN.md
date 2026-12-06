# OpenWorld 模块设计 / Module Design

2026-12-06 T008：portable service共享RecoveryPolicy读写/校验/回滚，两SCM服务各自配置Restart/30秒；新建守护句柄补QUERY_CONFIG/CHANGE_CONFIG。watchdog移除通用Stopped服务重建，仅SCM处理崩溃；只在明确Exit期限到期且服务未Disabled/删除时恢复。RecoveryDisabled与Removed约束正常停用/卸载，Disabled阻止SCM排队重启。首次托盘检查不再额外等待30秒；自动--tray与手动主窗口仍分离。无新依赖/ABI，源码/V0。[任务](../tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 T006：`windows_portable_service.rs::register`不再登记Run:OpenWorldPortableTray，改为精准清理旧值；两个SCM服务AutoStart不变，登录托盘完全由既有守护Explorer会话检测/约30秒恢复承担。设置页卸载文案同步为后台服务和运行守护；T005手动主窗口修复保留。无新增线程/定时器/桥接或通知策略，源码/V0。[任务](../tasks/T-2026-12-06-006-windows-service-only-startup.md)。下方T005的Run去重为已被替代的中间方案。

2026-12-06 T005：portable无参启动附`--portable-managed`并传递现有前台激活标志；`core_main`服务配置成功后继续返回主窗口参数，native runner已有移除bootstrap/复用已有窗口路径，Flutter无需修改。`--service`/`--portable-watchdog-service`/`--tray`继续在Rust终止GUI启动。Run相同命令跳过重复写入；不修改系统通知设置。源码/V0，见[任务](../tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 T003最终：portable独立UAC manifest/受保护版本目录，`windows_portable_service.rs`负责SCM与配置交接，`windows_portable_watchdog.rs`独立AutoStart守护，主动/意外退出约30秒恢复，卸载撤销后不重建。`core_main`自动路径只托盘；`tray.rs`提供双击打开和简洁的启停/卸载/退出菜单。主窗口×通过`close_all_for_tray`关闭全部outgoing sessions并销毁子窗口，再隐藏到托盘；－保持最小化。共同FFI key复用，无generated变更；Config/Config2.store_result保留原加密语义并传播错误。源码/V0，见[Windows合同](05_WINDOWS_PIPELINE.md)、[任务](../tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T002：Windows的`hbb_common::config::DEFAULT_SETTINGS`初始化`access-mode=full`，仍按OVERWRITE_SETTINGS > 已保存options > 默认值取值；非Windows默认map不变。Flutter Windows Custom选项保存现有字符串`custom`，下拉初值一致；`canBeBlocked()`将Windows custom按单项远程配置修改开关处理。Rust Connection::permission仍使用既有full/view/单项逻辑，IPC/FRB接口和认证不变。源码/V0、未提交编译，见[任务](../tasks/T-2026-12-06-002-windows-default-full-access.md)。

2026-12-02 T012：Windows RemotePage按FfiModel.isPeerAndroid控制右上角Android状态组，非Android/初始未知平台隐藏；共享`RemoteStatusMonitors.showOpenWorldStatus`默认true，并与原model.show相与，状态组及其上方间距同门。QualityMonitor与验证码leadingStatus独立保留；peer_info沿既有notifyListeners/AnimatedBuilder刷新，无新timer/listener或配置写入。其他本机平台和未传参入口保持。源码/V0，未提交编译；[任务](../tasks/T-2026-12-02-012-pc-peer-status.md)。

2026-12-02 T007：PC验证码面板六格下只保留“5分钟内输入”，移除核对/结果清除说明；controller归属/轮询/取消与布局样式保持。Rust请求since与entry清理expires_at分离，输入300秒、有效submitted结果再展示最多300秒；近截止提交不会立即被旧清理规则移除。详见[当前合同](17_IDENTITY_VERIFICATION.md)，源码/V0，运行待验。

2026-12-02 T001：验证码收集改为RemotePage拥有的深色侧面板，位于状态组左侧，菜单和两侧“开验证”共用串行controller；普通/无障碍/ADB显式模式沿Misc43 v2传递，Android按模式调用已有能力，无静默回退。兼容、状态与取消见[当前合同](17_IDENTITY_VERIFICATION.md)。同时修正本次触及的common.dart既有consts.dart相对路径；源码/V0，正式编译/真机待验。下方dialog/v1为历史。

2026-12-01 T001：PC菜单/独立收集dialog → sessionGetCommon → 新identity_verification模块/Misc43 → Android独立JNI/Activity；与ADB和原采集分离，生命周期和人工核对边界见[会话验证码](17_IDENTITY_VERIFICATION.md)。源码/V0，未编译/真机。

2026-11-15 T002：main/d75a950整合test/609aec9，保留2.0.26 / 2.0.26+59及既有ADB本应用无障碍控制；本轮只做本地合并。见[任务](../tasks/T-2026-11-15-002-accessibility-main-merge.md)。

2026-11-15：PC主窗口`OnlineStatusWidget`底栏不再显示右侧“识别码”/UUID及双击复制入口，移除该展示专用异步读取与加载/错误占位。左侧状态、服务器切换与启动服务保持；账号`user_model.dart`和Rust `main_get_uuid`仍使用原设备标识。仅改`connection_page.dart`展示层，Android/协议/配置无变化；V0通过、窗口视觉与构建结果待证，见[任务](../tasks/T-2026-11-15-001-hide-desktop-udid.md)。

2026-11-07 T004当前增量：开发者密码成功后同时调用手写C ABI `openworld_enable_developer_mode()`，Rust进程标志供desktop各engine连接/重连使用；已有会话需重连。`screen_policy.rs`持有纯连接策略，`developer_mode.rs`负责Android注册与状态排队；`connection.rs`、service/video_qos/video_service与remote_adb_video过滤普通画面并保留语音。PC `io_loop.rs`串行化策略与解码发布，`FlutterHandler`缓存/重放状态并重新启用Texture首帧通知，`FfiModel`区分策略暂停与首帧等待，`RemoteAdbMirror`清旧图但保持订阅。暂停/恢复不关闭ZEGO、不改变录屏选择或MediaProjection。详见[ADR-0028](../ADR/0028-developer-screen-priority.md)；[Baseline26](../BASELINE/26_DEVELOPER_SCREEN_PRIORITY_BASELINE_2026-11-07.md)，V0，正式验证待证。下方源码基线陈述为历史快照。

历史版本整合记录：

当前主分支整合版本与功能：[Baseline27](../BASELINE/27_MAIN_DEVELOPER_PRIORITY_BASELINE_2026-11-11.md)，main/9040c53的2.0.26版本配置与test/51292c2（功能源码25bc2ce）的开发者画面优先。Rust/portable 2.0.26、Flutter 2.0.26+59；产品身份“开放世界 / OpenWorld / openworld / com.openworld.me”。本轮仅文档与Git交付，历史双端编译只记录受理、结果未知；V0不等于编译或真机通过。准确回执见[当前任务](../tasks/T-2026-11-11-001-docs-main-merge.md)。

开发者密码成功后调用手写C ABI `openworld_enable_developer_mode()`，Rust进程标志供desktop各engine连接/重连使用；已有会话需重连。`screen_policy.rs`持有纯连接策略，`developer_mode.rs`负责Android注册与状态排队；`connection.rs`、service/video_qos/video_service与remote_adb_video过滤普通画面和操作，保留语音。PC `io_loop.rs`串行化策略与解码发布，`FlutterHandler`缓存/重放状态并重新启用Texture首帧通知，`FfiModel`区分策略暂停与首帧等待，`RemoteAdbMirror`清旧图但保持订阅。暂停/恢复不关闭ZEGO、不改变录屏选择或MediaProjection。详见[ADR-0028](../ADR/0028-developer-screen-priority.md)。

PC双密码维护见第11节及[使用说明](../DEVELOPER_MODE.md)。ADB连接、2路Shell、媒体、遮罩和输入资源分别管理，instance/revision按真实状态变化推送；键盘与触摸共用control-only单writer并各自排队，显式粘贴与被动剪贴板同步区分paste标志。PC帧桥为独立二进制C ABI，不以base64装入状态JSON。详见[本机ADB](12_LOCAL_ADB.md)、[远程ADB](13_REMOTE_ADB.md)、[媒体与输入](14_ADB_MIRROR.md)。

历史接管基线：2026-07-12，`77062b4`；当前实现见本页顶部

## 1. 启动与进程模型

`src/main.rs` 按 target/feature 分流；desktop 非 Flutter 走 `core_main()` + Sciter，Flutter 构建主要加载 `openworld` library。`src/core_main.rs` 继续处理 install、tray、server、CM、elevation、quick support 和 portable 参数。`flutter/lib/main.dart` 再按 window argument 启动 main/remote/file/terminal/port-forward/install/mobile。

设计含义：一次“启动问题”可能跨 Rust process args、native runner、Flutter engine 和 multi-window。不能只看 `main.dart`。

## 2. Connection 与 Service registry

`Server::new()` 注册 display/audio/clipboard/input 等服务；每个 `Connection` 负责：

1. stream handshake。
2. login request、password/hash、approve/2FA/trusted device。
3. permission 与 service subscription。
4. `Message`/`Misc` 分发。
5. cleanup、connection manager 与平台状态回收。

`src/server/connection.rs` 已接近 5k 行，是远控协议 God object。任何修改必须按消息类别确认 sender、receiver、权限、cleanup 和兼容版本。

## 3. Controller session

`LoginConfigHandler` 保存 ID、conn type、session options、password、codec、relay/direct 信息；`Client` 完成连接和 secure handshake；`client/io_loop.rs` 持有运行时状态机；`FlutterSession` 对 UI 暴露 event/texture。

当前 controller 强制 relay。这个 product decision 不等于 controlled endpoint 删除 direct code。

## 4. 视频模块

```text
display_service/video_service
→ scrap::Capturer
→ platform frame / Android FrameRaw
→ codec negotiation + QoS
→ VideoFrame
→ client decoder
→ Flutter texture/RGBA
```

能力：多 codec、hardware codec feature、display switch、quality/fps、ack、recording、camera、screenshot。

债务：capture/codec/renderer 状态分散；Android raw lifetime 需独立验证；`FrameRaw.force_next`、`VIDEO_RAW`、`PIXEL_SIZE*` 是脆弱全局不变量。

## 5. 输入模块

Controller 由 `input_model.dart`、`flutter_ffi.rs`、`client::send_mouse` 编码；endpoint 在 `Connection::on_message()` 分发到 `input_service`；desktop 通过 enigo/portable service，Android 通过 JNI → Accessibility。

OpenWorld 自定义 Android 命令复用 mouse mask/url 通道，包括 blank、browser、analysis、back、share、touch-block、Dev selector。它们是协议命令，不是纯 UI 操作。

安全边界：UI 密码/按钮可见性不是协议授权；endpoint 必须独立检查 session permission。当前部分 Mouse/Touch/Key 和自定义 mask 未形成完整 server-side gate，列为 P0/P1。

PC浮层扩展（2026-11-29 T001/T003/T005）：remote_keyboard.dart的RemoteKeyboardController由RemotePage独占并经Provider提供给工具栏；RemoteDisplayLayout根Stack在两画面上方保持普通/ADB键盘层，各自surfaceBounds维持来源对齐，拖动/缩放可跨手机边缘与分隔线。符号/123位于底行，句号右侧中/英，顶部仅操作图标及纯数字入口；四页保存会话内比例布局，无标题/状态/尺寸栏。虚拟绘制层IgnorePointer，只有Shift/布局键局部拦截，其余键帽与空白穿透原触摸，不发字符。实体复用原输入，ADB优先/无障碍兜底；ADB字母/空格按键交给手机IME，中英发送既有Map/chr204专用语言键。仅无障碍语言键禁用并提示手机点选，Android无障碍入口拒绝竞态落下的Map语言键。输入canSend/失焦/只读/会话约束保持；32项队列取消不重放，ADB专用项出队复查。无输入历史、剪贴板或布局持久化。详见[媒体与输入](14_ADB_MIRROR.md)及[T005任务](../tasks/T-2026-11-29-005-pc-keyboard-layout.md)，本批V0，设备/构建未执行。

键盘UI补充（2026-11-29 T006）：remote_keyboard.dart以usesDefaultPlacement区分首次/复位和手动布局，默认全图宽、底部贴齐、高30%；两模式都可调30/55/80/100%不透明度，单一Opacity覆盖键帽/上方菜单/缩放手柄，命中规则不变。底部无空间时缩放手柄转入菜单专属位置，手势期间不重挂载；原输入gate/send/队列、IME及生命周期未改。详见[T006](../tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)，本批V0。

## 6. Clipboard 与文件模块

- 文本/多格式 clipboard：`Clipboard`, `MultiClipboards`。
- Windows file clipboard：CLIPRDR + `libs/clipboard`。
- 文件传输：`FileAction`/`FileResponse` + `hbb_common::fs::TransferJob`。

已有 block/digest/zstd、cancel、conflict confirm、`.download` 完成切换和 mtime。受控端文件访问没有独立 session root sandbox，边界依赖远控认证与 file permission。

## 7. Terminal 与 port forward

- Terminal protocol：`OpenTerminal`, `TerminalData`, `ResizeTerminal`, `CloseTerminal`。
- Server：`src/server/terminal_service.rs`。
- Flutter：`terminal_model.dart`, `terminal_*` pages。
- 当前 service ID：`ts_<uuid>`。

`terminal.md` 中 `tmp_`/`persist_` 属历史设计，不能解释当前生命周期。Port forward 由 `src/port_forward.rs` 和 session interface 管理。

## 8. Android runtime 模块

- `MainService`：core/JNI、foreground keep-alive、normal capture、MethodChannel relay。
- `AccessibilityService`：input、overlay、screenshot/ignore、DevAutoSelectorController。
- Rust JNI：raw buffers、pixel gates、command dispatch。
- Flutter：permission UI、session waiting、status/reconnect。

这不是单 Kotlin 模块，而是三语言状态机。详见 `04_ANDROID_PIPELINE.md`。

## 9. Android local ADB — 独立新模块

当前LocalAdbPage→LocalAdbBridge→com.openworld.me/local_adb/v1→LocalAdbPlugin→LocalAdbManager。T004的PC专用协议/独立JNI也进入该manager；它拥有进程共享状态和有限串行worker，由LocalAdbClient执行本机配对/连接。AdbIdentity管身份，AdbLocalSocket管loopback transport，AdbShell管shell-v2。见 [12_LOCAL_ADB.md](12_LOCAL_ADB.md) / [13_REMOTE_ADB.md](13_REMOTE_ADB.md)。

T009 / ADR-0015旧runner/bridge/mDNS/Accessibility自动化及libadb.so保持退役。新NSD发现本机配对和连接两类端口，媒体另走字段41；remote terminal等原链保持。ADR-0017记录本机集成，ADR-0018扩展多PC请求和共享状态，ADR-0019/0020记录独立权限、发现和显式刷新边界。

aca7446追加PC `RemoteAdbSidebar`，三个固定导航命令仍走`RemoteAdbController.run('shell')`。`RemoteAdbSessionState`归RemotePage所有，不归自动隐藏的toolbar或短期dialog所有；保存会话可用性/可见性、epoch及Android状态快照，不存配对码、私钥或命令输出。不可用→可用自动显示，手动关闭在持续可用期间保持；无周期status。导航使用已确认状态，陈旧时才查询，不回退原Accessibility输入链。命令走LocalAdbCommands，与连接管理worker分离。具体生命周期与条件见13_REMOTE_ADB。

## 10. Windows privacy/virtual display

Privacy abstraction 支持 exclude/topmost、Magnifier、virtual display。当前 virtual display 选择 Amyuni，最多 monitor 数和 plug/unplug 通过 driver/IOCTL 管理。注入路径使用 helper process、remote memory/APC 和 low-level hooks。

它是高权限平台主模块，不是实验代码。任何失败都必须定义恢复显示、恢复输入、清 driver state 的回滚路径。

## 11. Product account/API 模块

两条登录路径：

- Flutter normal login/current user/expiry/UUID：`user_model.dart` 直接访问 `/api/*`。
- Rust OIDC：`hbbs_http/account.rs` device auth/query。

地址簿/设备组由 Flutter models 直接调用 API；sync/heartbeat 在 Rust endpoint；backend/database 均在仓外。

`src/common.rs::verify_login()` 的 unconditional `true` 不等于 endpoint password authentication 被删除，但说明 legacy/custom-client 产品准入不能作为安全边界。

### PC开发者免登录入口（2026-10-25 / T001）

2026-12-07 T001 修复账号租约升级后的回归：Windows 的 `common.connect → UserModel.validateRemoteSession` 查询 native 进程状态；`Client::start`、Flutter session start/multi-display/reconnect 及租约看门狗统一使用 `device_auth::controller_session_authorized`。原 `session_authorized`、`validateSessionLease` 继续只表示真实账号有效性。手写只读 C ABI `openworld_developer_mode_enabled() -> u8` 对应 Dart `Uint8`，所有 Flutter engine 共享同一 AtomicBool；缺符号不解锁。401 仍清理账号，已解锁进程保留远程子窗口。源码/V0，正式验收见 [任务](../tasks/T-2026-12-07-001-developer-session-auth.md) 和 DEV-AUTH-01—06。

`flutter/lib/desktop/pages/connection_page.dart` 的 Ctrl+Shift+H 仅在desktop main处理KeyDownEvent，先显示开发者密码框。`developer_login_bypass_model.dart::enableDeveloperLoginBypass(String password)` 精确校验UTF-8输入摘要，匹配 `_developerLoginPasswordHashes` 集合中任一摘要且`platformFFI.enableDeveloperMode()`成功后才设置本地免登录开关；native模式供同进程新建/重连会话使用，已有连接需重连。T001-r3加入的两个摘要保持不变。确认按钮、Enter/小键盘Enter共用提交逻辑，空值/错误输入保留弹窗并提示。

输入隐藏且禁用纠错/建议/个性化学习，不trim、不保存或发送。弹窗已打开时重复快捷键不叠窗，错误输入可在原框重试；取消/Esc关闭且不启用，随后可再次按快捷键打开；页面dispose只按自身tag关闭弹窗，关闭后丢弃输入引用。已解锁不再次弹窗，进程重启恢复默认false。主连接按钮和peer card继续消费原开关；不改工具栏另一个开发者选项、产品API或endpoint认证。V0，运行验收见TEST_MATRIX FLT-08与[任务](../tasks/T-2026-10-25-001-developer-login-password.md)。

维护密码时，在本地把新口令按UTF-8计算SHA-256，并将小写64位十六进制摘要加入 `_developerLoginPasswordHashes`；替换某一个密码时仅替换对应摘要，其他项保留。不要把明文直接填入摘要集合，也不要把口令抄入文档/日志；重新编译PC端才影响已安装程序。两个有效密码须分别在新启动、尚未解锁的进程验证。文档与main交付见[T002](../tasks/T-2026-10-25-002-developer-password-main.md)。

## 12. ZEGO voice 模块

- Rust：创建 metadata、邀请、pending/active timestamp、accept/close/timeout。
- Flutter：engine lifecycle、room login、publish/play、first-audio-frame diagnostics。
- Android：incoming state → foreground/full-screen UI → 3 秒自动 accept → microphone permission → join。

旧 `audio_service` 不应被 ZEGO 重新启用。当前自动接听/无 reject UX、HTTP Token 与客户端 key 是安全/隐私风险，不是普通 UI 细节。

## 13. Config、crypto 与 local persistence

`hbb_common::config` 使用 confy/config files 保存 ID、options、password/trusted devices；`password_security` 以设备 UUID 派生 secretbox key。nonce 固定和 key 可预测性意味着它更接近本机混淆，不应作为抵御本地攻击者的强机密存储。

Flutter API token、cache 和 model state 经 native local options/JSON cache 保存；仓库没有统一 secrets abstraction。

## 14. Plugin、CLI 与 legacy UI

- Plugin：feature-gated，不能默认认定发布包启用。
- CLI：静态接口漂移，待 `cargo check --features cli`。
- Sciter：保留启动/兼容逻辑，但新产品 UI 主路径是 Flutter。
- Web bridge：多处 TODO；不是 desktop/mobile 能力的等价实现。

## 15. 模块维护准则

1. 先标明 active/compat/dormant/external。
2. 为每个状态定义 owner、创建、转移、cleanup。
3. 跨层命令必须画 sender→protocol→receiver→platform 全链。
4. UI 可见性永不替代 endpoint authorization。
5. raw pointer、JNI、WinAPI、driver、injection 需要单独 safety review。
6. 新增 API 必须记录 auth、transport、timeout、retry、idempotency、redaction。
7. 任何恢复路径不得借“重启服务”掩盖状态机错误。

# ADR-0035: Android ADB Shell 通话遮罩

- Status：`accepted for implementation`
- Record Type：`contemporaneous`
- Decision Date：2026-12-31
- Recorded Date：2026-12-31
- Last Reviewed / Next Review：2026-12-31 / 首次正式双端构建与真机验收后
- Decision Owner：当前用户（产品所有者）
- Approvers：当前用户确认预览、方案与实施范围
- Security Reviewer：Codex 自审（约束审查，非独立安全认证）
- Release Reviewer：N/A — 未发布、未改版本、未上传 Release
- Scope：Windows 控制端通话遮罩面板、字段41配置下发、Android App 进程渲染、ADB Shell SurfaceControl 图层、状态与清理
- Related Task：T-2026-12-31-001
- Related Decision Log：D-043
- Related Baseline / Test Cases / External Asset IDs：沿用历史 Baseline / CM-01—CM-06；无新增外部资产
- Supersedes / Superseded By：`none`；补充 ADR-0034 与 ADR-0023 的单活动隐私图层模式
- Implementation State：source implemented / V0 + V2（真机 V3/V4 未执行）
- Evidence / Verification：首版源码 `d4f8e7b` + Flutter 编译修复 `36964a9` 已 push test；run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780) / #61 attempt1 三 job 全 success；2026-12-31 增量修订 `a52cc73` + 跨包可见性修复 `7328288`，run [52972187536](https://github.com/adb-shell/A-Shell-You/actions/runs/52972187536) / #63 attempt1 三 job 全 success，详见 [T-2026-12-31-002](../tasks/T-2026-12-31-002-call-mask-followup.md)

## Context / Problem

用户需要一种“通话样式”的全屏黑屏遮罩：PC 端在发起前导入圆形头像、填写通话名称并选择样式；开启后 Android 手机看到的是纯黑背景、圆形头像、名称与固定状态文字，而 PC 控制端仍能看到并操作遮罩下方的真实画面。PC 端入口要求为一个按钮打开设置面板，旧整屏黑屏与上半屏遮罩继续保留。

现有整屏黑屏有两种实现：

- 无障碍路径：`TYPE_ACCESSIBILITY_OVERLAY` + 黑色 View alpha 248 + Rust raw 帧近似恢复。它不是采集排除，头像与文字等不透明区域会彻底遮住采集像素，无法在 PC 端无损还原。
- ADB Shell 路径：`AdbPrivacyOverlay` 创建的 `SurfaceControl` 黑层已经通过 Android 12+ `setSkipScreenshot` 与 Android 11 `WINDOW_TYPE_DONT_SCREENSHOT` 排除采集，PC 可继续看到底层画面。

因此完整需求只能由 ADB Shell 路径满足；纯无障碍路径只能做近似还原，不能宣称 PC 底层完整保留。2026-12-31 增量修订按用户要求实现无障碍通道：PC 通过遮罩反推底色，头像/文字等不透明区域用开启前最后一帧干净画面补齐。

## Decision Drivers

- 手机端必须得到纯黑背景、圆形头像、名称与固定状态文字，不显示假按钮。
- PC 端必须继续看到并操作底层真实画面；不得用 `FLAG_SECURE`（采集会变黑）冒充采集排除。
- 不新增系统权限、外部二进制、字体文件、网络通道或落盘数据。
- 复用现有 ADB Shell 的授权、helper 租约、错误回执和单活动隐私层状态机。
- 旧 PC/旧 Android 混装时必须安全禁用或忽略，不崩溃。

## Decision

1. **PC 端入口与面板**：远程窗口顶部工具栏新增电话图标「通话遮罩」，点击打开右侧浮动面板。面板包含 Android 端预览、圆形头像导入、通话名称（1–16 字）、三套样式（来电式 `incoming` / 客服式 `service` / 极简式 `minimal`，默认客服式）、生效通道（ADB Shell / 无障碍）、开启/重新应用与关闭按钮。头像源文件上限 **5 MB**，PC 端居中裁圆并输出 ≤512×512 PNG（≤768 KiB）；名称去首尾空白、拒绝换行/控制字符。草稿只存在于当前会话内存。
2. **协议**：`RemoteAdbVideo`（`Misc.remote_adb_video = 41`）追加字段 26—34：`call_supported`、`call_state`、`call_error`、`call_style`、`call_name`、`call_avatar_png`、`acc_call_supported`、`acc_call_state`、`acc_call_error`；动作追加 `call_on / call_off / acc_call_on / acc_call_off`。`call_on` 与 `acc_call_on` 携带样式、名称与头像；其他动作与 Android 状态消息不得携带配置。与 `black_on/off`、`mask_on/off` 共用 `privacy_sequence` 和权限门；配置边界在 Rust 与 Android 两端双重校验。
3. **Android 渲染**：App 进程中的 `AdbCallMaskRenderer` 使用公开 Android Canvas/TextPaint/字体回退绘制透明底整屏 PNG，输出像素预算 ≤8 MP、单边 ≤4096、PNG ≤2 MiB；头像尺寸与解码预算有界。helper 不加载字体、不解释 peer 文本、不执行命令。
4. **ADB helper**：`AdbPrivacyOverlay` 扩展模式字节 2（通话）。复用 1×1 不透明黑层，再创建一张透明底通话 UI 图层；两层都使用 `excludeCapture`、Android 12+ `setSkipScreenshot`、Android 11 元数据与可选 `setTrustedOverlay`，层序高于黑层。旋转时黑层继续铺满，UI 层等比缩放居中。失败保持 fail-closed，不降级为 `FLAG_SECURE`。
5. **生命周期与互斥**：`LocalAdbPrivacy` 的单活动模式扩展为 `full / half / call`；同模式同配置幂等，异模式或 call 配置变更先停旧租约再启动新内容；关闭、最后订阅离开、ADB 断开/撤销、服务销毁、租约到期都清理两层。PC 端 `RemoteAdbMirror` 用真实 `callSupported/callState/callError` 管理 30 秒确认与状态，不与旧黑屏/半屏意图并存。
6. **无障碍路径**：`acc_call_on/off` 经 `LocalAdbManager.controlAccessibilityCallMask` 调用 `AccessibilityService`。App 渲染带 alpha 248 黑色背景的整屏覆盖位图并显示于 `TYPE_ACCESSIBILITY_OVERLAY`；同一覆盖图缩到原始采集分辨率后以 ARGB 像素传给原生 `pkg2230`（`setCallMaskOverlay`）。原生逐像素按 `C = U*(1-A) + C_overlay*A` 反推底色；alpha≥250 的头像/文字区域用开启前最近一帧干净 raw 帧补齐。该路径是近似恢复，不保证全屏无损；与 ADB/无障碍旧黑屏、半屏遮罩互斥。

## Scope, Non-goals and Invariants

- In scope：Android 普通远控会话的 PC 顶部入口与面板、头像/名称/样式草稿、字段41配置、App 渲染器、ADB helper 通话模式、状态与清理、文档与测试矩阵。
- Non-goals：不做真实语音通话或呼叫控制；不显示接听/挂断/静音按钮；不拦截本机触摸；不改变旧整屏黑屏/半屏遮罩/普通共享/无视/穿透采集合同；不宣称无障碍恢复无损；不落盘头像/名称；不改版本、签名、工作流与发布。
- Invariants：
  - Android 同一时间只允许一个隐私图层模式（full / half / call）。
  - 手机显示由 helper 合成，PC 采集源不包含黑层与 UI 层。
  - helper 仅接收固定模式字节和有界 PNG 像素；不接收任意命令、类名或字体路径。
  - 只读、未认证、无控制权限或已断开时不得保留孤儿图层。
  - 状态只来自 Android 真实回调。

## Alternatives Considered

| Option | Benefits | Costs/Risks | Disposition |
|---|---|---|---|
| A：无障碍 + 可选 alpha 反向恢复 | 无需 ADB | 头像/文字像素下无底层信息，无法满足 PC 完整底层；黑底区也只有近似恢复 | 不采用；仅保留禁用说明 |
| B：ADB 通话遮罩，App 渲染 PNG + helper 双图层 | 复用现有采集排除与租约，满足全部要求 | 依赖隐藏 API 与 OEM 行为，需要真机验证 | 采用 |
| C：PC 每次下发整屏渲染 PNG | helper 更简单 | 字体/DPI 无法匹配设备，控制端与手机样式易漂移，传输更大 | 不采用；由 Android App 进程按设备尺寸绘制 |
| D：把头像/文字直接放进现有 hint 图层 | 少一个图层 | 需要把 hint 扩展为整屏并改变旧白字逻辑；两模式清理更复杂 | 不采用；保持旧 hint 路径独立 |

## Consequences

### Positive

- 手机端以纯黑背景显示可选择的三套通话外观；PC 端保持底层画面可见、可操作。
- 复用现有 `LocalAdbPrivacy` 单活动状态机、helper 租约和 fail-closed 错误回执，无新增权限或外部资产。
- 协议只追加字段和动作，旧端可安全禁用/忽略。

### Negative / Technical Debt

- 仍受 Android 11+、隐藏 `SurfaceControl` API 与 OEM SurfaceFlinger 行为约束。
- 通话 UI 在旋转时仅等比适配，不重新排版文字；需要重新应用才能得到新方向排版。
- 单张 512×512 PNG 经 base64 通过本机 JNI 参数下发，启动路径有一次性内存/拷贝开销。

## Compatibility, Protocol, Data and Migration

- Old/new behavior：旧 Android 不返回 `callSupported`，新 PC 面板显示等待并禁用开启；旧 PC 忽略字段 26—31 与新动作；新 Android 对旧 PC 保持旧黑屏/半屏行为。
- Persisted/protocol/schema impact：无持久化 schema；字段 41 仅追加 26—31，字段号不复用；`call_avatar_png` 只在 `call_on` 出现。
- Rollback：还原本次源码与文档并重新构建即可；无数据迁移，旧黑屏/半屏字段与动作保持。

## Security, Privacy, Compliance and License

- Trust boundary / authorization / consent：只由已认证、normal、control 且非只读会话触发；字段41既有权限门与 `privacy_sequence` 保持。ADB helper 继续仅接受 shell/root UID，并由既有已激活内置 ADB 服务运行 APK 内代码。
- Data lifecycle：头像、名称、样式草稿仅驻留 PC 会话内存；Android 仅临时持有渲染 PNG/位图与 helper 图层，关闭/断开清理；不写日志内容、不落盘。
- Abuse/Privacy：通话遮罩只是显示层，不宣称防截屏、防取证或真实来电；无障碍限制在面板明确标注。
- License/provenance：无新第三方资产；`characters` 为 Flutter 既有传递依赖，本次改为直接依赖同一版本 `1.3.0`，不引入新包。

## Verification

- V0：源码/协议/边界/差异/括号/PNG 格式静态检查。
- V2：test 推送后单次 `Build-Clients-BT.yml`，`Platform=Both`、`BuildMode=常规编译`（Android aarch64 + Windows x64），结果见任务回执。
- V3/V4：真机矩阵 CM-01—CM-06：三套样式、头像/名称边界、PC 底层可见、与旧黑屏/半屏互斥、旋转、锁屏、断开/撤销/最后订阅清理、只读/未认证拒绝、多 PC 与 OEM。

## 2026-12-31 增量修订（T-2026-12-31-002）

- 头像源文件上限由 2 MB 提高到 5 MB；归一化输出仍为 ≤512×512 PNG、≤768 KiB。
- 修复自定义头像在 Android 端显示空白：`BitmapShader` 增加 `setLocalMatrix`，把头像缩放并平移到圆形区域，不再从画布原点外采样钳制边缘。
- 实现无障碍通话遮罩（`acc_call_on/off`，字段32—34）：覆盖位图 + 原生逐像素反推 + 开启前干净 raw 帧补齐不透明头像/文字区；`pkg2230` 在非遮罩状态缓存最近干净 raw 帧，并新增 `setCallMaskOverlay` / `clearCallMaskOverlay` / `configureCallMaskRestore` JNI。该路径与 ADB 通话遮罩、旧全屏黑屏/半屏遮罩互斥。
- 验证：V0 静态与新的双端云编译回执见 [任务](../tasks/T-2026-12-31-002-call-mask-followup.md)。

### 2026-12-31 再修订（T-2026-12-31-003）

- 无障碍 alpha 248 覆盖会在亮色底层上透出约 2.7% 内容，且 `ImageReader` RGBA 行 stride 对齐使原反推长度校验失败，PC 看到遮罩。ADB Shell 路径不受影响。
- **API 34+**：覆盖位图改为 alpha 255 不透明黑底；通过 `AccessibilityService.takeScreenshotOfWindow` 截取遮罩下方应用窗口（优先最大可见 `TYPE_APPLICATION` 窗口，过滤 `title=OpenWorldCallMask` 与同包名窗口），按 bounds 合成并以约 340ms 节奏经 `pushCallCleanFrame` 注入原生 `VIDEO_RAW`；`setCallCleanInjection(true)` 期间原生丢弃被遮罩的 MediaProjection raw 帧。PC 看到干净窗口截图而非遮罩，手机无透色。
- **API <34 回退**：保留 alpha 248 覆盖 + 原反推，但反推函数支持 `row_stride=buffer.len/height` 的 ImageReader 行对齐，修复 PC 因长度不匹配跳过反推的问题；图像尺寸不匹配时不写坏 clean 缓存并继续发帧。该回退仍有轻微透色，不能在旧系统上宣称无透色。
- 默认头像改用用户提供的人形占位图（`flutter/assets/default_call_avatar.png` 与 Android `assets/default_call_avatar.png`），PC 预览与 Android 渲染共用该源资产。
- 验证边界：takeScreenshotOfWindow 受系统限频（约 2–3fps），只取主应用窗口，状态栏/小键盘/小弹窗可能不完整；API<34 仍是近似恢复。源码 `228cb97` → `de37e05`（默认头像/显式 getter）→ `6a6ab09`（getBoundsInScreen）已 push test，run [52980414176](https://github.com/adb-shell/A-Shell-You/actions/runs/52980414176) / #66 attempt1 三 job 全 success，V2 PASS；前序 #64/#65 APK 失败均已修复；V3 真机未执行，见 [任务](../tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md)。

### 2026-12-31 再修订（T-2026-12-31-004）：PC 卡在最后一帧

- 现象：无障碍通话开启后 PC 不是黑屏，而是冻结在最后一帧，手机画面变化也不刷新。
- 根因1：`takeScreenshotOfWindow` 的 `HardwareBuffer` 经 `Bitmap.wrapHardwareBuffer` 得到 `Config.HARDWARE` 位图，`pushCleanWindowBitmap` 直接在软件 `Canvas` 上 `drawBitmap`，Android 抛 `Software rendering doesn't support hardware bitmaps`，被 `catch (_: Throwable)` 静默吞掉，注入帧从未送达 `VIDEO_RAW`；同时注入标志让 MediaProjection raw 帧被丢弃，PC 停在开启前最后一帧。
- 修复：绘制前对 `Bitmap.Config.HARDWARE` 执行 `copy(Bitmap.Config.ARGB_8888, false)` 转软件位图（与 Android CTS 相同做法），`finally` 回收副本；绘制异常改为 5s 限频 `Log.w`。
- 根因2（潜在）：`FrameRaw::take` 的 100ms 过期判断在约 340ms 截图节奏与低自适应帧率下会丢弃注入帧；注入期间（`name=="video" && CALL_CLEAN_INJECTION`）跳过过期判断，take 后仍 `release()` 清槽。
- 验证：源码 `945c4d6` 已 push test，run [52984022558](https://github.com/adb-shell/A-Shell-You/actions/runs/52984022558) / #67 attempt1（Both，常规编译）三 job 全 success，V2 PASS；V3 真机未执行，见 [任务](../tasks/T-2026-12-31-004-call-clean-frame-frozen.md)。

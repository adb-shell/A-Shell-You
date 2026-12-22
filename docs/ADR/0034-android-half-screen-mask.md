# ADR-0034: Android 上半屏黑屏遮罩（无障碍与 ADB Shell 双入口）

- Status：`accepted for implementation` / V0 + V2（run51108909873 #57三job success）
- Record Type：`contemporaneous`
- Decision Date：2026-12-23
- Recorded Date：2026-12-23
- Last Reviewed / Next Review：2026-12-23 / 首次正式双端构建与真机验收后
- Decision Owner：当前用户（产品所有者）
- Approvers：当前用户确认预览图与实施范围
- Security Reviewer：Codex 自审（约束审查，非独立安全认证）
- Release Reviewer：N/A — 未发布、未改版本、未上传 Release
- Scope：Windows 控制端 Android 远控侧栏、Android AccessibilityService、ADB Shell 隐私图层、字段41状态与远端原始帧恢复
- Related Task：T-2026-12-23-002
- Related Decision Log：D-042
- Related Baseline / Test Cases / External Asset IDs：[Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)、HM-01—HM-04；无新增外部资产
- Supersedes / Superseded By：`none`；补充 ADR-0023 的 ADB 隐私图层与 04_ANDROID_PIPELINE 的 blank 恢复合同
- Implementation State：source implemented / V0
- Evidence / Verification：V0 静态检查；源码`26b5426`推送test并包含于用户最新`3eda090`；[run51108909873](https://github.com/adb-shell/A-Shell-You/actions/runs/51108909873) #57 attempt1 Android Native/APK/Windows EXE全success，V2 PASS；V3/V4设备矩阵NOT_RUN

## Context / Problem

操作者需要在被控 Android 手机上只遮住上半屏（纯黑视觉、无任何文字），同时 Windows 控制端仍能看到遮罩下方的原画面。既有“开黑屏”是整屏近黑遮罩：无障碍路径用 `TYPE_ACCESSIBILITY_OVERLAY`、alpha 248 和 Rust raw-frame 恢复；ADB 路径用 shell 进程持有的非采集 `SurfaceControl` 图层并带三行白字。两者都不是“上半屏无文字”的形态。

用户已确认侧栏预览：无障碍栏和 ADB `Shell栏` 都在“关穿透”下方增加独立分隔线及 `开遮罩`（蓝）/`关遮罩`（红），两栏槽高由 `45×13×scale` 调整为 `45×15×scale`。需要同时保留既有整屏黑屏、忽略采集、穿透、投屏和只读/断线清理边界。

## Decision Drivers

- 遮挡必须在 Android 显示层发生，不能只在 PC 端叠黑。
- 两条入口都必须可用：无障碍路径不依赖 ADB；ADB 路径使用 ADB Shell 的原生根图层能力。
- PC 控制端仍需看见遮罩下方内容；ADB 路径可依赖既有非采集图层，无障碍路径必须与现有 raw-frame 恢复机制共存。
- 遮罩本身不得携带文字、图标或提示，不得吞掉触摸。
- 不新增系统权限、外部二进制或明文敏感数据；旧客户端/旧端点能力协商不得崩溃。

## Decision

1. **Windows 侧栏**：`DraggableMobileActions`（无障碍栏）和 `RemoteAdbSidebar`（ADB `Shell栏`）均按 15 行槽高布局，在穿透按钮组下方新增独立分隔线及 `开遮罩 / 关遮罩`。无障碍按钮经既有鼠标自定义命令通道发送 `wheelhalfmask`（Rust mask 13、endpoint mask 45）；ADB 按钮经字段41发送 `mask_on / mask_off`，并由 `RemoteAdbMirror` 的真实状态驱动启用态与30秒确认期限。
2. **无障碍实现**：`AccessibilityService` 持有独立的 `TYPE_ACCESSIBILITY_OVERLAY` 上半屏 `FrameLayout`，高度为当前完整显示高度的一半、从屏幕顶端覆盖，黑色背景 alpha 248、无子视图/文字、`FLAG_NOT_TOUCHABLE`，不修改亮度。服务重连/销毁、配置旋转时更新或移除。它与全屏 `开黑屏` 互斥：开启任一方会关闭另一方。`openworld_status.halfMask` 表示真实状态，内部 `is_end` 对 Rust 返回 `true/false/half`。Rust `pkg2230` 与兼容 `ffi` 仅对图像缓冲区前一半执行既有 3-bit 黑屏恢复，下半屏逐字节不动。该路径不是把图层从系统采集中排除，而是沿用本机近黑可见 + 远端恢复合同。
3. **ADB Shell 实现**：扩展 APK 内置 `AdbPrivacyOverlay` 启动协议，在模式字节上区分整屏（0）与上半屏（1）。上半屏模式不读取/绘制提示 PNG，只创建一个1×1不透明黑色 `SurfaceControl` buffer layer，以 `logicalWidth × (logicalHeight/2)` 矩阵铺满上半屏，继续使用 Android 11 `WINDOW_TYPE_DONT_SCREENSHOT` / Android 12+ `setSkipScreenshot` 和 `setTrustedOverlay`，旋转时按新高度/2重算。`LocalAdbPrivacy` 统一拥有 `full/half` 互斥模式：同模式幂等、异模式先停旧租约再启动新模式、按模式幂等关闭；断开、撤销、最后订阅离开仍统一清理。
4. **字段41扩展**：`RemoteAdbVideo` 追加 `mask_supported=23`、`mask_state=24`、`mask_error=25`，动作追加 `mask_on/mask_off`，与既有 `black_on/black_off` 共用单调 `privacy_sequence` 与 `privacy_supported` / 新 `mask_supported` 能力门。旧字段语义保持：整屏状态仍走 `privacy_state/privacy_error`，上半屏状态只走 `mask_state/mask_error`，Android 同一时间只发布一个活动模式；未知旧端字段被忽略。

## Scope, Non-goals and Invariants

- In scope：Android 真机/模拟器上的上半屏视觉遮挡、PC 原始帧恢复、两侧栏新按钮、ADB 整屏/半屏模式切换与状态同步、必要文档和测试矩阵。
- Non-goals：不把遮罩当作防截屏/DRM 安全边界；不绕过系统受保护内容；不改整屏黑屏白字内容与亮度方案；不改普通共享/无视/穿透采集链；不改账号、relay、ADB 配对/授权、版本、依赖或发布流程。
- Invariants：
  - Android 只允许一个隐私图层模式处于活动/切换；整屏与上半屏互斥。
  - 上半屏遮罩无文字、无触摸拦截；下半屏继续显示并可操作。
  - PC 正常视频在无障碍模式下只恢复上半屏；ADB 模式依赖非采集图层，不改变 PC 侧解码画面。
  - 只读、未认证、无控制权限、已断开或最后订阅离开时不得保留孤儿遮罩。
  - 状态只来自 Android 真实回调，不由按钮按下直接宣告成功。

## Alternatives Considered

| Option | Benefits | Costs/Risks | Disposition |
|---|---|---|---|
| A：无障碍上半屏也做完全排除采集的隐藏图层 | 可让手机每像素完全黑且 PC 原生可见 | 普通应用 AccessibilityService 无公开的 capture-exclusion API；改用 ADB/root 会破坏“无障碍不依赖 ADB”的要求 | 不采用；沿用 alpha248 + Rust 半幅恢复 |
| B：无障碍用 FLAG_SECURE 或第二个 ADB 图层 | 实现短 | FLAG_SECURE 会让采集区变黑而非露出底层；第二依赖/双图层会破坏权限边界或叠加变黑 | 不采用 |
| C：两条路径共用同一个 Android 隐私图层状态机但保留独立触发入口 | 互斥、状态清楚，避免重复压暗导致恢复失败 | 需扩展字段41和旧端能力判断 | 采用 |
| D：新增独立第二图层库并行保留整屏与半屏 | 概念独立 | 两层重叠时 raw 残差过低不可恢复，并增加资源生命周期 | 不采用 |

## Consequences

### Positive

- 两个侧栏提供一致的按钮位置与视觉；ADB 路径在 Android 11+ 上可得到排除采集的纯黑上半屏；PC 端继续显示完整底层画面。
- 无障碍路径复用已验证的采集恢复/清理/提示清理框架，不新增权限或外部资产。

### Negative / Technical Debt

- 无障碍路径受 8-bit 捕获与 alpha248 限制，手机上视觉为近黑（最大残差约 7/255），PC 恢复为近似原图，不是无损镜像；亮色细节/渐变可能有量化损失。此边界必须在真机验收中按目标 ROM 评估。
- ADB 路径依赖隐藏 `SurfaceControl` API 和 OEM SurfaceFlinger 行为；不同 ROM 的成功率、旋转动画与多屏行为需设备证据。
- 两套独立实现有相似隐私状态但不同传输通道，增加回归面。

### Risks

- 非采集 ADB 图层对辅助功能/录屏/系统截图的排除依赖平台行为；不能声称防止已控制设备或底层系统观察。
- 无障碍半屏与全屏快速切换时的过渡帧、旋转瞬间的遮罩边界和 raw 恢复可能产生短暂闪帧。
- 多 PC 的快速相反操作需按 `privacy_sequence` 串行化；UI 禁用仅是体验保护。

## Compatibility, Protocol, Data and Migration

- Old/new behavior：旧 PC 忽略字段23—25，仍通过17—19控制整屏黑屏；旧 Android 不返回 `maskSupported`，新 PC 的上半屏按钮禁用。无障碍新命令在旧端被忽略，需双端更新。
- Persisted/protocol/schema impact：无持久化 schema；字段41只追加 protobuf 字段，字段号23—25不复用；字段1—22含义保持。无障碍 `openworld_status` 仅追加 `halfMask`，`is_end` 内部返回值扩展 `half`，不改变外部 peer protobuf。
- Migration window：双端更新后启用；无数据库/配置迁移。回滚可移除两入口按钮、mask 动作/字段、半幅恢复和 `halfMaskOverlay`，旧整屏逻辑保持可用。

## Security, Privacy, Compliance and License

- Trust boundary / authorization / consent：遮罩只由已认证且非只读的远程控制会话或本机控件触发；ADB 动作同时过 `normal_session && control && privacy/mask_supported`，无新增公网端口或独立授权通道。ADB 遮罩由既有已激活 shell 服务内的 `app_process` 创建，不下载外部代码。
- Data lifecycle：不新增落盘数据、日志或外部二进制；错误/状态仅短字符串；断开/撤销/服务销毁清除图层。
- Abuse/Privacy：遮罩不是访问控制或反取证保证；无障碍 alpha248 恢复的上半屏仍会以近似像素送到控制端，符合“PC仍可见”的产品要求；用户手机实际显示为视觉黑屏。
- License/provenance：无新第三方资产；`SurfaceControl` 调用沿用本仓库已存在的 Android 隐藏 API 方案。

## Migration and Rollback Plan

- Safe abort point：在 `RemoteAdbVideo` 新字段与双入口均未发布的任何时点可撤回；字段号保留不复用。
- Code rollback：还原 `message.proto`、`remote_adb_video.rs`、`LocalAdbPrivacy`/`AdbPrivacyOverlay`/`LocalAdbManager`、`nZW...`/`DFm...`、`pkg2230.rs`/`ffi.rs`、`input_model.dart`、`overlay.dart`、`common.dart`、`remote_adb_mirror*.dart`、`remote_adb_sidebar.dart`、`model.dart` 及对应文档。
- Compatibility window：旧端不支持 mask 按钮时安全禁用/忽略；无需数据迁移。
- Irreversible operation：无。
- Rollback owner and verification：任务 owner；回退后回归整屏黑屏、普通视频/ADB镜像与旧协议字段17—19。

## Verification

- V0：源码/协议/命令链/差异/括号与静态检查；本文件与任务/测试矩阵同步。
- 2026-12-23 T003热修：T002重写`AdbPrivacyOverlay`时误改`setFormat`反射参数数量，导致ADB full/half均在stage3失败；恢复为基线`setFormat(int)`并完成反射签名审计，保留捕获排除必需步骤，可选trust/边界读取与错误提示增强。V0静态；需新构建与真机复测，见[T003](../tasks/T-2026-12-23-003-adb-private-overlay-fix.md)。
- V2：《编译验证需求》在 test 推送后单次 `Build-Clients-BT.yml`，`Platform=Both`、`BuildMode=常规编译`（Android aarch64 + Windows x64）。
- V3/V4：真机验证上半屏50%边界、无文字/触摸穿透、无障碍开启/关闭/旋转/与整屏切换/断服务清理、PC普通视频恢复与画质、ADB SurfaceControl 排除采集/旋转/整屏半屏切换/多PC/只读/断开、旧端兼容。当前全部 NOT_RUN；不得把 V0、旧构建或 HTTP204 当作设备通过。

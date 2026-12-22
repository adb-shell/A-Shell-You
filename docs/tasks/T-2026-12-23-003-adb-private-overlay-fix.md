# T-2026-12-23-003 · 修复 ADB 黑屏与上半屏遮罩无法开启

## Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-23-003 · 修复 ADB 黑屏与上半屏遮罩无法开启 |
| Status / T-State | verifying / T6（修复已写入，待提交/构建/真机） |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | Codex / openworld-flutter-engineer、openworld-android-engineer（跨域按 master 约束） |
| Created / Updated | 2026-12-23 |
| Source Branch / HEAD | test / 02c5717（origin/test 同步起点） |
| Initial Dirty State | tracked clean；`artifacts/` 未跟踪（本地预览/旧CI日志）保留 |
| Risk Level | medium（ADB Shell 隐藏 API、隐私图层） |
| Required Highest Verification | V2 正式云编译；V3 用户真机复测 |
| Related ADR / Task | [ADR-0034](../ADR/0034-android-half-screen-mask.md) · 修复[T002](T-2026-12-23-002-half-screen-mask.md)回归 |
| Related TEST_MATRIX IDs | HM-02、HM-03、HM-04 |

## T0. Authority

- 用户报告：无障碍功能正常；ADB `开黑屏/关黑屏` 无作用、无法开启，要求修复 ADB `开黑屏` 与 `开遮罩`，并确保开启后 PC 仍见底层内容。
- 授权：按当前会话延续的本地执行范围修复上述 Android/Flutter 文件、静态检查、Git 提交/推送 test 与云编译验证；不改版本/依赖/签名/main/发布，不操作设备或生产。

## T1/T2. Root Cause and Impact

- **源码确认的直接回归**：T002 重写 `AdbPrivacyOverlay.java` 时，把 `SurfaceControl.Builder#setFormat(int)` 的反射查找误写成 `getMethod("setFormat", int.class, int.class)`（黑色图层和提示图层各一处）。`Class.getMethod(String, Class<?>...)` 接受可变参数，因此 Java 编译与 Android APK 构建通过，但运行时抛 `NoSuchMethodException`，helper 在 stage3 输出 `OPENWORLD_OVERLAY_ERROR` 并退出，`full` 与新的 `half` 模式都到不了图层显示，PC 状态随后回到 error/超时。
- 无障碍路径不经过该 helper，故不受影响，与用户反馈一致。
- 连带风险：`setTrustedOverlay` 是增强触摸信任的可选步骤，不应因 ROM 权限差异中止整个遮罩创建；`Surface.lockCanvas(null)` 可改为显式 bounds 并检查返回值；ADB 隐私按钮不应依赖触摸优先状态 `adbPriority`，helper 只要求已验证的 Shell 连接。
- 影响文件：`AdbPrivacyOverlay.java`、`LocalAdbPrivacy.java`、`remote_adb_mirror.dart`、14_ADB_MIRROR/TEST_MATRIX/任务与记忆。协议字段/版本无变化。

## T3/T4. Fix and Confirmation

1. 将两处 `setFormat` 反射签名恢复为单个 `int.class`，并与 `7d6e1b1` 的所有 `getMethod` 签名逐项比对一致。
2. `setTrustedOverlay` 仅作 best-effort，失败不阻断非输入图层创建；保留 `setSkipScreenshot` / Android11 `WINDOW_TYPE_DONT_SCREENSHOT` 的采集排除为必需步骤，继续保证 PC 看到底层画面。
3. `lockCanvas` 使用明确 `Rect` 并拒绝 null Canvas；helper 输出行先 `trim()` 再匹配 READY/ERROR/OFF。
4. `canBlackOn`/`canMaskOn` 去除无关的 `adbPriority` 前置条件，仅保留 watching、协议能力、非只读及真实 phase。
5. 当 Android 回报新的 `privacyError/maskError` 时 PC 以 toast 显示具体失败原因，避免静默无效果。
- 确认：当前用户明确要求修复；属于上述报告的精确缺陷范围，无新协议/权限/外部资产。

## T5/T6. Verification

- 复核 `git show 7d6e1b1:...AdbPrivacyOverlay.java`：原始 `setFormat` 为单参数，T002 差异引入双参数，本次恢复。
- 反射签名审计：当前 helper 的 `getMethod` 名称/参数类型集合与修复前基线一致（仅新增可选 `Rect` API直接调用与 try/catch）。
- `git diff --check`、三文件括号平衡、源码差异与状态流静态检查通过（V0）；Android/Windows 正式构建与真机复测结果在回执中更新，V3 仍需用户安装后验证。

## T7/T8. Delivery

- 代码修复后提交推送 test（若云构建回执随后追加则单独记录）；保留用户并发的服务器配置历史与本地 `artifacts/` 不提交。
- 待真机确认：ADB 整屏黑/关、半屏遮罩/关、模式互换、PC 仍见底层；若 helper 仍报特定 API/OEM 错误，新的 toast 会给出实际错误供定位。

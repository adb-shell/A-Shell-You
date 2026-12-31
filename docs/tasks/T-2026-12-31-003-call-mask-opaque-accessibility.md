# T-2026-12-31-003 · 无障碍通话遮罩：不透明显示与 PC 原始画面

## 0. Task Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-31-003 · 无障碍通话遮罩：不透明显示与 PC 原始画面 |
| Status / T-State | complete / T8（V0 + V2 PASS；V3/V4 NOT_RUN） |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | Codex / openworld-master 协调；openworld-android-engineer |
| Created / Updated | 2026-12-31 |
| Source Branch / HEAD | test / a4a0d81 |
| Initial Dirty State | tracked clean；`artifacts/` 与用户 cleanup 日志未跟踪保留 |
| Risk Level | high（无障碍覆盖窗 + API34 逐窗口截屏 + 原生采集注入） |
| Required Highest Verification | V0 + V2 双端云编译；V3 真机（API34+ 与旧版）待验 |
| Related ADR / D-ID | [ADR-0035](../ADR/0035-android-adb-call-mask.md)（增量） |
| Related TEST_MATRIX IDs | CM-10、CM-11；回归 CM-07—09 |
| Change Event IDs | CE-20261231-T003-01（源码/文档）；构建回执另记 |

## T0. Authority and Root Cause

- 用户反馈：无障碍开启时 Android 仍能看到屏幕内容并透色；PC 看到的是遮罩画面而不是遮罩下面的原始画面；ADB Shell 路径正常。
- 根因1（透色）：无障碍覆盖位图使用 alpha 248 黑底，亮色底层仍有约 2.7% 透出。
- 根因2（PC 看到遮罩）：`ImageReader` RGBA_8888 每行可能带 stride 对齐，`buffer.len` 大于 `width*height*4`，原生反推函数严格长度校验失败而跳过；同时 alpha 248 方案在无 stride 处理下无法恢复。API34+ 即使修复 stride，alpha 255 也不能再靠单帧反推。
- 授权：延续本会话，修复两项无障碍问题、同步文档并重新推送 test、执行双端云编译。

## T1/T2. Solution

1. **API 34+（Android 14+）不透明覆盖 + 干净窗口截图注入**：
   - 无障碍覆盖位图黑底使用 alpha 255，Android 手机看到纯黑+头像+名称，无透色。
   - 通过 `AccessibilityService.takeScreenshotOfWindow(windowId, ...)` 仅截取遮罩下方的应用窗口（该 API 专为位于 accessibility overlay 下的窗口设计，截图不含 overlay 内容）；按窗口 bounds 合成到原始采集分辨率，约每 340ms 一帧。
   - 新增 `pkg2230` JNI `setCallCleanInjection(Boolean)` 与 `pushCallCleanFrame(IntArray, width, height)`：启用注入时原生丢弃被遮罩的 MediaProjection raw 帧，改用干净截图转 RGBA 更新 `VIDEO_RAW`，PC 因此看到遮罩下方原始应用内容而不是遮罩。
   - 窗口过滤：跳过 `title=OpenWorldCallMask` 的覆盖窗与同包名窗口；优先选择面积最大的可见 `TYPE_APPLICATION` 窗口；错误/无窗口时延迟重试。
2. **API < 34 回退**：
   - 保留 alpha 248 覆盖 + 原生逐像素反推 + 开启前干净 raw 帧补齐不透明头像/文字区。
   - 修复 `ImageReader` row stride：按 `row_stride = buffer.len / mask.height` 逐行应用遮罩，解决 PC 端因长度不匹配跳过反推而看到遮罩的问题；尺寸确实不匹配时不再写坏 clean 缓存，并继续发送帧。
3. **互斥/清理**：仍与 ADB 通话/旧全屏/半屏互斥；关闭、旋转、服务销毁停止截屏回调、关闭 `cleanInjection`、清除原生遮罩和覆盖窗。
4. **默认头像资产**：按用户提供的头像图新增 `flutter/assets/default_call_avatar.png` 与 Android `assets/default_call_avatar.png`；PC 默认预览使用 Flutter asset，Android `AdbCallMaskRenderer` 在未下发头像时读取同一 PNG，不再使用名称首字渐变默认图。`.gitignore` 增加两处源资产例外。

## T3/T4. Risks and Boundaries

- API34+ 干净窗口截图受系统 333ms 级限频，PC 在无障碍通话期间约为 2–3fps；只捕获主应用窗口，状态栏/小键盘/小尺寸弹窗可能不完整（在文档与 UI 中明确为近似）。
- API<34 仍为近似底色恢复，手机端有轻微透色（alpha248），PC 近似可见；不等同 API34+ 的无透色+干净窗口截屏。
- 不新增权限/资产/落盘；`takeScreenshotOfWindow` 使用现有 `canTakeScreenshot` 无障碍能力。

## T5. Change Record

- `AdbCallMaskRenderer.java`：`renderAccessibilityOverlay` 增加 backgroundAlpha 重载（248 回退 / 255 API34+）。
- `nZW99cdXQ0COhB2o.kt`：API34+ `startCallCleanCapture`/`captureCleanWindow`/`selectUnderlyingWindow`/`pushCleanWindowBitmap`；覆盖窗 `title=OpenWorldCallMask`；旋转/销毁清理。
- `pkg2230.kt`/`pkg2230.rs`：`setCallCleanInjection`、`pushCallCleanFrame`、`CALL_CLEAN_INJECTION`、`CALL_INJECTED_FRAME`；`process_raw_buffer` 注入期丢帧；反推函数支持 row stride。
- 文档/矩阵/记忆同步；其余 PC/ADB 逻辑不改。

## T6. Verification

- V0：静态括号/字符串平衡、接口名/协议链核对、diff check；默认头像 PNG 同时加入 Flutter 与 Android 源资产并配置 `.gitignore` 例外。
- V2：功能提交 `228cb97` → run 52977418191 / #64 Android Native、Windows EXE success，Android APK 因 Kotlin `bounds`/`isVisible` 未解析失败；加入默认头像并改用显式 getter 的 `de37e05` → run 52978986822 / #65 Native/Windows success，APK 因 `AccessibilityWindowInfo` 无 `getBounds` 失败；修复为 `getBoundsInScreen(Rect)` 的 `6a6ab09` → run [52980414176](https://github.com/adb-shell/A-Shell-You/actions/runs/52980414176) / #66 attempt1（ref=test，Both，常规编译，SHA `6a6ab09...`）Android Native `164037932979`、Android APK `164040270485`、Windows EXE `164037932633` 全 success，**V2 PASS**。
- V2 产物（临时测试签名，不发布）：`openworld-android-aarch64.apk`（38,974,898 bytes，sha256 `4267afa1d889c3617737eff63749820745f24579aaf18a9f7b5e5d72d2766472`）、`openworld-windows-x64.exe`（41,980,824 bytes，sha256 `25186553b113fd93760445c67e4410d3ded8bdf04aec73cda121031ac679e7a5`）、`openworld-windows-x64.zip`（49,820,577 bytes，sha256 `f52f01042b81f1f3a665885a00eb01121a38d671989d4f0fbbebf69680e62cef`）、`android-native-arm64-v8a`（11,513,489 bytes）及两端 build-info。
- V3：真机验证 API34+ 手机端无透色、PC 看到遮罩下应用窗口（非遮罩）、旋转/关闭/切 ADB/旧遮罩；API<34 验证回退路径 stride 修复。未执行。

## T7/T8. Delivery

- Git：功能提交 `228cb97`，默认头像/显式 getter 修复 `de37e05`，`getBoundsInScreen` 修复 `6a6ab09` 均已 push `origin/test`；回执提交与最终 HEAD 见 Git 观察。
- 验证边界：V0 静态 + V2 云编译 PASS；V3/V4 真机（API34+ 干净窗口采集/无透色、默认头像资产显示、回退 stride、跨通道互斥、OEM 限频/失败恢复）NOT_RUN。
- 未改 main/版本/正式签名/工作流/发布；未提交用户 cleanup 日志与 `artifacts/`。

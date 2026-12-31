# T-2026-12-31-004 · 无障碍通话遮罩：PC 卡在最后一帧

## 0. Task Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-31-004 · 无障碍通话遮罩：PC 卡在最后一帧 |
| Status / T-State | complete / T8（V0 + V2 PASS；V3 NOT_RUN） |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | openworld-android-engineer |
| Created / Updated | 2026-12-31 |
| Source Branch / HEAD | test / 3b9527b |
| Initial Dirty State | tracked clean；仅用户 cleanup 日志未跟踪 |
| Risk Level | medium（仅 Kotlin 帧转换 + 原生取帧超时放宽） |
| Required Highest Verification | V0 静态 + V2 双端云编译；V3 真机待验 |
| Related ADR / D-ID | [ADR-0035](../ADR/0035-android-adb-call-mask.md)（增量） |
| Related TEST_MATRIX IDs | CM-12；回归 CM-10 |
| Change Event IDs | CE-20261231-T004-01 |

## T0. Authority and Root Cause

- 用户反馈：无障碍版开启电话遮罩后，PC 画面不是黑色，但卡在最后一帧；手机画面继续变化时 PC 仍不刷新。ADB Shell 通道正常。
- 根因1（主因）：`captureCleanWindow.onSuccess` 用 `Bitmap.wrapHardwareBuffer` 拿到 `Config.HARDWARE` 位图后，直接传给 `pushCleanWindowBitmap`，后者在**软件 Canvas**（`Bitmap.createBitmap(..., ARGB_8888)`）上 `drawBitmap` 硬件位图。Android 会抛 `IllegalArgumentException: Software rendering doesn't support hardware bitmaps`（`getPixels` 也不支持 HARDWARE），异常被 `catch (_: Throwable)` 吞掉，于是每一帧都在绘制前失败，`pushCallCleanFrame` 从未被调用；同时 `CALL_CLEAN_INJECTION=true` 让原生丢弃 MediaProjection raw 帧，PC 只能停在开启遮罩前的最后一帧。
- 根因2（潜在）：原生 `FrameRaw::take` 对 `VIDEO_RAW` 有 100ms 超时；干净窗口截图约 340ms 才更新一次，若视频循环因自适应帧率降到 10fps 以下（轮询间隔 >100ms），注入帧会被判为过期而跳过，同样表现为卡帧。注入期间该超时不应生效。

## T1/T2. Solution

1. `pushCleanWindowBitmap`：若传入位图 `config == Bitmap.Config.HARDWARE`，先 `bitmap.copy(Bitmap.Config.ARGB_8888, false)` 转成软件位图再 `Canvas.drawBitmap`，`finally` 中回收软件副本；异常改为限频（5s）`Log.w("InputService", "pushCleanWindowBitmap failed", e)`，不再静默吞掉。
2. 原生 `FrameRaw::take`：当 `name == "video"` 且 `CALL_CLEAN_INJECTION` 为真时跳过 `last_update.elapsed() > timeout` 的过期判断；`release()` 仍在 take 时清空槽位，不会重复发送旧帧。`process_raw_buffer` 在注入期仍直接返回。

## T3/T4. Risks and Boundaries

- 无新增权限/资产/协议/持久化；仅 API34+ 路径位图类型转换，API<34 路径不变。
- 硬件位图转软件位图有一次约 1 帧大小的拷贝开销，发生在主线程 handler，约 2–3fps，可接受。
- 仍受限：takeScreenshotOfWindow 约 333ms 限频（PC 约 2–3fps），只截主应用窗口。

## T5. Change Record

- `flutter/android/app/src/main/kotlin/com/openworld/me/nZW99cdXQ0COhB2o.kt`：`pushCleanWindowBitmap` HARDWARE→ARGB_8888 转换 + 限频错误日志；新增 `lastCleanCaptureErrorLogAt`。
- `libs/scrap/src/android/pkg2230.rs`：`FrameRaw::take` 注入期跳过 100ms 过期判断。
- 文档/矩阵/记忆同步。

## T6. Verification

- V0：Kotlin/Rust 括号与字符串平衡、关键字面量（`Bitmap.Config.HARDWARE`、`bitmap.copy(Bitmap.Config.ARGB_8888, false)`、`injected_video` 判断）及 `git diff --check` 通过。
- V2：功能提交 `945c4d6` 已 push test，触发 `Build-Clients-BT.yml` → run [52984022558](https://github.com/adb-shell/A-Shell-You/actions/runs/52984022558) / #67 attempt1（ref=test，Platform=Both，BuildMode=常规编译，SHA `945c4d6292bc398b719f657009810a309d41713d`）：Android Native `164049936956`、Android APK `164052078928`、Windows EXE `164049936557` 三 job 全 success，**V2 PASS**。
- V2 产物（临时测试签名，不发布）：`openworld-android-aarch64.apk`（38,975,173 bytes，sha256 `fa7c7087c14f7656c992c3cd4d8374fa490f13ceae2e3952ced4818bf490910c`）、`openworld-windows-x64.exe`（41,980,824 bytes，sha256 `f4145874a0aabba83222c548800ee786f0bda3bb5160ecef27368b3706d51cdf`）、`openworld-windows-x64.zip`（49,820,593 bytes，sha256 `840d1999470e595cbed060c4b829fa563642d3a63535b8ed4f3bb658c90c61db`）、`android-native-arm64-v8a`（11,513,273 bytes，sha256 `c698f169e9afdbcff8d9f32e9db2bb58877733a9848b937052c542fe76f36d7e`）。
- V3：真机 API34+ 无障碍开启后 PC 随手机画面刷新（约 2–3fps）、关闭/旋转/切 ADB 正常。未执行。

## T7/T8. Delivery

- Git：功能/文档提交 `945c4d6292bc398b719f657009810a309d41713d` 已 push `origin/test`；回执提交与最终 HEAD 见 Git 观察。
- 验证边界：V0 静态 + V2 双端云编译 PASS；V3 真机（API34+ 无障碍通话开启后 PC 随手机画面以约 2–3fps 刷新、低帧率下不丢注入帧、关闭/旋转/切 ADB 正常）NOT_RUN。
- 未改 main/版本/正式签名/工作流/发布；未提交用户 cleanup 日志与 `artifacts/`。

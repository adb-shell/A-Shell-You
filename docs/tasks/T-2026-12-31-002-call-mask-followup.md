# T-2026-12-31-002 · 通话遮罩增量：5 MB 头像、空白头像修复、无障碍近似还原

## 0. Task Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-31-002 · 通话遮罩增量：5 MB 头像、空白头像修复、无障碍近似还原 |
| Status / T-State | complete / T8（V0 + V2 PASS；V3/V4 NOT_RUN） |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | Codex / openworld-master 协调；openworld-android-engineer、openworld-flutter-engineer |
| Created / Updated | 2026-12-31 |
| Source Branch / HEAD | test / 7522a31（origin/test 同步起点） |
| Baseline ID | OW-BL-2026-11-21-956ecf4-embedded-adb-worktree（历史参考） |
| Initial Dirty State | tracked clean；`artifacts/` 与用户生成的 `scripts/OpenWorld-cleanup-*.log` 未跟踪，保留不提交 |
| Risk Level | medium（新增无障碍覆盖层、原生遮罩反推、额外 JNI 配置） |
| Required Highest Verification | V0 静态 + V2 双端正式云编译；V3 真机待验 |
| Related ADR / D-ID | [ADR-0035](../ADR/0035-android-adb-call-mask.md) / D-043（增量） |
| Related TEST_MATRIX IDs | CM-01—CM-09 |
| Change Event IDs | CE-20261231-T002-01（源码/文档）；构建回执另记 |

## T0. Authority and Baseline

- 用户原话：`1.解决限制2M的问题，增加到5M。 2.解决上传图片并使用时，安卓却一直显示空白的问题。 3.适配无障碍模式，尽量能够让pc看到还原画面。`
- 授权：延续本会话已建立的任务范围，实施上述三项修改、同步文档与测试，并重新提交推送 `test`、执行双端云编译。
- 禁止：不改 main/版本/签名/工作流/发布，不操作生产/secret，不纳入未跟踪日志与预览。

## T1/T2. Requirements and Impact

1. **头像源上限 5 MB**：`CallMaskConfig.maxAvatarSourceBytes` 改为 `5 * 1024 * 1024`，面板提示与报错同步；归一化 512×512 PNG（≤768 KiB）边界保持。
2. **修复头像空白**：`AdbCallMaskRenderer.drawAvatar` 的 `BitmapShader` 未设置本地矩阵，画布圆心位于屏幕中部而 shader 默认从 (0,0) 取样，导致圆形区域只采到边缘/透明像素。修复为 `setScale` 到直径并 `postTranslate(cx-radius, cy-radius)`。
3. **无障碍通话遮罩**：
   - PC 面板通道可选择 ADB Shell / 无障碍；无障碍通道发送 `acc_call_on/acc_call_off`（字段41，配置同 `call_on`），状态/错误走 `acc_call_supported/acc_call_state/acc_call_error`（字段32—34）。
   - `LocalAdbManager.controlAccessibilityCallMask` 停止 ADB 隐私层后调用 `nZW99cdXQ0COhB2o.setAccessibilityCallMask`；ADB 隐私开始或 `stop_all` 时停止无障碍通话层。
   - `nZW` 用 `AdbCallMaskRenderer.renderAccessibilityOverlay` 渲染 alpha 248 黑底 + 通话 UI 的整屏 Bitmap，显示于 `TYPE_ACCESSIBILITY_OVERLAY` 的 `ImageView`；缩到原始采集分辨率后以 ARGB 像素传给原生；旋转 350ms 后按新几何重渲染。与旧全屏黑屏/半屏互斥，销毁/失效清理。
   - `pkg2230` 增加 `setCallMaskOverlay`、`clearCallMaskOverlay`、`configureCallMaskRestore` JNI；正常无遮罩时缓存最近干净 raw 帧；通话遮罩激活时逐像素用 `U=(C-A*Cov)/(1-A)` 反推底色，alpha≥250 的头像/文字区用干净帧补齐。采集尺寸不匹配时跳过缓存并继续发送帧，避免卡流。
   - `LocalAdbPrivacy.publishAccessibilityCallState` 复用 `LocalAdbPrivacy_state` 原生回调，模式 `acc_call` 更新 Hub 状态并清除其他隐私模式状态。
4. **兼容/约束**：旧端 `acc_call_supported=false` 时禁用/忽略；配置字段仅允许在 `call_on/acc_call_on`；`privacy_sequence` 跨 ADB/无障碍调用/黑屏/半屏共享；无新增权限/资产/落盘。

## T3/T4. Design Confirmation

- 认证用户确认三项需求；不扩大范围。
- 无障碍方案明确为近似恢复：背景区反推、UI 不透明区使用开启前最近干净帧，不宣称无损；如无 MediaProjection 帧或尺寸不匹配，保持原始帧流并显示近似结果。
- ADR-0035 已追加 2026-12-31 增量修订。

## T5. Change Record

- `flutter/lib/desktop/adb/call_mask_config.dart`、`widgets/call_mask_panel.dart`：5 MB 上限、通道选择、状态/错误/预览与开启路由。
- `flutter/lib/desktop/adb/remote_adb_mirror.dart`：无障碍通话状态/超时/动作与跨通道意图互斥。
- `libs/hbb_common/protos/message.proto`、`src/remote_adb_video.rs`：字段32—34、`acc_call_on/off`、JNI `controlAccessibilityCallMask`、状态 Hub 互斥。
- `flutter/android/app/src/main/java/com/openworld/me/localadb/AdbCallMaskRenderer.java`：shader 矩阵修复、公开无障碍覆盖位图渲染。
- `LocalAdbPrivacy.java` / `LocalAdbManager.java` / `local-adb.pro`：发布无障碍状态、启停跨通道互斥、R8 keep。
- `nZW99cdXQ0COhB2o.kt`、`pkg2230.kt`、`libs/scrap/src/android/pkg2230.rs`：无障碍覆盖层、原生遮罩 JNI、干净帧缓存与逐像素反推。
- 文档/矩阵/记忆同步。

## T6. Verification

- V0：括号/控制字符/协议字段26—34唯一性、Rust/Java/Kotlin/Dart 调用链标记、5 MB 上限、`BitmapShader.setLocalMatrix`、`configureCallMaskRestore/setCallMaskOverlay`、ADR/矩阵/记忆同步静态检查通过；`git diff --check` 通过。
- V2：功能提交 `a52cc73` → 首轮 run [52970793305](https://github.com/adb-shell/A-Shell-You/actions/runs/52970793305) / #62 attempt1 的 Android Native 与 Windows EXE success，Android APK 在 Kotlin 编译报 `LocalAdbPrivacy` 为 package-private（跨包访问）；修复提交 `7328288` 将类改为 public 后重跑 run [52972187536](https://github.com/adb-shell/A-Shell-You/actions/runs/52972187536) / #63 attempt1（ref=test，Platform=Both，BuildMode=常规编译，SHA `73282885...`）Android Native `164010636826`、Android APK `164012682888`、Windows EXE `164010637191` 三 job 全部 success，**V2 PASS**。
- V2 产物（临时测试签名，不发布）：`openworld-android-aarch64.apk`（38,925,691 bytes，sha256 `0670104db3babf0f179e9c70b5f2036fa22de7ed3327bd80db1d5828caa693b1`）、`openworld-windows-x64.exe`（41,957,784 bytes，sha256 `d4f91e6c4f05969ffab1fd6a50353ea252266ad662f10805300c67125d7541c8`）、`openworld-windows-x64.zip`（49,798,114 bytes，sha256 `a242e759fb98c43d5f850d761d9661d3dffa956869a7976d724b128c8acbfa6d`）、`android-native-arm64-v8a`（11,511,640 bytes）及两端 build-info；两端 build-info 记录 SHA `73282885...`、Rust `1.75.0`、Flutter `3.24.5`、常规编译、临时测试签名。
- V3/V4：真机待验（头像大图 2–5 MB、自定义头像显示、无障碍通道近似还原、通道互斥/旋转/断线清理/OEM）。

## T7/T8. Documentation and Delivery

- 已同步 ADR-0035、`docs/ADR/README.md`、`14_ADB_MIRROR.md`、`10_SECURITY_MODEL.md`、`02_SOURCE_MAP.md`、`TEST_MATRIX.md`、`.codex` 记忆。
- Git：功能/文档提交 `a52cc738e1d470ce1d263c691a401bebec89f396`，编译修复 `73282885e74eebcc3ee611d7742854d4383887ef`，均已 push `origin/test`；回执提交及最终 HEAD 见 Git 观察。
- 验证边界：V0 静态 + V2 云编译 PASS；V3/V4（5 MB 大图实机、自定义头像显示、无障碍近似还原画质、双通道/旧遮罩互斥、旋转、OEM）NOT_RUN。
- 未改 main/版本/正式签名/工作流/发布；未提交用户 cleanup 日志与 `artifacts/`。

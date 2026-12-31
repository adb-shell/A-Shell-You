# T-2026-12-31-001 · Android ADB 通话遮罩（头像 / 名称 / 三套样式）

## 0. Task Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-31-001 · Android ADB 通话遮罩（头像 / 名称 / 三套样式） |
| Status / T-State | complete / T8（V0 + V2 PASS；V3/V4 NOT_RUN） |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | Codex / openworld-master（协调）；openworld-flutter-engineer、openworld-android-engineer |
| Domain Owners | Flutter 面板/模型/工具栏、Android 渲染与 ADB helper、Rust 字段41、文档/矩阵/记忆 |
| Security Reviewer | Codex 自审（约束审查，非独立认证） |
| Release Owner | N/A — 不发布、不改版本/签名；仅触发既有测试构建工作流 |
| Created / Updated | 2026-12-31 |
| Source Branch / HEAD | test / 05c29b1（origin/test 同步起点） |
| Baseline ID | OW-BL-2026-11-21-956ecf4-embedded-adb-worktree（历史参考；实际以 HEAD + 本任务 diff 为准） |
| Initial Dirty State / Existing User Changes | tracked clean；未跟踪 `artifacts/` 保留（含本任务预览） |
| Risk Level | medium（字段41新配置、ADB helper 隐藏 API、额外隐私图层） |
| Required Highest Verification | V0 静态 + V2 双端正式云编译；V3 真机矩阵待用户设备 |
| Related ADR / D-ID | [ADR-0035](../ADR/0035-android-adb-call-mask.md) / D-043 |
| Related TEST_MATRIX IDs | CM-01—CM-06；回归 HM-02/03/04、ADB-M02/M21/M25/M28/M29 |
| Related External Asset IDs | N/A — 无新增或替换外部资产 |
| Project State Revision | STATE-20261231-001 |
| Current Work Registry Revision | WORK-20261231-001 |
| Change Event IDs | CE-20261231-T001-01（源码/文档）；构建回执另记 |

## T0. Authority and Baseline

- Session Recovery Record：已读 `PROJECT_START_HERE.md`、`.codex/AI_RULES.md`、`PROJECT_STATE.md`、`CURRENT_WORK.md`、任务协议、Flutter/Android/Master Skills 与当前源码；`test / 05c29b1`，本地/远端一致，tracked clean，`artifacts/` 未跟踪保留。
- Task type：跨 Flutter UI/模型、Android Java、Rust 协议、文档与构建的完整功能实现。
- Exact authorized outcome：按用户确认的预览与方案实现 ADB Shell 通话遮罩——PC 顶部按钮打开设置面板，可导入圆形头像、填写 1–16 字名称、选择来电式/客服式/极简式（默认客服式）；开启后 Android 显示纯黑底 + 头像 + 名称 + 固定状态文字，PC 仍看完整底层画面；无障碍通道只做禁用说明；旧黑屏/半屏保留且互斥。
- Authorized edits/actions：C2 上述代码、协议、依赖声明（仅将既有传递依赖 `characters` 设为直接依赖）、文档/任务/矩阵/记忆；C3 `test` 分支 commit/push origin/test；C3 单次 `Build-Clients-BT.yml` workflow_dispatch（ref=test，Platform=Both，BuildMode=常规编译），并读取运行结果。
- Explicitly forbidden：不合 main、不改版本/签名/发布、不执行本地产品 build/test/analyze/codegen、不操作设备/生产/secret、不删除用户文件、不改工作流、不强推、不二次/重复编排（除非本轮修复后用户另行授权）。
- Current permission ceiling：C2 + C3 子集（test Git 写、单次云构建）。
- Non-goals：真实语音通话、假接听/挂断按钮、触摸拦截、无障碍通话实验入口、像素级真机兼容宣称。
- Stop conditions：云编译失败或发现范围外高风险边界时回到分析/修复；不擅自扩大权限。
- Worktree conflicts/protection plan：只暂存本次产品/文档路径；不纳入 `artifacts/`；保留用户既有未跟踪文件。

### Confirmation Record

| Level / Action Class | Applicable | Authorized By / Time | Exact Scope | Still Forbidden | Reconfirmation Trigger |
|---|---|---|---|---|---|
| C0 observe | Yes | 当前用户 / 2026-12-31 | 源码、Git、文档只读检查 | 外部资产 | 非任务范围 |
| C1 docs/rules | Yes | 当前用户 / 2026-12-31 | 任务、ADR、领域文档、TEST_MATRIX、记忆 | 无关规则重写 | 改治理制度 |
| C2 code | Yes | 当前用户 / 2026-12-31（“好的，就这么做”） | 已确认预览与推荐 ADB 主方案；三套样式、默认客服式、2 MB/512、16 字、无假按钮/不拦截触摸、无障碍仅说明 | 新权限/新外部资产/无障碍实验实现 | 扩大设计或权限面 |
| C3 Git write | Yes | 当前用户 / 2026-12-31（“改好推送github”） | test 分支 commit/push origin/test | 其他分支/main/强推 | 需要 rebase/force |
| C3 cloud build | Yes | 当前用户 / 2026-12-31（“执行双端编译”） | `Build-Clients-BT.yml` Both/常规编译，读取结果与回执 | 发布、改用其他 workflow、重复编排 | 首次失败后重试或改参数 |
| C3 delete/move | No | — | — | 删除/移动用户文件 | 用户另行明确 |
| C3 version/sign/release | No | — | — | 版本、正式签名、Release | 用户另行明确 |
| C3 production/secret | No | — | — | 生产/凭据输出 | 用户另行明确 |

## T1. Requirements

### Problem and Current Behavior

- 背景：现有 ADB 整屏黑屏仅有白字提示；无障碍整屏黑屏使用 alpha 248 近似恢复，无法在头像/文字遮挡下保留 PC 底层。
- Current observable behavior：PC 无通话遮罩面板；字段41只有 `black_on/off`、`mask_on/off` 与字段17—25；ADB helper 只有 full/half 模式。
- Expected observable behavior：PC 顶栏电话按钮打开通话遮罩面板；草稿经真实状态驱动；开启后 Android 显示三套样式之一，PC 的 H.264/截图继续看到底层；关闭/断开/模式切换清理干净；旧端安全禁用/忽略。
- Affected versions/platforms：Windows 控制端（Flutter）+ Android 11+ 被控端（ADB Shell）；字段41向后兼容。

### Acceptance Criteria

1. PC `RemoteToolbar` 在 Android 普通会话显示电话按钮，打开 session-scoped `CallMaskPanel`；面板支持头像选择/恢复默认、1–16 字名称、三套样式（默认 `service`）、通道说明、开启/重新应用/关闭与真实状态/错误展示。
2. 头像导入限制源文件 ≤2 MB、居中裁圆输出 512×512 PNG（超过 768 KiB 时降为 384×384），默认头像由名称首字符生成；不落盘草稿。
3. 字段41追加 26—31 与 `call_on/call_off`；Rust/Android 双重边界校验；与现有隐私动作共用 `privacy_sequence`；旧端安全忽略/禁用。
4. Android App 进程 `AdbCallMaskRenderer` 按设备逻辑尺寸绘制三套透明底 PNG；helper 全屏创建黑层 + UI 层，两层均排除采集；失败 fail-closed，不降级 `FLAG_SECURE`。
5. 单一活动隐私层 `full/half/call`；call 配置变更在旧租约结束后应用；关闭/租约/断线/撤销/最后订阅离开/销毁清理全部图层；旋转等比适配。
6. 无障碍选项在面板显示禁用说明，不新增无障碍通话入口。
7. 文档/ADR/TEST_MATRIX/记忆同步；V0 静态检查通过；test 提交推送；单次双端云编译结果记录。

### Assumptions and Unknowns

- Assumptions：Android 11+ 设备遵循现有 ADB 隐私图层的 `SKIP_SCREENSHOT` / `WINDOW_TYPE_DONT_SCREENSHOT` 语义；ADB Shell 能力已由现有 `LocalAdbManager` 验证。
- Unknowns and owner：OEM 对两张非采集 SurfaceControl 图层的合成/截图排除、旋转和 helper 内存行为需真机 V3 验证；owner 为发布/QA 流程。
- Questions requiring product decision：无新增；用户已确认推荐方案、默认客服式、三套保留、无障碍仅说明。

## T2. Impact Map

| Domain | Entry / Call Path | Files/Modules | Impact | Owner | Evidence Level |
|---|---|---|---|---|---|
| Flutter UI | 顶栏电话按钮 → `RemotePage` → `CallMaskPanel` | `flutter/lib/desktop/widgets/remote_toolbar.dart`, `remote_page.dart`, `widgets/call_mask_panel.dart` | 新面板、头像处理、样式/状态交互 | Flutter | 源码已写入 |
| Flutter ADB 模型 | 面板 → `RemoteAdbMirror.setCallMask` → `sessionGetCommon('adb_video')` | `flutter/lib/desktop/adb/remote_adb_mirror.dart`, `call_mask_config.dart` | call 状态/互斥/30 秒确认/1.5 MB 参数上限 | Flutter | 源码已写入 |
| Rust PC | `remote_adb_video::pc::controller` → 字段41 | `src/remote_adb_video.rs` | 解析/校验/base64 解码、能力门、poll、状态 | Rust | 源码已写入 |
| Rust Android | 字段41 dispatch → JNI → `LocalAdbManager.controlCallMask` | `src/remote_adb_video.rs` | call 状态、JNI 配置传递、互斥清零 | Rust/JNI | 源码已写入 |
| Android App 渲染 | `LocalAdbPrivacy.control` → `AdbCallMaskRenderer.render` | `.../localadb/AdbCallMaskRenderer.java`, `LocalAdbPrivacy.java` | 三套样式 PNG、默认头像、边界校验、call 模式 | Android | 源码已写入 |
| Android helper | `AdbPrivacyOverlay` 模式 2 | `.../localadb/AdbPrivacyOverlay.java`, `LocalAdbManager.java` | 黑层+UI层、采集排除、旋转、清理 | Android | 源码已写入 |
| Protocol | 字段41追加26—31 | `libs/hbb_common/protos/message.proto` | 只追加字段/动作 | Network/Protocol | 源码已写入 |
| 依赖/构建 | `characters` 既有传递依赖改直接声明 | `flutter/pubspec.yaml` | 不新增包版本；CI `pub get` 刷新分类 | Flutter | 源码已写入 |
| Security/Privacy | 权限门、输入边界、图层排除、不落盘 | 安全模型/ADR-0035 | 无新权限/端点；失败 fail-closed | Security | V0 自审；V4 未跑 |
| Documentation/Memory | 任务/ADR/领域/矩阵/记忆 | 见 T7 | 同步合同与回执 | Docs | 进行中 |

### Asset Classification

| Asset | Classification | Owner / Provenance | Impact |
|---|---|---|---|
| 上述 Flutter/Java/Rust/proto 文件 | active/tracked | 本仓库 | 修改 |
| `flutter/pubspec.yaml` | active/tracked | 本仓库 | 声明既有 `characters` 依赖 |
| `artifacts/call-mask-preview/` | local-only/untracked | 本任务预览 | 不提交 |
| Android/Windows 构建产物 | external/verification-required | 既有 CI | 本任务触发一次 |

### Compatibility Surface

- Protocol：字段1—25语义保持；追加26—31；`call_on` 之外禁止配置字段；旧端默认 `call_supported=false` / 忽略动作。
- Persisted：无落盘；草稿仅 PC 会话内存，Android 仅临时位图/PNG。
- Old/new：旧 Android 禁用按钮；旧 PC 忽略新字段；新 Android 保持旧 full/half。
- OS：ADB 通话遮罩仅 Android 11+，与现有 ADB 隐私能力同范围。

## T3. Design

### Recommended Design

- Summary：ADB Shell 主方案；PC 面板采集草稿并下发字段41；App 进程渲染透明底整屏 PNG；helper 在既有黑层上叠加第二张非采集 UI 图层；沿用单活动隐私状态机。
- Why：满足 PC 完整底层可见；复用既有权限/租约/清理；不引入无障碍近似恢复和 `FLAG_SECURE`。
- Cross-layer order：proto → Rust → Java 渲染/helper/manager → Flutter 模型/UI/工具栏 → 文档/矩阵/记忆 → 静态核验 → 提交/推送 → 双端云编译。
- Architecture invariants：同一时间一个隐私层；helper 只接收有界 PNG；状态只认真实回调；UI 不显示假按钮/不拦截触摸。
- Fail-open/fail-closed：配置/能力/权限非法直接拒绝；helper 创建失败保持 fail-closed，不静默退回另一实现。

### Alternatives

| Option | Benefits | Costs/Risks | Decision |
|---|---|---|---|
| 无障碍近似恢复 | 无 ADB 依赖 | 头像/文字下无底层信息，无法满足 PC 完整底层 | 不采用，仅面板说明 |
| PC 预渲染整屏 PNG | helper 简单 | 设备字体/DPI 不同、传输大 | 不采用；App 进程渲染 |
| 复用旧 hint 层 | 少一层 | 改变旧白字逻辑、清理复杂 | 不采用；独立 UI 层 |

### ADR Assessment

- New long-term decision required? Yes — 采集排除的双层通话遮罩合同。
- Related/conflicting ADRs：ADR-0023、ADR-0034；补充不替代。
- Proposed ADR status/owner：[ADR-0035](../ADR/0035-android-adb-call-mask.md) accepted for implementation / 当前用户。

### Migration and Rollback Before Change

- Safe abort point：提交前任意时点；`artifacts/` 不暂存。
- Rollback：还原本次源码/文档并重编；字段号26—31保留不复用；旧 full/half 实现不动。
- Compatibility window：双端更新启用；旧端禁用/忽略。
- Feature flag / kill switch：无新增持久开关；关闭按钮、privacy_sequence、helper 10 秒租约、断线/销毁清理。
- Irreversible operation：无。

## T4. Implementation Confirmation

```text
《操作确认》
- Requested action and target：按已确认预览与推荐方案实现 ADB Shell 通话遮罩（PC 面板/字段41/Android 渲染与 helper 图层），同步文档。
- Exact files/modules/environment：flutter/lib/desktop/{widgets,pages,adb}、flutter/pubspec.yaml、flutter/android/app/src/main/java/com/openworld/me/localadb/*、src/remote_adb_video.rs、libs/hbb_common/protos/message.proto、docs/任务/ADR/领域/矩阵/.codex；Windows 工作区 + GitHub Actions。
- Expected side effects：Android 侧新增通话遮罩隐私模式；PC 顶栏新增电话按钮与浮动面板；字段41追加字段；test 提交推送并单次双端构建。
- Stop boundary：不修改 main/版本/签名/工作流；不发布；不操作设备/生产/secret；不纳入 artifacts；不重复编排。
- Rollback：还原源码/文档并重装旧版；无持久数据迁移。
- Authorized by / time：当前用户 / 2026-12-31，确认“好的，就这么做，改好推送github并执行双端编译。”
```

## T5. Change Record

| Planned File | Actual File | Source of Truth / Generated | Behavior Difference | Existing User Change Protected |
|---|---|---|---|---|
| 字段41 | `libs/hbb_common/protos/message.proto` | source of truth | 追加 call 字段26—31与动作注释 | 字段1—25不动 |
| Rust | `src/remote_adb_video.rs` | tracked | Pc/Android call 配置、状态、JNI、互斥 | old black/mask 路径保持 |
| Android 渲染 | `flutter/android/app/src/main/java/com/openworld/me/localadb/AdbCallMaskRenderer.java` | 新增 tracked | 三套样式透明 PNG、头像裁切与默认头像 | — |
| Android 隐私 | `LocalAdbPrivacy.java`, `AdbPrivacyOverlay.java`, `LocalAdbManager.java`, `local-adb.pro` | tracked | call 模式、helper 双图层、清理、R8 keep | full/half 逻辑保持 |
| Flutter 模型 | `call_mask_config.dart`, `remote_adb_mirror.dart` | tracked | 配置模型、call 状态/超时/互斥 | 旧 black/mask 保持 |
| Flutter UI | `call_mask_panel.dart`, `remote_toolbar.dart`, `remote_page.dart` | tracked | 顶栏按钮、浮动面板、头像处理 | 旧工具栏项位置不变 |
| 依赖声明 | `flutter/pubspec.yaml` | tracked | 既有传递依赖 `characters` 改直接声明 | 不新增版本 |
| 文档/记忆 | 任务/ADR-0035/14_ADB_MIRROR/10_SECURITY_MODEL/02_SOURCE_MAP/TEST_MATRIX/.codex | tracked | 合同/验证/回执同步 | 保留历史正文 |

- Out-of-plan discoveries：首轮双端构建（run 52960224004 / #60）在 Flutter 编译阶段暴露两处类型错误：`remote_toolbar.dart` 未显式导入 `ValueListenable`、`call_mask_panel.dart` 的 `_ChannelRow` 跨类引用私有常量 `_text`。已在 `36964a9` 修复并重跑，Android Native/APK 与 Windows EXE 全部通过。
- Reconfirmation performed：无范围扩大；用户已明确确认推荐方案。
- Dependency/version/artifact changes：无新包/版本；`characters` 直接依赖声明。
- Generated output handling：proto 在构建时生成；未手改生成文件；`pubspec.lock` 由 CI `pub get` 刷新。
- Logical Change Event IDs：CE-20261231-T001-01（源码/文档）；CE-20261231-T001-02（构建修复与回执）。

## T6. Verification

| Level | Required | Executed | Result | Evidence / Notes |
|---|---|---|---|---|
| V0 静态 | Yes | 是（提交前） | PASS | `git diff --check`、Python 括号/字符串平衡检查、协议字段号 26—31 唯一性与动作注释、Rust/Java/Dart 调用链 token、`controlCallMask` R8 keep、`characters` 依赖声明核对；只读静态，不等于编译 |
| V1 lint/unit/analyzer | CI 内既有检查 | 随 V2 | 由构建覆盖 | 本地不执行 Flutter/Gradle/Cargo 产品命令 |
| V2 正式双端构建 | Yes | 是（修复后重跑一次） | PASS | run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780) / #61 attempt1，SHA `36964a90ebc7295b0866bcfa3a3cc2a9756b5c94`，ref=test，Platform=Both，BuildMode=常规编译；Android Native `163975761215`、Android APK `163977739429`、Windows EXE `163975761610` 全部 success。首轮 run [52960224004](https://github.com/adb-shell/A-Shell-You/actions/runs/52960224004) / #60 attempt1 的 Android Native success，APK/Windows 因上述两处 Flutter 类型错误失败，已由 `36964a9` 修复后重跑 |
| V3 真机 | 期望 | No | NOT_RUN | Android 11+ / OEM / Windows 成品矩阵 |
| V4 安全/集成 | 期望 | No | NOT_RUN | 只读/未认证/多 PC/断开 |

- V2 产物（GitHub Artifacts，测试签名，不发布）：`openworld-android-aarch64.apk`（38,921,935 bytes，sha256 `dcc1f7df6a9aab9e40570cc8ffd21f0594b9943296ee788e92b725a152cf936c`）、`openworld-windows-x64.exe`（41,944,984 bytes，sha256 `2cb8fcbd9f594abb3a95abeb06c1a8a42dbef43eb503e33bc5f70f5ed53c5d22`）、`openworld-windows-x64.zip`（49,796,029 bytes，sha256 `9741522777b8fa5259f245a341adda05e548a01267c806f2f71c7751a2dad5a3`）、`android-native-arm64-v8a`（11,509,078 bytes）、两端 build-info。两端 build-info 均记录 SHA `36964a90...`、Rust `1.75.0`、Flutter `3.24.5`、BuildMode 常规编译、临时测试签名；Windows `device-key-tests.json` 已生成。
- 首轮失败日志证据：Android APK job `163972855265` step 13 `Resolve Flutter dependencies and compile Release APK`，错误为 `remote_toolbar.dart:336 Type 'ValueListenable' not found` 与 `call_mask_panel.dart:754 Undefined name '_text'`；修复提交 `36964a9` 后重跑成功。

## T7. Documentation and Memory

- 已同步：ADR-0035、`docs/ADR/README.md`、`docs/AI_ENGINEERING/14_ADB_MIRROR.md`、`10_SECURITY_MODEL.md`、`02_SOURCE_MAP.md`、`TEST_MATRIX.md` CM-01—06、本任务与 `.codex` 记忆；无新外部资产，`EXTERNAL_ASSET_REGISTRY.md` N/A。

## T8. Delivery

- 源码提交：`d4f8e7b3a453fb3460143dbfc28f8d2463de4826`（功能与文档）→ `36964a90ebc7295b0866bcfa3a3cc2a9756b5c94`（Flutter 编译修复）已 push `origin/test`；回执提交及最终 HEAD 以 Git 观察为准。
- 双端构建：`Build-Clients-BT.yml` run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780)（#61 attempt1）completed/success，Android Native、Android APK、Windows EXE 三 job 全部 success；前序 #60 因两处 Flutter 类型错误失败，已修复后重跑，未重试/取消其他运行。
- 验证边界：V0 静态 + V2 云编译 PASS；V3 真机（双图层采集排除、三套样式、旋转、锁屏、多 PC、OEM）与 V4 安全/集成 NOT_RUN，不能用构建成功代替设备验收。
- 未改 main、版本、正式签名、工作流或发布；未操作设备/生产/secret；`artifacts/` 预览与本地 CI 日志不提交。

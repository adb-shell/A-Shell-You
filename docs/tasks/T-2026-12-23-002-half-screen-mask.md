# T-2026-12-23-002 · Android 上半屏黑屏遮罩（无障碍 + ADB Shell）

## 0. Task Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-23-002 · Android 上半屏黑屏遮罩（无障碍 + ADB Shell） |
| Status / T-State | complete / T8（V0+V2 PASS；V3/V4 NOT_RUN） |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | Codex / openworld-master（协调）；openworld-flutter-engineer、openworld-android-engineer、openworld-security-engineer |
| Domain Owners | Flutter/Android/Rust/Docs 同一Codex，跨域按master整合 |
| Security Reviewer | Codex自审（约束审查，非独立认证） |
| Release Owner | N/A — 未发布、未改版本/签名；仅获准触发现有云编译工作流 |
| Created / Updated | 2026-12-23 |
| Source Branch / HEAD | test / 7d6e1b1 |
| Baseline ID | OW-BL-2026-11-21-956ecf4-embedded-adb-worktree（历史参考，当前以HEAD+本任务diff为准） |
| Initial Dirty State / Existing User Changes | T001的Shell栏开验证位置、14_ADB_MIRROR及 `.codex` 记忆修改；未跟踪 `scripts/ci/ci.lnk` 与预览 `artifacts/` 保留 |
| Risk Level | medium（隐藏SurfaceControl API、无障碍采集恢复、隐私图层生命周期） |
| Required Highest Verification | V2（双端云编译）；V3真机矩阵未执行 |
| Related ADR / D-ID | [ADR-0034](../ADR/0034-android-half-screen-mask.md) / D-042；补充ADR-0023 |
| Related TEST_MATRIX IDs | HM-01—HM-04；回归 AND-05/08、ADB-M21/M28、FLT-04/05/06 |
| Related External Asset IDs | N/A — 无新增/替换外部资产 |
| Project State Revision | STATE-20261223-002 |
| Current Work Registry Revision | WORK-20261223-002 |
| Change Event IDs | CE-20261223-T002-01（源码/文档）；CE-20261223-T002-02（Git/云构建回执） |

## T0. Authority and Baseline

- Session Recovery Record：已读项目入口、AI_RULES、PROJECT_STATE、CURRENT_WORK及Flutter/Android/Security/Master Skill；工作区在test，HEAD `7d6e1b1`，存在T001已有修改和未跟踪预览/本地快捷方式，未覆盖/删除。
- Task type：跨Flutter/Android/Rust/协议的隐私遮罩新功能实现 + 文档同步 + 用户明确授权的Git/云编译。
- Exact authorized outcome：按用户已确认的预览，在无障碍栏与ADB `Shell栏` 的“关穿透”下方新增 `开遮罩/关遮罩`；开启后手机上半个屏幕为无文字黑色遮罩，PC控制端仍能看见遮罩下方内容；无障碍与ADB Shell各自实现。
- Authorized edits/actions：C2上述业务代码、必要文档/任务/记忆；C3在test分支commit/push远端test；C3单次GitHub Actions `Build-Clients-BT.yml`（Platform=Both，BuildMode=常规编译）。用户原话：“就是这样，开始修改代码，完成后再test分支提交并推送远端test，并执行双端编译的云ac工作流进行编译”。
- Explicitly forbidden：不合main、不改版本/依赖/签名/发布、不执行本地Cargo/Flutter/Gradle/Android/Windows产品build/test/analyze/codegen、不删除用户文件、不访问生产/secret、不推送其他分支、不重复编排或取消工作流。
- Current permission ceiling：C2 + C3子集（精确Git写与云工作流dispatch）。
- Non-goals：防截屏/DRM绕过、物理熄屏、改变整屏黑屏白字或亮度、普通共享/无视/穿透采集链路重写、账号/ADB配对权限变更。
- Stop conditions：编译失败或发现范围外高风险边界时回到分析/修复；不擅自扩大权限。
- Worktree conflicts/protection plan：只staged明确产品/文档路径；排除既有 `scripts/ci/ci.lnk` 和 `artifacts/` 预览产物；保留T001源码位置调整作为本预览的一部分。

### Confirmation Record

| Level / Action Class | Applicable | Authorized By / Time | Exact Scope | Still Forbidden | Reconfirmation Trigger |
|---|---|---|---|---|---|
| C0 observe | Yes | 当前用户/会话 | 源码、Git只读、静态/像素检查 | 修改外部资产 | 访问非任务范围 |
| C1 docs/rules | Yes | 当前用户/2026-12-23 | 本任务代码/合同/ADR/TEST_MATRIX/记忆 | 无关规则重写 | 改治理制度 |
| C2 code | Yes | 当前用户确认预览后/2026-12-23 | 双侧栏、半屏遮罩、状态/协议/清理 | 新权限/外部依赖 | 修改设计或权限面 |
| C3 Git write | Yes | 当前用户/2026-12-23 | test分支一次或必要回执commit/push到origin/test | 其他分支/强推/main | 需要rebase/force |
| C3 cloud build | Yes | 当前用户/2026-12-23 | `Build-Clients-BT.yml` Both/常规编译 | 发布、签名、其他workflow | 需重试/改变参数 |
| C3 delete/move | No | — | — | 删除/移动用户文件 | 用户另行明确 |
| C3 version/sign/release | No | — | — | 版本、正式签名、Release | 用户另行明确 |
| C3 production/secret | No | — | — | 生产/凭据操作 | 用户另行明确 |

## T1. Requirements

### Problem and Current Behavior

- 背景：既有“开黑屏”为整屏近黑，且无障碍/ADB路径的用户可见结果不同；用户要上半屏遮罩用于只遮上半屏、保留下半屏与PC可见性。
- Current observable behavior：两侧栏无 `开遮罩/关遮罩`；无障碍全屏近黑依赖alpha248与Rust整帧恢复；ADB全屏黑由`AdbPrivacyOverlay`模式0持有并显示白字提示，排除采集；字段41仅`black_on/off`与17—19状态。
- Expected observable behavior：两侧栏“关穿透”下方出现独立分隔线+蓝开遮罩/红关遮罩，槽高15行；开启后手机上半个屏幕黑色无文字、下半屏可操作；PC正常/ADB画面仍见上半屏原底层内容；关闭/断开/切模式清理正确。
- Affected versions/platforms：Windows控制端（Flutter/desktop）+ Android被控端；协议字段41向后兼容。

### Acceptance Criteria

1. `DraggableMobileActions`与`RemoteAdbSidebar`顺序、配色、15行槽高与预览一致；按钮位于穿透组下方、网址栏上方，独立分隔。
2. 无障碍开/关经`wheelhalfmask`完整跨Dart/Rust/JNI/MainService/AccessibilityService；顶层无文字黑色覆盖恰好上半屏，PC raw/截图帧仅上半区恢复，下半区不变，互斥与清理正确。
3. ADB开/关经字段41 `mask_on/off`与`LocalAdbPrivacy`模式`half`；helper仅创建排除采集的上半屏纯黑SurfaceControl、无提示层；PC ADB镜像仍见底层；整屏/半屏互斥、幂等、状态真实、断开/最后订阅清理。
4. 旧PC忽略新字段，旧Android不支持时`maskSupported=false`按钮禁用；不新增权限/外部资产/敏感日志。
5. 文档、ADR、TEST_MATRIX、任务与记忆同步；精确staged到test提交并推送origin/test；单次Both常规编译工作流dispatch受理，结果按实际回执记录。

### Assumptions and Unknowns

- Assumptions：无障碍路径沿用现有alpha248+gain36恢复合同，因此是视觉近黑/近似恢复，不是无损或防截屏；ADB helper与App同包升级；Android11+均有至少一项遮罩能力。
- Unknowns and owner：OEM/ROM对`TYPE_ACCESSIBILITY_OVERLAY`裁切与`SurfaceControl`隐藏API/旋转行为、极端亮暗画质由正式V3实测确认；owner为当前发布/QA流程。
- Questions requiring product/security decision：无新增；用户已批准预览与互斥的单一Android隐私图层方案。

## T2. Impact Map

| Domain | Entry / Call Path | Files/Modules | Impact | Owner | Evidence Level |
|---|---|---|---|---|---|
| Flutter无障碍 | 侧栏按钮→InputModel→sessionSendMouse→mask45 | `common/widgets/overlay.dart`, `common.dart`, `models/input_model.dart`, `models/model.dart` | 新增开/关遮罩与15行高度，解析halfMask状态；无新timer/controller | Flutter | verified源码/V0 |
| Rust/FFI | `session_send_mouse`→pkg2230/ffi→`half_mask`；raw恢复上半区 | `src/common.rs`, `src/flutter_ffi.rs`, `libs/scrap/src/android/{pkg2230,ffi}.rs`, `src/server/connection.rs` | 新mask13/45；仅前一半恢复；openworld_status字段透传 | Rust | verified源码/V0 |
| Android无障碍 | MainService分支→setHalfMaskEnabled；DFm状态/is_end | `nZW99cdXQ0COhB2o.kt`, `DFm8Y8iMScvB2YDw.kt` | 独立非触摸上层View、旋转/清理、与整屏互斥 | Android | verified源码/V0 |
| Flutter ADB | Shell栏按钮→RemoteAdbMirror.setMask→字段41 | `remote_adb_sidebar.dart`, `remote_adb_mirror.dart` | 新开关、mask状态、30s确认、与整屏意图互斥；真实phase驱动红/蓝启用 | Flutter | verified源码/V0 |
| Rust协议/媒体 | 字段41动作与能力/状态 | `libs/hbb_common/protos/message.proto`, `src/remote_adb_video.rs` | 追加字段23—25/动作/共用privacy_sequence；Android→PC状态与旧端兼容 | Rust/协议 | verified源码/V0 |
| Android ADB | LocalAdbManager→LocalAdbPrivacy→AdbPrivacyOverlay模式1 | `localadb/{LocalAdbManager,LocalAdbPrivacy,AdbPrivacyOverlay}.java` | 单活动full/half状态机、无提示半屏图层、租约/旋转/清理 | Android | verified源码/V0 |
| Windows | 同一RemotePage/Sidebar overlay | 未改Windows原生采集/驱动/隐私模式 | 仅消费新状态与布局 | Rust/Windows | unchanged |
| Security/Privacy | 控制权限、overlay、capture | 安全模型、ADR-0034 | 近黑恢复不是防截屏；ADB图层依赖隐藏API；无新权限/资产 | Security | V0自审；V4 NOT_RUN |
| Build/Release | test提交+现有工作流 | `.github/workflows/Build-Clients-BT.yml`（未修改） | Both/常规编译；无版本/签名/发布 | Release | 待实际dispatch回执 |
| Documentation/Memory | 任务/ADR/domain/matrix/.codex | 见T5/T7 | 同步当前合同与交付 | Docs | verified待提交 |

### Asset Classification

| Asset | Classification | Owner / Provenance | Impact |
|---|---|---|---|
| `pkg2230.rs`/`ffi.rs`、Kotlin/Java localadb | active/tracked | 本仓库 | 修改；ffi兼容对称检查 |
| `message.proto` | active source of truth | 本仓库，构建时生成 | 追加字段不改旧字段 |
| Windows EXE/Android APK、GitHub Actions产物 | external/verification-required | 现有CI/发布体系 | 本次只触发test构建，不发布 |
| `AdbPrivacyHint`、scrcpy/privileged资产 | active external-binary registry既有 | 原本仓库合同 | 未改未新增 |
| `artifacts/`预览与`scripts/ci/ci.lnk` | local-only/untracked | 本次预览/用户原有 | 不纳入提交 |

### Compatibility Surface

- Protocol：字段41字段1—22保持；追加23—25仅Android→PC状态，PC→Android保持空默认。旧PC忽略未知字段；新PC对旧Android缺`maskSupported`禁用按钮。动作名`mask_on/off`旧Android不识别安全忽略。
- 无障碍命令：新PC使用mask45；旧Android忽略，新Android旧PC不使用。`openworld_status`仅追加`halfMask`。
- Persisted：无新增/迁移配置。整屏黑屏原按钮/状态17—19与白字提示保持。
- OS：ADB helper仍仅Android11+；无障碍overlay minSdk兼容路径保持，FULL display half在API30+用maximumWindowMetrics，旧版用getRealMetrics。

## T3. Design

### Recommended Design

- Summary：双入口、单Android活动隐私图层；无障碍上半屏近黑View+仅上半幅raw恢复；ADB helper增加模式字节1构造无提示上半屏排除采集SurfaceControl；PC两侧栏都由真实状态/自身回调驱动。
- Why：符合用户预览与两实现约束，最小复用已通过的既有全屏隔离/恢复/租约机制，不改普通采集编码/解码/输入链。
- Cross-layer order：协议字段/常量→Android helper/状态→Rust JNI/协议→Flutter模型与按钮→文档/矩阵→提交→云构建→回执。
- Architecture invariants：full↔half互斥；只有认证普通控制会话/本机可控操作；半屏无文字且不抢触摸；无孤儿遮罩；状态非乐观。
- Fail-open/fail-closed：命令参数/Permission/能力门失败拒绝；helper创建失败报error并清理；UI在未知能力下禁用；不自动回退成另一种遮罩。

### Alternatives

| Option | Benefits | Costs/Risks | Decision |
|---|---|---|---|
| 无障碍也做隐藏图层 | 真正每像素纯黑且不恢复 | 普通AccessibilityService无公开capture exclusion；依赖ADB违背入口约束 | 不采用（见ADR-0034） |
| 两套独立图层可同时开 | 代码隔离 | 重叠压暗不可恢复，生命周期复杂 | 不采用；单状态互斥 |
| 复用字段41整屏状态编码half | 少字段 | 旧PC误解、状态歧义 | 不采用；独立23—25 |

### ADR Assessment

- New long-term decision required? Yes — 隐私/采集/无障碍跨域长期合同。
- Related/conflicting ADRs：ADR-0023（ADB整屏隐私）、ADR-0026/0028（绘图/开发者优先不冲突）；不替代。
- Proposed ADR：`docs/ADR/0034-android-half-screen-mask.md` accepted for implementation / V0，D-042。

### Migration and Rollback Before Change

- Safe abort point：任意未提交点；已授权提交前可还原工作树（不破坏T001/用户文件）。
- Code/protocol/data rollback：还原本任务文件并保留旧字段17—19/整屏实现；protobuf字段号23—25保留不复用。
- Compatibility window：双端更新启用；旧端安全忽略/禁用。
- Feature flag / kill switch：无新增持久开关；关闭按钮、断开、销毁与`stop_all`清理。
- Irreversible operation：无；Git提交为普通test分支提交。

## T4. Implementation Confirmation

```text
《操作确认》
- Requested action and target：按已确认预览实现无障碍/ADB双路径上半屏黑屏遮罩、两侧栏按钮和15行高度，并同步文档；test提交推送；单次Both常规编译云工作流。
- Exact files/modules/environment：flutter/lib侧栏/overlay/input/model、Android Kotlin/Java localadb、libs/scrap源码、proto、src/remote_adb_video与FFI、docs/ADR/任务/合同/TEST_MATRIX/.codex；Windows工作区，远端GitHub Actions。
- Expected side effects：手机/PC遮罩行为变化；字段41新可选字段；test新增提交与一次云构建排队；不发布。
- Stop boundary：不修改main/版本/签名/生产；不运行本地产品编译测试；不删除/覆盖用户文件；工作流失败需查证并修复后另行决定重试。
- Rollback：代码还原+旧版双端安装；无持久数据迁移。
- Authorized by / time：当前用户 / 2026-12-23，确认“就是这样，开始修改代码……”。
```

## T5. Change Record

| Planned File | Actual File | Source of Truth / Generated | Behavior Difference | Existing User Change Protected |
|---|---|---|---|---|
| 两侧栏+无障碍命令 | `flutter/lib/common/widgets/overlay.dart`, `flutter/lib/common.dart`, `flutter/lib/models/input_model.dart`, `flutter/lib/models/model.dart` | tracked源码 | 15行高度、穿透下方遮罩组、halfMask状态解析 | 保留T001位置 |
| ADB侧栏/状态 | `flutter/lib/desktop/adb/remote_adb_sidebar.dart`, `remote_adb_mirror.dart` | tracked源码 | 新按钮、canMask/30s确认/模式意图；保留关黑屏原启用规则，关遮罩沿用同款幂等关闭 | 保留Shell栏顺序 |
| 无障碍Android | `flutter/android/app/src/main/kotlin/com/openworld/me/nZW99cdXQ0COhB2o.kt`, `DFm8Y8iMScvB2YDw.kt` | tracked源码 | 上半屏非触摸view、状态/互斥/旋转/清理 | 原整屏逻辑保持 |
| ADB Android | `flutter/android/app/src/main/java/com/openworld/me/localadb/{LocalAdbManager,LocalAdbPrivacy,AdbPrivacyOverlay}.java` | tracked源码 | helper模式字节、full/half单活动状态机、无提示半屏层 | 整屏白字提示保持 |
| Rust/JNI | `libs/scrap/src/android/{pkg2230,ffi}.rs`, `src/{common,flutter_ffi,remote_adb_video,server/connection}.rs` | active+兼容源码 | mask13/45、仅上半幅恢复、字段41新增、状态透传 | ffi对称更新 |
| 协议源 | `libs/hbb_common/protos/message.proto` | source of truth | 字段23—25、动作注释 | 未手改generated |
| 文档/记忆 | ADR-0034/README、13/14/04/10/02域文档、TEST_MATRIX、本任务、T001注记、.codex | tracked docs | 当前合同/回执 | 保留历史正文 |

- Out-of-plan discoveries：现有无障碍blank alpha248/gain36需扩为模式选择；ADB隐私状态不能与旧17—19混淆，采用独立23—25；整屏与半屏必须互斥避免双层压暗。
- Reconfirmation performed：用户已确认预览布局/行为与实施授权；未扩大范围。
- Dependency/version/artifact changes：无。
- Generated output handling：proto在云构建时生成；未手改generated；预览产物留artifacts不提交。
- Logical Change Event IDs：CE-20261223-T002-01（本批源码/文档）；提交/云构建回执后续事件。

## T6. Verification

### Verification Level Summary

| Level | Required | Planned Cases / Environment | Executed | Result | Evidence / Not-run Reason | Owner |
|---|---|---|---|---|---|---|
| V0 static | Yes | diff --check、差异审查、括号/调用链/旧字段核对、预览像素核对 | Yes（代码与文档写入后执行） | PASS（以下节记录） | 静态不等于编译/运行 | Codex |
| V1 lint/unit/analyzer | No（本地未授权） | 云构建会执行其既定检查 | No | NOT_RUN（本地） | 不安装/运行本地工具链 | Release/QA |
| V2 formal build | Yes（云授权） | `Build-Clients-BT.yml` test/Both/常规编译 | Yes — run51108909873/#57，SHA `3eda090`（含本任务`26b5426`） | PASS：Android Native、Android APK、Windows EXE三job全部success | 用户手动提交的最新编排；产物见[run57](https://github.com/adb-shell/A-Shell-You/actions/runs/51108909873) | Release/QA |
| V3 device/OS runtime | 期望 | HM-01—03 Android11+/OEM、Windows成品 | No | NOT_RUN | 无真机/未运行产物 | QA |
| V4 isolated security/integration | 期望 | HM-02/04 权限/边界/多PC | No | NOT_RUN | 无隔离设备/服务 | Security/QA |
| V5 staging/production | No | — | No | N/A | 非发布任务 | — |

- Required highest level：V2（用户授权范围）；V3/V4仍为正式发布前必需但本次未取得设备。
- Achieved highest level：待V2回执；当前V0。
- `TEST_MATRIX.md` case selection rationale：HM-01—04覆盖新遮罩两实现/PC/安全；回归AND-05命令权限、ADB-M21/M28整屏/停止/清理、FLT-04/05/06侧栏/布局/状态。

### Test Cases

- V0已执行：`git diff --check`；变更文件花括号/圆括号平衡辅助检查；搜索无旧`is_blank_overlay_active_for_raw`悬空引用；核对mask13/45、action校验、字段17—19保留/23—25追加、full/half状态机与清理路径；16份变更Markdown本地链接检查0缺失。
- 预览像素自检（设计产物，不是运行证据）：手机上半屏样点 `(0,0,0)`，中点-1像素仍纯黑，下一像素露出底层白卡；PC上半屏仍为原蓝色内容。仅验证预览图，不是Android运行截图。
- V2实际回执：本任务源码提交`26b542672c556fbc3018499d502485ee74e71837`已push到origin/test。本人单次dispatch `Build-Clients-BT.yml` test/Both/常规编译为run51103454137/#55：Android Native与Android APK success，Windows EXE在Flutter依赖恢复后的`Compile Windows client`被并发新编排取消（日志为外部取消/KeyboardInterrupt，不是编译报错）。用户随后手动提交服务器配置`712a48c`、`3eda090`（均在26b5426之上）并提交最新编排run51108909873/#57；该轮attempt1对同源`3eda090...`三job全部success：Android Native job157823695943、Windows EXE job157823696497、Android APK job157827201515。产物：`openworld-android-aarch64.apk`（17568168672，38,895,631 bytes）、`openworld-windows-x64.exe`（17569937833，41,885,592 bytes）、`openworld-windows-x64.zip`（17570478358，49,737,676 bytes）及两端build-info。未重复dispatch、未取消/重跑用户编排；V2 PASS，V3/V4保持NOT_RUN。

## T7. Documentation and Memory

- 合同：`docs/AI_ENGINEERING/{02_SOURCE_MAP,04_ANDROID_PIPELINE,10_SECURITY_MODEL,13_REMOTE_ADB,14_ADB_MIRROR}.md`、`docs/ADR/0034-android-half-screen-mask.md`、`docs/ADR/README.md`、`TEST_MATRIX.md`。
- 任务：本文件；T001补记由T002完成剩余遮罩部分。
- 记忆：`.codex/{PROJECT_STATE,CURRENT_WORK,CHANGELOG_AI,CHANGE_EVENT_LOG,TASK_HISTORY,DECISION_LOG}.md`。
- External Asset Registry：reviewed-no-change（无新外部二进制/服务/依赖）。
- Baseline：沿用历史参考，不新增版本基线；实际构建以提交SHA/run回执核对。

## T8. Delivery

- 源码实现/V0与V2完成；预览确认内容已落实：两侧栏 `开遮罩/关遮罩` 位于穿透下方、15行槽高、手机上半个屏幕无文字黑色、PC仍见底层。整屏黑屏和ADB白字保持。
- Git/云构建：源码提交`26b5426`已push到origin/test；用户并发提交`712a48c`/`3eda090`叠加其上，未覆盖。run51103454137/#55 Android双job success、Windows被并发取消；用户手动run51108909873/#57（SHA `3eda090`）三job全success，V2 PASS；本次纯Markdown回执随后提交推送test，不改变被编译源码。
- 正式设备验证HM-01—04及关联矩阵仍NOT_RUN；需按Android11/12+/主要OEM与Windows成品实机验收，特别是无障碍恢复画质、旋转/切换过渡与ADB隐藏API行为。
- 未改版本/依赖/签名/main；未发布或操作生产；本地预览/CI日志`artifacts/`保持未提交，用户并发服务器配置`712a48c`/`3eda090`不由本任务改写。

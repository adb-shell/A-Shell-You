# T-2026-11-29-004 — 键盘外观与纯数字布局提交编译（不监控）

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；Status complete / T8（Git交付与单次编排受理）；Requester/Product/Release owner：用户；执行：Codex / openworld-release-engineer，领域与Security V0沿用同会话T003。
- 最新用户明确要求“提交编译，不监控”：提交T003已有改动并推送origin/test，单次触发Build-Clients-BT / Both / 常规编译；HTTP受理后不查询run/jobs/logs/artifacts、不自动重试或取消构建。
- 初始test/9b405dab4ad2d1de07a51464c5c13b1d2259162f，12份待提交文件全部为[T003](T-2026-11-29-003-pc-keyboard-redesign.md)，1Dart及11文档；index空、无活动任务；origin/test同SHA，main保持d081cb4。
- C0核查、C1回执及C3 stage/commit/push test、既有双端测试编译。原工作流的临时测试签名/打包/Actions产物沿用，不改版本/依赖/工作流，不合main、不生产发布/强推/设备操作。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR0021/0022/0024/0025沿用，N/A — no decision delta，无新增外部资产。
- STATE/WORK-20261129-004-r2 / CE-20261129-T004-01/02；Risk low；本轮V0+编排受理，V2最终结果unknown；FK-PC01—09设备NOT_RUN。

## T1 / T2 — Scope and Acceptance

交付去标题/状态/尺寸栏、手机输入法式键帽、ABC/123/符号/纯数字四页和图标操作；输入/虚拟穿透/权限/队列保持。仅既有T003源码及必要文档，不追加产品实现。

验收：精确文件提交→push并核实远端完整SHA→单次Both/常规编译HTTP受理→停止查询构建。HTTP204不表示运行或编译成功；历史T002成功CI不覆盖本批。

## T3 / T4 — Plan and Confirmation

当前请求明确授权本轮Git交付与触发，且指定不监控。工作流源码与同会话已审查版本一致，workflow_dispatch/Platform/BuildMode、固定工具链、测试签名/Artifacts与只读仓库权限保持。Ubuntu22.04 Android arm64及Windows2022 x64，非本机执行build.sh/build.cmd。

GitHub插件无dispatch能力，使用既有Git凭据内存调用REST，仅返回配置/源码/HTTP状态与时间，不输出/落盘凭据。回执只补Markdown并提交推送，不因此二次触发。回滚另行revert，不重写历史。

## T5 / T6 — Execution and Verification

已核对branch/HEAD/status/远端、无active hooks、精确stage范围13文件（T003的12文件加本交付任务）、17处新增本地Markdown链接及暂存前后diff。提交 `92d28a482b333edf31bb7e1a8b96808482afa8d8`，说明“重设计悬浮键盘并增加纯数字布局”，13文件308增/113删；push origin/test成功，ls-remote及API核对完整SHA一致，触发前工作区clean。T003 V0证据保持。

2026-11-29 **13:50:45 UTC / 22:50:45 Asia/Tokyo** 单次向workflow394791509 / Build-Clients-BT发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。触发前仅核对工作流path/state和test源码SHA；触发后没有查询run/jobs/logs/artifacts，不取消、不自动重试。

**最终编译及产物结果unknown**，没有本次run ID，不把HTTP204称为构建成功；[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml)。用户明确要求不监控，T002旧成功CI不能覆盖92d28a4。

## T7 — Documentation / Memory

已同步T003指针、Build/Debug/Actions、TEST_MATRIX及Project State/Current Work/Task History/AI Changelog/Project Memory/Change Events，STATE/WORK-r2。Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change，N/A — no decision delta；不新增决定/资产或覆盖旧构建证据。回执纯Markdown补交test，不再次触发编译。

## T8 — Handoff

提交推送与单次构建请求已完成，本轮关闭；按用户要求不监控，最终编译结果保持unknown。回执纯Markdown补交，产品输入仍为92d28a4，main/d081cb4与2.0.26 / 2.0.26+59版本不变。无安装/真机验收/生产发布，FK-PC01—09仍待证；后续查询需按用户新指令执行。

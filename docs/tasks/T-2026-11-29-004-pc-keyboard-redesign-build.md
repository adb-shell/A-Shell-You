# T-2026-11-29-004 — 键盘外观与纯数字布局提交编译（不监控）

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；Status implementing / T5；Requester/Product/Release owner：用户；执行：Codex / openworld-release-engineer，领域与Security V0沿用同会话T003。
- 最新用户明确要求“提交编译，不监控”：提交T003已有改动并推送origin/test，单次触发Build-Clients-BT / Both / 常规编译；HTTP受理后不查询run/jobs/logs/artifacts、不自动重试或取消构建。
- 初始test/9b405dab4ad2d1de07a51464c5c13b1d2259162f，12份待提交文件全部为[T003](T-2026-11-29-003-pc-keyboard-redesign.md)，1Dart及11文档；index空、无活动任务；origin/test同SHA，main保持d081cb4。
- C0核查、C1回执及C3 stage/commit/push test、既有双端测试编译。原工作流的临时测试签名/打包/Actions产物沿用，不改版本/依赖/工作流，不合main、不生产发布/强推/设备操作。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR0021/0022/0024/0025沿用，N/A — no decision delta，无新增外部资产。
- STATE/WORK-20261129-004-r1 / CE-20261129-T004-01；Risk low；本轮V0+编排受理，V2最终结果unknown；FK-PC01—09设备NOT_RUN。

## T1 / T2 — Scope and Acceptance

交付去标题/状态/尺寸栏、手机输入法式键帽、ABC/123/符号/纯数字四页和图标操作；输入/虚拟穿透/权限/队列保持。仅既有T003源码及必要文档，不追加产品实现。

验收：精确文件提交→push并核实远端完整SHA→单次Both/常规编译HTTP受理→停止查询构建。HTTP204不表示运行或编译成功；历史T002成功CI不覆盖本批。

## T3 / T4 — Plan and Confirmation

当前请求明确授权本轮Git交付与触发，且指定不监控。工作流源码与同会话已审查版本一致，workflow_dispatch/Platform/BuildMode、固定工具链、测试签名/Artifacts与只读仓库权限保持。Ubuntu22.04 Android arm64及Windows2022 x64，非本机执行build.sh/build.cmd。

GitHub插件无dispatch能力，使用既有Git凭据内存调用REST，仅返回配置/源码/HTTP状态与时间，不输出/落盘凭据。回执只补Markdown并提交推送，不因此二次触发。回滚另行revert，不重写历史。

## T5 / T6 — Execution and Verification

已核对branch/HEAD/status/远端及diff；T003 V0证据见原任务。待填本次提交SHA与dispatch受理时间；不读取本次run/job/log/artifact。

## T7 — Documentation / Memory

启动已同步Task/STATE/WORK/Event，交付同步T003指针、Build/Debug/Actions、TEST_MATRIX及全局历史/记忆。Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change；不新增决定/资产或覆盖旧构建证据。

## T8 — Handoff

待完成提交推送和单次触发；按用户要求不监控，最终编译结果保持unknown。main与2.0.26 / 2.0.26+59版本不变。

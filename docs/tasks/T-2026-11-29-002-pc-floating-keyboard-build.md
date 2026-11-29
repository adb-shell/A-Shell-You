# T-2026-11-29-002 — PC悬浮键盘提交与双端编译

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；Requester/Product/Release owner：用户；执行：Codex / openworld-release-engineer，Flutter/Android/Security复核沿用同会话T001。
- Status：implementing / T5；初始test/d081cb4b781303a53d4091771228c3984a14d09f，20份待交付文件全部为[T001](T-2026-11-29-001-pc-floating-keyboard.md)，index空，无活动任务/执行hooks；远端main/test均同初始SHA。
- 用户最新明确要求“提交并编译”：提交当前实现并推送origin/test供正式CI取源码，启动Build-Clients-BT / Both / 常规编译。当前无停止监控指令；核实源SHA与运行结果，不引用历史“不监控”作为本轮授权限制。
- C0核查、C1必要回执、C3 Git提交推送和既有双端测试构建；既有临时测试签名/打包/Actions artifacts随原流程执行。不合main、不改版本/依赖/工作流，不使用生产签名、不发布、不强推、不安装设备。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；沿用ADR0021/0022/0024/0025，N/A — no decision delta。
- STATE/WORK-20261129-002-r1 / CE-20261129-T002-01；Risk medium；需要V2，FK-PC01—08 V3/V4设备NOT_RUN；外部资产为既有GitHub Actions/工具链，无新增资产。

## T1 / T2 — Requirements and Impact

交付T001的5Dart+1Kotlin及配套文档：PC实体ADB优先/无障碍兜底、虚拟穿透，两模式拖动/宽高/数字字母符号/OpenWorld，无输入记录；Android当前焦点编辑与临时缓冲清理。其余产品、协议/JNI、生成桥与版本保持。源码检查证据见T001。

验收：准确提交→push并核实origin/test SHA→单次dispatch→匹配该SHA的Android arm64与Windows x64构建；HTTP204只代表受理，不等于构建通过。运行失败保留真实失败原因，不以旧CI替代，不盲目重试dispatch。

## T3 / T4 — Plan and Confirmation

当前“提交并编译”明确覆盖上轮暂不提交/编译的限制。已检查 `.github/workflows/Build-Clients-BT.yml`：手动入口、Platform=Both、BuildMode=常规编译；Ubuntu22.04/Windows2022，Rust1.75、Flutter3.24.5，沿用临时测试签名和Actions产物，不写仓库/Release/tag。不是本机执行build.sh/build.cmd。

GitHub工具无dispatch能力且本机无gh，使用既有Git凭据内存调用GitHub REST；不输出或落盘凭据。只提交明确文件清单；回执文档可补交但不因此再次编排。回滚需另行revert，不重写历史。

## T5 / T6 — Execution and Verification

待填提交SHA、dispatch时间、run/job及构建结果。已完成V0范围/HEAD/远端/hooks/diff检查，正式构建尚未触发；不运行设备操作。

## T7 — Documentation / Memory

启动记录已写Task/STATE/WORK/Event。交付时同步T001指针、Build/Debug/Actions、TEST_MATRIX和全局状态/历史/记忆。Decision/ADR/Baseline/External Registry/规则/Skills reviewed-no-change，不新增长期决策/资产。

## T8 — Handoff

待Git交付和构建结果；版本2.0.26 / 2.0.26+59，main保持。运行验收与正式发布不在本轮范围。

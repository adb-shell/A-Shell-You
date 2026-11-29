# T-2026-11-29-002 — PC悬浮键盘提交与双端编译

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；Requester/Product/Release owner：用户；执行：Codex / openworld-release-engineer，Flutter/Android/Security复核沿用同会话T001。
- Status：complete / T8（Git交付与双端V2编译）；初始test/d081cb4b781303a53d4091771228c3984a14d09f，20份待交付文件全部为[T001](T-2026-11-29-001-pc-floating-keyboard.md)，index空，无活动任务/执行hooks；远端main/test均同初始SHA。
- 用户最新明确要求“提交并编译”：提交当前实现并推送origin/test供正式CI取源码，启动Build-Clients-BT / Both / 常规编译。当前无停止监控指令；核实源SHA与运行结果，不引用历史“不监控”作为本轮授权限制。
- C0核查、C1必要回执、C3 Git提交推送和既有双端测试构建；既有临时测试签名/打包/Actions artifacts随原流程执行。不合main、不改版本/依赖/工作流，不使用生产签名、不发布、不强推、不安装设备。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；沿用ADR0021/0022/0024/0025，N/A — no decision delta。
- STATE/WORK-20261129-002-r3 / CE-20261129-T002-01/02/03；Risk medium；V2 PASS，FK-PC01—08 V3/V4设备NOT_RUN；外部资产为既有GitHub Actions/工具链，无新增资产。

## T1 / T2 — Requirements and Impact

交付T001的5Dart+1Kotlin及配套文档：PC实体ADB优先/无障碍兜底、虚拟穿透，两模式拖动/宽高/数字字母符号/OpenWorld，无输入记录；Android当前焦点编辑与临时缓冲清理。其余产品、协议/JNI、生成桥与版本保持。源码检查证据见T001。

验收：准确提交→push并核实origin/test SHA→单次dispatch→匹配该SHA的Android arm64与Windows x64构建；HTTP204只代表受理，不等于构建通过。运行失败保留真实失败原因，不以旧CI替代，不盲目重试dispatch。

## T3 / T4 — Plan and Confirmation

当前“提交并编译”明确覆盖上轮暂不提交/编译的限制。已检查 `.github/workflows/Build-Clients-BT.yml`：手动入口、Platform=Both、BuildMode=常规编译；Ubuntu22.04/Windows2022，Rust1.75、Flutter3.24.5，沿用临时测试签名和Actions产物，不写仓库/Release/tag。不是本机执行build.sh/build.cmd。

GitHub工具无dispatch能力且本机无gh，使用既有Git凭据内存调用GitHub REST；不输出或落盘凭据。只提交明确文件清单；回执文档可补交但不因此再次编排。回滚需另行revert，不重写历史。

## T5 / T6 — Execution and Verification

V0精确清单21文件（原20文件加本交付任务）、18处新增本地Markdown链接、暂存前后diff检查通过。已提交 `a1d4a645601f8ddbde4f2aaca532a60c4987c375`，说明“新增PC投屏悬浮键盘双模式”，21文件822增/25删；push origin/test成功，ls-remote及API核实SHA一致，触发前工作区clean。

2026-11-29 **12:54:52 UTC / 21:54:52 Asia/Tokyo** 单次向workflow394791509发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。[run46264714068](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068)，run_number22/attempt1，head_sha精确匹配a1d4a64、event=workflow_dispatch。最终API核实status=completed/conclusion=success，updated_at为**13:21:12 UTC / 22:21:12 Asia/Tokyo**；Android Native、Android APK、Windows EXE三个job均SUCCESS。没有重试dispatch，也未执行设备操作。

Android证据：Native job141352004537与APK job141353129313均SUCCESS，APK已上传。build-info中的GITHUB_SHA/运行ID与本任务一致，Rust1.75.0、Flutter3.24.5、NDK27.2.12479018；apksigner verify为Verifies、v1/v2=true、1 signer。小型build-info ZIP的SHA256与Actions digest一致，SHA256SUMS.txt记录APK哈希与artifact digest一致；未下载/安装APK本体。[Android build-info](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068/artifacts/15311761564)。

Windows证据：job141352004763 SUCCESS；Rust1.75.0、Flutter3.24.5、LLVM15.0.6，build-info commit/run/attempt与本任务一致；Release/openworld.exe、openworld.dll、dylib_virtual_display.dll及便携EXE的Authenticode检查均Valid（runner临时测试证书）。[Windows build-info](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068/artifacts/15312557409) ZIP SHA256与Actions digest一致；其中EXE/ZIP的SHA256SUMS与各artifact digest一致。仅下载小型构建信息包到内存核对，不下载/执行安装包。

| 产物（有效至2026-12-13） | SHA-256（构建信息与Actions元数据一致） |
|---|---|
| [Windows EXE](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068/artifacts/15312079098) | `1fd25808498adaa4854ee05581e86aebbad8ba174c7c34d5e0b3357e350117ca` |
| [Windows完整ZIP](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068/artifacts/15311749966) | `5e09e122bcceb19cc281892dd793fcccf63a992e6c0a2e74ffe8ba79be0f6e99` |
| [Android arm64 APK](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068/artifacts/15312415351) | `e6325b05d28d2f4f38ff0d4ca98551942a69b3bf51e0693923ca77576be1d59f` |

以上是既有临时测试签名产物，不代表生产签名/发布。Android证书与已安装包不同时不能直接覆盖；本轮不卸载或安装设备。V2编译通过不能代替FK-PC01—08的焦点输入、触摸穿透、缩放、OEM及隐私运行验收；未另行运行本机analyze或unit/widget测试。

## T7 — Documentation / Memory

已同步T001指针、Build/Debug/Actions、TEST_MATRIX及Project State/Current Work/Task History/AI Changelog/Project Memory/Change Events，STATE/WORK-r3。Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change，N/A — no decision delta，不新增长期决策/资产。此回执仅Markdown补交，不再次触发编译，产品输入保持a1d4a64。

## T8 — Handoff

源码a1d4a64已提交推送，单次Both/常规编译及三个job全部SUCCESS，下载/哈希/测试签名证据齐备；本轮指定Git与编译目标完成。版本2.0.26 / 2.0.26+59，main仍d081cb4，不合并、不生产发布、不安装。回执文档补交test，工作区与远端在交付前再核对；下一阶段是用户按FK-PC01—08进行配套PC/Android设备验收。

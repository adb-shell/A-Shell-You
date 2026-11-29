# T-2026-11-29-010 — 恢复最新键盘改动并提交编译

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo启动，2026-11-30更新；Status complete / T8（Git交付与单次编排受理）；用户为Product/Release owner，Codex / openworld-release-engineer执行，Flutter/Rust/Android及Security沿用同会话T005/T006 V0，无子代理。
- 用户要求“提交编译”，经明确选择“恢复备份中的最新键盘改动，提交并编译”。授权本地test快进、apply指定备份、stage/commit/push origin/test及单次Build-Clients-BT / Both / 常规编译；沿用本会话不监控偏好，HTTP受理后不查run/jobs/logs/artifacts、不重试/取消。
- 起点本地test=d081cb4b781303a53d4091771228c3984a14d09f、clean；云端test=69819c09e328476caf2ed24f5b7cf3537797d31e；main本地/云端均d081cb4。最新17文件保存在stash b726084721b54e4d9585efa3fc48d6bcdb414673，父提交69819c0。已快进本地test并apply（不drop），内容逐文件换行归一化后与stash精确一致，index空、无活动任务。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；沿用ADR0021/0022/0024/0025，N/A — no decision delta。无新资产/依赖/权限/工作流/版本，Rust2.0.26、Flutter2.0.26+59保持；不合main/强推/生产签名或发布/设备操作。
- Risk medium（已有输入/UI变更交付）；本轮V0+编排请求，V2最终结果unknown，设备FK-PC01—11 NOT_RUN；STATE/WORK-20261129-010-r2 / CE-20261129-T010-01/02。T004结果unknown，不查询旧CI。

## T1 / T2 — Scope and Acceptance

提交[T005](T-2026-11-29-005-pc-keyboard-layout.md)与[T006](T-2026-11-29-006-pc-keyboard-edge-opacity.md)现有源码：虚拟/实体可跨画面拖动、符号/123进底行、中英请求手机IME（实体仅ADB）、默认全宽贴底、键盘/菜单/手柄同步透明度。共4份产品源码（2Dart/1Rust/1Kotlin），其他为必要文档；本轮不新增产品功能或安全键盘自动数字识别/映射。

验收：17文件完整恢复→精确范围提交→推送test并核实完整SHA→单次双端常规编译HTTP受理→停止查询构建。不以HTTP204冒充编译成功，不以旧产物证明本批已通过。

## T3 / T4 — Plan and Confirmation

用户已明确选定备份版本，无需再次确认。原Build-Clients-BT.yml未改，workflow_dispatch输入Platform=Both/BuildMode=常规编译；Ubuntu22.04 Android arm64和Windows2022 x64沿用固定工具链/临时测试签名/Actions产物，只读仓库权限。GitHub插件无dispatch能力，使用既有Git凭据在内存调用REST；不输出/落盘凭据。仅补Markdown回执并提交推送，不因回执二次编排。保留既有恢复分支/stash；main不动，回滚如后续需要另按用户指令执行。

## T5 / T6 — Execution and Evidence

恢复完成：本地test快进到69819c0，指定stash apply成功，15 tracked+2 new文件与备份内容一致；输入实现沿用T005/T006通过的V0，恢复后diff --check通过，版本/协议定义/工作流/依赖没有差异，未运行本机产品编译。

18文件精确stage（17恢复文件加本交付任务），暂存前后diff与30处新增本地文档链接检查通过。源码提交93d53b3a3cb5341f871e51ebc1ee3f2325916505，说明“完善悬浮键盘布局、贴边与透明度”，348增/119删；push origin/test成功，ls-remote及触发前GitHub API均核实远端完整SHA，触发前clean。

2026-11-29 15:01:34 UTC / **2026-11-30 00:01:34 Asia/Tokyo**，向workflow394791509 / Build-Clients-BT.yml单次POST，ref=test、Platform=Both、BuildMode=常规编译，HTTP204 accepted。触发前只核对工作流path/state与分支SHA；触发后不查询run/jobs/logs/artifacts，不自动重试或取消。请求回执另存本地.git/codex-builds/T-2026-11-29-010-dispatch.json，不含凭据。

最终编译与产物结果unknown，没有本次run ID；[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml)。HTTP204只证明请求受理，T002/T004旧构建证据不能覆盖最新源码。

## T7 / T8 — Documentation and Handoff

已同步Build/Debug/Actions、TEST_MATRIX、T005/T006后续交付指针及STATE/WORK/Event/History/Changelog/Memory至r2关闭。Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change；无新决策、资产或产品变更。

回执纯Markdown补交test，不二次dispatch，编译源码仍为93d53b3。main本地/云端保持d081cb4，Rust2.0.26/Flutter2.0.26+59不变。恢复分支与stash保留；本轮仅确认Git交付及请求受理，最终构建/设备结果未知，无安装或生产发布。

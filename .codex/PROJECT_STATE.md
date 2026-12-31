# OpenWorld 当前状态

2026-12-31 · STATE-20261231-002 · test，工作区 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) 完成 / T8（V0+V2 PASS；V3/V4 NOT_RUN）。已实现 ADB Shell 通话遮罩：PC 顶栏电话按钮 + `CallMaskPanel`（头像/名称/三样式，默认客服式）、字段41 `call_on/call_off` 与 26—31、`AdbCallMaskRenderer`、helper 黑层+UI层均排除采集、`full/half/call` 互斥；无障碍仅禁用说明。源码 `d4f8e7b` + Flutter 编译修复 `36964a9` 已 push `origin/test`；run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780)（#61 attempt1）Android Native / Android APK / Windows EXE 三 job 全 success，V2 PASS；前序 #60 因两处 Flutter 类型错误失败并已修复重跑。未改 main/版本/签名/工作流/发布；V3/V4 真机与安全矩阵仍 NOT_RUN；`artifacts/` 不提交。下方保留历史快照。

2026-12-23 · STATE-20261223-004（历史）：test/02c5717，T003 ADB隐私热修随后提交为 05c29b1 并同步 main/test。T002 已完成 V0+V2（run51108909873 #57 三 job success），T003 恢复 `setFormat(int)` 单参数、可选 `setTrustedOverlay`、明确 lockCanvas/错误回执；保留采集排除保 PC 见底层。

2026-12-17 · STATE-20261217-003 · 工作区观察。每次接手重新核对 HEAD、分支和未提交内容。

| 项目 | 已知事实 |
|---|---|
| 源码起点 | 本次整理前 test 和 main 已对齐至 `a20a3f1`，当前在 test。工作区整理尚未提交，保留原有未跟踪文件 |
| 产品 | 开放世界 / OpenWorld。版本和平台标识见[总览](../docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md)，本次未改产品版本、协议或运行时 |
| Windows | [Automake 修复](../docs/tasks/T-2026-12-17-001-windows-automake.md)的 `ba4712a` 单端常规编译 [50008052095](https://github.com/adb-shell/A-Shell-You/actions/runs/50008052095) 成功，含 vcpkg、EXE、ZIP 和构建信息上传 |
| Android 与双端 | [镜像重试调整](../docs/tasks/T-2026-12-17-002-android-apt-retries.md)的 `a20a3f1` 双端常规编译已受理，未监控，结果未知。合并后未再次编译 |
| 文档与工具 | [T003](../docs/tasks/T-2026-12-17-003-repository-cleanup.md) 整理入口、旧资料、工具和检查脚本。未进行本次构建、设备或生产验证 |

## 交接

- [当前任务](CURRENT_WORK.md) · [事件](CHANGE_EVENT_LOG.md) CE-20261217-T003-01 · [稳定事实](PROJECT_MEMORY.md) · [专题](../docs/README-ZH.md)
- [基线](../docs/BASELINE/BASELINE_INDEX.md)为历史快照，运行结果按提交核对。外部依赖与风险查[资产表](../EXTERNAL_ASSET_REGISTRY.md)和[安全模型](../docs/AI_ENGINEERING/10_SECURITY_MODEL.md)。
- 旧快照和回执可从[历史索引](../docs/HISTORY.md)指定的提交查阅。历史授权不延续。

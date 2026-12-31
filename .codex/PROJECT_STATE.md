# OpenWorld 当前状态

2026-12-31 · STATE-20261231-005 · test/a4a0d81 起点，工作区 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) 进行中：修复无障碍透色与 PC 看到遮罩——API34+ 使用 alpha255 不透明覆盖 + `takeScreenshotOfWindow` 干净主应用窗口截图经 `pushCallCleanFrame` 注入 `VIDEO_RAW`（`setCallCleanInjection(true)` 丢弃被遮罩 raw）；API<34 回退修复 ImageReader row stride 反推。V0 静态核对，待 push 与双端构建。未改 main/版本/签名/工作流；`artifacts/`/cleanup 日志不提交。下方保留历史快照。

2026-12-31 · STATE-20261231-004（历史）：[T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) 完成 / V0+V2 PASS；功能 `a52cc73` + 跨包修复 `7328288`，run 52972187536 / #63 三 job success；前序 #62 APK 因 package-private 失败。V3/V4 NOT_RUN。

2026-12-31 · STATE-20261231-003（历史）：[T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) 实现中，见上方完成快照。

2026-12-31 · STATE-20261231-002（历史）：[T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) 完成 / V0+V2 PASS；源码 `d4f8e7b` + 修复 `36964a9` 已 push test，run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780)（#61 attempt1）三 job 全 success；前序 #60 因两处 Flutter 类型错误失败并修复重跑。旧黑屏/半屏保持，V3/V4 NOT_RUN。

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

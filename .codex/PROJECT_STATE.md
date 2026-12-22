# OpenWorld 当前状态

2026-12-23 · STATE-20261223-004 · test/02c5717（origin/test），工作区[T003](../docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md) ADB隐私热修未提交。[T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md)已完成V0+V2（run51108909873 #57三job success）；用户真机反馈无障碍正常、ADB开黑屏/关黑屏无作用。源码确认T002重写helper误把`SurfaceControl.Builder#setFormat(int)`反射写成双参数`(int,int)`，编译通过但运行抛`NoSuchMethodException`，导致ADB full/half均在stage3失败。T003恢复单参数并逐项比对全部反射签名，另将`setTrustedOverlay`降为可选、`lockCanvas`显式bounds、隐私按钮不再依赖`adbPriority`、PC toast显示真实错误；保留采集排除以保PC见底层。V0静态检查通过，待提交/云构建/用户真机复测；未改版本/依赖/签名/main/发布，本地`artifacts/`不提交。下方保留历史快照。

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

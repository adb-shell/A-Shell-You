# OpenWorld 当前状态

2026-12-23 · STATE-20261223-002 · test/7d6e1b1 工作区在 T001 基础上完成 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md)：无障碍栏/ADB Shell栏在“关穿透”下方新增独立分隔线及 `开遮罩/关遮罩`，两栏槽高15行；无障碍以 `TYPE_ACCESSIBILITY_OVERLAY` 上半屏无文字近黑层+Rust半幅恢复，ADB以 `AdbPrivacyOverlay` 模式1排除采集SurfaceControl上半屏纯黑层保障PC仍见底层；整屏/半屏互斥并同步状态。D-042/ADR-0034，V0静态检查；Git提交推送与单次Both常规云编译按用户授权待执行/回执更新，V3真机NOT_RUN。未改版本/依赖/签名/发布；原有未跟踪 scripts/ci/ci.lnk 与预览 artifacts 保留不提交。下方保留历史快照。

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

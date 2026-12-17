# 旧资料查找与恢复

当前实现从[专题导航](README-ZH.md)进入。要了解某项改动的背景，按日期和任务号查 [tasks](tasks/)，长期设计决定查 [ADR](ADR/README.md)，固定时点查 [BASELINE](BASELINE/BASELINE_INDEX.md)。[早期变更日志](CHANGELOG.md)保留原始命名和路径。

## 2026-12-17 归并清单

下列 16 份材料已从工作树移除。原文保存在客户端清理前提交 `a20a3f16486d1bea08f2a67202300ca9d1932df2`。路径均相对于仓库根目录。

| 原文件 | 用途、替代阅读 |
|---|---|
| `terminal.md` | 旧持久化设计。当前终端会话使用 `ts_<uuid>`，见 [terminal_service.rs](../src/server/terminal_service.rs) 和 [模块设计](AI_ENGINEERING/03_MODULE_DESIGN.md) |
| `docs/DEVCONTAINER.md` | 仓库未提供配套 .devcontainer，现有环境见[构建系统](AI_ENGINEERING/08_BUILD_SYSTEM.md) |
| `docs/ENGINEERING_INDEX.md`、`docs/TASK_ENTRYPOINTS.md` | 早期索引由[工程入口](../PROJECT_START_HERE.md)与[专题导航](README-ZH.md)接替 |
| `docs/ENGINEERING_BASELINE.md`、`docs/REPO_TRUE_STRUCTURE_MAP.md` | 旧快照和目录地图，按 [基线](BASELINE/BASELINE_INDEX.md) 与[当前源码地图](AI_ENGINEERING/02_SOURCE_MAP.md)区分 |
| `docs/ENGINEERING_ANDROID_RUNTIME.md`、`docs/ADB_LADB_INTEGRATION_MEMORY.md` | 旧 Android 运行时和已退役 LADB。当前以 [Android 管线](AI_ENGINEERING/04_ANDROID_PIPELINE.md)与[内置服务](AI_ENGINEERING/16_EMBEDDED_ADB.md)为准，不恢复旧授权或自动化 |
| `docs/DOCUMENT_AUDIT.md`、`docs/SOURCE_TRUTH_AUDIT_2026_05_18.md` | 早期清点报告，仅描述当时源码。当前验证见[测试矩阵](../TEST_MATRIX.md) |

其余六份原位于 `docs/AI_ENGINEERING/`。

| 原文件 | 替代阅读 |
|---|---|
| `ASHELL_AI_ENGINEERING_FINAL_SEAL_REPORT.md`、`ASHELL_AI_ENGINEERING_STRENGTHENING_REPORT.md`、`ASHELL_AI_PRINCIPAL_ENGINEER_HANDOVER_REPORT.md` | 早期交接结论。当前流程见[执行协议](AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md)，状态见[工作快照](../.codex/PROJECT_STATE.md) |
| `DOCUMENT_AUDIT_REPORT.md`、`LEGACY_DOCUMENT_MIGRATION_REPORT.md` | 旧文件迁移对照，后续归并记录放在本页 |
| `EXTERNAL_SKILLS_ASSESSMENT.md` | 旧工具评估，当前约束见[安全使用范围](AI_ENGINEERING/SAFE_SUPERPOWERS_PROFILE.md) |

## 如何找原文

在具有上述提交历史的仓库根目录运行 `git show a20a3f1:docs/ENGINEERING_INDEX.md`，替换冒号后的相对路径即可查阅其他文件。需要恢复时先比较当前改动，再单独取回对应文件。重新初始化的仓库可能没有这段历史。

同一提交还保留旧 README、重复的状态回执、原 Windows 环境教程，以及一次性的 AShell 迁移检查。两个旧平台打包脚本仍在原位置，见[已停用脚本](../scripts/README.md)。

# T-2026-12-02-002 — 验证侧面板与三种拉起提交及双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（Git交付与编排请求受理）。

## T0. Authority / Baseline

- 用户当前要求“提交并编译”；结合本会话双端范围，精确stage/commit T001、push origin/test后单次GitHub Actions Both/常规编译。推送是远端编译本批源码的必要步骤。沿用用户不监控要求，受理后不查询run/jobs/logs/artifacts、不取消或自动重试。
- 起点test/a6dca93c9a311b9cdbef3759857b46175cb870a2，GitHub ref API同SHA；main/d081cb4b781303a53d4091771228c3984a14d09f，index空、无活动任务。31份工作区文件都属T001（11产品、20文档）；保全全部改动，无新增功能改造。
- Primary openworld-release-engineer；原Android/Flutter/Network/Rust/Security V0证据见[T001](T-2026-12-02-001-identity-launch-panel.md)，不派子代理。风险medium，V2仅编排受理，不以受理替代编译通过。
- Baseline `OW-BL-2026-11-21-956ecf4-embedded-adb-worktree` / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR-0031/D-039维持，N/A — no decision delta。TEST_MATRIX IDV-01—13运行仍待验。
- STATE/WORK-20261202-002-r1 / CE-20261202-T002-01；授权Git写入和单次已有CI流程（原临时测试签名/Actions产物），不改main、版本、工作流或生产签名，不发布/设备操作/本机构建。

## T1—T4. Scope / Impact / Plan / Confirmation

请求已确认，不另设重复审批。提交“完善身份验证侧面板及三种拉起方式”，固定准确源码SHA后推送并核对远端。工作流`.github/workflows/Build-Clients-BT.yml`（Build OpenWorld Clients-BT），既有id394791509；触发前核验注册path/state和ref，输入ref=test、Platform=Both、BuildMode=常规编译。

沿用Ubuntu22.04/Android arm64及Windows2022/x64、Rust1.75/Flutter3.24.5/NDK27。源码/依赖/生成文件/配置无本轮增量；contents:read、无push触发或自动release。GitHub连接器无dispatch方法、当前无gh，使用现有Git凭据在内存调用REST，不输出或落盘凭据。回滚恢复点为起始HEAD，禁止强推和丢弃历史。

## T5/T6. Execution / Evidence

32文件精确stage（31份T001成果+本任务），暂存集合、git diff --cached --check和35处新增本地链接通过。提交 **1f1be9715e2b8f06195407bb8640243662b0c895**，说明“完善身份验证侧面板及三种拉起方式”，657增/205删；push origin/test成功。触发前GitHub ref API完整SHA一致、工作区clean，workflow394791509注册path与state=active核验。

**2026-12-02 00:25:25 Asia/Tokyo / 2026-12-01 15:25:25 UTC**，单次POST workflow394791509、ref=test、Platform=Both、BuildMode=常规编译，返回 **HTTP204 accepted**。无敏感字段的本地回执`.git/codex-builds/T-2026-12-02-002-dispatch.json`。没有查询run/jobs/logs/artifacts，不监控、不重复触发、不取消；未确认run ID或产物，V2最终结果 **unknown**。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml)。

T001词法/56处Dart相对import/Manifest/JNI/权限/取消链V0沿用；本轮未运行本机编译/analyzer/设备测试。正式最高需V4，V1/V3/V4 NOT_RUN、V5 N/A，HTTP受理不等于编译成功或真机通过。

## T7/T8. Handoff

Task/STATE/WORK/Changelog/History/Event/Memory、入口/矩阵/Build/Debug/Actions与当前功能合同已同步r2 / CE-20261202-T002-02；回执纯Markdown补交推送，不二次触发构建，构建目标源码仍为1f1be97。Baseline/ADR/D-039/External Registry/规则/Skills reviewed-no-change，N/A — no decision delta。保留test，main/d081cb4与2.0.26 / 2.0.26+59保持；仅关闭Git交付与编排受理范围，最终编译/设备结果未知。

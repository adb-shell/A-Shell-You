# T-2026-12-02-002 — 验证侧面板与三种拉起提交及双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；implementing / T5。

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

待精确暂存范围、差异和新增链接复核后提交推送；单次dispatch及无敏感字段的本地回执随后记录。T001词法/56处Dart相对import/Manifest/JNI/权限/取消链V0沿用，不重复执行项目analyzer或测试。正式最高需V4，V1/V3/V4 NOT_RUN、V5 N/A，编译成功状态须明确保持unknown直到后续授权核验。

## T7/T8. Handoff

完成后同步Task/STATE/WORK/Changelog/History/Event、Build/Debug/Actions与当前功能合同；回执纯Markdown补交推送，不二次触发构建。Baseline/ADR/External Registry/规则/Skills reviewed-no-change。保留test，main与版本保持；只关闭Git交付与编排受理范围。

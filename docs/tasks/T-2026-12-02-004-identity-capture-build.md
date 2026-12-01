# T-2026-12-02-004 — 验证页黑屏修复提交与双端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；implementing / T5。

## T0. Authority / Baseline

- 用户明确要求将本次验证页黑屏修复提交推送test，然后Android/PC双编译，不监控。授权精确stage/commit/push origin/test与单次既有Build-Clients-BT Both/常规编译；受理后不查询run/jobs/logs/artifacts，不自动重试或取消。
- 起点test/0a92a66468721cb1758f0b67330128aacff59485，main/d081cb4b781303a53d4091771228c3984a14d09f；14份T003改动（1Java+13Markdown），index空，无活动任务。全部属于本批成果，保全，不增加产品改造。
- Primary openworld-release-engineer；Android/Security源码证据见[T003](T-2026-12-02-003-identity-capture-visible.md)，无子代理。风险medium（Git/编排）；V0复核、V2仅受理记录，设备IDV-01/02/08/14待验。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR-0031/D-039无本轮新决策。STATE/WORK-20261202-004-r1 / CE-20261202-T004-01。

## T1—T4. Scope / Impact / Plan / Confirmation

本轮原请求已明确授权，不重复审批。提交说明“修复验证界面导致PC黑屏的问题”，范围T003与必要交付文档。推送后核对准确远端ref与源码SHA，再单次触发`.github/workflows/Build-Clients-BT.yml`（既有id394791509），ref=test、Platform=Both、BuildMode=常规编译。

工作流仅workflow_dispatch、contents:read；沿用Ubuntu22.04/Android arm64、Windows2022/x64、Rust1.75/Flutter3.24.5/NDK27及既有临时测试签名/Actions产物。不改工作流/版本/main/依赖/生成文件，不执行本机构建、设备操作、生产签名或发布。连接器无dispatch能力、gh不存在，以现有Git认证在内存调用REST，不输出或落盘凭据。

恢复点为起始HEAD，回滚须新提交且另行授权，禁止强推/重写历史。远端分支漂移或范围外修改需先核对；构建响应不明确时不自动重发。正式最高需V3，本轮按不监控要求仅交付请求受理事实。

## T5/T6. Execution / Verification

待执行：15文件精确暂存（14份T003成果+本任务）；暂存集合、两行Java差异、diff/new links检查；commit/push并核对ref；单次dispatch后记录脱敏回执和HTTP结果。HTTP204只表示受理，不表示双端编译通过；不查询run ID或产物。

T003精确源码对比V0沿用；本轮无产品语义增量。V1/V3 NOT_RUN、V2最终待定、V4/V5 N/A；不以旧构建代替本批。工具链/产物/hash/签名结果不在本轮监控范围。

## Security / Release / Documentation

仅同源Git交付/既有CI，无新权限/凭据/外部资产。检查origin目标和workflow路径/状态，认证仅内存传给GitHub；不输出值。G2/G3未建立，构建产物不可宣称已通过或发布。

完成后同步Task/State/Work/Changelog/History/Event/Memory、当前合同、Build/Debug/Actions与矩阵；回执仅Markdown补交，不二次触发。Baseline/ADR/D-039/External Registry/规则/Skills reviewed-no-change，无新决策/资产/工具链。仅保持test，main与Rust/portable2.0.26、Flutter2.0.26+59不变。

## T7/T8. Handoff

待记录源码SHA、受理时间及最终边界；用户明确不监控，编译最终结果保持unknown，不将编排完成写成编译成功。

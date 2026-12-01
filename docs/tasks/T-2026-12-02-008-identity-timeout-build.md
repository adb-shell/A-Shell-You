# T-2026-12-02-008 — 五分钟验证调整提交与双端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（Git交付与编排请求受理）。

## T0. Authority / Baseline

- 用户明确要求提交推送test，Android/PC双编译，不监控。授权精确stage/commit/push origin/test及单次既有Both/常规编译；受理后不查询run/jobs/logs/artifacts，不重试/取消。
- 起点test/16cf917ef0d23ea7d7be95719774a6178ab1f100，main/d081cb4b781303a53d4091771228c3984a14d09f；17份T007成果（2产品+15Markdown），index空，无活动任务；完整保全，无产品扩展。
- Primary openworld-release-engineer；Flutter/Network/Rust/Android/Security源码证据见[T007](T-2026-12-02-007-identity-panel-timeout.md)，无子代理。风险medium（Git/编排）；V0复核、V2仅编排受理，IDV-01/02/05/16运行待验。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR-0031/D-039无本轮新决策。STATE/WORK-20261202-008-r1 / CE-20261202-T008-01。

## T1—T4. Scope / Impact / Plan / Confirmation

本轮请求已明确授权，不重复审批。提交说明“精简PC验证说明并延长验证期限至五分钟”，仅T007成果和必要交付记录；推送后核对远端ref完整SHA，再单次触发`.github/workflows/Build-Clients-BT.yml`（既有id394791509），ref=test、Platform=Both、BuildMode=常规编译。

工作流只workflow_dispatch、contents:read，沿用Ubuntu22.04/Android arm64、Windows2022/x64、Rust1.75/Flutter3.24.5/NDK27、临时测试签名及Actions产物；不改工作流/main/版本/依赖/生成文件，不执行本机构建、设备、生产签名或发布。连接器无dispatch能力，沿用现有Git认证在内存调用REST，不输出或落盘凭据。

恢复点为起始HEAD；回滚另授权且通过新提交，不强推/改写历史。远端漂移/范围外变更先核对，响应不明确不自动重发。完整5分钟需双端新构建，混装旧端仍受120秒限制；正式最高需V4，本轮只交付Git与请求受理。

## T5/T6. Execution / Verification

18文件精确暂存（17份T007成果+本任务），暂存集合、产品差异、git diff --cached --check与24处新增本地链接通过。提交 **f777f7e6014923347ef82369288387b28d5b9d50**，说明“精简PC验证说明并延长验证期限至五分钟”，153增/13删；push origin/test成功。触发前GitHub ref API完整SHA同源、工作区clean，workflow394791509 path及active状态核验。

**2026-12-02 01:25:46 Asia/Tokyo / 2026-12-01 16:25:46 UTC**，单次POST workflow394791509、ref=test、Platform=Both、BuildMode=常规编译，返回 **HTTP204 accepted**。脱敏回执`.git/codex-builds/T-2026-12-02-008-dispatch.json`，无凭据落盘。按要求不监控，未查run/jobs/logs/artifacts、不重试/取消；未取得run ID或产物，V2最终 **unknown**。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml)。

沿用T007计时/清理/权限/词法/import V0；本轮无产品逻辑变更。V1/V3/V4 NOT_RUN，V2最终unknown，V5 N/A；不查询run ID、产物、日志，不以旧构建或HTTP受理证明本批编译/真机通过。

## Security / Release / Documentation

仅同源Git和既有CI，无新权限/凭据/外部资产；核验origin与workflow path/active，认证只传GitHub。G2/G3未建立，不宣称产物或发布成功。

已同步Task/State/Work/Changelog/History/Event/Memory、当前合同、Build/Debug/Actions、矩阵与入口；回执纯Markdown补交，不二次编译。Baseline/ADR/D-039/External Registry/规则/Skills reviewed-no-change，无本轮新决策/工具链/资产。保留test，main与Rust/portable2.0.26、Flutter2.0.26+59保持。

## T7/T8. Handoff

STATE/WORK-20261202-008-r2 / CE-20261202-T008-02，N/A — no decision delta。源码f777f7e已推送，单次双端编排HTTP204受理；回执纯Markdown补交推送，不二次触发。保留test，main/d081cb4及版本/工作流不变。遵守不监控，最终编译/设备结果unknown/NOT_RUN；完成范围仅Git交付与请求受理。

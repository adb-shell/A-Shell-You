# T-2026-12-02-011：Windows被控提示修改提交与Windows编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；implementing / T5。

## T0. Authority / Baseline

- 当前用户明确“提交并仅编译windows”，授权精确stage/commit、为CI推送origin/test及一次现有Windows工作流编排。主分支、版本、Android、生产发布均不在范围；历史授权不继承。
- 起点test/de1fff597f75f91e3cfcb2a1f7d3e7e82d33874e，main及远端test同SHA；11份T010成果（2Dart+9Markdown），index空，无活动任务。保全全部既有成果，不增加产品逻辑。
- Primary：openworld-release-engineer；Flutter/Rust/Security复核沿用[T010](T-2026-12-02-010-windows-cm-hidden.md)；同一Codex执行，无子代理。风险medium；本次目标V2，WIN-CM-01—04等V3仍待设备验收。
- Baseline：[Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，ID OW-BL-2026-11-21-956ecf4-embedded-adb-worktree；实际源码起点de1fff5。STATE/WORK-20261202-011-r1 / CE-20261202-T011-01。ADR/Decision：N/A — no decision delta。

## T1—T4. Scope / Impact / Plan / Confirmation

提交T010成果及本交付记录，说明“隐藏Windows被控连接提示窗口”；精确暂存后核对文件集合、diff和新增本地链接，再commit/push test。推送后核对完整HEAD与远端ref一致，再单次POST `.github/workflows/Build-Clients-BT.yml`，ref=test、Platform=Windows、BuildMode=常规编译。响应不明确不自动重复请求。

当前workflow仅workflow_dispatch，Windows job条件仅Windows/Both，Android job条件仅Android/Both；Windows2022/x64、Rust1.75、Flutter3.24.5及既有缓存、临时测试签名、EXE/ZIP与Actions产物保持。工作流无Git回写/生产发布。本轮不修改workflow，不在本机执行product build，不合main，不改版本，不执行设备验收。

GitHub连接器没有dispatch接口，本机gh不可用时使用既有Git认证在内存向GitHub REST发起请求；不输出/落盘凭据。只读构建结果优先连接器。恢复点为de1fff5，回滚需正常新提交，不强推或重写历史。无外部资产变化；EXT-BUILD-004/EXT-CI-001沿用既有CI。

## T5/T6. Execution / Verification

- V0：T010产品差异已复核，git diff --check通过；提交与链接复核待执行。
- V2：待编排和核对精确source SHA的Windows结果。
- V1/V3/V4：NOT_RUN；V5：N/A。Windows行为验收不以编译成功替代。

## Security / Release / Documentation

仅使用既有origin/test与CI入口，认证限GitHub，不涉及生产凭据或部署。沿用临时自签名测试产物，不声称生产发布。记录build/source/run/artifact证据，结果与内存同步后纯Markdown补交，不再次编排。

## T7/T8. Handoff

待回填source commit、运行链接、结果与产物；同步Task/State/Work/Changelog/History/Event及Build/Debug/Actions记录。ADR/Baseline/External Registry/规则/Skills无变化。保留test，main/de1fff5及版本保持。

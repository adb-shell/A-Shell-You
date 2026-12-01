# T-2026-12-02-009 — 恢复f777f7e产品基线并合入main

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；implementing / T5。

## T0. Authority / Baseline

- 用户明确要求“回退到f777f7e，再把test合并到main并推送到GitHub”，随后main/test同步对齐、主工作区test等待，不编译、不监控。授权正常revert/commit/merge/push与必要任务文档；保留历史，不reset/强推，不做新产品修改/版本/设备/发布。
- 输入main/d081cb4b781303a53d4091771228c3984a14d09f、test/7729b6c81ece6229086344f183aef936efab8d9c；fetch后本地/远端一致、两工作区clean、index空、无活动任务，main/test独有0/17。
- 目标产品基线f777f7e6014923347ef82369288387b28d5b9d50；后续1239e05仅构建回执文档，7729b6c仅2产品文件3处验证文案变化。撤销7729b6c即可恢复全部非Markdown产品tree到目标，同时保全真实构建/任务历史。
- Primary openworld-master + openworld-release-engineer；既有领域/Security证据见[T007](T-2026-12-02-007-identity-panel-timeout.md)，无子代理。风险low（恢复已知产品tree与快进），本轮最高V0；IDV-01/02/05/16及键盘真机状态不提升。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR-0031/D-039保持，无新决策/外部资产。STATE/WORK-20261202-009-r1 / CE-20261202-T009-01。

## T1—T4. Scope / Design / Confirmation

使用正常逆向提交撤销7729b6c的三处文案，恢复Android“请输入验证码，以验证身份。”以及PC双方约定验证码/人工核对提示。目标包含五分钟输入期、独立结果清理、既有页面布局/投屏可见与键盘成果；用户原请求已授权，无需重复确认。

在主工作区test执行revert --no-commit，精确核对两产品文件及全量非Markdown tree与f777f7e一致后，将必要登记文档一并正常提交。main已是test祖先，用现有main工作区`C:/Code/A-Shell-You-main-adb-20261113`执行merge --ff-only test；主工作区`C:/Code/A-Shell-You`保留test，两支达到相同提交后原子push origin main test。

推送后核对远端两个SHA、本地ahead/behind=0/0、tree及两工作区clean。回执仅Markdown补交到test，再快进main并原子推送两支，最终仍完全对齐。不创建/删除worktree、不stash、不历史改写。若远端漂移、用户变更或冲突则先保全核对；撤回本次需另行正常revert。

## T5/T6. Execution / Verification

待执行：回退、目标tree与暂存集合核对、快进、原子推送、本地/远端对齐。版本文件及唯一工作流相对main无变化；Build-Clients-BT仅workflow_dispatch，未授权且不触发CI或查询旧运行。

V0：Git ancestry/恢复点、差异/链接、全量非Markdown tree相同、版本/CI无差异、分支SHA/0-0、两工作区清洁。V1—V4 NOT_RUN、V5 N/A；本次合并不提升编译或运行证据。f777f7e既有双端编译仅HTTP204，最终unknown，继续不监控。

## Security / Release / Documentation

恢复双方约定的应用验证码文案与原人工核对用途；不加入支付密码收集、权限或传输变化。保留当前任务及既有回执文档，不伪造历史验证结论。Rust/portable2.0.26、Flutter2.0.26+59保持；无签名/产物/部署/发布。

完成后同步Task/State/Work/Event/Changelog/History/Memory、入口与当前身份验证合同；Decision/ADR/Baseline/External Registry/Build/Debug/Matrix reviewed-no-change，N/A — no decision delta。仅merge/push与对齐，不编译/监控/设备。

## T7/T8. Handoff

待记录恢复提交与两支推送回执；最终主工作区test等待工作，main/test本地远端同SHA、0/0且clean。源码与f777f7e相同，提交SHA因保留历史和交付记录而不同。

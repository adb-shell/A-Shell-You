# T-2026-12-02-017：Windows回退基线合入main并同步test

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-02 Asia/Tokyo；complete / T8（Git合并与同步；不编译/监控）。

## T0. Authority / Baseline

- 用户明确“合并到main，然后test也同步最新，之后切换到test等待下一次修改”，授权正常合并、必要文档提交、推送main/test和最终test同步；不编译、不监控，不恢复旧构建授权。
- 起点main/de1fff597f75f91e3cfcb2a1f7d3e7e82d33874e，test/959cd1eed101af49cfadc2e07647f114542859db，本地远端各自一致，两工作区clean/index空；main...test=0/3，可快进。
- 主工作区C:/Code/A-Shell-You保持test，main使用已有C:/Code/A-Shell-You-main-adb-20261113工作区；不创建新工作区，不覆盖其他修改。
- T016按用户要求已将本地/远端test从27486d1精确回退959cd1e；本地备份codex/backup-before-959cd1e-20261202-231053保全原历史。CURRENT_WORK带回的T013 active/T5为目标提交的历史记录，不是实际未完成授权；根据本会话与本地脱敏回执修正为已交付、不监控、最终unknown。
- Primary openworld-release-engineer，同一Codex执行与复核，无sub-agent；Risk medium，最高V0 Git/树一致性核验，设备仍需V3。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；实际源码以959cd1e为准。
- STATE/WORK-20261202-017-r1 / CE-20261202-T017-01；ADR/Decision/External Registry：N/A — 无新产品、决策或外部资产。main/test不强推、不改版本/工作流、不操作设备或生产。

## T1—T4. Scope / Impact / Plan / Confirmation

main快进纳入b2088a3、5c4da48、959cd1e：Windows被控CM默认隐藏、Windows控非Android时隐藏Android状态组，以及已有历史记录。产品差异仅4份Dart；不引入已回退的Windows权限/托盘/自启动源码。

先将main快进到test源码基线并原子推送main/test；再补纯Markdown任务/状态回执，纠正T013历史指针并记录当前合并事实。文档提交后两分支继续快进对齐、原子推送；最终主工作区在test，HEAD与main和远端两支一致、两个工作区clean。恢复点de1fff5/959cd1e及已有本地备份保留；若出现分叉、远端漂移或用户重叠修改，停止扩展操作并核对，不采用force/reset解决。

## T5/T6. Execution / Verification

- 初检：test/main本地远端一致、两工作区clean、main...test=0/3；已核对产品差异4份Dart，无Rust/Android/构建/版本变更。
- V0：main工作区git merge --ff-only test成功，从de1fff5快进到959cd1e；首次git push --atomic origin main test成功，live remote main/test均959cd1eed101af49cfadc2e07647f114542859db，main...test=0/0、main工作区clean。回执13份Markdown精确暂存，diff检查与18处新增本地链接通过，无非Markdown变更。纯文档补交后再次快进同步与原子推送，最终ref/clean检查记录于主工作区.git/codex-merges/T-2026-12-02-017-receipt.json。
- 正式V1—V4 NOT_RUN，V5 N/A；版本、workflow及所有非Markdown文件与959cd1e保持一致。本任务没有新构建或设备操作。
- T013的959cd1e旧Both构建曾HTTP204并定位run46889421395，用户“不监控”后停止查询，最终unknown；本任务不查询或重触发。WIN-CM-01—04、WIN-STATUS-01—03仍待设备验证。

## T7/T8. Documentation / Handoff

T013历史记录已修正为complete、不监控、最终unknown；CURRENT_WORK置空，STATE/WORK-20261202-017-r2 / CE-20261202-T017-01/02。同步Windows/Build/Debug/Actions合同、TEST_MATRIX、PROJECT_MEMORY、TASK_HISTORY、CHANGELOG与事件记录；无新ADR/外部资产变化。

回执仅Markdown补交，两支继续同SHA；最终主工作区位于最新test并等待下一次修改。合并源码基线959cd1e保留，T014/T015的权限/托盘/自启动源码不在本次合并中，备份分支仍保全27486d1；不强推、不改版本、不触发或监控/取消CI。

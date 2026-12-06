# T-2026-12-06-015：保全提交历史后删除win分支并返回test

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（分支删除、历史保全与返回test）。沿用openworld-release-engineer，单Codex范围/安全复核，无agent；风险medium，Git/V0任务。用户明确授权删除本地与远端win、切换test，并要求所有win提交已保存在main/test且两支同步。只删除分支引用，不删除源码/提交对象、不改写历史，不编译/监控/部署或操作其他仓库。

输入主工作区win/721120a14bad47060c8540c5a7c648a47212fdec，main关联工作区和主工作区clean，index空；fetch后本地main/test/win及origin对应三支全部同SHA。当前任务登记无冲突，T014已完成。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)仅作关联；实际基线为当前提交，版本/产品保持。ADR/Decision/External Asset N/A。

删除前验证：win与origin/win各自相对本地main/test和origin/main/test的未包含提交数全部0；win reflog的9个不同历史tip均通过四支ancestor检查。已提交Windows功能、独立清理工具和当前仓库HTTPS修改全部可从main/test历史访问。历史被用户主动改写、且不在当前ref/reflog可观察范围的对象不作推断。

方案：切换test；以预期远端win SHA的lease保护删除，若他人推进win则拒绝删除并重新核对；本地使用git branch -d的已合并保护，不使用-D。完成后核对两端win不存在、main/test继续包含原win tip。只提交本任务文档回执，将main/test快进并原子同步，主工作区保持test。无需创建重复备份分支，已核对的main/test历史就是保留入口；如需恢复分支，可从上述原tip重建，当前不执行。

执行结果：git switch test成功；对refs/heads/win使用expected SHA=721120a14bad47060c8540c5a7c648a47212fdec的lease删除远端成功，本地git branch -d win成功。该lease仅用于防止并发变化后误删分支，不用于强制覆盖任何提交历史。删除后ls-remote仅返回main/test且仍同721120a，本地win不存在。切换保留本任务工作区记录，没有产品文件修改。

本批回执只改Markdown：记录删除结果、历史保全及后续在test工作；回执提交后main快进test并原子推送两支，最终SHA以Git/交付回复为准。最终验收核对本地/远端win均不存在、原win tip在四个main/test refs中仍为ancestor、main/test同SHA且origin为0/0、主工作区test及两个工作区clean。静态diff/范围/引用检查；不执行编译/测试/监控，不操作其他仓库/生产。

STATE/WORK-20261206-015-r2 / CE-20261206-T015-01/02；同步入口、任务、薄记忆；D-ID/ADR/基线/资产无变更。旧CI仍unknown，无本轮构建或运行验证声明。此前“保留win”说明仅属历史时点，后续开发从已同步main的test继续。

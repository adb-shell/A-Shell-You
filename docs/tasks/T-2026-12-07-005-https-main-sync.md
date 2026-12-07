# T-2026-12-07-005：HTTPS v7 两仓提交与 main/test 同步

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-07 Asia/Tokyo；complete/T8。

## T0—T4. Authority / Requirements / Plan

用户明确要求将本次HTTPS脚本修改在client/API两个仓库提交，合main并推送，同步test，最后回到test等待。授权本次文件的精确stage/commit、fetch、正常merge、main/test push及最终分支同步；不改产品/版本，不触发或监控编译，不部署服务器、不删除用户文件、不force push。

Primary/Release为openworld-release-engineer，同一Codex执行及范围复核，无子agent。入口/规则/Task Protocol/Workflow已读；Baseline28 / OW-BL-2026-11-12-unified-config-main仅历史参照，实际合并基点client test/main=e88f26c、API test/main=5bcd407。关联实现[T004](T-2026-12-07-004-https-remove-restore.md)，HTTPS-RESTORE/SITE矩阵；无新ADR/外部资产/产品决定。

起点两个主工作区均test，待提交均为T004脚本、测试、说明、哈希、保险目录ignore及相关文档。client另有未跟踪用户清理日志，SHA256为66904a6798240c574b063c28fc27eb96383923d36dfe94e965259ffe07b09f49，明确排除，不读取内容、不删除/移动/忽略。两个既有main工作树干净。fetch后远端未前进，所有分支仍同各自基点；默认hooksPath无自定义配置。

方案：精确暂存→两仓各提交→既有main工作树快进合入→主工作区test显式快进对齐main→每仓atomic push main+test→核对远端SHA、0/0和工作区。合并回执仅Markdown，继续同步main/test。若远端并发前进则正常保留整合，禁止强推丢历史。

## T5. Change Record

仅交付T004既有修改及本任务回执。脚本两份LF字节相同，SHA256 4a41e675398428556e0abe20eacfc90601aa741dfee000f4aff53277548d3117；API清单匹配。client独立测试脚本及记录一同提交，API仅.gitignore和scripts/OpenWorld-HTTPS内三文件。原日志不暂存。

## T6. Verification

静态diff/脚本摘要和T004完全一致，沿用同源58项隔离检查及Bash语法PASS，不重复执行未变化的测试。客户端工作流仅手动，API工作流手动或tag触发；本次分支推送不请求编译。Linux宝塔/systemd/ACL实机仍NOT_RUN。

源码交付：client提交`d83cf5150d9b753917d96e8867b3a36e0b553def`（16文件，包含T004与本任务初始记录），API提交`8d2d24058d405de40010fa5a6ba6f9715661356c`（4文件）。既有main工作树均成功ff-only合入，两个主工作区显式switch test并ff-only对齐main，各自atomic push main/test成功。ls-remote确认首轮远端main/test分别同上述SHA，local/origin两支ahead/behind均0/0。

两main工作树clean，API主工作区clean；client主工作区tracked/index clean，仅保留原用户未跟踪日志，未纳入提交。两份脚本及API哈希清单一致、LF保持。最终只补本任务及7份Markdown记忆回执，继续快进同步并推送client main/test；不改变脚本、API提交或验证结论。最后仍逐仓核对远端SHA/0-0/工作区，主工作区均test。

## T7—T8. Handoff / Memory Sync

STATE/WORK-20261207-005-r2 / CE-20261207-T005-01/02。任务/State/Work/Event/History/Changelog/Memory/入口同步；Decision/ADR/Registry reviewed-no-change。活动任务0，两仓test等待下一任务；无构建/监控/服务器部署/版本变化，未操作API-WEB。仅源码交付，不代表已更新服务器上的脚本。T004中的“未提交”等为当时状态，由本回执替代。

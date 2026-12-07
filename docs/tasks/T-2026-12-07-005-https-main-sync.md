# T-2026-12-07-005：HTTPS v7 两仓提交与 main/test 同步

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-07 Asia/Tokyo；implementing/T5。

## T0—T4. Authority / Requirements / Plan

用户明确要求将本次HTTPS脚本修改在client/API两个仓库提交，合main并推送，同步test，最后回到test等待。授权本次文件的精确stage/commit、fetch、正常merge、main/test push及最终分支同步；不改产品/版本，不触发或监控编译，不部署服务器、不删除用户文件、不force push。

Primary/Release为openworld-release-engineer，同一Codex执行及范围复核，无子agent。入口/规则/Task Protocol/Workflow已读；Baseline28 / OW-BL-2026-11-12-unified-config-main仅历史参照，实际合并基点client test/main=e88f26c、API test/main=5bcd407。关联实现[T004](T-2026-12-07-004-https-remove-restore.md)，HTTPS-RESTORE/SITE矩阵；无新ADR/外部资产/产品决定。

起点两个主工作区均test，待提交均为T004脚本、测试、说明、哈希、保险目录ignore及相关文档。client另有未跟踪用户清理日志，SHA256为66904a6798240c574b063c28fc27eb96383923d36dfe94e965259ffe07b09f49，明确排除，不读取内容、不删除/移动/忽略。两个既有main工作树干净。fetch后远端未前进，所有分支仍同各自基点；默认hooksPath无自定义配置。

方案：精确暂存→两仓各提交→既有main工作树快进合入→主工作区test显式快进对齐main→每仓atomic push main+test→核对远端SHA、0/0和工作区。合并回执仅Markdown，继续同步main/test。若远端并发前进则正常保留整合，禁止强推丢历史。

## T5. Change Record

仅交付T004既有修改及本任务回执。脚本两份LF字节相同，SHA256 4a41e675398428556e0abe20eacfc90601aa741dfee000f4aff53277548d3117；API清单匹配。client独立测试脚本及记录一同提交，API仅.gitignore和scripts/OpenWorld-HTTPS内三文件。原日志不暂存。

## T6. Verification

静态diff/脚本摘要和T004完全一致，沿用同源58项隔离检查及Bash语法PASS，不重复执行未变化的测试。两仓Git范围/索引/分支/远端核对待最终回执。客户端工作流仅手动，API工作流手动或tag触发；本次分支推送不请求编译。Linux宝塔/systemd/ACL实机仍NOT_RUN。

## T7—T8. Handoff / Memory Sync

STATE/WORK-20261207-005-r1 / CE-20261207-T005-01；最终补充提交SHA、远端一致性和工作区状态。任务/State/Work/Event/History/Changelog/Memory同步；Decision/ADR/Registry reviewed-no-change。仅源码交付，不代表已更新服务器上的脚本。

# T-2026-12-06-014：Windows与运维脚本合入main并同步三分支

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（源码提交、三支快进及远端同步）。Primary/Release为openworld-release-engineer，同一Codex进行范围与安全复核，无agent。风险medium（Git合并/远端同步），本任务最高验证V0；不改变产品行为或重新执行脚本。

## T0—T4：授权、输入与方案

用户要求合并到main、同步test/win并提交，随后明确“把当前仓库的HTTPS修改也一并提交”。本次授权当前客户端仓库的暂存/提交、快进合并和三分支推送；不扩展到API或WEB仓库，不编译/测试/部署/监控，不清理宿主服务或文件，不重写历史。完成后主工作区保留win。

输入win/e2e1590440a6f9ec561b22888785e9ccef363eb4，main/test同c1cac5bcb3f343270cf99cbef3246afa429c61ea；已fetch精确三个分支，本地与各自远端均0/0，main是win祖先，win领先6提交。main关联工作区clean；win有18份未提交文件，index空，来自T012 HTTPS v6及T013独立Windows清理工具，全部纳入用户确认范围。CURRENT_WORK无其他活动任务，state-consistent；历史任务不提供本次授权。

沿用历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际输入以本次Git观察为准。保留D-041/ADR-0033、版本2.0.26/2.0.26+59及既有工作流；工作流仅workflow_dispatch，本次push不触发构建。Decision Log/ADR/External Asset Registry评估N/A，无新设计/资产。

方案：提交已确认工作区差异与本任务记录；main在既有工作区--ff-only合入win，test同样--ff-only同步；核对三支SHA后向origin原子推送。远端若出现独有提交或非预期差异则重新核对并正常合并，不强推、不reset、不丢弃已有改动。首轮回执再以纯Markdown补交并保持三支一致，不触发编排。需要回滚时使用正常恢复提交，未授权自动回滚或历史改写。

## T5—T6：范围与验证

合并包括win已有Windows默认权限、便携服务/托盘/标准SCM恢复及菜单调整；新增提交包括T012 HTTPS冲突菜单、备份/恢复、同目录日志和离线用例，以及T013独立cleanup-openworld.cmd/说明和配套记录。本次不重新修改这些脚本功能，不执行清理、Nginx或服务配置。

T012原29项离线用例PASS、T013原Windows PowerShell 5.1语法PASS沿用原证据，不扩大为新运行结论。用户另回传一次T013执行日志：结束程序进程、两轮复查后SUCCESS；仅为user-reported单次样本，OS版本未提供，没有30秒后/重启复查或外部锁场景证据。CLEAN-WIN-01—08正式矩阵仍NOT_RUN。旧Windows CI最终unknown，未查询。

本轮V0通过：分支祖先/工作区/范围、diff whitespace、新增文档相对引用、已暂存19文件与确认清单、三个脚本源码SHA256保全和三支ahead/behind。没有产品编译、测试执行、签名、发布或生产操作。

## T7—T8：记录与交付

首轮提交44462cc58e9ab782a49a524b7940bb31ee7ea33b（添加Windows一键清理工具并完善HTTPS站点配置），19文件，含全部T012/T013待交付内容与T014初始记录。main通过既有工作区merge --ff-only合入win；test经祖先检查及expected-old CAS更新，均为快进，没有新merge冲突或历史改写。相对原main共60文件，包含win已有6提交及本次源码提交。

git push --atomic origin main test win成功；随后ls-remote证明远端三支均44462cc58e9ab782a49a524b7940bb31ee7ea33b，本地三支同SHA且各自origin为0/0。主工作区win与main关联工作区均clean，index空。cleanup CMD、HTTPS主脚本及离线用例的工作区字节哈希在合并前后保持相同。

STATE/WORK-20261206-014-r2 / CE-20261206-T014-01/02；同步任务、薄记忆、Windows/Debug和入口。此回执仅Markdown补交，三支继续快进并原子推送至同一最终提交；最终SHA由Git记录及交付回复给出，不自引用提交SHA。T012/T013以前的“未提交”均为历史观察；API/WEB仓库未操作，版本保持，没有编译/监控或生产变更，旧CI仍unknown。

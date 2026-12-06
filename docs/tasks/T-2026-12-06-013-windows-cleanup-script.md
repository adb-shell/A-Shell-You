# T-2026-12-06-013：Windows独立一键清理CMD

2026-12-06交付后反馈：用户回传一次执行日志，脚本结束一个程序进程并连续两轮未发现目标残留，报告SUCCESS。标记user-reported单次清理样本，未提供OS版本，未独立复核重启/30秒后状态或完整矩阵；下方NOT_RUN指Codex未执行及正式矩阵仍待验。提交/三支同步由[T014](T-2026-12-06-014-win-main-test-sync.md)另行交付。

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（独立工具源码/V0）。用户当前明确要求新建Win10/11独立清理脚本，清除本程序服务、自启动、专属解压/配置/临时内容，遇占用定位进程并强制停止后重试。仅生成/检查脚本，不运行实际清理，不修改客户端启动流程，不提交编译或监控。

输入win/e2e1590440a6f9ec561b22888785e9ccef363eb4，保全T012的13份既有未提交文件；已记录初始SHA256，index空。Primary Windows/Rust，Security由同一Codex复核，无agent，风险high。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)只作追溯，实际以当前源码为准。T010取消的“客户端自动创建卸载脚本”仍不实施；本任务是单独交付的手动清理工具。

设计：单CMD封装Windows PowerShell 5.1及内嵌C# Win32辅助；保留UAC。固定服务OpenWorld/OpenWorldWatchdog，验证服务可执行路径属于程序已知目录，先撤销恢复并Disabled，再停止/删除。清理Program Files/OpenWorldPortable、历史Local/OpenWorld、Roaming/OpenWorld配置/日志、LocalService/SYSTEM对应目录及可归属的临时文件/Run登记。原下载EXE位于这些专属目录之外时保留；不清空共享Temp、不泛删同名进程、不清用户主动导出的文件、系统事件日志或CNG密钥库。

删除使用校验后的绝对本地路径；拒绝重解析点，保持目录句柄及以句柄标记删除，防止目录遍历期间替换路径。Restart Manager定位文件占用，比较PID/创建时间及实际可执行路径，并拒绝终止系统关键进程、非本程序服务和清理工具自身。仅重试真实残留，持续失败返回非零与日志，不以无限循环/假成功替代完整核验。禁止执行来自日志/注册表的任意命令。

交付：[cleanup-openworld.cmd](../../scripts/cleanup-openworld.cmd)、[使用说明](../../scripts/cleanup-openworld.md)。纯ASCII CMD/CRLF封装Windows PowerShell 5.1；--preview查看目标，真实执行预检查后在脚本旁创建唯一报告。最多30轮、每轮2秒间隔，每个进程终止等待最多10秒；两轮复查无目标残留才返回0，否则返回2，UAC取消返回5。无需客户端编译或第三方工具，不自动删除脚本/报告。普通安装版未知路径、离线用户Run、系统事件/CNG密钥库及用户主动导出文件不在清理范围，具体边界见说明。

V0：实际系统Windows PowerShell 5.1.20348.5773对内嵌PowerShell进行AST语法解析，无错误；CMD引导与提升启动字符串语法/转义、C# API/布局/路径边界/句柄生命周期、脚本目标与重试错误路径静态复核。没有执行Add-Type/C#辅助、预览或实际清理，不能据此宣称Win10/11完整卸载已实测。git diff --check与新增相对引用检查通过；正式CLEAN-WIN-01—08全部NOT_RUN。无客户端产品、协议、版本、依赖或工作流变更；External Asset Registry无新依赖，Decision Log/ADR评估N/A（独立手动运维工具，不改变产品合同）。

正式验证需求：在带快照的隔离Win10/11 VM放置测试程序与哨兵文件，先执行CMD --preview，再由VM管理员双击授权执行；覆盖矩阵全部CLEAN-WIN用例并收集返回码/报告、服务/文件差异、30秒后及重启复核。该流程会删除测试配置并终止占用应用，当前未授权在宿主运行，也未执行。脚本不承诺解除系统保护/目录锁或处理被外部不断重建的资源，报告残留而非无限重试。

STATE/WORK-20261206-013-r2 / CE-20261206-T013-01/02；同步Windows/Security/Debug、任务/薄记忆及矩阵，保全T012内容。删除配置不可逆，仅在用户主动运行独立脚本并通过UAC后执行。停止使用工具即可撤回本次交付；源文件回滚不能恢复已清除的用户配置，恢复数据依赖执行前用户备份。win/e2e1590及main/test refs、index保持；旧Windows CI最终unknown，本任务不查询。

API依据（源码静态核对）：[SetFileInformationByHandle](https://learn.microsoft.com/en-us/windows/win32/api/fileapi/nf-fileapi-setfileinformationbyhandle)用于同句柄属性/删除标记，[RmGetList](https://learn.microsoft.com/en-us/windows/win32/api/restartmanager/nf-restartmanager-rmgetlist)与[RM_PROCESS_INFO](https://learn.microsoft.com/en-us/windows/win32/api/restartmanager/ns-restartmanager-rm_process_info)提供文件占用者身份，[IsProcessCritical](https://learn.microsoft.com/en-us/windows/win32/api/processthreadsapi/nf-processthreadsapi-isprocesscritical)用于关键进程保护。以上资料不能替代VM运行验证。

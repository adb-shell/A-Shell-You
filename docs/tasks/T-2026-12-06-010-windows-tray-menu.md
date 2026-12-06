# T-2026-12-06-010：按指定基准仅移除两个托盘菜单

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（源码/V0）。Primary Rust，同一Codex复核，无agent；风险low。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)仅追溯，实际基准为win/080ed19418056e1147483088071c5dd2db9e334d。

用户最新明确回到080ed19，再仅执行第1项：移除托盘“启动后台服务”“卸载后台服务”，取消第2项独立完整卸载。HEAD本来就是该SHA；已将三份未提交tracked文件恢复为基准，删除本轮新建的未跟踪卸载计划文档，并通过git status及git diff --exit-code确认工作区clean后再修改。未改写提交历史。第2项当时只有计划记录，未实现脚本/清理/临时目录代码，也未执行宿主操作。

唯一产品变更为[src/tray.rs](../../src/tray.rs)：删除两个MenuItem的声明、追加及事件分支；Open、Stop service、停止运行并退出程序和双击行为保持。解压/配置/临时目录、服务创建/恢复/卸载、设置页入口均与080ed19一致。不提交/推送/编译，不监控T009，main/test/版本保持。

V0：检查差异、已删除变量引用、Windows cfg与剩余事件分发、相对链接及diff --check；无新增自动测试。WIN-SVC-14及托盘外观正式运行NOT_RUN，WIN-SVC-05仅改为现存设置/应用列表入口。《编译验证需求》：另行授权Windows常规编译，检查两菜单缺失、剩余菜单/双击及设置页服务管理正常；旧T009结果unknown不能覆盖本次。

STATE/WORK-20261206-010-r2 / CE-20261206-T010-01。同步Windows、ADR-0033/D-041菜单说明、TEST_MATRIX与任务记忆。无新增资产/依赖/ABI，External Asset Registry无变化；回退本次源码仅需还原tray菜单，所有运行行为待正式验证。

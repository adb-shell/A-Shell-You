# T-2026-12-06-008：Windows标准服务故障恢复

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（源码/V0，正式运行待验）。

## T0—T4. Authority / Baseline / Design

用户明确使用Windows标准服务故障恢复：主服务/守护被异常结束（包括任务管理器人为结束进程）后30秒恢复，只运行后台/托盘；进程可见，保留正常停用、手动禁用及卸载。用户最新澄清不应因结束一次进程永久失去恢复，但手动禁止服务或卸载必须有效。不得隐藏进程或对抗管理员禁用。C2源码/配套文档/V0；没有提交/编译/监控或宿主SCM/注册表/进程终止/重启授权。

起点win/26a169e5cad858d87645bc2878e6933d383ac178，index空，保全T005—T007的19份未提交文件（4产品/15 Markdown）。Primary Rust，同一Codex按Master/Security复核服务生命周期，Flutter界面管理入口沿用，无agent。风险high，V2/V3/V4正式环境待验。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际以当前工作区为准。D-041/ADR-0033补充SCM故障恢复及停用优先；无新依赖/ABI/外部资产。

## T1—T3. Findings / Plan

- 主服务和守护原来只有AutoStart，没有SCM故障恢复；两个进程都结束后应用内守护无法执行。
- 两项服务均配置首/次/后续Restart、每次30秒；仅异常未报告Stopped才触发，不启用非崩溃失败恢复。不使用重启机器、外部命令、驱动或新启动项。注册时读回核对，失败返回并尝试恢复原策略；已有服务也补齐。
- 常规服务停止不由守护重新拉起，异常服务恢复交给SCM。守护保留登录/托盘恢复和用户此前明确的Exit临时退出30秒恢复；显式停用/卸载撤销守护且禁用服务，防止已排队SCM恢复。手动Disabled优先于待执行的Exit恢复，不把管理员禁用改回AutoStart。
- 应用Stop成为正常停用两服务（直到显式Start或双击），Exit继续是已约定的临时退出；卸载停止/删除两服务及恢复配置。已登录桌面的托盘在守护首次恢复后立即检查，避免再叠加30秒；日常托盘丢失仍30秒。无Explorer时只后台，不打开主窗口。
- 延迟为SCM配置值，不承诺系统调度精确实时；正常服务管理器Stop/Disable与任务管理器结束进程不同。

## T5/T6. Implementation / Verification

使用Cargo.lock锁定windows-service 0.6.0现有API。已在内存读取发布crate并核对SHA256与lock一致（cd9db37ecb5b13762d95468a2fc6009d4b2c62801243223aabd44fca13ad13c8），确认get/update_failure_actions及non_crash flag方法，不安装依赖。Microsoft文档确认SCM最后动作重复、正常Stopped不视为崩溃、已排队重启需Disabled才能阻止。

实现位于[windows_portable_service.rs](../../src/platform/windows_portable_service.rs)与[windows_portable_watchdog.rs](../../src/platform/windows_portable_watchdog.rs)：RecoveryPolicy保存旧动作/标志，配置三次Restart/30秒、86400秒重置期、无命令/系统重启消息、non-crash=false；新建及复用服务均读回核对，失败尝试恢复。守护新建句柄补QUERY_CONFIG/CHANGE_CONFIG。Stop写RecoveryDisabled并禁用两服务及动作；卸载额外发布Removed并删除服务。Exit保留30秒期限，但守护恢复不得创建已删除服务或改写启动类型，Disabled优先。

守护删除通用Stopped重建逻辑，由SCM处理两个服务的异常退出；首次有桌面且主服务Running时立即检查托盘。首次扫描的锁忙/启动失败不消耗立即检查机会；托盘启动前在锁内再查撤销及主服务状态。后续托盘缺失保持30秒；自动路径只--tray，不打开主窗口。T005—T007手动双击、旧Run精准删除和显示标题修复保全。

V0已核对差异、API/句柄权限、读回与错误回滚、Disabled/删除与Exit竞态、正常Stopped/0报告、手动/自动入口和新增相对链接；git diff --check通过。最终21份未提交文件（5产品/16 Markdown），index空；新增产品路径只有watchdog，其余保全此前修改。Cargo清单/lock、版本、工作流及生成文件无改动。win/HEAD及origin跟踪仍26a169e，main/test及其跟踪仍c1cac5b，未执行fetch/推送。

正式WIN-SVC-18—21和关联03/04/05/06/15/16/17均NOT_RUN；无编译、test/analyze/codegen、宿主SCM/注册表修改或进程终止。静态核对不证明Windows实际恢复时延、重启、UAC、托盘与双击效果。已有设备需运行后续编译的新便携EXE并完成管理员授权，才能将恢复配置写入已有两服务；仅改源码不修改设备现状。

《编译验证需求》：正式Windows环境仓库根build.cmd，或另行授权Build-Clients-BT Windows/常规编译；查两服务恢复配置，分别/同时结束进程及反复失败，30秒恢复；恢复仅托盘，两种双击主界面；正常Stop/Disabled、待恢复时禁用/卸载、再次显式启动与重启均实测。旧T004结果unknown，不覆盖本批。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-008-r2 / CE-20261206-T008-01。同步Windows/Module/Security、ADR-0033/D-041、TEST_MATRIX与任务/记忆；External Asset Registry无新增资产。失败回滚尝试恢复记录的服务配置及故障策略，双重失败明确报告；不删除用户资产。main/test/版本与T005—T007改动保持。未提交、推送或编排；T004旧构建不监控、结果unknown，不能覆盖本批。

参考：[SCM故障动作](https://learn.microsoft.com/en-us/windows/win32/api/winsvc/ns-winsvc-service_failure_actionsw)、[非崩溃标志](https://learn.microsoft.com/en-us/windows/win32/api/winsvc/ns-winsvc-service_failure_actions_flag)、[排队重启与禁用](https://learn.microsoft.com/en-us/windows/win32/api/winsvc/nf-winsvc-changeserviceconfig2w)。

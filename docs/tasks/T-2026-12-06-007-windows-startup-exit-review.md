# T-2026-12-06-007：重启、退出恢复与双击主界面复核

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（源码/V0，实机待验）。

## T0—T4. Authority / Baseline / Design

用户要求确保重启后自动启动、双击打开主界面，随后补充退出后自动恢复到托盘。按上下文“推出/脱碳”解释为退出/托盘；C2源码必要修正及V0核对，不包含本轮提交、编译、重启设备或宿主SCM/注册表操作。保全T005/T006共18份未提交文件（4产品/14 Markdown），win/26a169e5cad858d87645bc2878e6933d383ac178、index空，无活动冲突，main/test不变。

用户进一步明确：包括开机或退出恢复后已经驻留托盘的状态，双击托盘图标和双击EXE两种入口都必须打开/恢复同一主界面；自动启动本身不显示主界面。已纳入双入口复核及WIN-LAUNCH-02。

Primary Rust，同一Codex按已读Master/Flutter/Security核对跨层窗口合同，不派生agent。风险medium，正式验证V3；历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际以当前工作区为准。D-041/ADR-0033保持，纯实现修正无新决定、依赖、外部资产或ABI。

## T1/T2. Findings

### 重启自启动

verified：主服务与守护的创建/复用均指定ServiceStartType::AutoStart，固定受保护运行目录。--service进入SCM，守护检测已登录Explorer会话后执行--tray；移除Run不影响两项服务。没有Explorer时无托盘，登录后约30秒恢复；未实机重启。

### 退出后仅恢复托盘

verified：Stop/Exit保留守护，记录RestartNotBefore=now+30秒；恢复只启动主服务及--tray，后者在Rust返回None，不创建Flutter主界面。卸载先撤销，仍不能自动恢复。

发现主GUI退出缺陷：close_main_window使用get_app_name（OpenWorld）调用FindWindowW，native runner的get_openworld_app_name导出和Flutter appName实际使用显示名（开放世界）。FindWindowW返回空时直接成功，可能留下主窗口。改用同一get_display_app_name，保持会话窗口类、消息和退出流程不变。

### 双击打开或恢复主界面

verified：launcher无参追加--portable-managed并传递前台标志；core_main配置服务/确保托盘后继续GUI；runner移除bootstrap参数后查找同名主窗口并ShowWindow/SetForegroundWindow，无已有窗口时Flutter show/focus。与自动service/tray入口分离。手动双击会清除恢复等待并即时启动服务，不必等待守护。

verified：托盘左键双击按GetDoubleClickTime识别，执行open_func→run_me(vec![])→core_main无参→同一runner主窗口创建/复用路径；不受托盘是手动还是自动启动来源影响。已有隐藏主窗口可复用；托盘单击不会打开。native标题导出与Flutter appName均把OpenWorld映射为开放世界，自定义名称保持，退出查找必须使用同源显示名称。

## T5/T6. Implementation / Verification

已修改src/platform/windows_portable_service.rs::close_main_window的标题来源，并同步Windows合同和WIN-SVC-06、WIN-LAUNCH-02验收；保留所有既有未提交改动。V0通过git diff --check及三条启动/恢复链路人工复核，最终新增链接/范围核对；累计19未提交文件（4产品/15 Markdown），index空。WIN-SVC-01/02/03/06/14/15/17与WIN-LAUNCH-01/02仍NOT_RUN，不能将源码复核描述为实机保证。

《编译验证需求》：正式Windows环境仓库根build.cmd，或获准后Windows/常规编译；运行新版后分别验证重启、登录托盘、中文/自定义标题主窗口退出、约30秒仅托盘恢复，以及恢复前后双击打开主界面。T004结果unknown，不覆盖本轮源码；不自动操作宿主或监控旧CI。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-007-r2 / CE-20261206-T007-01。已同步任务、Windows合同、TEST_MATRIX与STATE/WORK/CHANGELOG/HISTORY/MEMORY/EVENT；D-041/ADR无决策变化，External Asset Registry无变化。回滚可恢复标题查找一行，但会重新出现退出遗漏路径；无新增持久状态迁移。保持win、main/test/版本与T005/T006成果，未提交/编译/监控或宿主服务/注册表/重启操作。

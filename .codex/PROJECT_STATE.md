# OpenWorld Project State

2026-12-08 / STATE-20261207-006-r3：T006 complete/T8；源码57b4178的main/Both常规编译run47848533706最终SUCCESS，Android Native/APK与Windows EXE全部通过。两端build-info与产物摘要/源码核验PASS，Windows14项真实DLL密钥检查/4项测试签名Valid；新服务器网络和账号/语音实机仍待验。仅Markdown回执同步main/test，主工作区test，产品/版本与构建源码一致；用户日志和WEB既有删除保全，无生产操作。WORK-r3 / CE-01/02/03，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-08 / STATE-20261207-006-r2：T006 verifying/T6；client main/test及远端同57b4178，当前test、main工作树clean，IP-only源码摘要已核对。2026-12-07 23:59:45 main单次Both常规编译HTTP204，续接定位run47848533706，Android Native/Windows EXE进行中；不重发。用户日志及API-WEB既有9文件删除均不操作，API保持8d2d240。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 / STATE-20261207-006-r1：T006 implementing/T5，client test/main34462eb+用户6文件纯IP替换；ANDROID/PC_1更新一致，HTTPS/端口/公钥/PC_2不变。授权精确提交并main/test同步推送，从main单次Both/常规编译；API test/8d2d240无改动，日志保全，无生产操作。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 / STATE-20261207-005-r2：T005 complete/T8，HTTPS v7两仓源码已提交/合main/推送，client/d83cf51、API/8d2d240；首轮各本地远端main/test同SHA、0/0，最终client仅Markdown回执继续两支同步。两个主工作区保持test；API/main工作树clean，client tracked/index clean且仅原用户日志未跟踪。沿用T004的58项隔离检查，不编译/监控/部署，版本保持；WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 / STATE-20261207-005-r1：T005 implementing/T5，HTTPS v7两仓Git交付。client test/main=e88f26c、API test/main=5bcd407，fetch后同远端；两份脚本摘要保持T004，计划精确提交、快进main/test并每仓atomic push。保护用户清理日志，不编译/监控/部署；WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 / STATE-20261207-004-r2：T004 complete/T8（源码与隔离验证），client/test e88f26c及API/test 5bcd407工作区已修改HTTPS v7；菜单3按IP/域名恢复最早完整基线，清除专属资源并保留清除前保险副本。两份脚本字节/清单一致，58项离线检查及Bash语法PASS，Linux宝塔实机NOT_RUN；未提交推送/编译/部署，main/产品版本/用户日志保持。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 / STATE-20261207-004-r1：T004 implementing/T5，HTTPS清除恢复菜单，client test/e88f26c和API test/5bcd407；原tracked/index干净，client用户清理日志保留。按完整历史备份、安全路径和失败恢复设计，只源码/隔离检查，不操作服务器或Git提交。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 / STATE-20261207-003-r2：T003 complete/T8；开发者连接修复及构建回执已快进合main并与test同步推送，首轮四refs同7df90c8，最终Markdown回执继续两支对齐。原工作区test、tracked/index干净，用户未跟踪清理日志原样保留。产品与成功Windows构建d70d085一致，本轮不编译监控/改版本/部署；DEV-AUTH实机仍待验。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 / STATE-20261207-003-r1：T003 implementing/T5，main/e52e4a9与test/7df90c8准备快进合并并同步推送；两支fetch后0/0。test仅一份既有未跟踪清理日志，保留原处不纳入提交，main工作区clean；不编译/监控/部署。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 / STATE-20261207-002-r3：T002 complete/T8；test/d70d085对应Windows构建run47664980922 SUCCESS，Android skipped，EXE/ZIP/build-info上传且来源/摘要已核对，DLL密钥14项PASS。网络查询故障恢复，旧unknown由本条替代；DEV-AUTH实机NOT_RUN，临时测试签名，未部署/运行。纯Markdown回执继续test，不二次编译，main/e52e4a9/版本/API/WEB保持。WORK-r3 / CE-03，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 / STATE-20261207-002-r2：T002源码d70d085已推送test并启动Windows/常规编译run47664980922（00:07:36 Asia/Tokyo HTTP204）；Windows in_progress、Android skipped后，查询通道TLS/网络失败，blocked/T6，最终V2/产物unknown。无重复编排或后台监控，main仍e52e4a9、版本/API/WEB/部署保持。WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 / STATE-20261207-002-r1：T002 implementing/T5，用户授权提交T001的24份修改并Windows编译；test/e52e4a9与远端一致，main同SHA。单次Windows/常规编译，结果待证，不部署/改版本/操作API/WEB。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 / STATE-20261207-001-r2：T001 complete/T8（源码/V0）。test/e52e4a9工作区8个产品文件修复开发者连接认证冲突，普通账号/远端认证保持；index空、HEAD/main/版本不变，未提交编译/部署。DEV-AUTH-01—06及Windows构建仍NOT_RUN；WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。下方r1为实施时点。

2026-12-07 / STATE-20261207-001-r1：T001 implementing/T5，test/e52e4a9 初始 clean。Windows 开发者模式 UI 已解锁，但连接门/看门狗只看账号租约；在客户端修复组合行为，普通账号与远端认证保持。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。不执行 Git/编译/部署。

2026-12-06 / STATE-20261206-015-r2：win本地与远端分支均已按用户要求删除，主工作区test；原win tip721120a及9个reflog历史tip全部由本地/远端main/test包含。仅删引用、无历史改写，回执Markdown随main/test快进原子同步。版本/产品保持，不编译监控；后续从test工作。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-015-remove-win-branch.md)。

2026-12-06 / STATE-20261206-014-r2：win源码提交44462cc包含T012 HTTPS/T013清理工具，连同win已有Windows改动已快进合main并同步test；首轮三支本地/远端同44462cc、0/0，两工作区clean。回执仅Markdown补交，三支继续一致，主工作区win；API/WEB未操作，版本保持，不编译/监控/部署，旧Windows CI unknown。用户清理成功日志只记单次回报，完整矩阵仍待验。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 / STATE-20261206-013-r2：独立Windows清理CMD及说明已生成，手动运行后才执行UAC/专属服务、目录、启动项清理；保留原下载EXE和脚本/报告，失败明确列残留。不恢复客户端自动生成卸载脚本方案。win/e2e1590及T012修改保持；Windows PowerShell 5.1语法V0通过，C#执行/清理实测NOT_RUN，未提交编译/监控或操作宿主SCM/注册表/进程。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T012 complete/T8：HTTPS v6 两份脚本已同步，IP/域名冲突菜单、显式备份覆盖/回滚、脚本目录独立日志；29 项离线回归 PASS。源码留 client win/e2e1590 与 API test/413e3b3 工作区，index/main/test/Windows 产品/语音脚本保持；未提交、构建、部署或监控旧 CI。STATE/WORK-20261206-012-r2 / CE-20261206-T012-01/02，[任务](../docs/tasks/T-2026-12-06-012-https-site-override.md)。

2026-12-06 / STATE-20261206-011-r2：win/a36cb37已提交推送13文件（1产品/12Markdown，含T011）；15:07:10 Asia/Tokyo单次Windows/常规编译HTTP204受理。产品仅移除两个托盘菜单，独立卸载未实现；不监控，最终结果/产物unknown。回执仅Markdown、不二次编排，main/test c1cac5b、版本/工作流保持，运行NOT_RUN。WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 / STATE-20261206-011-r1：交付win/080ed19上仅移除两个托盘菜单的T010差异，用户授权提交推送及单次Windows/常规编译，不监控。12文件/index空，产品仅src/tray.rs；无独立卸载脚本，main/test c1cac5b、版本/工作流保持。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 / STATE-20261206-010-r2：用户取消独立卸载方案，指定恢复win/080ed19后只移除两个托盘服务菜单。已先还原至clean，再仅改产品src/tray.rs及文档；解压/服务/配置/卸载实现保持基准。V0，运行NOT_RUN；未提交编译/监控，main/test/版本不变。WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

2026-12-06 / STATE-20261206-009-r2：win/7d85fa9已提交推送T005—T008共22文件（5产品/17Markdown，含T009）；14:48:14 Asia/Tokyo单次Build-Clients-BT Windows/常规编译HTTP204受理。用户要求不监控，run/结果/产物unknown；回执只改Markdown，不二次触发。main/test c1cac5b、版本/工作流不变，保持win，设备/SCM运行待验。WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 / STATE-20261206-009-r1：用户授权交付win的T005—T008共21文件，并单次Windows/常规编译，不监控。输入win/26a169e，远端同源，main/test c1cac5b；本轮仅提交推送及编排，不改变产品范围/版本/工作流，不操作设备。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 / STATE-20261206-008-r2：T008源码/V0完成，主服务/守护各有SCM Restart/30秒，重复异常终止继续恢复；读回校验/旧策略回滚，进程可见。正常停用/Disabled及卸载有效；应用Stop持续禁用，Exit临时恢复不改启动类型、不创建管理员删除的服务。守护首次可用桌面立即检查托盘，自动无GUI，两种双击保持。累计21未提交文件（5产品/16Markdown），win/26a169e/index空，main/test c1cac5b、版本/依赖/工作流保持；V0差异/引用/权限/入口核对通过，正式运行NOT_RUN，未提交编译/监控/宿主操作。WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 / STATE-20261206-008-r1：T008实施SCM服务故障恢复，首/次/后续异常退出30秒Restart；进程可见、正常停用和管理员Disabled/卸载必须有效。保全win/26a169e的19未提交文件，index空；仅源码/V0，不编译/监控/宿主SCM操作。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 / STATE-20261206-007-r2：T007源码/V0完成，退出窗口查找统一get_display_app_name，避免OpenWorld与开放世界标题不符遗留GUI。源码确认两服务AutoStart、恢复仅托盘；自动驻留后托盘双击与EXE双击均进入主窗口打开/复用路径。累计19未提交文件含T005/T006，win/26a169e/index空，main/test/版本保持；未提交编译/监控/宿主操作，实际重启/退出/双击仍NOT_RUN。WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

2026-12-06 / STATE-20261206-007-r1：T007复核并修正退出查找标题，get_app_name内部名与中文显示名不符可能遗留主GUI，改为与runner一致的get_display_app_name。两服务AutoStart、退出约30秒仅托盘、双击主窗口链路已源码核对，运行仍待验。保全win/26a169e既有18未提交文件，index空，不编译/宿主操作/监控。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

2026-12-06 / STATE-20261206-006-r2：T006源码/V0完成。Run:OpenWorldPortableTray登记已从源码移除，register精准清理旧值，两项SCM AutoStart保持；托盘由现有守护在Explorer登录后约30秒拉起，主动双击仍打开/恢复主窗口。18未提交文件含T005，index空；未操作宿主服务/注册表、未编译监控，正式运行NOT_RUN，T004结果unknown。win/26a169e、main/test/版本保持。WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 / STATE-20261206-006-r1：T006 implementing/T5，win/26a169e保全T005未提交成果，按用户要求移除额外Run登记并兼容清理旧值；主服务/守护AutoStart、手动主窗口、自动仅托盘保持。仅源码/V0，T004结果仍unknown，不执行提交/编译/宿主服务或注册表操作。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 / STATE-20261206-005-r2：T005源码/V0交付。修复便携手动启动提前return None，启用已有前台激活标志；已有窗口由runner恢复，自动入口仍仅托盘。Run命令相同跳过写入；没有屏蔽Windows通知，系统通知效果待实机。3产品/13Markdown，WIN-LAUNCH-01—03正式运行NOT_RUN。win/26a169e/index空，未提交/编译/监控，main/test/版本保持；T004结果仍unknown。WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 / STATE-20261206-005-r1：T005 implementing/T5；win/26a169e工作区clean，准备修复手动双击在配置服务后提前退出、不显示主窗口；自动入口仍仅托盘。配置通知疑为Windows Startup App Notification，减少相同Run值重复写入不等于屏蔽系统通知。仅源码/V0，无本轮提交/编译/设备授权，T004结果仍unknown。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 / STATE-20261206-004-r2：T004 complete/T8。T002/T003源码及文档42文件已提交推送win/b5afeb5；13:33:41 Asia/Tokyo单次Windows/常规编译HTTP204受理。不监控，run/结果/产物unknown，WIN-PERM-01—04与WIN-SVC-01—16运行仍NOT_RUN；源码UAC/可见托盘/SCM/卸载撤销路径复核不等于运行证明。纯Markdown回执不二次编排，main/test仍c1cac5b，版本不变，保持win。WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。下方为历史时点。

2026-12-06 / STATE-20261206-004-r1：T004 active/T5，提交win的T002/T003已有41文件并推送，单次Windows/常规编译、不监控。起点c1cac5b，本地/远端main/test同SHA，远端win不存在，index空；本轮仅编排受理，不声称运行验证完成。WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

2026-12-06 / STATE-20261206-003-r4：T003源码完成/V0交付。按最终追加授权，主窗口×断开全部outgoing sessions/关闭子窗口并收托盘，－仅最小化，托盘双击恢复；右键停止运行并退出主GUI/托盘。新增可见OpenWorldWatchdog AutoStart守护，主动退出也约30秒恢复服务/托盘，卸载先撤销再移除守护和主服务，不自动重建；菜单不加说明。保留单EXE/UAC/受保护目录及T002。25产品/构建文件，V0配置/差异/引用检查；WIN-SVC-01—16正式运行NOT_RUN。win/c1cac5b/index空，无提交编译或宿主SCM/注册表写入，main/test/版本保持。D-041/ADR-0033 / WORK-r4 / CE-03，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。以下r2/r3为实施阶段历史。

2026-12-06 / STATE-20261206-003-r3：T003 active/T5继续实施。新增主窗口×关闭所有远程会话/收托盘、托盘双击恢复、－正常最小化；用户明确30秒守护包括主动退出，卸载时停用守护。下方r2为前阶段源码事实，服务停止/退出语义将按新授权更新。仅Windows源码/V0，不提交编译或操作宿主SCM/注册表。[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 / STATE-20261206-003-r2：T003 complete/T8（源码/V0）。win/c1cac5b工作区保留单EXE，经UAC配置受保护版本目录与SCM AutoStart；按用户补充，停止/卸载/退出后再次双击恢复服务，双击只托盘，登录Run仅--tray，重启不打开主界面。托盘/设置/应用列表提供管理；无后台重建循环；T002默认full保全。D-041/ADR-0033，WORK-r2 / CE-01/02。V0差异/manifest/TOML/打包PowerShell/路径和引用核对；WIN-SVC-01—12的V2/V3/V4 NOT_RUN，未提交/编译/宿主服务或注册表修改，main/test/版本保持。[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。下方为历史。

2026-12-06 / STATE-20261206-003-r1：T003 active/T5。用户明确win便携单EXE经UAC授权配置Windows自动服务，重启后台运行且停止/卸载可用；保全T002的14个未提交文件，main/test/版本保持。仅C2源码与文档/V0；不执行宿主服务安装、编译或Git写入。WORK-r1 / CE-20261206-T003-01，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 / STATE-20261206-002-r2：T002 complete/T8（源码/V0）。win/c1cac5b工作区3产品文件实现Windows默认full、Custom非空保存/回显/配置修改限制；其他平台、认证、版本及main/test保持。缺省模式旧配置按full，显式view/custom/强制配置优先，单项值保留。V0差异/调用链/范围/链接核对，正式构建及WIN-PERM-01—04 NOT_RUN；无stage/commit/push/编译/监控/设备。WORK-r2 / CE-20261206-T002-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。

2026-12-06 / STATE-20261206-002-r1：T002 active/T5。用户已指定创建并切换win，起点c1cac5b与最新main/test一致、clean/index空；本轮只改Windows被控默认权限。计划Windows DEFAULT_SETTINGS access-mode=full，同步Dart custom保存/初值与canBeBlocked；其他平台及认证合同保持。不提交/编译/监控/版本变化，WORK-r1 / CE-20261206-T002-01，[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。

2026-12-06 T001 complete/T8：客户端与 API 已合入 main 并同步推送 test；首轮客户端两支同 98ff421，API 两支同 413e3b3，远端一致。客户端直接保存 scripts/openworld-api-https.sh，API 保留 scripts/OpenWorld-HTTPS/；脚本 SHA256 一致，API 产品树与 4a6abac 相同，11 个既有删除保全。仅 Markdown 回执补交并继续对齐两支；无新构建/部署，WEB 未操作，主工作区均保留 test。STATE/WORK-20261206-001-r2 / CE-20261206-T001-01/02，[任务](../docs/tasks/T-2026-12-06-001-https-main-sync.md)。下方为历史时点。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 / STATE-20261205-006-r1：T006 active T5，起点client/test048dc54 clean、API/test61de7c3（既有删除11）、WEB/testec3fa52（既有删除9）；用户选择首次免激活码自动绑定，改变D040首次预授权策略，原密码/签名/绑定/心跳/限额保持。WORK-r1 / CE-20261205-T006-01，[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。complete/T8，STATE-r2；[任务/下载/摘要](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 / STATE-20261205-005-r1：T005 active/T5，test/64c8658 clean，用户确认无TPM服务器需运行客户端并授权兼容方案及Windows编译。新设备改Windows软件KSP，旧TPM身份保留、签名/激活/心跳/限额保持；尚未实施完成。main/7f96e74/版本/API/WEB保持，WORK-r1 / CE-20261205-T005-01，[任务](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。complete/T8；main 保持7f96e74。[任务/下载/摘要](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 / STATE-20261205-004-r1：T004 active/T5，起点 test/78b5445 与远端一致，用户授权提交 T003 HTTPS 配置并双端常规编译。ANDROID/PC_1 使用 HTTPS 默认443，PC_2 占位配置保留；集中配置优先于旧磁盘地址。main/7f96e74、版本、API/WEB 和生产保持。WORK-r1 / CE-20261205-T004-01，[任务](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 / STATE-20261205-003-r1：T003 complete/T8，test/78b5445 工作区修复 PC_2/name 语法以及 ANDROID/PC_1 的 HTTPS 默认443地址；保全用户 PC_2 scheme 编辑。Rust 解析、精确差异 V0 通过，未提交/编译/部署；main/版本保持，服务器和 TPM 运行待验。WORK-r1 / CE-20261205-T003-01，[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。下方为历史交付时点。

2026-12-05 T002 / CE-20261205-T002-02：complete/T8（源码、test 推送与 V2 构建发布）。client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送；Windows run47521444464 与 API run47521449916 SUCCESS，EXE/ZIP/build-info 与 Docker Hub latest 摘要已核验，登录页无 Logo 检查通过。按用户要求等待 HTTPS 就绪后部署；当前 Windows 仍含 HTTP 配置，须更新地址重编译，TPM 实机验收 NOT_RUN。保全 API/WEB 既有删除，main/版本不变；本批仅 Markdown 回执，不二次编译。STATE/WORK-20261205-002-r2，[当前任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-05 / STATE-20261205-001-r2：T001 complete/T8（诊断、Git与编排受理）。ZIP证实旧6caa1d3在tray.rs:52因错误PrivacyModeState路径失败；当前产品与959cd1e一致且错误已随回退移除，无新产品修改。4份诊断Markdown已提交推送test/9c31c03，21:10:15 Asia/Tokyo单次Windows/常规编译HTTP204；沿用不监控，最终unknown，设备待验。本批纯Markdown回执补交，不二次编排，main/7f96e74和版本保持。WORK-r2 / CE-20261205-T001-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-05 / STATE-20261205-001-r1：T001 active/T5。用户提供旧Windows日志并授权排查、修复提交与Windows单编译。日志source6caa1d3因tray.rs:52错误PrivacyModeState路径失败；当前main/test同7f96e74、clean，产品934条非Markdown与959cd1e完全一致，错误tray函数已被回退移除。保留回退基线，准备提交诊断记录并单次Windows/常规编译，不监控；无新产品、版本或main修改。WORK-r1 / CE-20261205-T001-01，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 / STATE-20261202-017-r2：T017 complete/T8。main/de1fff5已快进合入test/959cd1e并原子推送，首次live remote两支均959cd1e、0/0；本批回执仅Markdown补交，两支继续同步、主工作区最新test等待。非Markdown产品与959cd1e一致，保留Windows被控CM隐藏及PC控非Android时隐藏Android状态组；已回退的权限/托盘/自启动不纳入。T013历史active已纠正，旧run46889421395最终unknown，本轮不编译/监控/设备/版本变化。WORK-r2 / CE-20261202-T017-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 / STATE-20261202-017-r1：T017 active/T5。用户要求回退后的test合main/push并同步test、最终停留test等待。起点main/de1fff5、test/959cd1e，本地远端一致、两工作区clean、main...test=0/3；产品差异4份Dart，保留959cd1e基线。T016已精确回退本地远端test，T013旧active状态属于历史，实际已交付且不监控/最终unknown。计划快进与原子push、纯Markdown状态修正；不编译/监控/设备/版本变更。WORK-r1 / CE-20261202-T017-01，[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 / STATE-20261202-013-r1：T013 active/T5，用户要求提交并双端编译；test/5c4da48与远端同源、11份T012成果/index空、无活动任务。精确commit/push test与单次Both/常规编译，main/de1fff5、版本/工作流保持。WORK-r1 / CE-20261202-T013-01，[任务](../docs/tasks/T-2026-12-02-013-pc-peer-status-build.md)。

2026-12-02 / STATE-20261202-012-r2：T012 complete/T8（源码/V0）。Windows RemotePage在非Android/初始未知peer时隐藏右上角Android状态组；默认true共享展示参数与model.show相与，状态组及间距同门，画质/验证码独立保留，其他本机平台/入口保持。调用链/通知监听/diff/范围/新增链接V0通过；2Dart+9Markdown共11文件未提交留test/5c4da48、index空，main/de1fff5/版本保持。无提交/编译/设备/监控，旧T011成功构建不覆盖，WIN-STATUS-01—03待验。WORK-r2 / CE-20261202-T012-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-012-pc-peer-status.md)。

2026-12-02 / STATE-20261202-011-r2：T011 complete/T8（Git与Windows V2），12文件提交推送test/b2088a3“隐藏Windows被控连接提示窗口”。21:33:26 Asia/Tokyo单次Windows/常规编译，run46882286211精确source；21:50:00 Windows SUCCESS，Android两job均skipped。EXE/ZIP/build-info已上传，source/run/mode/哈希与临时测试签名核验，V2 PASS；WIN-CM-01—04设备待验。回执纯Markdown补交推送，非Markdown产品与b2088a3保持同源，不二次编排。main/de1fff5/版本/工作流保持，无设备执行/生产发布。WORK-r2 / CE-20261202-T011-01/02/03，N/A — no decision delta，[任务与下载](../docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 / STATE-20261202-011-r1：T011 active/T5，用户要求提交且仅Windows编译。起点test/de1fff5，main/远端test同SHA；11份T010成果/index空、无活动任务。准备精确commit/push test与单次Windows/常规编译，main/版本/工作流保持，不构建Android。WORK-r1 / CE-20261202-T011-01，[任务](../docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 / STATE-20261202-010-r2：T010 complete/T8（源码/V0），Windows被控CM在构造/启动阶段默认隐藏，沿用5处被动窗口gate；启动跳过minimize，语音邀请恢复opacity后展示，聊天/系统权限/托盘停止服务保持。2Dart+9Markdown共11文件未提交留test/de1fff5、index空，main同SHA、无并行任务。V0调用链/diff/范围/新增链接通过；WIN-CM-01—04与Windows正式编译NOT_RUN，运行效果verification-required；旧构建不覆盖。版本保持，无Git写入/编译/设备/监控/发布。WORK-20261202-010-r2 / CE-20261202-T010-01/02，N/A — no decision delta；ADR/Baseline/外部资产无变化。[任务](../docs/tasks/T-2026-12-02-010-windows-cm-hidden.md)。

2026-12-02 / STATE-20261202-009-r2：T009 complete/T8（恢复/合并/对齐）。正常逆向7729b6c，提交8de8784bb40ac00feff8273514090da1f2ad13c8；934条非Markdown索引与f777f7e完全一致，6文件精确暂存/diff/6处新链接通过，保全既有文档历史。main从d081cb4快进，原子push main/test后远端同8de8784、本地0/0，两工作区clean，主工作区test。回执纯Markdown补交，两支继续同源；版本不变，不编译/监控/设备。WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

2026-12-02 / STATE-20261202-009-r1：T009 active/T5，用户明确恢复f777f7e、test合main/push并同步对齐后保留test，不编译/监控。输入test/7729b6c、main/d081cb4，两工作区clean、fetch后本地远端一致、0/17；仅7729b6c三处产品文案需逆向恢复，1239e05回执保全。计划正常恢复提交、main快进与原子push，两支最终同源；版本/工作流保持。WORK-r1 / CE-20261202-T009-01，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

2026-12-02 / STATE-20261202-008-r2：T008 complete/T8（Git交付与编排受理）。18文件已提交推送test/f777f7e6014923347ef82369288387b28d5b9d50“精简PC验证说明并延长验证期限至五分钟”，暂存集合/产品差异/diff/24处新链接通过。01:25:46 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源、clean；按要求不监控，V2unknown，IDV-01/02/05/16待验。回执纯Markdown补交不二次编排，main/版本/工作流保持。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 / STATE-20261202-008-r1：T008 active/T5，用户明确授权PC说明/五分钟期限调整提交推送test及双端编译、不监控。test/16cf917，17份T007成果/index空、无活动任务；精确Git及单次Both/常规编译，main/d081cb4与版本/工作流保持。WORK-r1 / CE-20261202-T008-01，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 / STATE-20261202-007-r2：T007 complete/T8（源码/V0）。PC框下长说明移除，仅5分钟短提示；共享Rust请求120→300秒覆盖PC/Android，Entry清理deadline分离，有效submitted后结果最多300秒，近截止不立即消失。授权/关闭/断线/原启动短超时与32条上限保持；源码/词法/import/diff/新链接V0通过，IDV-16待验。17文件（2产品+15Markdown）留test/16cf917工作区/index空，main/版本保持；未提交/编译/设备/监控。WORK-r2 / CE-01/02 / D-039、ADR-0031，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。下方r1为实施前观察。

2026-12-02 / STATE-20261202-007-r1：T007 active/T5，用户要求PC验证码框下说明移除、2分钟改5分钟；计划Dart短提示与共享Rust期限300秒、独立结果清理deadline。test/16cf917 clean/index空、无活动任务，C2/V0；main/版本保持，不提交/编译/设备/监控。WORK-r1 / CE-20261202-T007-01，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

2026-12-02 / STATE-20261202-006-r2：T006 complete/T8（Git交付与编排受理）。15文件已提交推送test/1d9c29fac47d92071e776687f6acef5d2752b128“调整验证页面文案与布局”，暂存集合/源码差异/diff/23处新链接通过。01:16:51 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源、clean；沿用不监控，V2unknown，IDV-01/02/06/14/15待验。回执纯Markdown补交、不二次编排，main/版本/工作流保持。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 / STATE-20261202-006-r1：T006 active/T5，用户要求提交并编译验证页布局调整；test/c93a098、14份T005改动/index空、无活动任务。精确commit/push test与单次Both/常规编译，沿用不监控，main/d081cb4及版本/工作流保持。WORK-r1 / CE-20261202-T006-01，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 / STATE-20261202-005-r2：T005 complete/T8（源码/V0）。验证页框下三行说明移除，副标题与六格通过padding30→54dp整体下移24dp，内间距/标题/X/键盘保持；输入/回传/清理与无FLAG_SECURE未改。精确源码差异/diff/新链接V0通过，IDV-15设备待验；14文件（1Java+13Markdown）留test/c93a098工作区/index空，main/d081cb4及版本保持，无提交/编译/设备/监控。WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。下方r1为实施前观察。

2026-12-02 / STATE-20261202-005-r1：T005 active/T5，用户要求移除验证页输入框下方三行文字、副标题/六格稍向下移；计划顶部padding30→54dp、保留内间距与键盘/关闭。起点test/c93a098 clean/index空、无活动任务；C2/V0，main/版本保持，不提交/编译/设备/监控。WORK-r1 / CE-20261202-T005-01，[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

2026-12-02 / STATE-20261202-004-r2：T004 complete/T8（Git交付与编排受理）。黑屏修复15文件已提交推送test/fdd2ebbf90ec403ac0f13a8f47b8b9634842ab85“修复验证界面导致PC黑屏的问题”；暂存集合/Java两行删除/diff/23处新链接通过。01:04:59 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref完整SHA同源、clean；按要求不监控，V2unknown，IDV-01/02/08/14设备待验。回执纯Markdown补交、不二次编排，main/d081cb4/版本/工作流保持。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 / STATE-20261202-004-r1：T004 active/T5，用户明确授权验证页黑屏修复commit/push test及一次Both/常规编译，不监控。起点test/0a92a66、14份T003成果/index空、无活动任务；仅Git交付/编排，main/d081cb4与版本/工作流保持。WORK-r1 / CE-20261202-T004-01，[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 / STATE-20261202-003-r2：T003 complete/T8（源码/V0）。验证页FLAG_SECURE及唯一导入删除，三种启动共用页可参与已有投屏；圆点/满位提交/关闭清理与原文一致。HEAD精确差异、identity范围、diff/新链接V0通过；IDV-14及01/02/08设备待验。14文件（1Java+13Markdown）保留test/0a92a66工作区、index空；main/d081cb4与版本保持，无提交/编译/设备/监控。WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。下方r1为实施前观察。

2026-12-02 / STATE-20261202-003-r1：T003 active/T5。用户报告验证码页触发PC黑屏并要求移除；源码定位IdentityVerificationActivity主动设置FLAG_SECURE，计划仅移除本页标志与导入，保留掩码/请求生命周期。test/0a92a66 clean/index空，无并行任务；C2/V0，main/版本保持，不提交/编译/设备/监控。WORK-r1 / CE-20261202-T003-01 / D-039，[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

2026-12-02 / STATE-20261202-002-r2：T002 complete/T8（Git交付与编排受理）。32文件提交推送test/1f1be9715e2b8f06195407bb8640243662b0c895“完善身份验证侧面板及三种拉起方式”，暂存集合/diff/35处新链接通过。00:25:25 Asia/Tokyo单次Both/常规编译HTTP204；触发前ref同源码、clean，沿用不监控、未查运行/产物，最终unknown，IDV-01—13待验。回执仅Markdown补交、不二次编排，main/d081cb4/版本/工作流保持。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-02 / STATE-20261202-002-r1：T002 active/T5，用户授权提交并编译；test/a6dca93与云端ref相同，31份T001改动/index空/无并行任务。准备精确commit/push test与单次Both/常规编译；沿用不监控，main/d081cb4、版本和工作流保持。WORK-r1 / CE-20261202-T002-01，[任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-02 / STATE-20261202-001-r2：T001 complete/T8（源码/V0）。test/a6dca93工作区11产品文件实现PC深色收集侧面板、普通/无障碍/ADB菜单及两侧开验证；ADB侧已按澄清走ADB。Misc43 v2模式隔离/v1 normal兼容，当前组件/UID/user与token回到私有页，单有界worker取消不影响共享ADB、真实presented/错误。词法/56处import/Manifest/JNI/调用链/差异/新链接V0通过，IDV-01—13与双编译NOT_RUN；既有common.dart错误import一并修复。index/main/版本保持，不提交/编译/监控；旧51c3269unknown。WORK-r2 / CE-01/02 / ADR-0031/D-039，[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。下方active为实施前观察。

2026-12-02 / STATE-20261202-001-r1：T001 active/T5，test/a6dca93 clean/index空。用户要求验证码收集改状态组左侧深色面板、普通/无障碍/ADB菜单及两侧开验证；澄清ADB侧走ADB。接入明确启动路径与错误/后台确认，C2/V0，不提交/编译/设备/监控；保留版本和既有功能。WORK-r1 / CE-20261202-T001-01，[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

2026-12-01 / STATE-20261201-002-r2：T002 complete/T8（Git交付与编排受理）。36文件提交推送test/51c3269110d2e757357d4d504af965c0c04c6da3“增加应用身份验证码验证功能”；触发前远端/API完整SHA一致、clean。23:21:41 Asia/Tokyo单次Both/常规编译HTTP204，按要求不监控，不查询run/jobs/logs/artifacts，最终结果unknown；IDV-01—08待验。回执仅Markdown补交、不二次dispatch，main/版本/工作流保持。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 / STATE-20261201-002-r1：T002 active/T5。用户要求提交并编译、不监控；test/fc1e930与远端一致，35文件均为T001，index空。精确提交push test后单次Both/常规编译，HTTP受理后不查运行/日志/产物；main/版本/工作流保持。WORK-r1 / CE-20261201-T002-01，[任务](../docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 / STATE-20261201-001-r2：T001 complete/T8（源码/V0）；15份产品文件实现PC菜单发起、手机应用内六位码满位回传自动关闭、PC人工核对；独立Misc43/JNI/Activity，不依赖ADB。owner/id/sender隔离与取消/超时/断线清码，V0通过；IDV-01—08/正式编译待验。源码留test/fc1e930工作区，index/main/版本不变、最新键盘保留，无Git写入/编译/监控/设备。WORK-r2 / CE-01/02 / D-039/ADR-0031，[任务](../docs/tasks/T-2026-12-01-001-identity-verification.md)。

2026-12-01 / STATE-20261201-001-r1：T001 active/T5；test/fc1e930 clean，保留最新键盘。用户授权PC发起、手机输入双方约定六位码、自动回传关闭与PC人工核对；独立消息/Activity、不依赖ADB，C2/V0。WORK-r1 / CE-20261201-T001-01，[任务](../docs/tasks/T-2026-12-01-001-identity-verification.md)。本轮不提交/编译/监控。

2026-11-30 / STATE-20261129-010-r2：T010 complete/T8（Git交付与编排受理）。用户明确恢复备份最新键盘，17文件逐一校验，18文件提交推送test/93d53b3a3cb5341f871e51ebc1ee3f2325916505。00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，最终结果unknown；未查本次run/jobs/logs/artifacts，不二次dispatch。回执纯文档补交test，main/d081cb4/版本保持，设备FK-PC01—11 NOT_RUN，备份保留。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 / STATE-20261129-010-r1：T010 active/T5。用户要求提交编译并明确选择恢复备份最新键盘；本地test已从d081cb4快进69819c0，再apply b726084，17文件与备份精确一致，index空。准备提交推送test与单次Both/常规编译，沿用不监控；main/d081cb4/版本保持。WORK-r1 / CE-20261129-T010-01，[任务](../docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 / STATE-20261129-006-r2：T006 complete/T8源码/V0，键盘首次/复位全宽贴底、高30%，两模式4档透明度同步上方菜单/手柄；手柄底部无空位进菜单，保留虚拟穿透及手动布局。唯一产品增量remote_keyboard.dart，T005其他产品和输入gate/send/生命周期未改；词法/import/diff通过。test/69819c0/index/版本保持，未提交/编译/设备，T004unknown不监控。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 / STATE-20261129-006-r1：T006 active/T5，test/69819c0，保全T005未提交源码/文档。用户要求初始键盘左右等宽贴底、透明度可调，并同步顶部菜单。C2/V0，增量仅PC组件与必要文档，不提交/编译/设备，T004unknown不监控。WORK-r1 / CE-20261129-T006-01，[任务](../docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 / STATE-20261129-005-r2：T005 complete/T8（源码/V0）。键盘两模式可拖出手机画面、跨分隔线在工作区缩放；符号/123进底行，中英置句号右侧，纯数字保留。虚拟布局/Shift仅本地，其余原指针穿透。手机IME语言切换走ADB Map/chr204，字母/空格按键交手机；仅无障碍需点手机语言键，Android拒绝掉线竞态Map语言键。2Dart+1Rust+1Kotlin及必要文档，词法/import/差异/新增链接V0通过，原gate/生命周期保留。test/69819c0、index、版本不变，未提交/编译/设备，不监控T004。WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。下方为启动时点。

2026-11-29 / STATE-20261129-005-r1：T005 active/T5，test/69819c0 clean起点。按用户要求放开虚拟键盘拖动范围、符号/123移入底行、句号右侧中英键；确认中文由手机IME处理，ADB专用语言按键，仅无障碍需点手机语言键。C2/V0，不提交/编译/设备，不监控T004。WORK-r1 / CE-20261129-T005-01，[任务](../docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。

2026-11-29 / STATE-20261129-004-r2：T004 complete/T8（Git交付与单次编排受理）。键盘新外观/纯数字源码92d28a482b333edf31bb7e1a8b96808482afa8d8已提交推送test，远端一致；22:50:45 Asia/Tokyo单次Both/常规编译HTTP204。按用户要求不监控，未查询run/jobs/logs/artifacts，最终结果unknown；旧T002成功不覆盖本批。回执仅Markdown补交test、不二次dispatch，main/d081cb4/版本保持，设备NOT_RUN。WORK-r2 / CE-20261129-T004-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。下方为前阶段时点。

2026-11-29 / STATE-20261129-004-r1：T004 active/T5。用户要求提交编译且不监控；T003的12份改动在test/9b405da待提交，index空，origin/test一致。提交推送后单次Build-Clients-BT/Both/常规编译，不查询本次运行/日志/产物；main/版本/设备保持。WORK-r1 / CE-20261129-T004-01，[任务](../docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 / STATE-20261129-003-r2：T003 complete/T8（源码/V0）。remote_keyboard.dart去OpenWorld标题/状态/底部尺寸栏，40像素图标页签栏、浅灰圆角白键/蓝色确认、错位QWERTY/长空格，四页ABC/123/符号/纯数字；纯数字0—9与删除确认，局部Shift/页切换不发送文字，虚拟全键帽穿透。按页保存内存几何、独立拖动/缩放；原权限/send/queue/dispose与HEAD一致。词法/import/diff/新增链接V0通过，未提交/编译/设备，旧T002成功CI不覆盖新外观。test/9b405da/版本保持；WORK-r2 / CE-20261129-T003-01/02，[任务](../docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。下方为开始阶段。

2026-11-29 / STATE-20261129-003-r1：T003 active/T5，test/9b405da clean起点。用户要求去掉键盘OpenWorld标题/状态和底部尺寸栏，按手机输入法样式重设计并增加纯数字布局；本轮C2+V0，输入通道/虚拟穿透保持，不提交/编译。T002成功CI仅覆盖旧外观。WORK-r1 / CE-20261129-T003-01，[任务](../docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。

2026-11-29 / STATE-20261129-002-r3：T002 complete/T8。悬浮键盘源码a1d4a645601f8ddbde4f2aaca532a60c4987c375已推送test，单次Both/常规编译run46264714068精确匹配，于22:21:12 Asia/Tokyo completed/success；Android Native/APK和Windows EXE全部SUCCESS。APK/EXE/ZIP与build-info上传，源码/哈希/临时测试签名证据核对，产物有效至2026-12-13。FK-PC01—08设备NOT_RUN；回执仅Markdown补交test，不二次编排，main/d081cb4及版本保持。WORK-r3 / CE-01—03 / N/A — no decision delta，[任务及下载](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。下方为构建期间时点。

2026-11-29 / STATE-20261129-002-r2：T002 active/T6。悬浮键盘源码已提交推送test/a1d4a645601f8ddbde4f2aaca532a60c4987c375，21文件822增/25删；本地/远端SHA核实。21:54:52 Asia/Tokyo单次Both/常规编译HTTP204，[run46264714068](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068)精确源码匹配、in_progress，最终结果待核实。main/版本不变，设备NOT_RUN；WORK-r2 / CE-20261129-T002-01/02，[任务](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-29 / STATE-20261129-002-r1：T002 active/T5。用户明确要求提交并编译，接续T001源码；test/d081cb4上20文件均属本任务，index空，远端main/test同SHA。准备提交推送test并单次Build-Clients-BT/Both/常规编译，当前无不监控限制；main/版本保持，设备不执行。WORK-r1 / CE-20261129-T002-01，[交付任务](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。下方为源码阶段时点。

2026-11-29 / STATE-20261129-001-r2：T001 complete/T8（源码/V0）。PC Android投屏工具栏新增悬浮键盘：实体ADB优先/无障碍兜底，虚拟键帽穿透，两模式拖动/独立宽高/3页和OpenWorld标识；不保存输入，有限待发取消不重放。Android删除/回车限当前焦点并清理临时编辑缓冲。6份源码词法/相对import、diff、调用链/命中/生命周期及新增链接V0通过；FK-PC01—08、analyze/构建/设备NOT_RUN。test/d081cb4保持，工作区未提交/暂存；版本/协议/生成桥不变。WORK-r2 / CE-20261129-T001-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。下方r1为启动时点。

2026-11-29 / STATE-20261129-001-r1：T001 active/T5，test/d081cb4 clean起点。用户明确批准PC投屏悬浮键盘两模式、ADB优先/无障碍兜底、点击穿透、拖动缩放和无输入采集/保存；C2/V0，不提交/编译。Flutter主体及Android当前焦点兼容调整，协议/JNI/版本不变。WORK-20261129-001-r1 / CE-20261129-T001-01，[任务](../docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

2026-11-28 / STATE-20261128-001-r2：T001 complete/T8。main/e3fd784合入test/a736146，no-ff提交3c520c71c484a5e4e7ebdfc8f85286b600ade8de，说明“修复ADB的包名问题”。test快进对齐并原子推送两支；首轮远端main/test同3c520c7、本地0/0、完整tree一致、两工作区clean。回执仅Markdown补交并保持两支同SHA，主工作区test等待工作。无版本/产品增改，不触发或监控CI，e1526fa编译结果unknown。CE-20261128-T001-01/02 / [任务](../docs/tasks/T-2026-11-28-001-adb-package-main-merge.md)。

2026-11-27 / STATE-20261127-002-r2：T001改包/切网取消修复已提交推送test/e1526fa2a6fa2b688d965bb56ba6b422f5ac9a07，远端SHA一致；23:21:49 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204。按要求不监控、未查询新运行，最终结果unknown；回执仅文档补交、不二次编排。T002 complete/T8仅Git交付与编排请求，main/e3fd784、版本保持，设备NOT_RUN。CE-20261127-T002-01/02 / [任务](../docs/tasks/T-2026-11-27-002-adb-package-build.md)。

2026-11-27 / STATE-20261127-001-r2：test/e3fd784 起点clean且与main对齐；T-2026-11-27-001 complete/T8（源码/V0）。工作区完成实际ProviderInfo/authority和类入口、private Binder v2身份校验、generation/ready限定取消、分阶段错误及双端提示。7Java、4Dart、local-adb.pro；词法/diff/源码安全与生命周期/新增链接检查通过。未提交/推送/编译/设备/监控，main/版本不变；现场蜂窝失效未复现，系统杀服务及任意APK工具破坏ABI不作已解决承诺。CE-20261127-T001-01/02 / [任务](../docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)。

当前T005交付快照（2026-11-21，STATE-20261121-005-r2）：main已从956ecf4快进到test/e82f8dfdc0a743c51e15be49ccd89ae38fc3ad05并推送；远端main/test完整SHA相同，本地0/0、完整tree一致。内置ADB、保活与文案已进入main，主工作区保留test。本回执纯文档补入两支并保持同SHA，不改版本或产品；本轮不触发/监控CI，b12cbdb构建结果unknown。complete/T8，CE-20261121-T005-01/02，[任务](../docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md)。以下均为历史观察时点。

当前交付任务T004（2026-11-21，STATE-20261121-004-r3）：T002/T003已合为test/b12cbdb8f216cc27491cae478d9accfb1898ab24并推送，远端一致，触发前clean。18:38:40 Asia/Tokyo单次Both/常规编译HTTP204，run44890553076精确匹配源码；18:40:22最后观察两平台准备环境中。用户随后要求“不进行监控”，立即停止查询，不取消构建，最终结果未知。complete/T8只关闭调整后的Git交付/触发范围，CE-20261121-T004-01—03，详见[任务](../docs/tasks/T-2026-11-21-004-adb-resilience-build.md)。回执仅文档补交、不再次dispatch；main/956ecf4、版本2.0.26保持；下方为历史时点记录。

T003交付快照（2026-11-21，STATE-20261121-003-r2）：test/e137d44，双端ADB文案/排版精简complete T8（源码/V0）；Android独立标题图标和停用按钮移除、刷新内嵌、13圆角对齐主页，双端Shell常驻限制说明移除。与T002已按用户授权发消息协调，保留其Java及Dart恢复逻辑。CE-20261121-T003-01/02 / [任务](../docs/tasks/T-2026-11-21-003-adb-ui-copy.md)。本任务改动未提交/编译/设备验证；下方T002快照独立保持。

Schema Version：`1.0`
State Revision：`STATE-20261121-002-r2`
Last Updated / Observed At：2026-11-21（Asia/Tokyo）
Evidence Scope：`resilience source handoff on test/e137d44; V0 only; previous CI covers febf7f0 only`

T002 complete/T8（源码范围）：基于clean test/e137d44完成内置ADB保活/重绑定续修，7份Java及4份Dart恢复语义；暂时失败不误停、恢复窗口/退避/boot-count、授权lease/双observer/独立维护、激活复用取消竞态及有限电池豁免重试。V0结构/差异与权限路径复核，未提交推送、未构建或操作设备；旧run44883517881不覆盖。并行T003单独负责四份Dart文案/排版，保留其修改与活动指针；main仍956ecf4，版本2.0.26不变。STATE/WORK-20261121-002-r2 / CE-T002-01/02；[任务](../docs/tasks/T-2026-11-21-002-embedded-adb-resilience.md)。下方为前阶段时点。

当前快照：T-2026-11-21-001 / complete T8（源码/Git范围）；当前test/956ecf482ac173af710aa7b6ea0b9de2bc3b4d60，内置ADB权限服务及配套文档未提交。无线调试仅显式配对/激活，正常命令与媒体用Binder/FD，服务存活时可跨网络继续调用；死亡/重启需重新激活。实际Release/OEM/蜂窝/双PC验证NOT_RUN。沿用main的Rust/portable2.0.26、Flutter2.0.26+59，原Rust/JNI/FRB/Kotlin运行时与服务器配置无本任务业务增量。

Git回执：test02本地删除（无独有提交、远端无此分支），main既有合并956ecf4已推送。用户随后明确授权先对齐再test开发；保存改造后将test快进到最新main并推送，远端main/test均956ecf4，ahead/behind为0/0。恢复29份代码/清单/许可文件内容全部一致，16份文档顶部冲突已保留双方历史并解决；索引无冲突/暂存。stash 3bd0f1e保留恢复点，新ADB代码未提交推送。用户长期要求合test到main后、回test作业前先对齐最新main，已写入DEVELOPMENT_WORKFLOW/AGENTS。

Latest：D-038 / ADR-0030 / OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / CE-20261121-T001-01—04 / WORK-20261121-001-r2；[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)、[执行合同](../docs/AI_ENGINEERING/16_EMBEDDED_ADB.md)。后续正式构建、设备矩阵及新源码提交需另按当前授权推进；无本轮CI触发/监控。下方均为历史时点，不代表当前分支或验证结论。

2026-11-15 / T-2026-11-15-002：main/d75a950合入test/609aec9，提交说明“增加无障碍”。按用户明确选择采用test完整服务器配置，Android/PC1当前相同、PC2独立；UDID显示移除来自test，既有ADB无障碍功能及其余917个非Markdown文件保持main，版本2.0.26 / 2.0.26+59。AMG-02来源与文档冲突检查通过；complete/T8仅本地合并提交交付，具体SHA以Git为准。本轮未推送、未编译或监控，test工作区与分支保持。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r2 / CE-20261115-T002-01/02；Baseline28，沿用既有ADR。

以下为两个分支的历史快照，不代表本轮授权或验证结果：

2026-11-15 / T001交付回执：源码696a87bb294088a57f59d89fce3f3d266ca3dab5已提交并推送origin/test，提交说明“移除PC右下角UDID显示”，触发前本地/远端SHA一致且工作区clean。2026-11-15 09:27:19 UTC（18:27:19 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求不监控，未查询新run/jobs/logs/artifacts，最终编译结果未知。 complete/T8仅关闭本次提交推送与触发范围；STATE、WORK-20261115-001-r3 / CE-20261115-T001-03。补回执只改文档，不二次编排。

以下续接与原编辑阶段为历史快照：

2026-11-15 T001续接：用户明确授权提交并推送本次UDID显示移除到test，然后触发PC与Android常规编译，不监控。起点test/caf0702，远端一致；工作区仅本任务1份Dart源码和9份配套文档。使用Build-Clients-BT.yml（394791509，active），ref=test、Platform=Both、BuildMode=常规编译；先推送核对SHA再单次dispatch，不查询新run/jobs/logs/artifacts。当前active/T7，Git与触发回执待完成。STATE、WORK-20261115-001-r2 / CE-20261115-T001-02。

以下为原编辑阶段快照：

2026-11-15 / T-2026-11-15-001：在clean test/caf0702上移除PC右下角识别码/UUID显示与双击复制，唯一产品源码为connection_page.dart两块展示代码（53行）。状态/服务器切换、账号UUID、Rust桥接、Android与配置保持。V0精确差异及diff检查通过；未编译/运行、未提交推送，complete/T8仅源码编辑交付。 [任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md) / STATE、WORK-20261115-001-r1 / CE-20261115-T001-01；DECISION_LOG、ADR、Baseline和外部资产reviewed-no-change。

当前源码观察为test/caf0702，版本5.2.1 / 5.2.1+59；下方为历史任务快照，不代表本轮分支、未提交状态或验证结果。

当前T-2026-11-13-001 / complete/T8：合并提交`a9c7e1027849c296e2b8ed48b0cb5fae026ce0f9`已推送origin/main，两个parents为main/990a4aa和test/d9d30eb；提交说明“增加ADB无障碍开关快捷键”。触发前本地/远端SHA一致。2026-11-12 15:32:41 UTC（2026-11-13 00:32:41 Asia/Tokyo）向Build-Clients-BT.yml发送ref=main、Platform=Both、BuildMode=常规编译，HTTP204受理。未查询run/jobs/logs/artifacts，不监控，最终结果未知。 AMG-01通过：7个ADB源码与test一致，其余912个非Markdown文件与main一致，173个本地文档链接有效，无冲突标记，diff检查通过。原test未提交配置字节未变且未纳入提交；test分支保持d9d30eb。正式构建/多PC及OEM真机仍待证。 STATE/WORK-20261113-001-r2 / CE-20261113-T001-02；仅补回执文档，不再次编排。见[合并任务](../docs/tasks/T-2026-11-13-001-adb-accessibility-main-merge.md)。

以下为合并前的历史交付快照：

当前T003 / complete/T8续检交付：源码0e5cc3dfe567ffe0617849cea25c0e0eb5276797已推送test，触发前本地/远端一致。2026-11-12 14:50:21 UTC触发Both/常规编译，HTTP204；未查询运行进度/结果。回执文档续交不再编排。24项静态与diff通过，正式编译/设备待证。WORK-20261112-003-r7 / CE-20261112-T003-07；以下保留前阶段证据，不再代表当前未提交。

最新续接：T003 / complete/T8本轮本地复检，test/b25b9aa上有未提交修复。命令确定未执行时还原暂停记录；PC查询按revision/epoch合并菜单快照，共享监听不回写旧权限。24项静态与diff通过；只变五个ADB源码文件和相关记录，原Kotlin生命周期/采集/媒体/输入/语音及系统列表修改命令保持。无提交推送、无编排或进度查询；正式构建与设备NOT_RUN。WORK-20261112-003-r5 / CE-20261112-T003-04/05。下方为首次交付历史记录。

当前 T-2026-11-12-003 / complete/T8（本次交付）：test/a8abdd4输入，源码115d0bb3b26e441aa1d13e0f8bcbd79ef69acc42已推送test，实现ADB本应用无障碍开启/关闭/暂停恢复。动态自身组件、设备暂停记录与多PC状态，保留其他服务列表；原无障碍生命周期/采集/媒体/触摸/ZEGO源码不改。25项静态合同、13项离线Shell和diff通过，真机NOT_RUN。2026-11-12 13:42:08 UTC触发Both/常规编译，HTTP204；未查询运行进度或结果。回执仅文档续交、不再编排。WORK-20261112-003-r3 / CE-20261112-T003-01/02/03 / D-037。下方既有任务为历史记录，不继承构建结论。

最新续接：T-2026-11-12-001 / complete/T8（续修交付），test/bbebc74 clean。f4a71c6的Android依赖步骤仍DNS失败，并出现_apt索引权限警告；此前7项命令桩不代表Linux/网络通过。已修正/tmp沙箱路径与有界三镜像选择，Bash语法/13项离线回归通过，Linux权限与runner DNS仍待CI证据。已推送test/c788e8d并触发Both/常规编译，HTTP204；不监控，未查询新结果。后续仅补回执文档。WORK-20261112-001-r6 / CE-20261112-T001-04—06。

当前任务T-2026-11-12-001 / complete/T8（指定交付范围）：test/e0ea612 clean恢复；用户ZIP证实cd21705的Windows编译失败与Android依赖镜像DNS阻塞后取消。源码与CI修复已提交为f4a71c6e6d57ac41ca1ecf49aa50bb791ad8458b并推送test，Bash语法/离线流程7/7通过；保留PC2新地址。Both/常规编译已HTTP204受理，不监控，未查询新结果；后续只补回执文档。WORK-20261112-001-r3 / CE-20261112-T001-01—03；[详情](../docs/tasks/T-2026-11-12-001-build-fixes.md)。下方T002回执保留当时证据，不再代表最终结果未知。

## 当前源码基线

- 合并提交`c30efd61449a0e02b5b0546a25ddf948c5ad5d4e`已推送origin/main，并核对远端SHA一致；两个parents分别为main/5d2d2e9、test/a8abdd4。test仍为a8abdd4，推送后工作区clean。提交说明“统一配置文件(大改造节点一)”。本次只补交付回执，不改变源码、不触发或监控编译。

- 本轮任务：[T-2026-11-12-002](../docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)，complete/T8（合并交付）；用户授权合并推送main，提交说明“统一配置文件(大改造节点一)”。远端无mian，按实际main执行。
- 输入main/5d2d2e932cfb390a7b3d0278bea6a7e080746c95、test/a8abdd4c04951f930ea240c9951378ee3b8c165f；起始test工作区clean，两个远端分支与本地一致。
- [Baseline28](../docs/BASELINE/28_UNIFIED_CONFIG_MAIN_BASELINE_2026-11-12.md)继承Baseline27的2.0.26 / 2.0.26+59和开发者画面优先，合入test服务器配置、Windows编译及Android CI修复；三套四项地址完整保留a8abdd4，Android与PC1当前不同。
- 本轮不触发或监控构建。c788e8d的Both/常规编译仅有HTTP204回执，最终结果未知；此前失败和13项离线检查见[T001](../docs/tasks/T-2026-11-12-001-build-fixes.md)。
- 历史任务/版本/编译回执只供追溯；后续会话先核对HEAD/status，不继承旧授权或运行结论。

## 当前能力摘要

| 领域 | 当前实现与限制 |
|---|---|
| 产品身份 | 显示“开放世界”；内部 OpenWorld/openworld、com.openworld.me；flutter_hbb保持；Rust 2.0.26 / Flutter 2.0.26+59 |
| Android 原链 | core连接服务、MediaProjection、无障碍输入/无视/穿透/黑屏保持各自原入口；服务运行不等于屏幕共享或首帧 |
| ADB身份 | Android进程持有配对身份；无线NSD/连接仅供显式激活，以Binder身份及真实 id -u 验证ready；配对记录不代表权限服务存活 |
| ADB执行 | 内置独立Shell服务通过Binder/FD支持2路独立命令及媒体/输入，设备共享状态推送；服务死亡如实要求再激活，不自动恢复无线端口；PC无三秒远程status |
| ADB画面 | scrcpy ScreenCapture + 独立GPU/H.264；常驻截图JPEG及raw/PNG兼容回退；Shell取节点、App绘穿透 |
| ADB参数 | width/350整数缩放；4096边长/4Mi像素界限；只读普通VideoQoS，运行时更新；无视至少300ms，节点至少80ms |
| ADB输入 | Shell可用时全局优先触摸，独立control-only连接；普通键盘、远程输入、Ctrl+V及PC→Android纯文本剪贴板同步 |
| 黑屏 | 独立黑色buffer层及App预渲染白字PNG，排除自身采集；OEM表现待真机证据 |
| PC界面 | 主窗口右下角不显示识别码/UUID，内部账号设备标识保持；普通左/ADB右、单源居中；Shell栏无悬浮提示；状态分组；无障碍栏无视频/特殊/防触状态文字 |
| PC开发者入口 | Ctrl+Shift+H先弹密码框；两个可接受密码任一精确匹配后确认/回车启用内存免登录，取消/错误不启用，重启复位；V0/FLT-08待运行 |
| 开发者画面优先 | 进程模式供新建/重连使用；Android认证后暂停普通画面/盲输入/采集控制，保留会话与ZEGO；多开发者可接收，最后退出恢复；协作角色可由修改版伪造，正式验证待证 |
| 常亮与保活 | 默认连接服务运行期间静默常亮，无新增设置入口；ADB连接验证后尝试本应用电池优化豁免，不保证进程免杀 |

详见 [12本机ADB](../docs/AI_ENGINEERING/12_LOCAL_ADB.md)、[13远程ADB](../docs/AI_ENGINEERING/13_REMOTE_ADB.md)、[14媒体与输入](../docs/AI_ENGINEERING/14_ADB_MIRROR.md)、[Android原链](../docs/AI_ENGINEERING/04_ANDROID_PIPELINE.md)。

## 本轮工作与验证

- Registry：WORK-20261112-002-r2；Events：CE-20261112-T002-01/02；沿用D-034/035/036、ADR-0027/0028/0029，无新增架构决定或外部部署。
- 源码自动合并、15份Markdown冲突已解决；41个非文档差异文件与预期来源哈希一致，32份Markdown的375个本地链接有效，冲突标记为零、历史引用保留、diff检查通过。版本来自main、产品改动与用户地址来自test；Git回执见当前任务。
- 配置唯一维护处为`libs/hbb_common/src/server_profiles.rs`；Android固定、PC空闲切换、账号/peer隔离、后台确认和旧响应过滤保持。见[15_SERVER_PROFILES](../docs/AI_ENGINEERING/15_SERVER_PROFILES.md)。
- SCP-02/04—09、DSP-02/04—10等单测/真机/服务联调仍待证；本轮不执行编译、codegen、设备或生产操作。开发者角色仍为协作声明，不是可信凭证；SEC-016等外部缺口保持。

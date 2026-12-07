# OpenWorld Current Work Registry

2026-12-08 T006 complete/T8，活动任务0：IP更新源码57b4178已合main/test推送，main单次Both常规编译run47848533706最终全SUCCESS。Android APK/Windows EXE与ZIP及两端build-info来源/摘要核对，Windows14项密钥检查PASS；新服务器实机联调仍NOT_RUN。最终纯Markdown回执继续两支同步，主工作区test等待工作，不二次编译/部署；用户日志及WEB既有删除保全。STATE/WORK-r3 / CE-03，[任务/下载](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。下方进行中为历史时点。

2026-12-08续接T006 verifying/T6：IP更新已提交57b4178且本地/远端main/test对齐，主工作区test。发现并核对23:59:45 JST既有main/Both/常规编译HTTP204回执，按精确源码定位run47848533706，双端正在构建，不重复dispatch。最终结果与产物待验；用户日志和API-WEB既有删除保护，无生产操作。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T006 implementing/T5：用户手动IP更新6文件，授权提交/合main/推送/test同步后从main单次Both常规编译；起点test/main34462eb，fetch后远端未前进，main工作树clean。ANDROID/PC_1地址一致、API HTTPS及端口/公钥/PC_2保持；保护用户清理日志，API无改动。STATE/WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T005 complete/T8，活动任务0：HTTPS v7已在client/d83cf51和API/8d2d240提交，分别快进合main并atomic推送main/test，首轮两仓各四refs一致、0/0。最终client纯Markdown回执继续同步两支；两个主工作区保持test等待工作，API与main工作树clean，client仅原未跟踪清理日志保留。不编译/监控/部署。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。下方未提交/T5为历史时点。

2026-12-07 T005 implementing/T5：用户授权HTTPS v7两仓提交、合main并推送、test同步后保持test。client/e88f26c、API/5bcd407，fetch后远端未前进，既有main工作树clean；精确暂存T004，保护用户未跟踪日志。无编译/监控/部署，STATE/WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 T004 complete/T8，活动任务0：HTTPS v7已加入菜单3清除并恢复/IP域名子菜单，沿完整备份链恢复原站点、撤销专属证书/续签/验证目录，失败保险回滚与漂移保护；两仓test未提交，同源脚本/说明/摘要已同步。58项隔离检查及语法PASS，真实Linux宝塔/ACL/systemd待验；不部署/编译/提交推送，既有用户日志原样。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。下方T5为历史过程。

2026-12-07 T004 implementing/T5：HTTPS主菜单3清除恢复与IP/域名子菜单，两仓test修改；client/e88f26c、API/5bcd407，v6同源，保护既有未跟踪日志。按完整备份链恢复站点并撤销专属续签/证书目录，缺失证据/并行变化拒绝误删；仅源码及隔离验证，不部署/提交/产品编译。STATE/WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 T003 complete/T8，活动任务0：本次开发者连接修复已合main并同步推送test，首轮两支本地远端同7df90c8；最终Markdown回执继续同步。原工作区保留test并显式对齐main，tracked/index干净，用户清理日志原样未跟踪，不纳入提交。不编译/监控/部署，等待下一任务。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 T003 implementing/T5，活动任务1：用户授权本次开发者修复合main并同步test/推送，最后保留test。输入main/e52e4a9、test/7df90c8，fetch后各0/0且可快进；保护新增未跟踪清理日志，不读取/提交/删除。不编译监控/部署，STATE/WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 T002 complete/T8，活动任务0：test/d70d085的Windows常规编译run47664980922 SUCCESS，Android跳过；EXE/ZIP/build-info来源与摘要核对、14项DLL密钥检查通过，DEV-AUTH实机待验。最终Markdown回执同步test，不重复编译；main/e52e4a9、版本/API/WEB/生产保持，无后台监控。STATE/WORK-r3 / CE-03，[任务/下载](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。下方网络故障/unknown为历史时点。

2026-12-07 T002 verifying/T6：GitHub API查询故障后，已通过github.com公开运行/任务页面恢复查询，run47664980922仍对应d70d085，正在Windows编译。继续跟进同一run，不重新触发；下方blocked为先前时点。[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002 blocked/T6（结果查询网络阻断）：源码d70d085已推送test，00:07:36 Asia/Tokyo单次Windows/常规编译HTTP204，run47664980922的Windows任务已开始，Android均skipped。此后连接器/API/备用TLS查询均失败，最终结果/产物unknown；无后台监控，不重复dispatch。纯Markdown回执，main/版本/部署保持，网络恢复后续查同一run。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。下方r1为启动时点。

2026-12-07 T002 implementing/T5，活动任务1：用户授权将T001开发者连接修复提交推送test并Windows单端编译。起点e52e4a9、24文件/index空，计划单次Build-Clients-BT Windows/常规编译并核对结果；不改main/版本/工作流，不构建Android/API或部署。STATE/WORK-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T001 complete/T8（源码/V0），活动任务0：开发者解锁后账号认证失败已修复，统一Dart/native连接资格、重连/多窗口、watcher与401误关；严格API账号与远端认证保持。test/e52e4a9保留本任务修改，index空，不提交编译/部署；Windows配套构建与DEV-AUTH-01—06待验。STATE/WORK-20261207-001-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。下方r1为实施时点。

2026-12-07 T001 implementing/T5，活动任务1：修复 Windows 开发者模式被账号租约误拦截。test/e52e4a9 clean 起步，用户确认弹出账号认证失败；统一 native 连接资格与多窗口查询，普通账号/端点认证保持。仅 C2 源码/V0，不提交、编译或部署。STATE/WORK-20261207-001-r1 / CE-01，[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 T015 complete/T8，活动任务0：本地/远端win已删除，主工作区切换test。删除前已核对win/origin-win全部提交及win reflog的9个历史tip都在本地/远端main/test中；原tip721120a继续保留，两支同源。回执仅Markdown提交并同步main/test，后续在test工作；不编译监控或改产品。STATE/WORK-20261206-015-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-015-remove-win-branch.md)。下方保留win为历史时点。

2026-12-06 T014 complete/T8，活动任务0：win已有Windows改动及T012 HTTPS/T013清理工具已合main并同步test/win，首轮三支本地远端均44462cc、0/0，两个工作区clean。回执仅Markdown补交并保持三支同步，主工作区保留win。版本保持，不编译/监控/部署或操作其他仓库；旧CI unknown。STATE/WORK-20261206-014-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。下方未提交为历史时点。

2026-12-06 T013 complete/T8（源码/V0），活动任务0：独立cleanup-openworld.cmd及使用说明已生成，UAC后验证归属、禁用/删除两服务、清理专属目录/启动项，Restart Manager定位占用并重试，连续两轮无残留才成功。Windows PowerShell 5.1语法检查通过，C#执行/Win10/11实际清理NOT_RUN；未运行清理、未改客户端、未提交编译/监控。win/e2e1590，保全T012既有修改，index空。STATE/WORK-20261206-013-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T012 complete/T8，活动任务 0：HTTPS v6 冲突覆盖菜单、备份回滚与同目录日志已完成，29 项离线回归 PASS；两份脚本同步。client win/e2e1590、API test/413e3b3 留工作区修改，index 空，不提交/构建/部署；Windows 产品、语音及 main/test refs 保持。STATE/WORK-20261206-012-r2 / CE-20261206-T012-01/02，[任务](../docs/tasks/T-2026-12-06-012-https-site-override.md)。下方为历史时点。

2026-12-06 T011 complete/T8（提交/编排受理），活动任务0：win/a36cb37已提交推送，仅移除两个托盘菜单；15:07:10 Asia/Tokyo单次Windows/常规编译HTTP204。不监控，run/结果/产物unknown；回执纯Markdown不二次触发。保持win，main/test c1cac5b、版本/工作流不变，第2项独立卸载未纳入，运行待验。STATE/WORK-20261206-011-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。下方active为历史时点。

2026-12-06 T011 implementing/T5：用户授权提交win的T010菜单修改并Windows单端编译，不监控。起点080ed19、12文件/index空，唯一产品src/tray.rs；准备提交推送并核对SHA后单次Windows/常规编译，受理即停止查询。第2项独立卸载仍取消，main/test/版本/工作流保持。STATE/WORK-20261206-011-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T010 complete/T8（源码/V0）：按用户指定恢复080ed19并确认clean后，仅移除Windows托盘“启动后台服务”“卸载后台服务”及其事件分支；第2项卸载脚本方案撤回，未实现或执行。唯一产品文件src/tray.rs，其余运行逻辑与基准一致；保持win/index空，未提交编译/监控。STATE/WORK-20261206-010-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

2026-12-06 T009 complete/T8（提交/编排受理），活动任务0：win/7d85fa9已提交推送，含T005—T008启动/Run清理/退出标题/SCM恢复修改；14:48:14 Asia/Tokyo单次Windows/常规编译HTTP204。不监控，未查运行/日志/产物，最终unknown；回执纯Markdown不二次编排。保持win，main/test c1cac5b、版本/工作流/设备不变，WIN-LAUNCH及WIN-SVC运行待验。STATE/WORK-20261206-009-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。下方active为历史时点。

2026-12-06 T009 implementing/T5，活动任务1：用户授权提交win全部现有修改并执行Windows单端编译，不监控。起点win/26a169e，T005—T008共21文件，index空；准备提交推送后核对SHA，单次Build-Clients-BT Windows/常规编译，受理即停止查询。main/test c1cac5b、版本/工作流/宿主保持。STATE/WORK-20261206-009-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 T008 complete/T8（源码/V0），活动任务0：两服务新建/复用均配置SCM首/次/后续Restart 30秒并读回校验，异常/人为结束由系统独立恢复。正常Stop/Disabled有效，应用Stop禁用两服务/恢复动作，Exit保留30秒临时恢复且不重建Disabled/删除对象；卸载先撤销再禁用/删除。守护首次恢复托盘不叠加30秒，锁忙重试不消耗首轮；自动仅托盘、双击主界面保持。累计21文件（5产品/16Markdown），保全T005—T007，win/26a169e/index空，main/test/版本不变；未提交编译/监控/宿主操作，WIN-SVC-18—21等运行NOT_RUN。STATE/WORK-20261206-008-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。下方active为历史时点。

2026-12-06 T008 implementing/T5：用户授权两项可见服务配置SCM异常结束30秒恢复，手动禁用/停用及卸载有效；保全T005—T007共19文件，win/26a169e/index空。仅源码/V0，修复旧守护将正常停止当异常的问题，保留Exit临时恢复与双击主界面；不操作宿主服务/进程，不提交编译或监控。STATE/WORK-20261206-008-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 T007 complete/T8（源码/V0），活动任务0：复核重启服务自启、退出约30秒仅托盘及自动驻留后托盘/EXE两种双击打开同一主界面；修复退出按内部名而非显示名查窗口的遗漏。累计19未提交文件（4产品/15Markdown），保全T005/T006，win/26a169e/index空；运行待验，未提交编译/监控/宿主操作。STATE/WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。下方active为历史时点。

2026-12-06 T007 implementing/T5，活动任务1：复核重启自启动、退出后仅托盘和双击主界面。已确认AutoStart及手动/自动入口分离；发现退出按内部名查窗口与显示标题不符，修正为get_display_app_name。保全T005/T006共18文件，win/26a169e/index空；仅源码/V0，无编译或宿主操作。STATE/WORK-20261206-007-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

2026-12-06 T006 complete/T8（源码/V0），活动任务0：取消额外Run登录登记，新版register仅清理旧OpenWorldPortableTray；主服务及守护AutoStart保持，登录托盘由既有守护约30秒拉起，T005手动双击主界面保留。合并未提交改动18文件（4产品/14Markdown），V0通过、运行待验；win/26a169e/index空，未提交编译/监控/宿主注册表或服务操作。STATE/WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。下方active为实施时点。

2026-12-06 T006 implementing/T5，活动任务1：用户明确移除额外Run登录启动项，保留主服务及守护AutoStart。保全T005共16份未提交文件及手动主窗口修复，win/26a169e/index空；停止Run登记并精准清理旧OpenWorldPortableTray，托盘由现有守护拉起。仅源码/V0，不提交编译/监控/宿主注册表操作。STATE/WORK-20261206-006-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 T005 complete/T8（源码/V0及通知边界说明），活动任务0：win手动双击继续打开/恢复主界面，自动启动与守护恢复仍仅托盘；相同Run命令不重复写入。Windows系统通知未关闭，首次/更新/重建仍可能提示，由设备用户管理系统偏好。3产品/13Markdown，V0通过、WIN-LAUNCH-01—03运行待验；win/26a169e/index空，未提交编译/监控/宿主服务或注册表修改。STATE/WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。下方active为实施时点。

2026-12-06 T005 implementing/T5，活动任务1：用户要求win手动双击打开主界面，自动启动/守护恢复仍仅托盘，定位Windows右下角启动应用通知。起点win/26a169e、clean/index空；仅源码/V0，修正手动启动提前结束与Run重复写入，不修改系统通知策略，不提交编译/监控。STATE/WORK-20261206-005-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 T004 complete/T8（提交/编排受理），活动任务0：win/b5afeb5已提交推送，13:33:41 Asia/Tokyo单次Windows/常规编译HTTP204；用户要求不监控，未查运行/日志/产物，最终unknown。回执仅Markdown、不二次触发；保持win，main/test仍c1cac5b，版本/设备不变，WIN-PERM/WIN-SVC运行待验。STATE/WORK-20261206-004-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。下方active为历史时点。

2026-12-06 T004 active/T5，活动任务1：用户授权提交win全部修改并单次Windows/常规编译，不监控。起点win/c1cac5b、T002/T003共41文件，远端win尚无；准备提交推送后核对SHA并触发，受理即停止查询。不合main/test、不改版本/设备。STATE/WORK-20261206-004-r1 / CE-01，[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

2026-12-06 T003 complete/T8（源码/V0），活动任务0：最终实现Windows单EXE/UAC服务与30秒守护，主动退出也恢复，卸载撤销；主窗口×关闭全部远程会话/窗口并收托盘，－只最小化，托盘双击打开，简洁菜单。25产品/构建文件，保全T002；V0配置/差异/新增相对链接核对，WIN-SVC-01—16正式运行未执行。win/c1cac5b/index空，未提交编译/监控/宿主服务或注册表写入，main/test/版本保持。STATE/WORK-20261206-003-r4 / CE-03 / D-041，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。下方活动项为实施阶段历史。

2026-12-06 T003继续active/T5，活动任务1：用户追加主窗口×关闭全部远程窗口并收托盘、－保留任务栏最小化、托盘双击打开，以及30秒恢复守护；明确主动退出也恢复，卸载才停用守护。继续C2/V0实现，前阶段源码检查不是本轮最终运行结论。STATE/WORK-20261206-003-r3，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T003 active/T5，活动任务1：win/c1cac5b保全T002未提交成果，按用户要求实现便携单EXE首次UAC后创建/复用自启动服务、停止与卸载；仅编辑/V0，不在宿主注册服务、不提交编译。STATE/WORK-20261206-003-r1 / CE-20261206-T003-01，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T002 complete/T8，活动任务0：win/c1cac5b工作区实现Windows默认Full Access，显式view/custom/强制配置优先；Windows Custom非空保存/回显与配置修改限制保持。3产品文件及11份Markdown，V0源码/差异核对，正式构建及WIN-PERM-01—04待验；index空，未提交/编译/监控/设备，main/test/版本保持。STATE/WORK-20261206-002-r2 / CE-20261206-T002-01/02，[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。下方为历史。

2026-12-06 T001 complete/T8，活动任务 0：客户端/API 的 main/test 合并同步与 HTTPS 脚本入库已推送，首轮 client98ff421 / API413e3b3；本批纯 Markdown 回执继续同步两支，主工作区均保留 test。API 11 个既有删除保全，WEB 未操作，无新构建/部署。STATE/WORK-20261206-001-r2 / CE-20261206-T001-01/02，[任务](../docs/tasks/T-2026-12-06-001-https-main-sync.md)。下方 active 项仅为历史时点。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T006 / active T5：用户选择首次免激活码、账号密码通过后自动绑定；保留原设备密钥/心跳/限额，test三仓交付、Windows和API镜像构建。STATE/WORK-r1 / CE-20261205-T006-01，[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。complete/T8，活动任务0；[任务/下载/摘要](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005 / active T5：用户授权无TPM Windows认证兼容，保留账号/绑定/签名/心跳/限额，test实现交付及Windows重编译；起点64c8658 clean，main/版本/后端保持。STATE/WORK-20261205-005-r1 / CE-20261205-T005-01，[任务](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。complete/T8；独立部署脚本v4增加重载等待/404诊断，未操作服务器。[任务/下载/摘要](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 T004 / active T5：用户明确授权提交 HTTPS 配置到 test 并重新编译 Windows、Android；起点 test/78b5445，T003 工作区纳入，main/版本保持。执行 Both/常规编译并核验源码与产物，生产/设备不操作。STATE/WORK-20261205-004-r1 / CE-20261205-T004-01，[任务](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 T003 / complete T8：按用户要求修复 server_profiles.rs 的 PC_2/name 多余字符及 ANDROID/PC_1 HTTPS 端口；Rust 静态解析/精确源码差异通过。保留 PC_2 用户编辑，源码留 test 工作区，未提交/编译/部署。STATE/WORK-20261205-003-r1 / CE-20261205-T003-01，[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。下方为历史交付时点。

2026-12-05 T002 / CE-20261205-T002-02：complete/T8（源码、test 推送与 V2 构建发布）。client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送；Windows run47521444464 与 API run47521449916 SUCCESS，EXE/ZIP/build-info 与 Docker Hub latest 摘要已核验，登录页无 Logo 检查通过。按用户要求等待 HTTPS 就绪后部署；当前 Windows 仍含 HTTP 配置，须更新地址重编译，TPM 实机验收 NOT_RUN。保全 API/WEB 既有删除，main/版本不变；本批仅 Markdown 回执，不二次编译。STATE/WORK-20261205-002-r2，[当前任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

Schema Version：`1.0`
Registry Revision：`WORK-20261205-006-r2`
Last Updated：2026-12-06
Active Task Count：0

本文件只维护当前工作指针。已关闭任务保存在 TASK_HISTORY、CHANGELOG_AI 与各任务文件；历史授权不自动续用。

## 1. Active Tasks

无。最近关闭T-2026-12-05-006 / complete T8：client af73f91、API4a6abac、WEB59440f0已推送test；Windows47533918817和API47533925151 SUCCESS，Docker latest摘要00bd1dfc…已核验。首次免激活码自动绑定，原密钥/配额/心跳保持；回执仅Markdown，未部署生产，既有删除保全。

## 2. Concurrent Session Rules

- Different Task IDs may coexist only when file/module scope is separable and ownership is explicit.
- A second session seeing the same active Task ID may recover context, but must not resume T5 until the user confirms continuation and T0 is revalidated.
- If task scope overlaps another active row, stop at the concurrency gate and request coordination；do not overwrite or silently assume ownership.
- Missing event references、Baseline/HEAD drift、contradictory T-state or an uncertain owner changes status to `stale-review-required` or `conflict`；time alone does not prove stale.
- Closed rows are not deleted as an event；their detailed history moves to `CHANGELOG_AI.md` and `TASK_HISTORY.md`, while this file keeps only the latest closed pointer.

## 3. Allowed Status Values

`active / awaiting-confirmation / blocked / paused / handoff / stale-review-required / conflict / complete / cancelled / none`

## 4. Last Closed Task

2026-12-05 / T-2026-12-05-004 / complete T8：test/214e91b、Both run47526048067 SUCCESS，最终客户端新 API 地址和产物核验完成；纯文档回执补交，不二次编译。[任务](../docs/tasks/T-2026-12-05-004-https-client-build.md)。

2026-12-05 / T-2026-12-05-003 / complete T8（源码/V0）：集中配置语法与 HTTPS 端口修复，用户其余编辑保全；未提交/编译/部署。[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。

2026-12-05 / T-2026-12-05-002 / complete T8：三个 test 仓库源码已推送，Windows 与 API 构建成功，Docker Hub latest 已发布；产物来源/摘要与测试签名核验。仅完成源码与构建，生产部署按用户决定延后；STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-05 / T-2026-12-05-001 / complete T8：用户ZIP旧6caa1d3在tray.rs:52因错误PrivacyModeState类型路径失败；当前产品等于959cd1e，无该错误函数，无新产品修改。4份诊断Markdown推送test/9c31c03，21:10:15 Asia/Tokyo单次Windows/常规编译HTTP204、不监控、最终unknown。纯Markdown回执补交，不二次编排，main/版本保持，设备待验。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 / T-2026-12-02-017 / complete T8：main从de1fff5快进纳入test/959cd1e三笔提交并原子push，两支首次同959cd1e/0-0；回执纯Markdown补交并保持两支同源，主工作区最新test等待。产品与959cd1e一致，不含已回退的权限/托盘/自启动修改；不编译/监控，旧run46889421395最终unknown。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 / T-2026-12-02-012 / complete T8（源码/V0）：Windows普通远控页按isPeerAndroid隐藏不适用PC的Android状态组，共享参数默认true、与model.show相与，间距同门；QualityMonitor/验证码保留，其他平台/入口保持。全部调用/平台通知/diff/范围/新增链接V0通过；11文件留test/5c4da48/index空，main/de1fff5/版本保持，无提交/编译/设备/监控，旧构建不覆盖，WIN-STATUS-01—03待验。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-012-pc-peer-status.md)。

2026-12-02 / T-2026-12-02-011 / complete T8（Git与Windows V2）：12文件提交推送test/b2088a3，单次Windows/常规编译run46882286211精确source；Windows于21:50:00 Asia/Tokyo SUCCESS、Android两job均skipped。EXE/ZIP/build-info上传，source/哈希/临时测试签名核验，V2 PASS；WIN-CM-01—04设备待验。回执纯Markdown补交，无二次编排，main/de1fff5/版本/工作流保持。STATE/WORK-r2 / CE-01/02/03，N/A — no decision delta，[任务与下载](../docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 / T-2026-12-02-010 / complete T8（源码/V0）：仅Windows被控CM默认隐藏，覆盖启动/早到事件/连接/定时/tab置顶，并跳过隐藏启动minimize；主动聊天/语音人工处理/系统权限/托盘停止服务保持。2Dart+9Markdown共11文件留test/de1fff5工作区，main同SHA/index空/版本保持。diff/调用链/范围/新增链接V0通过；正式构建及WIN-CM-01—04 NOT_RUN，无Git写入/编译/设备/监控/发布。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-010-windows-cm-hidden.md)。

2026-12-02 / T-2026-12-02-009 / complete T8：正常逆向7729b6c，以8de8784恢复f777f7e产品基线；934条非Markdown索引完全一致、6文件暂存/diff/6处新链接通过。main从d081cb4快进并原子push两支，远端同8de8784、本地0/0、两工作区clean。回执仅Markdown补交且同步main/test，主工作区test等待；历史和版本保持，不编译/监控/设备。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

2026-12-02 / T-2026-12-02-008 / complete T8（Git与编排）：18文件提交推送test/f777f7e6014923347ef82369288387b28d5b9d50“精简PC验证说明并延长验证期限至五分钟”，暂存集合/产品差异/diff/24处新链接通过。01:25:46 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源；按要求不监控，未查运行/日志/产物，V2unknown，IDV-01/02/05/16待验。回执纯Markdown补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 / T-2026-12-02-007 / complete T8（源码/V0）：PC六格下长说明移除，仅5分钟短提示；共享Rust输入300秒，两端一致，Entry清理expires_at与请求since分离，有效submitted后结果最多300秒。关闭/断线/授权、启动短超时和32条上限保持；字段/Android模块/计时边界/词法/import/diff/新链接V0通过，IDV-16待验。17文件（2产品+15Markdown）在test/16cf917工作区/index空，main/版本保持；未提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

2026-12-02 / T-2026-12-02-006 / complete T8（Git与编排）：15文件提交推送test/1d9c29fac47d92071e776687f6acef5d2752b128“调整验证页面文案与布局”，暂存集合/源码差异/diff/23处新链接通过。01:16:51 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源；沿用不监控，未查运行/日志/产物，V2unknown，IDV-01/02/06/14/15待验。回执纯Markdown补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 / T-2026-12-02-005 / complete T8（源码/V0）：移除验证页六格下三行说明，内容顶部padding30→54dp，副标题/六格整体下移24dp且内间距32dp保持。标题/X/键盘、输入/回传/清理与黑屏修复不变；精确源码差异/diff/新链接V0通过，IDV-15及关联用例NOT_RUN。14文件（1Java+13Markdown）留test/c93a098工作区/index空，main/版本保持，无提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

2026-12-02 / T-2026-12-02-004 / complete T8（Git与编排）：15文件提交推送test/fdd2ebbf90ec403ac0f13a8f47b8b9634842ab85“修复验证界面导致PC黑屏的问题”，暂存集合/两行Java差异/diff/23处新链接通过。01:04:59 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源；不监控，未查运行/日志/产物，V2unknown，IDV-01/02/08/14待验。纯Markdown回执补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 / T-2026-12-02-003 / complete T8（源码/V0）：移除本应用验证页FLAG_SECURE与唯一导入，三种拉起共用页允许已有投屏显示；六格掩码/满位回传/关闭清理逐字保留。与HEAD精确两行差异、identity范围检查、diff/新链接V0通过；IDV-14/01/02/08运行NOT_RUN。14文件（1Java+13Markdown）在test/0a92a66工作区/index空，main/版本保持；未提交/推送/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

2026-12-02 / T-2026-12-02-002 / complete T8（Git与编排）：32文件提交推送test/1f1be9715e2b8f06195407bb8640243662b0c895“完善身份验证侧面板及三种拉起方式”，暂存范围/diff/35处新链接通过。00:25:25 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源码；不监控，未查运行/日志/产物，V2unknown，IDV-01—13待验。纯Markdown回执补交、不二次编排，main/版本/工作流保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-02 / T-2026-12-02-001 / complete T8（源码/V0）：PC深色验证码侧面板/四项菜单，两侧开验证分别走无障碍/ADB；v2显式模式、v1 normal兼容，真实组件/token/单worker与实际显示/失败提示。11产品文件、词法/56处import/Manifest/JNI/调用链/diff/新链接V0通过，common.dart旧路径随修；IDV-01—13 NOT_RUN。test/a6dca93工作区/index空，main/版本保持；未提交/编译/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031/D-039补充，[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

2026-12-01 / T-2026-12-01-002 / complete T8（Git与编排）：36文件提交推送test/51c3269110d2e757357d4d504af965c0c04c6da3“增加应用身份验证码验证功能”，暂存范围/差异/37处新增链接通过。23:21:41 Asia/Tokyo单次Both/常规编译HTTP204；不监控、未查运行/日志/产物，V2unknown，IDV-01—08待验。回执纯Markdown补交、不二次编排；main/版本保持。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 / T-2026-12-01-001 / complete T8（源码/V0）：PC显式发起、手机应用内六位数字满位回传并关闭、PC人工核对；专用Misc43/JNI/Activity，owner/id/sender隔离、双方取消/超时/断线清理。15产品文件及必要文档，V0通过，IDV-01—08 NOT_RUN；未提交/编译/监控，test/fc1e930/index/版本不变，键盘成果保留。STATE/WORK-r2 / CE-01/02 / ADR-0031/D-039，[任务](../docs/tasks/T-2026-12-01-001-identity-verification.md)。

2026-11-30 / T-2026-11-29-010 / complete T8（Git与编排）：用户明确选定恢复备份中的最新键盘；17文件完整恢复，18文件提交推送test/93d53b3a3cb5341f871e51ebc1ee3f2325916505。00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控、未查运行/产物，最终结果unknown。回执纯Markdown补交、不二次编排；main/d081cb4/版本保持，设备FK-PC01—11 NOT_RUN。STATE/WORK-r2 / CE-20261129-T010-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 / T-2026-11-29-006 / complete T8源码/V0：默认两模式键盘100%画面宽、30%高且底边贴齐；手动布局保留，复位恢复贴边。实体/虚拟都可切30/55/80/100%不透明度，键帽/顶部菜单/手柄同一Opacity；底部无空位时缩放柄进菜单，手势期间不换挂载位置。仅remote_keyboard.dart产品增量，T005其他产品SHA及gate/send/生命周期一致；词法/import/diff通过，设备待验。未提交/编译/监控，HEAD/index/版本保持，STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 / T-2026-11-29-005 / complete T8（源码/V0）：虚拟/实体键盘提升整个投屏工作区、可跨手机边缘/分隔线拖动缩放；底行符号/123/逗号/空格/句号/中英/确认，纯数字图标保留。虚拟Shift/布局局部拦截，其余穿透。手机IME语言切换用ADB Map/chr204及字母按键，仅无障碍提示手机点选；ADB专用队列复查、Android无障碍拒绝竞态语言键。四源码词法/import/差异/新增链接及调用链V0通过；未提交/编译/设备、不监控T004，test/69819c0/index/版本保持。STATE/WORK-r2 / CE-20261129-T005-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。

2026-11-29 / T-2026-11-29-004 / complete T8（Git与编排）：键盘新外观/纯数字源码test/92d28a4已推送，22:50:45 Asia/Tokyo单次Both/常规编译HTTP204；按用户要求不监控，未查run/jobs/logs/artifacts，不重试或取消，最终结果unknown。回执/Build/Debug/Actions/矩阵及全局记忆同步，纯Markdown补交、不二次编排；main/d081cb4、版本保持，设备NOT_RUN。STATE/WORK-r2 / CE-20261129-T004-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 / T-2026-11-29-003 / complete T8（源码/V0）：PC悬浮键盘去OpenWorld标题/状态/底部尺寸栏，手机输入法式圆角键帽/蓝色确认、ABC错位QWERTY/长空格、123/符号/纯数字四页；顶部图标操作与右下独立缩放，各页内存位置。原ADB优先/无障碍、虚拟全键帽穿透及输入gate/队列/生命周期保持；1Dart+必要文档，词法/import/diff/新增链接V0通过。test/9b405da/版本保持，未提交/编译/设备；旧T002成功CI不覆盖新外观。STATE/WORK-r2 / CE-20261129-T003-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。

2026-11-29 / T-2026-11-29-002 / complete T8：源码a1d4a64已提交推送test，Both/常规编译run46264714068精确head_sha，22:21:12 Asia/Tokyo全部SUCCESS，Android Native/APK和Windows EXE通过。APK/EXE/ZIP及build-info上传，源码/哈希/临时测试签名核实；成品有效至2026-12-13。领域/矩阵/全局记忆与回执同步，纯文档补交test、不二次编排；main/d081cb4与版本保持，FK-PC01—08设备NOT_RUN。STATE/WORK-r3 / CE-20261129-T002-01—03 / N/A — no decision delta，[任务/下载](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-29 / T-2026-11-29-001 / complete T8（源码/V0）：PC Android投屏工具栏两模式键盘完成，实体ADB优先/无障碍兜底、虚拟键帽穿透，数字/字母/符号、OpenWorld、拖动/独立宽高/锁定/复位。6源码含新增remote_keyboard.dart，补Android当前焦点编辑和临时缓冲清理，无输入采集/保存；词法/import/diff、命中/几何/调用链/生命周期及新增链接V0核对。02/03/04/10/13/14、矩阵与全局记忆已同步。test/d081cb4保持，未暂存/提交/推送/编译/设备，FK-PC01—08 NOT_RUN。STATE/WORK-r2 / CE-20261129-T001-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

2026-11-28 / T-2026-11-28-001 / complete T8：main/e3fd784完整合入test/a736146，no-ff提交3c520c7，说明“修复ADB的包名问题”；无冲突，产品tree与test输入一致。test快进main并原子push两支，远端同3c520c7、本地0/0、两工作区clean；回执仅Markdown补交两支并保持对齐，主工作区test。版本不变，不编译/监控；STATE/WORK-20261128-001-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-11-28-001-adb-package-main-merge.md)。

2026-11-27 / T-2026-11-27-002 / complete T8（Git交付与单次编排）：T001源码提交推送test/e1526fa，远端SHA一致；23:21:49 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204。不监控、未查询run/jobs/logs/artifacts，最终结果unknown；回执仅Markdown补交，不二次触发。main/版本保持、设备NOT_RUN。STATE/WORK-20261127-002-r2 / CE-01/02 / N/A — no decision delta。[任务](../docs/tasks/T-2026-11-27-002-adb-package-build.md)。

2026-11-27 / T-2026-11-27-001 / complete T8（源码/V0）：实际ProviderInfo/component/authority及类入口、private Binder v2双向校验；同generation未ready才取消，已ready不随PC断线误停；分阶段错误与双端停止/重启说明。7Java、4Dart与local-adb.pro，源码安全/生命周期、词法、diff及新链接V0检查通过。未提交推送、未编译/真机/监控；现场最终根因仍待验，main/版本保持。STATE/WORK-20261127-001-r2 / CE-01/02 / D-038、ADR0030，[任务](../docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)。

2026-11-21 / T-2026-11-21-005 / complete T8：main/956ecf4快进合入test/e82f8df并push成功，四个既有提交完整保留、无冲突；完整tree一致，远端main/test均e82f8df、本地0/0。入口/任务/全局记忆与内置ADB文档同步后关闭；本回执只补Markdown，两支保持相同SHA，主工作区保留test。版本不变，不新增构建/监控/设备或发布动作。STATE/WORK-T005-r2 / CE-01/02 / N/A — no decision delta。[任务](../docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md)。

2026-11-21 / T-2026-11-21-004 / complete T8（调整后的Git交付与触发范围）：T002保活与T003文案已一并提交推送test/b12cbdb，32文件757增/224删，远端SHA一致；18:38:40 Asia/Tokyo单次Both/常规编译HTTP204，run44890553076精确head_sha。用户随后要求不监控，已停止所有后续运行/日志/产物查询，不取消或重触发，最终结果unknown；最后18:40:22两平台准备环境中。任务与Build/Debug/Matrix/全局记忆同步后关闭，回执仅文档补交；main/版本保持，设备NOT_RUN。STATE/WORK-T004-r3 / CE-01—03 / N/A — no decision delta。[任务](../docs/tasks/T-2026-11-21-004-adb-resilience-build.md)。

2026-11-21 / T-2026-11-21-002 / complete T8（源码范围）：test/e137d44工作区完成暂时异常不误停、恢复窗口/退避/boot-count、授权lease与独立维护/双observer、激活复用取消竞态、有限电池豁免重试。7份Java与4份Dart恢复语义，11文件初次/7份Java最终词法检查、diff及文档链接V0通过；正式构建/真机NOT_RUN，旧CI不覆盖。本轮未提交推送或触发CI；T003独立文案/布局已保留，手机停用按钮由其按用户要求移除，PC停用可用。全部历史/状态同步后关闭T002，保留下方T003关闭记录。STATE/WORK-20261121-002-r2 / CE-T002-01/02 / D-038、ADR0030 / [任务](../docs/tasks/T-2026-11-21-002-embedded-adb-resilience.md)。

2026-11-21 / T-2026-11-21-003 / complete T8（源码/V0）：双端ADB文案精简和排版完成；按补充移除Android标题图标及停用按钮、刷新内嵌状态卡、圆角对齐主页13、删除双端Shell常驻限制说明。用户允许跨聊天协调，T002 Java及Dart恢复逻辑保留；PC仍可停用。静态差异/词法/回调守卫比较通过，未编译/真机/提交推送。任务、12/13领域文档、Task History/Changelog/State/Event已同步后关闭本任务；STATE/WORK-20261121-003-r2 / CE-01/02，N/A — no decision delta。[任务](../docs/tasks/T-2026-11-21-003-adb-ui-copy.md)。T002独立活动状态保持。

2026-11-21 / T-2026-11-21-001 / complete T8：源码febf7f0f20460a0bfffbc0ee0a2581828a30d7c0已推送test；Both/常规编译run44883517881精确匹配，于17:46:24 Asia/Tokyo全部SUCCESS，Android Native/APK和Windows EXE及既有包校验/上传均通过。产物链接、使用步骤、临时测试签名及设备待验边界已记录；STATE、TASK_HISTORY、CHANGELOG、Decision/ADR证据和Change Event同步后关闭本 registry。本批仅回执文档补交、不二次编译；main仍956ecf4，版本2.0.26保持。STATE/WORK-20261121-001-r5 / CE-05—07；设备/蜂窝/OEM/安全负例NOT_RUN。[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)。下方为前阶段历史。

2026-11-21 / T-2026-11-21-001 / complete T8：test02删除，main已有合并推送；按用户后续要求test快进同步并推送956ecf4，远端main/test同SHA、0/0。保全并恢复29份代码/清单/许可，16份文档冲突已解决；当前test工作区内置ADB方案源码完成、未提交，版本沿用2.0.26。无线调试仅用于显式激活，常态Binder/FD执行，服务失效需重新激活；V0检查完成，正式V1—V4全部NOT_RUN。无新改造提交推送/构建/CI/发布。用户分支对齐流程已记录；stash 3bd0f1e保留恢复点。STATE/WORK-20261121-001-r2 / CE-20261121-T001-01—04 / D-038 / ADR-0030 / Baseline29。[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)。下方保留此前关闭记录。

2026-11-15 / T-2026-11-15-002：main/d75a950合入test/609aec9，提交说明“增加无障碍”。按用户明确选择采用test完整服务器配置，Android/PC1当前相同、PC2独立；UDID显示移除来自test，既有ADB无障碍功能及其余917个非Markdown文件保持main，版本2.0.26 / 2.0.26+59。AMG-02来源与文档冲突检查通过；complete/T8仅本地合并提交交付，具体SHA以Git为准。本轮未推送、未编译或监控，test工作区与分支保持。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r2 / CE-20261115-T002-01/02；Baseline28，沿用既有ADR。

以下为双方历史指针：

2026-11-15 / T001交付回执：源码696a87bb294088a57f59d89fce3f3d266ca3dab5已提交并推送origin/test，提交说明“移除PC右下角UDID显示”，触发前本地/远端SHA一致且工作区clean。2026-11-15 09:27:19 UTC（18:27:19 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求不监控，未查询新run/jobs/logs/artifacts，最终编译结果未知。 complete/T8仅关闭本次提交推送与触发范围；STATE、WORK-20261115-001-r3 / CE-20261115-T001-03。补回执只改文档，不二次编排。

[任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md)。V0与交付完成不表示构建或设备验收通过。

以下为原编辑阶段与前次任务历史指针：

2026-11-15 / T-2026-11-15-001：在clean test/caf0702上移除PC右下角识别码/UUID显示与双击复制，唯一产品源码为connection_page.dart两块展示代码（53行）。状态/服务器切换、账号UUID、Rust桥接、Android与配置保持。V0精确差异及diff检查通过；未编译/运行、未提交推送，complete/T8仅源码编辑交付。 [任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md) / STATE、WORK-20261115-001-r1 / CE-20261115-T001-01；DECISION_LOG、ADR、Baseline和外部资产reviewed-no-change。

以下为前次任务历史指针：

T-2026-11-13-001 / complete / T8：合并提交`a9c7e1027849c296e2b8ed48b0cb5fae026ce0f9`已推送origin/main，两个parents为main/990a4aa和test/d9d30eb；提交说明“增加ADB无障碍开关快捷键”。触发前本地/远端SHA一致。2026-11-12 15:32:41 UTC（2026-11-13 00:32:41 Asia/Tokyo）向Build-Clients-BT.yml发送ref=main、Platform=Both、BuildMode=常规编译，HTTP204受理。未查询run/jobs/logs/artifacts，不监控，最终结果未知。 STATE/WORK-20261113-001-r2 / CE-20261113-T001-02。AMG-01通过：7个ADB源码与test一致，其余912个非Markdown文件与main一致，173个本地文档链接有效，无冲突标记，diff检查通过。原test未提交配置字节未变且未纳入提交；test分支保持d9d30eb。正式构建/多PC及OEM真机仍待证。

以下为合并前的历史交付记录：

T-2026-11-12-002 / complete / T8（合并交付）。合并提交`c30efd61449a0e02b5b0546a25ddf948c5ad5d4e`已推送origin/main，并核对远端SHA一致；两个parents分别为main/5d2d2e9、test/a8abdd4。test仍为a8abdd4，推送后工作区clean。提交说明“统一配置文件(大改造节点一)”。本次只补交付回执，不改变源码、不触发或监控编译。

T003 / complete / T8续检修复交付：源码0e5cc3d已推送test；2026-11-12 14:50:21 UTC触发Build-Clients-BT.yml / Both / 常规编译，HTTP204。未查询运行进度/结果；回执文档续交不二次构建。24项静态检查通过，正式编译/真机待证。STATE/WORK-20261112-003-r7 / CE-20261112-T003-07。

以下为前阶段历史指针：

T003 / complete / T8本轮本地复检：修正未执行命令遗留暂停记录、PC查询快照合并及监听回写。24项静态与diff通过；仅五个ADB源码文件及相关记录变化。改动保留test工作区，未提交推送、未触发或查询编排，正式设备与构建待证。[任务](../docs/tasks/T-2026-11-12-003-adb-accessibility-control.md) / STATE/WORK-20261112-003-r5 / CE-20261112-T003-04/05。

以下为首次交付回执：

[T-2026-11-12-003](../docs/tasks/T-2026-11-12-003-adb-accessibility-control.md) / complete / T8：源码115d0bb已推送test，Both/常规编译于2026-11-12 13:42:08 UTC获HTTP204。未查询运行进度/结果；后续只补回执文档、不二次触发。25项静态与13项离线Shell检查通过，正式构建/设备待证。STATE/WORK-20261112-003-r3 / CE-20261112-T003-03 / D-037。

以下为上一任务历史指针：

T-2026-11-12-001 / complete / T8续修交付：test/c788e8d已推送，APT改/tmp沙箱路径与三候选签名镜像，13项离线回归通过；产品源码/配置无增量。Both/常规编译HTTP204受理，不监控且未查询新运行，结果未知；后续只补回执文档。

[任务](../docs/tasks/T-2026-11-12-002-unified-config-main-merge.md) / Baseline28 / STATE、WORK-20261112-002-r2 / CE-20261112-T002-01/02。V0来源、链接、差异与历史保留检查通过；T8不代表编译/运行通过。旧任务保留在TASK_HISTORY与CHANGELOG_AI。

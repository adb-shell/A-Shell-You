# OpenWorld Task History

2026-12-31 [T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · 交付关闭：源码/文档 `945c4d6` 已 push test；run [52984022558](https://github.com/adb-shell/A-Shell-You/actions/runs/52984022558) / #67 attempt1（SHA `945c4d6...`，test，Both，常规编译）三 job 全 success，V2 PASS。修复无障碍通话 PC 卡最后一帧：`wrapHardwareBuffer` 的 HARDWARE 位图先 `copy(ARGB_8888,false)` 软件化再绘制并回收，异常 5s 限频 `Log.w`；原生 `FrameRaw::take` 注入期跳过 100ms 过期判断。V3 真机 NOT_RUN；临时测试签名不发布；回执仅 Markdown 提交推送 test。

2026-12-31 [T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · implementing/T6：无障碍通话 PC 卡最后一帧——HARDWARE 位图在软件 Canvas 抛异常被吞，`pushCleanWindowBitmap` 先 `copy(ARGB_8888,false)` 软件化再绘制并回收，异常限频日志；原生注入期跳过 VIDEO_RAW 100ms 过期判断。源码/V0，待 push 与双端构建回执。

2026-12-31 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · 交付关闭：功能 `228cb97`、默认头像/显式 getter `de37e05`、`getBoundsInScreen` 修复 `6a6ab09` 已 push test；#64/#65 APK 因 Kotlin 窗口 API 错误失败后修复；run [52980414176](https://github.com/adb-shell/A-Shell-You/actions/runs/52980414176) / #66 attempt1（SHA `6a6ab09...`，test，Both，常规编译）三 job 全 success，V2 PASS。API34+ alpha255 不透明覆盖 + `takeScreenshotOfWindow` 干净主窗口截图注入（注入期丢弃被遮罩 raw）；API<34 row stride 反推回退；默认头像改为用户提供人形资产。V3/V4 真机 NOT_RUN；临时测试签名不发布；回执仅 Markdown 提交推送 test。

2026-12-31 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · implementing/T6：修复无障碍透色与 PC 看遮罩——API34+ alpha255 覆盖 + `takeScreenshotOfWindow` 干净主窗口截图 `pushCallCleanFrame` 注入、丢弃被遮罩 raw；API<34 row stride 反推回退。源码/V0，待 push 与双端构建回执。

2026-12-31 [T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · 交付关闭：功能/文档 `a52cc73` push test；run 52970793305 / #62 Android Native、Windows EXE success，Android APK 因 `LocalAdbPrivacy` package-private（Kotlin 跨包）失败；修复 `7328288` 后重跑 run [52972187536](https://github.com/adb-shell/A-Shell-You/actions/runs/52972187536) / #63 attempt1（SHA `73282885...`，test，Both，常规编译）三 job 全 success，V2 PASS。5 MB 头像上限、`BitmapShader.setLocalMatrix` 空白头像修复、无障碍通话（字段32—34/`acc_call_on/off`、覆盖位图、`pkg2230` ARGB 遮罩+干净帧缓存+逐像素反推、跨通道互斥）。V3/V4 真机 NOT_RUN；产物/摘要见任务，临时测试签名不发布；回执仅 Markdown 提交推送 test。

2026-12-31 [T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · implementing/T6：头像源上限 5 MB；修复自定义头像 shader 本地矩阵空白；新增无障碍通话遮罩（字段32—34/`acc_call_on/off`、覆盖位图、`pkg2230` ARGB 遮罩+干净帧缓存+逐像素反推、跨通道互斥）。源码/V0 静态，待 push 与双端云编译回执。

2026-12-31 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · 交付关闭：功能+文档 `d4f8e7b` push test；首轮 run 52960224004 / #60 Android Native success，APK/Windows 因两处 Flutter 类型错误失败；修复 `36964a9` 后重跑 run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780) / #61 attempt1（SHA `36964a90...`，test，Both，常规编译）Android Native/Android APK/Windows EXE 三 job 全 success，V2 PASS。ADB Shell 通话遮罩（PC 面板/头像/名称/三样式、字段41 `call_on/call_off` + 26—31、App 渲染 PNG、helper 双层采集排除、full/half/call 互斥）；无障碍仅禁用说明。V3/V4 真机与安全矩阵 NOT_RUN；产物与 build-info 摘要见任务，临时测试签名不发布；回执仅 Markdown 提交推送 test，不二次编排。

2026-12-31 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · implementing/T6：按用户确认方案实现 ADB Shell 通话遮罩（PC 面板/头像/名称/三样式，字段41 call_on/call_off + 26—31，App 渲染 PNG，helper 黑层+UI层采集排除，full/half/call 互斥），无障碍仅禁用说明。源码/V0 静态，待提交/push 与单次双端云编译回执；旧黑屏/半屏保持。D-043/ADR-0035。

2026-12-23 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · 交付关闭：源码26b5426已push origin/test；用户并发提交712a48c/3eda090叠加其上保留。本任务run51103454137/#55 Android Native/APK success、Windows被并发新编排外部取消；用户手动run51108909873/#57（3eda090）attempt1 Android Native/Android APK/Windows EXE三job全部success，V2 PASS，产物/任务见回执。V3/V4真机仍NOT_RUN；纯Markdown回执提交推送test，不重复编排、不改版本/签名/main/生产。

2026-12-23 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · V0阶段记录（最终交付与V2回执见上条）：无障碍与ADB Shell双入口上半屏黑屏遮罩、两侧栏关穿透下方开/关遮罩与15行布局、字段41追加23—25和mask动作、Rust半幅恢复。D-042/ADR-0034，V3真机NOT_RUN。

2026-12-23 [T001](../docs/tasks/T-2026-12-23-001-sidebar-order.md) · Shell栏开验证移到点亮屏之前，半屏遮罩未实现，任务部分完成。V0，未编译、运行或提交。

2026-12-18 [T001](../docs/tasks/T-2026-12-18-001-windows-flutter-unzip.md) · 修复 Windows Git Bash 的 unzip 可见性，按提交核对 Windows 常规编译。

2026-12-17 [T003](../docs/tasks/T-2026-12-17-003-repository-cleanup.md) · test/a20a3f1 起点，保留旧平台脚本并标注停用。范围与恢复见任务。

2026-12-17 [T002](../docs/tasks/T-2026-12-17-002-android-apt-retries.md)：优化 Android Native APT 超时、重试与离线用例。静态检查通过，用户追加授权推送 test 并单次双端常规编译，不监控。

2026-12-17 [T001](../docs/tasks/T-2026-12-17-001-windows-automake.md)：test 修复 Windows MSYS2 安装和 compile 路径，用户指定 Windows 单端常规编译验证。

2026-12-08 / T-2026-12-07-006 complete/T8：用户ANDROID/PC_1地址替换保留原文，提交57b4178后main/test同步推送；2026-12-07 23:59:45 JST从main单次Both/常规编译HTTP204，run47848533706最终三job全SUCCESS。双端build-info/产物来源摘要、Windows14项密钥检查和4项签名Valid核验；真实新服务器与设备联调NOT_RUN。最终仅Markdown回执同步main/test，保持test，保护用户日志/WEB删除，不部署或二次编译。STATE/WORK-r3 / CE-01/02/03，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 / T-2026-12-07-005 complete/T8（Git交付）：T004 HTTPS v7已提交client/d83cf51（16文件）及API/8d2d240（4文件），main快进合入后两仓各atomic推送main/test；首轮远端/本地一致且0/0。最终client纯Markdown回执继续对齐，两仓test等待工作；用户日志保留，未构建监控/部署/改版本。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 / T-2026-12-07-004 complete/T8（源码）：HTTPS v7清除恢复菜单，IP/域名共用当前全局入口，沿完整备份链恢复原站点；专属资源清理、现场保险副本/失败回滚、外部改动/证据缺失保护。两仓test工作区未提交，58项合成隔离检查及语法PASS，真实Linux宝塔/ACL/systemd待验。未部署、编译或Git提交推送，保全既有用户日志。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 T003 complete/T8（Git合并）：按用户要求将Windows开发者连接修复d70d085及T002回执快进合main，首轮本地/远端main/test均7df90c8。最终Markdown回执继续同步，主工作区保持test并显式对齐main；tracked/index干净、用户清理日志未跟踪且哈希未变。无构建监控/部署/版本变化，原Windows成功证据与实机待验边界保持。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 T002 complete/T8：d70d085已提交推送test，Windows常规编译run47664980922最终SUCCESS，Android跳过。期间网络故障后公开页面/连接器恢复，未重复编排；编译、真实DLL14项密钥检查、测试签名、打包和上传通过，build-info源码/run/哈希及EXE/ZIP元数据一致。未运行成品，DEV-AUTH-01—06实机仍NOT_RUN。最终Markdown回执同步test，main/e52e4a9/版本/生产保持，STATE/WORK-r3 / CE-03。[任务及下载](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002 blocked/T6（结果查询）：用户提交并编译授权已执行，25文件提交d70d085推送test成功，单次Windows常规编译run47664980922启动；00:07:36 Asia/Tokyo HTTP204，Windows job已in_progress、Android两job skipped。此后连接器、GitHub API、PowerShell及curl均网络/TLS错误，最终结果和产物unknown，未重复编排或关闭TLS验证；无后台监控，网络恢复后查询原run。纯Markdown回执，main/版本/API/WEB/部署保持。[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T001 complete/T8（源码/V0）：修复 Windows Ctrl+Shift+H 解锁后账号认证失败；8个产品文件分离真实账号租约与远程连接资格，Dart各engine共享native状态，4个native连接门/看门狗/401关窗一致。普通密钥/心跳/数量/封禁、密码摘要、远端认证和relay-only保持；未提交编译或实机操作。test/e52e4a9/index空，STATE/WORK-r2 / CE-01/02，DEV-AUTH-01—06 NOT_RUN；[任务与编译验证需求](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 T015 complete/T8（分支整理）：main/test四个本地/远端refs均包含win/origin-win全部提交及win reflog9个历史tip；已切test，以expected-tip lease删除远端win并本地-d删除。原721120a提交历史由main/test保留，回执纯Markdown同步两支；不改产品/版本、不编译监控或操作其他仓库。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-015-remove-win-branch.md)。

2026-12-06 T014 complete/T8（Git交付）：按用户确认提交当前仓库T012 HTTPS与T013清理工具等19文件为44462cc；win完整快进合main，test快进同步，三支原子推送成功，首轮远端同SHA/本地0-0、两工作区clean。范围/引用/暂存差异/源码哈希V0通过；回执纯Markdown再同步，保留win。版本/API/WEB/生产保持，不编译/监控；旧CI unknown。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 T013 complete/T8（独立工具源码/V0）：按当前要求提供cleanup-openworld.cmd，手动UAC后禁用/删除两服务、清理专属文件/配置/启动项；文件占用按Restart Manager身份核对后终止，最多30轮，连续两次无残留才成功。预览入口、同目录报告和失败非零；不挂载离线注册表、不清系统关键进程/共享目录。不恢复T010客户端自动卸载方案。Windows PowerShell 5.1语法通过，C#编译/运行及Win10/11实际清理NOT_RUN；T012保全、win/refs/index保持，未提交编译/监控。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T012 complete/T8（源码/离线验证）：用户要求 HTTPS IP/域名冲突显示原因与 1 覆盖/2 停止，追加脚本目录运行日志；明确 client win/API test。v6 最小调整站点、全量备份清单、失败恢复/并行改动保护、600 日志及 stdout/stderr/退出回执已实现。29 项临时配置测试 PASS，未运行真实 Nginx/ACME；两仓工作区保留修改、未提交/推送/部署。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-012-https-site-override.md)。

2026-12-06 / T-2026-12-06-011 / complete T8（提交及触发受理）：13文件提交推送win/a36cb37，产品仅src/tray.rs菜单删除；15:07:10 Asia/Tokyo单次Windows/常规编译HTTP204。不监控，run/最终结果/产物unknown；回执纯Markdown不二次编排，WIN-SVC-05/14与界面运行NOT_RUN。main/test/版本/工作流保持，未操作宿主或设备。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 / T-2026-12-06-010 / complete T8（源码/V0）：用户指定先恢复080ed19后仅移除两个Windows托盘菜单；已还原clean，再修改src/tray.rs。独立完整卸载方案撤销，未实现或执行；服务/解压/配置/卸载与基准相同。运行NOT_RUN，保持win，未提交编译/监控。STATE/WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

2026-12-06 / T-2026-12-06-009 / complete T8（提交及触发受理）：22文件提交推送win/7d85fa9，含启动/Run清理/退出标题/SCM故障恢复；14:48:14 Asia/Tokyo单次Build-Clients-BT Windows/常规编译HTTP204。按要求不监控，run/最终结果/产物unknown；WIN-LAUNCH-01—03、WIN-SVC-01—21运行待验。回执纯Markdown不二次编排，main/test/版本/工作流保持，未操作宿主服务或设备。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 / T-2026-12-06-008 / complete T8（源码/V0）：两服务标准SCM异常退出恢复，首次/第二次/后续Restart 30秒，配置读回/旧策略回滚；正常Stop/Disabled有效，应用Stop持续禁用，Exit临时恢复，卸载撤销/清理。首轮恢复托盘不叠加30秒且锁忙可重试，自动无GUI/双击主窗口保持。累计21未提交文件（5产品/16Markdown），保全T005—T007，差异/相对引用/API和权限/调用链V0完成；WIN-SVC-18—21等正式运行NOT_RUN。win/26a169e/index空，main/test/版本不变，未提交编译/监控/宿主操作。STATE/WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 / T-2026-12-06-007 / complete T8（源码/V0）：复核服务重启自启动、退出约30秒仅托盘及自动驻留后两种双击主窗口；修复close_main_window使用内部名导致显示标题不匹配，改用与runner一致的get_display_app_name。更新WIN-SVC-06/WIN-LAUNCH-02，累计19未提交文件保全T005/T006，正式运行NOT_RUN；win/26a169e/index空，main/test/版本保持，未提交编译/监控/宿主操作。STATE/WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

2026-12-06 / T-2026-12-06-006 / complete T8（源码/V0）：取消额外Run登记，新版register精准清理旧值；主服务/守护AutoStart、既有守护托盘恢复及T005手动主窗口保持，卸载文案同步。含T005共18文件（4产品/14Markdown），差异/链接/调用链V0通过，WIN-SVC-17等运行NOT_RUN。win/26a169e/index空，未提交编译/监控或宿主注册表/服务操作，main/test/版本保持。STATE/WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 / T-2026-12-06-005 / complete T8（客户端源码/V0及通知边界说明）：win手动双击继续GUI并传递前台激活，已有主窗口复用；自动入口仍仅托盘。Run值相同时不重复写入，Windows系统通知未关闭、确切发送者/效果待实机。3产品/13Markdown，V0差异/引用/范围与调用链核对，WIN-LAUNCH-01—03运行NOT_RUN。win/26a169e/index空，未提交/编译/监控/宿主服务或注册表修改，main/test/版本保持。STATE/WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 / T-2026-12-06-004 / complete T8（提交与触发）：42文件提交推送win/b5afeb5；13:33:41 Asia/Tokyo单次Build-Clients-BT Windows/常规编译HTTP204受理。按要求不监控，run/结果/产物unknown；WIN-PERM-01—04、WIN-SVC-01—16运行待验。纯Markdown回执不重复编排，main/test仍c1cac5b，版本/设备不变。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

2026-12-06 / T-2026-12-06-003 / 最终源码交付：用户追加主窗口×断开远程并收托盘、－仅最小化、托盘双击恢复，以及30秒守护；明确主动退出也恢复，卸载停用守护，不加菜单说明。新增固定名守护服务、30秒状态恢复与卸载撤销/互斥，主窗口与Rust outgoing sessions清理，简洁托盘退出入口关闭本会话GUI。25产品/构建文件含T002继续修改；V0通过，WIN-SVC-01—16的V2/V3/V4 NOT_RUN。win/c1cac5b/index空，未提交/编译/监控/设备/宿主注册表或SCM操作。STATE/WORK-r4 / CE-03 / D-041/ADR-0033，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。下方前阶段记录不覆盖最终生命周期。

2026-12-06 / T-2026-12-06-003 / complete T8（源码/V0）：用户授权win单EXE经UAC配置自启动服务，并在实施中明确停止/卸载/退出后再次双击恢复、登录仅托盘不弹主界面。完成portable manifest/受保护目录、SCM复用及回滚、配置交接、HKLM Run --tray、托盘会话去重和管理入口、设置页与旧更新隔离、本地/CI打包校验。保全T002；没有静默绕过UAC，没有后台循环重建。V0差异/TOML/XML/PowerShell块/调用链/引用检查；Rust/Dart/C++编译与WIN-SVC-01—12正式运行NOT_RUN。当前仍win/c1cac5b，index空，未提交编译/监控/主机服务操作；main/test/版本保持。D-041/ADR-0033，STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 / T-2026-12-06-002 / complete T8（源码/V0）：用户明确在win分支改Windows被控默认完整权限。起点c1cac5b与main/test一致、clean/index空；3份源码在Windows初始化access-mode=full，并将Custom保存为custom、下拉回显匹配、canBeBlocked保留单项限制。显式view/custom及强制配置优先，缺省模式旧配置采用full，原单项值不删除。仅C2编辑，V0类型/配置/IPC/UI/平台与差异检查，WIN-PERM-01—04正式运行NOT_RUN；无提交/编译/监控/设备/版本变更，留win工作区。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。

2026-12-06 / T-2026-12-06-001 / complete T8：按用户要求将客户端和 API 现有 test 合入 main、同步并推送 test，纳入客户端 scripts/openworld-api-https.sh 与 API scripts/OpenWorld-HTTPS/。首轮两仓分别同 98ff421 / 413e3b3；API 7 处冲突逐项核对后合并树等于原 test，双方历史及 11 个未提交删除保留。V0、Bash 语法、脚本哈希通过；无新编译、部署或镜像发布，WEB 未操作。纯 Markdown 回执补交继续对齐两支；STATE/WORK-20261206-001-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-001-https-main-sync.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-06 T006实施：用户选择首次免激活码，账号密码和设备证明通过后在账号锁内自动绑定，已绑定指纹不覆盖；客户端及后台撤下激活码入口。原账户/绑定/密钥/心跳/限额/封禁保持；旧无密钥绑定由首次成功登录补齐，存在密码持有人抢先占空名额的已确认取舍。隔离Go service/cmd/http回归与WEB生产构建PASS，Windows/API正式构建待证；保全API/WEB既有删除，main/版本保持。[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。T-2026-12-05-005 / complete T8；[任务/下载/摘要](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 / T005 / active T6：无TPM Windows认证兼容已实施，保留激活/账号绑定/认证心跳和限额；增加策略与真实DLL回归。完成后提交推送test并Windows单编译，当前构建待证，main/版本/后端保持。[任务](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。T-2026-12-05-004 / complete T8。[任务/下载/摘要](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 / T-2026-12-05-003 / complete T8（源码/V0）：用户要求修复两类配置错误，删除 PC_2/name 多余 s，ANDROID/PC_1 HTTPS 去内部端口改用默认443；PC_2 的用户 scheme 编辑保全。Rust1.75 解析/精确源码断言通过；test/78b5445 工作区成果，未提交/推送/编译/部署，main/版本保持。服务器真实 TLS、PC_2 实际地址和重编译仍待后续。STATE/WORK-r1 / CE-20261205-T003-01，[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。

2026-12-05 / T-2026-12-05-002 / complete T8（源码、Git、构建发布）：test 上 client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送。并发登录/解绑配额、TPM 请求证明、管理员激活、有限认证租约和封禁菜单已实施；SQLite 回归、WEB 构建与界面 mock、Windows run47521444464、API run47521449916 成功。Docker Hub latest 摘要与发布镜像无 Logo 验证通过；EXE/ZIP/build-info 来源、哈希、测试签名核验。main/版本保持，既有删除未提交；纯 Markdown 回执不二次编译。用户指定 HTTPS 后部署，当前包仍含 HTTP 地址须改配置重编译；TPM 双机与多数据库实测 NOT_RUN。STATE/WORK-r2 / CE-01/02，[交付与下载](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-05 / T-2026-12-05-001 / complete T8（诊断、Git与单次编排）：用户要求检查附件Windows失败、修复提交并Windows单编译。ZIP checkout为已回退6caa1d3，唯一Rust E0433来自tray.rs:52错误PrivacyModeState类型路径；当前main/test起点7f96e74产品完全等于959cd1e，错误代码已撤回，故保留基线并仅提交诊断记录。4Markdown检查后推送test/9c31c03，21:10:15 Asia/Tokyo单次Windows/常规编译HTTP204；不监控、最终unknown、无本次run ID/产物结论。回执仅Markdown补交，无二次编排，main/版本/设备保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 / T-2026-12-02-017：用户要求回退后的test合main并同步test后等待。main从de1fff5快进至959cd1e，首次原子push两支同SHA/0-0；回执纯Markdown补交并继续两支对齐，主工作区最新test。产品与959cd1e一致，不恢复T014/T015源码；T013实际已完成、不监控/最终unknown，旧active记录已纠正。无新编译/监控/设备/版本变化；STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 / T-2026-12-02-016（历史恢复摘要）：按用户明确指令，本地/远端test由27486d1精确回退至959cd1e，使用带旧SHA的force-with-lease与clean工作区reset；main当时保持de1fff5，最终test0/0/clean。备份codex/backup-before-959cd1e-20261202-231053保全27486d1；执行回执在主工作区.git/codex-rollbacks，未触发/监控或取消编译。本摘要在T017补记，不重复回退。

2026-12-02 / T-2026-12-02-012 / complete T8（源码/V0）：用户要求PC控PC隐藏右上角Android状态，沿用仅Windows客户端；RemotePage传平台展示门，共享widget默认true与model.show相与，状态组/间距共用门，质量监控/验证码独立保留。全部调用/peer_info通知链/差异/范围/新增链接V0通过，WIN-STATUS-01—03待验；2Dart+9Markdown留test/5c4da48工作区/index空，main/版本保持。未提交/编译/设备/监控，不继承T011执行授权，旧构建不覆盖本批。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-012-pc-peer-status.md)。

2026-12-02 / T-2026-12-02-011 / complete T8（Git与Windows V2）：按用户仅Windows要求，12文件精确提交推送test/b2088a3“隐藏Windows被控连接提示窗口”，暂存/diff/13处链接通过；21:33:26 Asia/Tokyo单次Windows/常规编译，run46882286211精确source，Windows于21:50:00 SUCCESS，Android两job均skipped。EXE/ZIP/build-info上传且source/哈希/临时测试签名核验，V2 PASS；WIN-CM-01—04待验。纯Markdown回执补交不二次编排，main/de1fff5/版本/工作流保持，无设备或发布。STATE/WORK-r2 / CE-01/02/03，N/A — no decision delta，[证据与下载](../docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 / T-2026-12-02-010 / complete T8（源码/V0）：用户明确仅Windows被控端不弹连接提示/右上角信息；ServerModel构造即hideCm=isWindows，CM启动Windows直接隐藏并跳过minimize，既有定时/连接/加tab被动显示gate统一生效。语音显式恢复opacity、聊天/托盘停止服务/系统提示保持；认证/审批和其他平台不变。2Dart+9Markdown留test/de1fff5工作区/index空、main同SHA、版本保持；diff/调用链/范围/新增链接V0通过，WIN-CM-01—04及正式构建NOT_RUN。无Git写入/编译/设备/监控/发布。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务与编译验证需求](../docs/tasks/T-2026-12-02-010-windows-cm-hidden.md)。

2026-12-02 / T-2026-12-02-009 / complete T8：用户授权恢复f777f7e并合main/push对齐、保留test、不编译监控；恢复提交8de8784，934条非Markdown索引匹配目标，main从d081cb4快进、原子push两支，远端同8de8784/本地0-0/两工作区clean。回执纯Markdown补交并同步两支，保留全部历史与版本，主工作区test等待。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

2026-12-02 / T-2026-12-02-008 / complete T8（Git与编排）：用户明确提交推送test、双编译、不监控；18文件已提交推送f777f7e“精简PC验证说明并延长验证期限至五分钟”。01:25:46 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源，未查运行/日志/产物，最终unknown、设备待验。回执纯Markdown补交不二次触发，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 / T-2026-12-02-007 / complete T8（源码/V0）：PC验证码下长说明删除、2分钟改5分钟；共享Rust300秒覆盖双方，entry expires_at与请求since分离，首次有效submitted后结果300秒。关闭/断线/权限/短超时保持，旧端混装仍可能120秒；源码/词法/import/diff/新链接V0通过，IDV-16待验。17文件留test/16cf917工作区/index空，main/版本保持，未提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / D-039、ADR-0031，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

2026-12-02 / T-2026-12-02-006 / complete T8（Git与编排）：用户要求提交并编译，15文件提交推送test/1d9c29f。01:16:51 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源；沿用不监控，未查运行/日志/产物，最终unknown、设备待验。回执仅Markdown补交不二次触发，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 / T-2026-12-02-005 / complete T8（源码/V0）：用户要求移除验证页输入框下三行文字、下移副标题/框；删除说明块并增加24dp顶部留白，内间距32dp保持。产品仅Java2增/8删，原输入/关闭/投屏逻辑保全；精确差异/diff/新链接V0通过，IDV-15设备待验。14文件留test/c93a098工作区/index空，main/版本保持，未提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / D-039、ADR-0031，[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

2026-12-02 / T-2026-12-02-004 / complete T8（Git与编排）：用户明确提交推送test、双编译、不监控；15文件已提交推送fdd2ebb“修复验证界面导致PC黑屏的问题”。01:04:59 Asia/Tokyo单次Both/常规编译HTTP204，触发前ref同源；未查run/jobs/logs/artifacts，最终unknown、设备待验。回执纯Markdown补交，不二次触发，main/版本保持；STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 / T-2026-12-02-003 / complete T8（源码/V0）：用户要求移除验证输入导致PC黑屏的限制，删除Activity的FLAG_SECURE与导入，三种启动方式均使用此页。保持六位掩码/回传/关闭，精确源码差异/identity范围/diff/新链接V0通过；IDV-14/01/02/08设备NOT_RUN。14文件（1Java+13Markdown）在test/0a92a66工作区，index/main/版本保持；未提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

2026-12-02 / T-2026-12-02-002 / complete T8（Git与编排）：用户“提交并编译”；精确提交T001与本任务共32文件、push origin/test/1f1be97，说明“完善身份验证侧面板及三种拉起方式”。00:25:25 Asia/Tokyo单次workflow394791509 Both/常规编译HTTP204。沿用不监控，未查run/jobs/logs/artifacts，不重试/取消；V2unknown，IDV-01—13 NOT_RUN。纯Markdown回执补交、不二次编排；main/d081cb4、版本和工作流保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-02 / T-2026-12-02-001 / complete T8（源码/V0）：用户五项UI/启动方式要求及明确ADB侧使用ADB；PC深色侧面板/四项菜单/两侧按钮，Android normal/运行无障碍/已激活ADB严格分离、真实onResume与能力/锁屏/失败提示。v2防旧端误降级、v1 normal兼容；真实组件/UID/user与租约token、独立有界ADB job、取消/迟到清理。11产品文件、56处相对import/词法/Manifest/JNI/调用链/diff/链接V0，原common.dart路径问题随修；IDV-01—13 NOT_RUN。源码留test/a6dca93，index/main/版本保持；未提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031/D-039补充，[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

2026-12-01 / T-2026-12-01-002 / complete T8（Git与编排）：用户“提交并编译，不监控”；36文件精确提交push test/51c3269，说明“增加应用身份验证码验证功能”。23:21:41 Asia/Tokyo单次Both/常规编译HTTP204受理；未查询run/jobs/logs/artifacts、不重试或取消，V2unknown，设备NOT_RUN。回执仅文档补交、不二次编排；main/版本/配置保持。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 / T-2026-12-01-001 / complete T8源码/V0：原请求授权PC发起/手机六位码回传自动关闭/人工核对，C2精确实施15产品文件及文档；独立Misc43、App-owned Activity和PC收集窗口，单lease与权限/owner/id/sender/超时清理。静态链路/词法/Manifest/字段/JNI/import/差异/链接通过，IDV-01—08 NOT_RUN；未提交/编译/监控/设备。test/fc1e930/index/版本不变，键盘保持；STATE/WORK-r2 / CE-01/02 / D-039/ADR-0031，[任务](../docs/tasks/T-2026-12-01-001-identity-verification.md)。

2026-11-30 / T-2026-11-29-010 / complete T8（Git与编排）：用户明确恢复备份最新键盘后提交编译；本地test快进69819c0、apply b726084并核对17文件，提交推送93d53b3。00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，最终结果unknown；回执纯文档补交，不二次dispatch。main/d081cb4/版本保持，设备FK-PC01—11 NOT_RUN，备份保留。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 / T-2026-11-29-006 / complete T8源码/V0：按用户要求默认键盘全宽贴投屏底部，两模式透明度及上方菜单/手柄统一；30/55/80/100%不透明度，底部无空位手柄进菜单，原虚拟穿透和手动布局保留。仅1Dart产品增量，T005输入链和其他源码完整保留，V0词法/import/diff通过，FK-PC11待设备。未提交/编译，HEAD/index/版本保持，T004不监控。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 / T-2026-11-29-005 / complete T8源码/V0：按用户要求虚拟键盘可拖出手机画面、跨投屏工作区；符号/123移入底行，中英在句号右侧，纯数字保留。用户确认中文由手机IME处理，ADB专用语言键/字母按键，单无障碍提示手机点选；虚拟布局键本地，其余穿透。4源码词法/import/diff/链接及输入链审查通过，未提交/编译/设备，test/69819c0/版本保持，不监控T004。STATE/WORK-r2 / CE-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。

2026-11-29 / T-2026-11-29-004 / complete T8（提交推送与单次编排）：按“提交编译，不监控”交付T003，源码92d28a4（13文件308增/113删）已推送test，远端一致；22:50:45 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204。不查run/jobs/logs/artifacts、不重试/取消，最终V2结果unknown；FK-PC01—09仍NOT_RUN。Build/Debug/Actions/矩阵及全局记忆同步，回执仅Markdown补交、不二次编排。main/d081cb4及版本保持；STATE/WORK-r2 / CE-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 / T-2026-11-29-003 / complete T8（源码/V0）：按用户要求移除键盘OpenWorld标题、状态及底部尺寸栏，手机输入法式浅灰圆角键帽/蓝色确认、QWERTY与长空格，新增纯数字并保留ABC/123/符号。工具栏40像素和独立缩放手柄，实体局部Shift/切页不发标签，虚拟全部键帽穿透，布局页分别保存会话内几何。仅remote_keyboard.dart产品变化，gate/send/queue/dispose与HEAD一致；词法/import/diff/链接静态核对通过，03/13/14/矩阵及全局记忆同步。未提交/编译/设备，test/9b405da与版本保持，T002成功CI不覆盖本批。STATE/WORK-r2 / CE-01/02 / N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。

2026-11-29 / T-2026-11-29-002 / complete T8：用户“提交并编译”，已将T001代码及文档提交推送test/a1d4a64（“新增PC投屏悬浮键盘双模式”，21文件822增/25删）。单次Both/常规编译run46264714068精确源码，21:54:52受理，22:21:12 Asia/Tokyo全部SUCCESS；Android Native/APK与Windows EXE通过，APK/EXE/ZIP与build-info上传、哈希和临时测试签名核实。成品有效至2026-12-13，FK-PC01—08设备NOT_RUN。回执仅Markdown补交，不二次编排、不合main/改版本/生产发布。STATE/WORK-r3 / CE-01—03 / N/A — no decision delta，[任务/下载](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-29 / T-2026-11-29-001 / complete T8（源码/V0）：按用户明确方案实现PC投屏悬浮键盘，实体ADB优先/无障碍兜底、虚拟点击穿透，两模式独立宽高/拖动/数字字母符号/OpenWorld，无输入采集或保存。5Dart（含1新增）+1Kotlin，普通/ADB几何复用、事件不双发、不可控/失焦/断线清待发，Android当前焦点编辑及临时缓冲清理。词法/import/diff与静态命中/链路/生命周期、新增链接检查完成；FK-PC01—08运行NOT_RUN，未analyze/测试/编译/暂存/提交/推送。test/d081cb4保持，工作区留待审阅。02/03/04/10/13/14/矩阵与全局记忆同步；STATE/WORK-r2 / CE-01/02 / N/A — no decision delta。[任务](../docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

2026-11-28 / T-2026-11-28-001 / complete T8：用户要求合main、推送并指定说明“修复ADB的包名问题”，完成后回test等待。现有main工作区no-ff合入test/a736146，生成3c520c71c484a5e4e7ebdfc8f85286b600ade8de，parents e3fd784/a736146；无冲突，非Markdown产品tree与test一致。主工作区test快进main、原子推送两支成功，远端同3c520c7、0/0且clean。回执Markdown补交后两支保持相同SHA，主工作区test；无编译/监控/版本/发布。STATE/WORK-20261128-001-r2 / CE-01/02，相关决策/基线/资产与验证结论保持。[任务](../docs/tasks/T-2026-11-28-001-adb-package-main-merge.md)。

2026-11-27 / T-2026-11-27-002 / complete T8：按用户“提交并推送，然后执行双编译”，T001既有改动及交付任务提交e1526fa2a6fa2b688d965bb56ba6b422f5ac9a07、push origin/test并核实远端一致。28文件403增/63删，精确范围/diff/22链接检查通过。23:21:49 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204，沿用不监控，未查询run/jobs/logs/artifacts，最终结果unknown。回执文档补交、不二次编排；main/版本保持、设备待验。STATE/WORK-20261127-002-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-27-002-adb-package-build.md)。

2026-11-27 / T-2026-11-27-001 / complete T8（源码/V0）：用户授权在test修复成品APK改包兼容、阶段错误与切网问题。e3fd784起点clean且与main对齐；完成ProviderInfo真实路由、private Binder v2的组件/安装身份验证、ready提交后的请求取消免误停与代际隔离，双端显示停止/重启并提示等待已激活。7Java、4Dart、local-adb.pro，V0源码/词法/diff/链接检查；现场最终根因与ADB-P19—P22设备验收待证。未Git写入/编译/监控/设备/版本/发布。STATE/WORK-20261127-001-r2 / CE-01/02，D-038/ADR0030补实现约束，Baseline/外部资产保持。[任务](../docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)。

2026-11-21 / T-2026-11-21-005 / complete T8（合并推送）：用户要求“合并到mian，推送到github”，识别为既有main，并执行本会话合并后test对齐要求。main/956ecf4无独有提交，test/e82f8df领先4；使用既有main worktree快进合入、tree精确一致并push main，远端两支同为e82f8dfdc0a743c51e15be49ccd89ae38fc3ad05、本地0/0。回执仅Markdown提交并同步两支，主工作区保留test；版本/产品无新变更，不触发/监控编译，既有b12cbdb结果unknown。V0关系/diff/远端核对通过，运行验收未新增；STATE/WORK-T005-r2 / CE-01/02，Decision/ADR/Baseline/External Registry reviewed-no-change。[任务](../docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md)。

2026-11-21 / T-2026-11-21-004 / complete T8（Git交付与触发）：用户授权保活/界面文案一起提交推送test并双编译，执行为b12cbdb8f216cc27491cae478d9accfb1898ab24、远端一致；18:38:40 Asia/Tokyo向Build-Clients-BT提交Both/常规编译，HTTP204，run44890553076精确head_sha。用户随后补充“不进行监控”，停止所有后续运行/日志/产物查询，不取消、不重触发；18:40:22最后观察两平台in_progress，最终构建结果未知。32文件757增/224删，V0差异通过，设备未运行；本批只补文档并推送，不改main/版本/产品方案。STATE/WORK-T004-r3 / CE-01—03；Decision/ADR/External Registry reviewed-no-change。[任务](../docs/tasks/T-2026-11-21-004-adb-resilience-build.md)。

2026-11-21 / T-2026-11-21-003 / complete T8（源码/V0）：按用户要求精简Android/PC ADB文案与排版；后续补充移除Android独立标题/图标、刷新内嵌、13圆角对齐主页、移除Android停用按钮和Shell限制说明，均已完成。用户允许跨聊天协调，四份Dart保留T002恢复逻辑，Java不改；bridge/controller仅显示字符串变化，其他操作守卫/回调与编辑前T002快照一致。V0词法/调用条件/差异检查通过，未编译或实际视觉验收；无Git写入/设备/发布。STATE/WORK-20261121-003-r2 / CE-01/02；任务及12/13领域文档、全局记忆同步，N/A — no decision delta，ADR/Baseline/External Registry reviewed-no-change。[任务](../docs/tasks/T-2026-11-21-003-adb-ui-copy.md)。

2026-11-21 / T-2026-11-21-002 / complete T8（源码交付）：用户要求尽量减少关闭无线调试、切网、App重开后的重新激活。基于clean test/e137d44修正系统查询/探测误停，增加20s恢复、8s验证和退避、boot-count辅助识别、带授权检查的App lease、独立维护/observer注册、最终激活原子复用与取消所有权、本包电池豁免3次上限。V0词法结构/差异及权限/竞态路径复核，真实设备与新构建NOT_RUN；不保证系统彻底杀掉shell进程后能无权限重建。改动留工作区，未Git写入/编译/设备操作。并行T003获用户授权接手四份Dart文案/排版，本任务保留其记录和修改；STATE/WORK-T002-r2 / CE-T002-01/02，D-038/ADR0030无新增决策。[任务](../docs/tasks/T-2026-11-21-002-embedded-adb-resilience.md)。

2026-11-21 / T001提交与双编译最终回执：用户明确要求先提交推送、双编译、说明改动和使用。源码febf7f0f20460a0bfffbc0ee0a2581828a30d7c0已推送origin/test；Build-Clients-BT.yml / Both / 常规编译仅触发一次，run44883517881精确源码匹配，08:46:24 UTC全部SUCCESS。Android arm64 APK和Windows x64 EXE/ZIP及构建信息上传完成，使用说明及Actions artifact digest已登记。正式设备/多PC/OEM/安全负例NOT_RUN，临时测试签名不等于正式升级包。回执只改文档并同轮补交、不二次构建；main仍956ecf4，版本保持2.0.26。STATE/WORK-20261121-001-r5 / CE-05—07 / complete T8；D-038/ADR0030无新增决策，Baseline29冻结、External Registry reviewed-no-change。[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)。

2026-11-21 / T001续接最终回执：按用户明确“先同步对齐，再test基于main最新源码修改”，保全当前任务至stash后将test快进并推送到main/956ecf4，远端SHA一致。恢复29份代码/清单/许可Git内容一致，16份文档冲突保留双方历史；当前test工作区仅本任务新实现和记录，索引清洁、stash恢复点保留。继承2.0.26版本并记录今后合并后回test前先对齐的流程。源码完成，正式构建/运行未授权未执行，新ADB未提交推送。Baseline29 / CE-20261121-T001-04 / STATE、WORK-20261121-001-r2 / complete T8；此前未同步描述为历史时点。

2026-11-21 / [T-2026-11-21-001](../docs/tasks/T-2026-11-21-001-embedded-adb.md)：用户先确认本应用专属内置Shizuku式能力，再授权删除test02、合test到main推送、回test实施。test02无独有提交已删除；main已包含test，推送956ecf4完成，工作区回test/609aec9。新增6个Java组件/15份既有Java适配、Manifest/R8、4份Dart状态交互及许可文档；原relay/owner/只读/developer-priority、媒体协议、Kotlin采集/ZEGO保持。日常执行不再连adbd，显式停用/服务死亡失效关闭。V0调用/结构/Manifest/hash/diff审查完成；V1—V4、ABI/R8/OEM/蜂窝/多PC未执行。新实现未提交推送，无构建/CI/发布授权。分支追问核实main多14历史提交、功能源码基点相同，未批准反向同步。D-038/ADR-0030/Baseline27，STATE/WORK-20261121-001-r1，CE-20261121-T001-01—03；complete/T8仅已授权源码/Git交付。

2026-11-15 / T-2026-11-15-002：main/d75a950合入test/609aec9，提交说明“增加无障碍”。按用户明确选择采用test完整服务器配置，Android/PC1当前相同、PC2独立；UDID显示移除来自test，既有ADB无障碍功能及其余917个非Markdown文件保持main，版本2.0.26 / 2.0.26+59。AMG-02来源与文档冲突检查通过；complete/T8仅本地合并提交交付，具体SHA以Git为准。本轮未推送、未编译或监控，test工作区与分支保持。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r2 / CE-20261115-T002-01/02；Baseline28，沿用既有ADR。

以下记录按原观察时点保留：

2026-11-15 / T001交付回执：源码696a87bb294088a57f59d89fce3f3d266ca3dab5已提交并推送origin/test，提交说明“移除PC右下角UDID显示”，触发前本地/远端SHA一致且工作区clean。2026-11-15 09:27:19 UTC（18:27:19 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求不监控，未查询新run/jobs/logs/artifacts，最终编译结果未知。 complete/T8仅关闭本次提交推送与触发范围；STATE、WORK-20261115-001-r3 / CE-20261115-T001-03。补回执只改文档，不二次编排。

2026-11-15 T001续接：用户明确授权提交并推送本次UDID显示移除到test，然后触发PC与Android常规编译，不监控。起点test/caf0702，远端一致；工作区仅本任务1份Dart源码和9份配套文档。使用Build-Clients-BT.yml（394791509，active），ref=test、Platform=Both、BuildMode=常规编译；先推送核对SHA再单次dispatch，不查询新run/jobs/logs/artifacts。当前active/T7，Git与触发回执待完成。STATE、WORK-20261115-001-r2 / CE-20261115-T001-02。

2026-11-15 / T-2026-11-15-001：在clean test/caf0702上移除PC右下角识别码/UUID显示与双击复制，唯一产品源码为connection_page.dart两块展示代码（53行）。状态/服务器切换、账号UUID、Rust桥接、Android与配置保持。V0精确差异及diff检查通过；未编译/运行、未提交推送，complete/T8仅源码编辑交付。 [任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md) / STATE、WORK-20261115-001-r1 / CE-20261115-T001-01；DECISION_LOG、ADR、Baseline和外部资产reviewed-no-change。

2026-11-13 / T-2026-11-13-001 / complete/T8：合并提交`a9c7e1027849c296e2b8ed48b0cb5fae026ce0f9`已推送origin/main，两个parents为main/990a4aa和test/d9d30eb；提交说明“增加ADB无障碍开关快捷键”。触发前本地/远端SHA一致。2026-11-12 15:32:41 UTC（2026-11-13 00:32:41 Asia/Tokyo）向Build-Clients-BT.yml发送ref=main、Platform=Both、BuildMode=常规编译，HTTP204受理。未查询run/jobs/logs/artifacts，不监控，最终结果未知。 AMG-01通过：7个ADB源码与test一致，其余912个非Markdown文件与main一致，173个本地文档链接有效，无冲突标记，diff检查通过。原test未提交配置字节未变且未纳入提交；test分支保持d9d30eb。正式构建/多PC及OEM真机仍待证。 STATE/WORK-20261113-001-r2 / CE-20261113-T001-02。N/A — no decision delta；后续仅文档回执提交推送main，不二次编排。下方active/T7为此前历史快照。

2026-11-13 / T-2026-11-13-001：按用户授权将test/d9d30eb合入main/990a4aa，指定提交说明“增加ADB无障碍开关快捷键”，推送main并触发Both/常规编译一次、不监控。独立工作区保护原test的未提交服务器配置；业务自动合并，七份Markdown冲突保留双方记录，原版本/配置/采集/媒体/语音保持。当前T7，交付回执待补；[任务](../docs/tasks/T-2026-11-13-001-adb-accessibility-main-merge.md)。N/A — no decision delta，沿用D-037、ADR-0018/0028及Baseline28。

## T-2026-11-12-002：统一配置合并main

用户授权test→main合并推送，提交说明“统一配置文件(大改造节点一)”。输入main/5d2d2e9与test/a8abdd4，起始clean；保留main版本2.0.26 / 2.0.26+59与test最新服务器配置，15份文档冲突按双方记录整合。现已complete/T8（合并交付）；合并提交`c30efd61449a0e02b5b0546a25ddf948c5ad5d4e`已推送origin/main，并核对远端SHA一致；两个parents分别为main/5d2d2e9、test/a8abdd4。test仍为a8abdd4，推送后工作区clean。提交说明“统一配置文件(大改造节点一)”。本次只补交付回执，不改变源码、不触发或监控编译。 V0与Git交付回执见[任务](../docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)。本轮不编译、不监控；STATE、WORK-20261112-002-r2 / CE-20261112-T002-01/02 / Baseline28。

2026-11-12 / T003续检修复complete/T8交付：0e5cc3dfe567ffe0617849cea25c0e0eb5276797已提交推送test；14:50:21 UTC向Build-Clients-BT.yml触发ref=test / Both / 常规编译，HTTP204。未监控、不查询结果。回执文档随后续交，不二次编排；24项静态通过，正式编译与设备待证。STATE/WORK-20261112-003-r7 / CE-20261112-T003-07。

2026-11-12 / T003本地复检complete/T8：未执行权限命令时还原暂停记录，PC查询快照即时合并且保留乱序/权限边界。24项V0检查和diff通过，原生命周期/投屏/触摸/语音未改造，正式构建/设备待证。test/b25b9aa工作区未提交；未执行Git写、编排或监控。STATE/WORK-20261112-003-r5 / CE-20261112-T003-05。

2026-11-12 / T003 complete/T8交付：源码115d0bb3b26e441aa1d13e0f8bcbd79ef69acc42已提交推送test；13:42:08 UTC触发Build-Clients-BT.yml / ref=test / Both / 常规编译，HTTP204。未监控或查询结果；后续仅回执文档，不二次构建。25项静态与13项离线Shell通过，正式构建/真机待证。STATE/WORK-20261112-003-r3 / CE-20261112-T003-03。

2026-11-12 / [T-2026-11-12-003](../docs/tasks/T-2026-11-12-003-adb-accessibility-control.md)：ADB本应用无障碍开启/关闭/暂停恢复，T7待test交付。动态目标、仅自身列表项、设备暂停记录、多PC真实状态；原投屏/远控/语音源码保持。25项静态与13项离线Shell检查及diff通过，正式构建/设备NOT_RUN；用户授权推送test及双端编排且不监控。STATE/WORK-20261112-003-r2 / CE-20261112-T003-01/02 / D-037。

2026-11-12 / T001续修回执：源码c788e8d224433fc0e149d741d25ac174f7cb56df已推送origin/test，dispatch前远端一致。2026-11-11 16:33:34 UTC（2026-11-12 01:33:34 Asia/Tokyo）向Build-Clients-BT.yml（394791509）提交ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按要求未查询新run/jobs/logs/artifacts，不监控；最终结果未知。 T8仅指定交付范围；13项离线检查通过，真实runner验证未取得。STATE、WORK-20261112-001-r6 / CE-20261112-T001-04—06；补回执不二次编排。

2026-11-12 T001续修：f4a71c6的Android主源DNS仍失败且_apt无法穿过RUNNER_TEMP父路径。现改/tmp独立目录、root 0755父目录与_apt:root 0700 partial，实际以_apt检查目录/源文件/解析器配置访问；主源→kernel.org→MIT顺序探测完整Jammy三套索引，APT官方签名验证成功才使用。每候选索引隔离，全部失败禁止安装；索引更新每次3分钟、安装10分钟、步骤总限24分钟。 13项离线回归与Bash语法通过，实际runner权限/DNS/签名验证待证；当前T7待test提交推送及Both/常规编译，不监控。STATE、WORK-20261112-001-r5 / CE-20261112-T001-04/05；[任务](../docs/tasks/T-2026-11-12-001-build-fixes.md)。

2026-11-12 / T-2026-11-12-001交付：修复源码f4a71c6e6d57ac41ca1ecf49aa50bb791ad8458b已提交推送origin/test，dispatch前远端SHA一致。2026-11-11 16:23:49 UTC（2026-11-12 01:23:49 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求未查询新run/jobs/logs/artifacts，未监控，最终构建结果未知。 T8仅指定交付范围；Bash语法/离线流程7/7通过，真实构建待证。STATE、WORK-20261112-001-r3 / CE-20261112-T001-01—03；补回执文档不二次触发。

2026-11-12 / T-2026-11-12-001：依据用户ZIP修复cd21705的Windows三处Rust编译错误；Android卡在APT镜像DNS解析，更新失败后旧索引继续安装，约28分钟后取消。Rust补宏导入与async move所有权；CI改独立官方HTTPS源/新索引，更新错误即退出，更新5分钟、安装10分钟、步骤17分钟上限。 Bash语法/离线流程7/7通过，完整编译待重新触发；保留PC2现有地址编辑。用户授权test提交推送和双端常规编译，不监控。T7 / STATE、WORK-20261112-001-r2 / CE-20261112-T001-01/02；[任务](../docs/tasks/T-2026-11-12-001-build-fixes.md)。

2026-11-12 / T-2026-11-11-002交付回执：源码cd2170512613291d48709bc5ec9e393c8feb42e8已提交并推送origin/test，提交说明“集中服务器配置并支持PC双服务器切换”；dispatch前远端SHA与本地一致。2026-11-11 15:47:44 UTC（2026-11-12 00:47:44 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。遵从用户要求，未查询run/jobs/logs/artifacts，未启动监控；构建最终结果未知。 T8仅关闭源码/文档/Git/触发交付，正式验证待证。CE-20261111-T002-05 / STATE、WORK-20261111-002-r5；补回执文档不二次编排。

2026-11-12 / T-2026-11-11-002续接提交：2026-11-12提交前续接：用户明确授权提交并推送test，再触发PC和Android常规编译，要求不监控。现有工作区三套四项地址均已填写；ANDROID与PC_1相同，PC_2四项均不同，且Android/PC1已不同于初次迁移值。本轮保留这些现有编辑；共享ID公钥保持，地址只做本地语法与集中来源核对，未连接实际服务。历史“PC2留空/原地址保持”是先前检查时的快照。 CE-20261111-T002-04 / STATE、WORK-20261111-002-r4，active/T7，Git与dispatch回执待记录。

2026-11-12 / T-2026-11-11-002续接：用户要求四类端点和Android/原功能复查，已修正遗留ID/relay入口及桌面/移动调度边界；V0 31/31及diff通过，六项单测、双端编译和联调NOT_RUN。CE-20261111-T002-03 / STATE、WORK-20261111-002-r3；[详情](../docs/tasks/T-2026-11-11-002-server-profiles.md)。

## T-2026-11-11-002：服务器配置集中与PC切换（正式验证待证）

- 用户授权从main/5d2d2e9切换既有test/51292c2并实施；当前HEAD未变、工作区修改未提交。Android/PC1原地址保留，PC2按用户续接明确留空。
- 单一配置源、左下角选择器、服务IPC确认、独立账号/peer缓存、旧异步结果过滤已实现；版本/协议/generated/依赖保持。维护见[Server Profiles](../docs/AI_ENGINEERING/15_SERVER_PROFILES.md)。
- 27/27 V0合同及diff通过；四项单测已添加未运行，双端构建/真机/真实服务NOT_RUN，本机无对应工具链。handoff/T7仅源码文档交接，无commit/push/merge/build/codegen/发布。
- [任务](../docs/tasks/T-2026-11-11-002-server-profiles.md) / STATE、WORK-20261111-002-r2 / CE-20261111-T002-01/02 / D-036 / ADR-0029。

- 交付完成：合并`d58196214f5006da0e26cdce050f5229063f5194`已推送origin/main，两个parents保留main版本与test功能历史；远端核对一致，test保持51292c2，推送后clean。后续仅补回执文档，无编译/监控。STATE/WORK-20261111-001-r2 / CE-20261111-T001-02。

> 名称规范化说明（2026-10-12）：按用户明确要求，本页品牌术语、字段和路径已统一为当前名称；历史日期、提交标识及验证结论不变。这不是当年文本的逐字副本，原文和真实历史源仓地址请从 Git 提交 a036f31 的对应文件恢复。

最后更新：2026-11-11

> 本文件记录 AI 参与的工程任务、授权边界和验证结果。它不是产品 changelog，也不替代 Git history。

## T-2026-11-11-001：项目文档同步与main合并

- 用户要求更新项目文档后合并推送主分支；起点test/51292c2与main/9040c53均clean且远端一致。保留主分支2.0.26 / 2.0.26+59，纳入源码25bc2ce的开发者画面优先。
- 十处冲突仅文档；保留两分支历史任务/事件及Baseline25/26，统一当前入口、架构、模块、协议、构建说明和薄记忆；新增使用说明与Baseline27。无新产品、依赖、生成桥或工作流改动。
- 仅V0核验和Git交付，不触发/监控编译；旧HTTP204不视为PASS。静态结果、合并SHA与push回执见[任务](../docs/tasks/T-2026-11-11-001-docs-main-merge.md)。沿用D-034/035，Decision Log及External Asset Registry reviewed-no-change；STATE/WORK-20261111-001 / CE-20261111-T001-01。

## T-2026-11-07-004：开发者画面优先（T8指定交付完成，正式验证待证）

- 最新：用户“提交test，并执行双端编译，不监控”；源码25bc2ce04484c6d40f8c06325008d78a347432f7已提交推送origin/test，说明“开发者模式画面优先”。workflow394791509 / Both / 常规编译HTTP204，单次定位尚无run，未持续查询；无构建PASS。CE-20261107-T004-04/05 / STATE、WORK-20261107-004-r4；仅补回执文档，不重复dispatch。以下保留实施阶段记录。

- 当前用户授权test切换和源码实现，main/9040c53与test/d9f1119起点均clean；只切换现有test，不合入main版本差异。
- 交付工作区实现：PC本地模式→进程native标志→认证后Android按连接过滤普通/截图/ADB画面；普通会话及ZEGO保留，最后开发者离开恢复。普通盲输入/采集控制暂停规则已由用户续接明确确认；CE-20261107-T004-03，仅文档确认，无新增Git/编排授权。
- V0身份122项、协议/ABI/摘要/generated/依赖边界和diff通过；四项策略单测加入未跑，本机无Rust/Flutter，V1/V2/V3/V4未验。源码就绪不等于编译或双向通话PASS。
- 文档与记忆同步；test未stage/commit/push，无merge/编排/部署。正式构建交付动作待本轮确认；T8未关闭。
- STATE/WORK-20261107-004 / CE-20261107-T004-01/02 / D-035 / ADR-0028 / Baseline26；[任务](../docs/tasks/T-2026-11-07-004-developer-screen-priority.md)。

## T-2026-11-07-003：产品版本改为2.0.26

- 用户明确要求只改5.2.1为2.0.26；main/c27368c初始clean。本地Rust/portable/Cargo锁条目、Flutter2.0.26+59、Windows默认版本及现有静态校验同步，构建号59保持。
- 122项静态身份合同通过；第三方依赖/checksum和功能/工作流保持，当前版本文档/Baseline25/记忆已同步。N/A — no decision delta，无外部资产变化。
- 用户续接“提交并推送”，源码df0e129以“更新版本号为2.0.26”提交推送origin/main，远端一致；后续只补回执文档，未构建或监控。静态检查不代表产物验证。STATE/WORK-20261107-003 / CE-20261107-T003-01/02；[任务](../docs/tasks/T-2026-11-07-003-openworld-version.md)。

## T-2026-11-07-002：保持版本合并main与双端编排

- 当前用户明确版本先不改，test合并main推送，说明“更新产品信息及指纹”，双端常规编译不监控。初始test/d9f1119、main/7361d39均clean且远端一致；2.0.26/2026方案已撤销，不恢复。
- no-ff merge保留双方历史，15处文档冲突按test内容解决，合并树与test一致后只补交付记录；无产品/工作流增量。沿用Baseline24，no decision delta，无新外部资产。
- 合并482eda5推送origin/main成功，test保持d9f1119；135项静态身份合同与差异/版本检查通过。2026-11-07 17:38:48 +09:00一次Both/常规编译HTTP204，未查询run/结果；T8只关闭Git及触发交付，随后只补文档回执不再次dispatch。不把触发当作编译PASS；不监控、无生产或设备操作。STATE/WORK-20261107-002 / CE-20261107-T002-01/02；[任务](../docs/tasks/T-2026-11-07-002-openworld-main.md)。

## T-2026-11-07-001：开放世界产品身份迁移（正式验证待证）

- 用户明确要求全量产品身份同步，范围包括后续ADB与云编排，禁止无关功能更改。main/7361d39初始clean；实现/当前文档完成，71个必要路径改名；历史/外部地址/第三方身份保留。
- 新身份：开放世界 / OpenWorld / openworld / com.openworld.me；JNI/R8/Shell/C ABI、平台安装与动态库、portable和构建消费者同步。ZEGO已部署字段、旧签名变量/域名分类留兼容；不改版本、设备UUID或认证/采集行为。
- V0：135项合同、四份Shell、CI 14段Bash/14段PowerShell及嵌入Python语法通过；167处XOR字符串无旧身份。云编译已触发但最终结果未查询，真机NOT_RUN，不能声明编译或运行PASS。
- 用户确认改用test后，源码ad88665提交推送成功，Both/常规编译HTTP204/run42350649478/head ad88665；main保持7361d39。用户续接“不监控”，本地helper已停止，未取消云编译；只补回执文档，不重复dispatch。
- T8仅源码/文档/Git/触发交付完成，无生产发布/凭据轮换/设备操作。STATE/WORK-20261107-001 / CE-20261107-T001-01/02/03 / D-034 / Baseline24；[任务](../docs/tasks/T-2026-11-07-001-openworld-identity.md)。

## T-2026-10-25-002：开发者密码文档同步与main双端交付

- 当前用户明确授权文档同步、合并提交推送main（说明“开发者密码增加”）及Both/常规编译。起点test/48226fb、main/fd233fa，clean且远端一致；保留test四项提交，以no-ff merge加入文档。
- 新增Baseline23，更新密码维护、当前入口/架构/源码地图/唯一BT构建文档与记忆；无业务实现增量/新依赖/外部资产/版本或Decision/ADR变化。
- V0通过：20份Markdown/222本地引用、diff、产品/工作流树与test一致；main合并42ba32c以“开发者密码增加”提交推送成功，test保持48226fb。main Both/常规编译HTTP204/run40204268722，首次核对Windows EXE/Android Native均in_progress；后续仅补文档，不再次编排。
- T8文档/Git/触发交付完成，FLT-08运行仍NOT_RUN，无构建PASS。回滚需维护者单独指定revert，无自动reset/强推/生产发布。STATE/WORK-20261025-002 / CE-20261025-T002-01/02；[任务](../docs/tasks/T-2026-10-25-002-developer-password-main.md)。

## T-2026-10-25-001：PC开发者免登录入口密码确认

- r3交付（2026-10-25）：当前用户明确新增第二个可接受密码且原密码保持；test/4694e78初始clean。只改model摘要集合及必要文档/记忆，no decision delta；同一会话既有test推送/Windows编排授权继续适用。V0通过，源码356f53b已推送test，BT Windows/常规编译HTTP204/run40203581056，首次核对in_progress；后续仅补文档。FLT-08需两个独立未解锁进程，V1/V3未验，未声明编译PASS。CE-20261025-T001-03/04。

- main/fd233fa初始clean，当前用户明确授权指定密码弹窗、确认/回车进入，并续接授权推送test/执行编排；上轮中断未写入文件。
- 两份Dart实现先校验后启用内存开关；空值/错误/取消、重入、页面销毁路径已静态检查，口令不写文档/日志/磁盘/网络。依赖、协议、native、工具栏独立开发者选项不改。
- 领域/安全/测试矩阵与五项记忆评估同步；V0，FLT-08运行NOT_RUN；无新增ADR/Decision/外部资产。回滚为维护者人工撤销本任务差异，无自动reset/强推。
- test从7e45842快进至fd233fa，fe3c7d4源码提交推送成功；Build-Clients-BT Windows/常规编译HTTP204，run40200073517 / head fe3c7d4，首次核对in_progress。后续仅补交付文档，不再次编排；main未推送，无本机编译或生产发布。
- T8源码/Git/触发交付完成，V1/V3未验；STATE/WORK-20261025-001 / CE-20261025-T001-01/02；[任务](../docs/tasks/T-2026-10-25-001-developer-login-password.md)。

## T-2026-10-19-006：回退基线后的文档与记忆同步

- 用户指定0dbe202为当前实现；开始时本地/远端test、main一致且clean。整理当前合同与恢复指针，历史任务只作追溯；撤回的后续实现/诊断不作为当前事实。
- 纠正ADB视频/截图参数、二进制帧桥、键盘/剪贴板、静默常亮、保活、PC显示恢复及现有CI入口说明；仅Markdown，无业务/依赖/工作流或资产变更。
- V0：源码对照、引用/格式及差异范围；不运行产品验证或编排。用户授权提交“文档更新”、push test、fast-forward main并push；准确SHA与最终引用见Git交付记录。
- STATE/WORK-20261019-006 / CE-20261019-T006-01 / D-033 / Baseline22；[任务](../docs/tasks/T-2026-10-19-006-restored-docs-sync.md)。

## T-2026-10-19-004：ADB优化合并main

- 用户要求test合并main，说明“完整优化adb投屏”，推送后执行main编排；mian/min按实际main分支处理。test/f28055c clean，本地/远端main均e3b4454；无冲突合并，保留五项提交，补记录前与test树一致。
- 仅补最小交付记录；单次Build-Clients-New/main/Both/常规编译，不监控。V0通过，准确SHA/dispatch回执见交付，构建及设备结果待证。STATE/WORK-20261019-004 / CE-20261019-T004-01；[任务](../docs/tasks/T-2026-10-19-004-merge-adb-to-main.md)。

## T-2026-10-19-003：移除功能启动提示

- r2：用户授权提交推送test、单次Build-Clients-New/Both/常规编译，不监控；V0范围/diff复检通过，准确Git/dispatch回执见交付，构建及设备验证待证。CE-20261019-T003-02。

- 按用户要求移除无障碍栏开共享/无视/穿透启动小字，原命令与8e26f0b忽略空白后完全一致；连接等帧和ADB显示恢复保持。test/2bbdf50 clean起点，仅三份Dart与必要记录；V0完成，未Git/CI/构建/真机。STATE/WORK-20261019-003 / CE-20261019-T003-01，[任务](../docs/tasks/T-2026-10-19-003-remove-feature-start-hints.md)。

## T-2026-10-19-002：关闭ADB后的普通纹理恢复

- r2：用户授权推送并构建，提交包含T001等待提示和T002显示恢复到test，单次Build-Clients-New/Both/常规编译，不监控。V0范围/diff复检，准确Git/CI回执见交付，设备效果待证；CE-20261019-T002-02。

- 用户报告双画面关ADB后普通共享仍开但画面冻结。test/8e26f0b + T001 dirty；修复PC布局恢复时普通Texture层不显式更新的路径，仅本地重绘和真实帧通知，不重启远程采集或编码器。
- V0静态检查通过，原链及T001保持；无Git/CI/产品执行。没有设备复现证据，不将显示恢复缺口断言为唯一根因，正式复测待完成。STATE/WORK-20261019-002 / CE-20261019-T002-01，[任务](../docs/tasks/T-2026-10-19-002-ordinary-surface-resume.md)。

## T-2026-10-19-001：PC画面区域等待提示

- 用户要求普通连接等待移到画面区域、无障碍开功能按真实等帧显示；补充保护传输和功能链。test/8e26f0b clean起点，仅四份Dart局部修改；下一真实RGBA/Texture清理，原命令/采集/网络保持。
- V0静态核对，未编译/分析器/真机或Git/CI；正式慢网、双源、快速开关与重连待验。STATE/WORK-20261019-001 / CE-20261019-T001-01，[任务](../docs/tasks/T-2026-10-19-001-inline-frame-wait.md)。无Decision/ADR/资产增量。

## T-2026-10-18-010：产品显示名

- 2026-10-19 r2：用户授权提交推送test并单次Build-Clients-New/Both/常规编译，不监控；当前33路径范围复检，准确Git/dispatch回执见交付。CE-20261019-T010-02；构建与运行待证。

- 用户授权仅名称修改，test/4b729dd + 既有Android名称dirty；跨平台显示“一个壳子”，内部标识、翻译键、2FA和署名保持，Windows快捷方式/旧标题兼容。MSI同步中文编码，不改变安装身份。
- V0解析、身份与路径一致性检查通过；未构建/测试/提交/推送/编排。STATE/WORK-20261018-010 / CE-20261018-T010-01 / D-032，[任务](../docs/tasks/T-2026-10-18-010-display-name.md)。

## T-2026-10-18-009：ADB媒体参数对齐

- test/66d0657 clean，按用户授权复用普通QoS、整数缩放与码率计算；独立GPU/MediaCodec编码器复用固定scrcpy采集，运行时更新帧率/码率，截图/布局逐帧跟随。原主链、字段和外部资产不改。
- V0源码/DEX接口/hash/资源复检，未本地构建或真机。test提交推送及单次Build-Clients-New/Both/常规编译授权，不监控，准确回执见交付。STATE/WORK-20261018-009 / CE-20261018-T009-01，[任务](../docs/tasks/T-2026-10-18-009-adb-media-alignment.md)。

## T-2026-10-18-008：ADB性能、黑屏、命令与弹窗

- 用户授权检查修复五项ADB问题后推送test并编排；main/e3b4454 clean，test快进基线。完成独立截图常驻压缩/回退、节点刷新缓存、独立视频帧率、黑屏图层、命令协议及诊断、弹窗位移局部更新。原共享/无障碍/输入实现保持。
- V0完成；Android11—15设备/流畅度/黑屏及255具体失败命令仍待验证，无本地构建或设备操作。最小合同/记忆同步，Decision/ADR/资产无新增。按授权test提交推送、单次Both/常规编译、不监控；准确回执见交付。STATE/WORK-20261018-008 / CE-20261018-T008-01，[任务](../docs/tasks/T-2026-10-18-008-adb-runtime-performance.md)。

## T-2026-10-18-007：ADB 功能合并主分支

- 用户授权 test 合并 main、提交说明“ADB功能问题完善”、推送后单次构建；沿用 Both/常规编译、不监控。fetch 后确认 main/origin/main 均是 test/82e0f7f 的祖先，显式合并无冲突。
- 本轮只合并既有变更与最小记录，源码树与 test 一致；V0 检查通过，构建/设备待证。准确 SHA/dispatch 见交付；STATE/WORK-20261018-007 / CE-20261018-T007-01，[任务](../docs/tasks/T-2026-10-18-007-merge-adb-to-main.md)。

## T-2026-10-18-006 r4：提交修复并编排

- 用户授权交付 r3 到 test，推送后单次 Build-Clients-New Windows/常规编译，不监控。源码与六份任务/记忆文件共七路径，执行前核对通过；Git/dispatch 回执见交付，不代表构建通过。STATE/WORK-20261018-006-r4 / CE-20261018-T006-04。

## T-2026-10-18-006 r3：Windows E0616

- Complete/T8（源码与 V0）：用户报告本次 Windows 构建失败，日志 checkout 对应 test/de12290；修复私有字段访问，沿用原剪贴板使用的公开会话信息。无原无障碍/媒体/输入链变更。
- 已检查访问级别、类型、cfg、锁生命周期与 diff；未重新构建/提交/推送/编排。STATE/WORK-20261018-006-r3 / CE-20261018-T006-03；[任务](../docs/tasks/T-2026-10-18-006-adb-clipboard-sync.md)。

## T-2026-10-18-006 r2：提交推送与编排

- 用户追加 C3 授权：交付既有 T004/T005/T006 到 test，单次 Build-Clients-New Both/常规编译，不监控。无本地产品构建/测试或真机操作。
- 执行前分支/remote/diff 检查通过；准确 SHA、远端一致性和 dispatch 回执见 Git/会话交付，不提升 V0 验证等级。STATE/WORK-20261018-006-r2 / CE-20261018-T006-02。

## T-2026-10-18-006：ADB 剪贴板同步

- Complete/T8（实现与V0）：新增仅ADB剪贴板文本分支，原监听/无障碍/模拟输入保留；只更新剪贴板、不自动输入，Ctrl+V独立优先，能力协商及权限/生命周期取消。
- V1—V3 NOT_RUN；T004/T005 dirty保留，无Git/CI操作，无Decision/ADR/资产增量。
- [任务](../docs/tasks/T-2026-10-18-006-adb-clipboard-sync.md)，STATE/WORK-20261018-006 / CE-20261018-T006-01。

## T-2026-10-18-005：ADB 普通键盘输入

- Complete/T8（实现与 V0）：保留 T004 dirty，新增独立 ADB 键盘模块、原 KeyEvent 前置分流、JNI/混淆签名与 Flutter gate；普通键不写剪贴板，Ctrl+V 保持，修饰键按 PC 隔离。
- V1—V3 NOT_RUN；未提交/推送/编排，无 Decision/ADR/资产增量。
- [任务](../docs/tasks/T-2026-10-18-005-adb-keyboard.md)，STATE/WORK-20261018-005 / CE-20261018-T005-01。

## T-2026-10-18-004：光标与无障碍粘贴

- Complete/T8（实现与 V0）：test/738a3fe clean，用户授权按钮文案、禁用光标与无障碍 Ctrl+V 修复。光标与触摸同源权限；文本经既有消息单次输入到当前焦点，ADB 优先与权限检查保持。
- V0，V2/V3 待证；当前改动未提交、推送或编排。最小合同及任务记忆同步，无 Decision/ADR/资产增量。
- [任务](../docs/tasks/T-2026-10-18-004-accessibility-paste-cursor.md)，STATE/WORK-20261018-004 / CE-20261018-T004-01。

## T-2026-10-18-003：静默常亮与默认值

- Complete/T8（r2 续接）：test/9e28a90 clean 起点；用户追加要求不显示齿轮/设置入口，已删除本任务新增页面与路由，主页常亮控件保持隐藏。未配置/未知值默认 service-on 静默生效，保留用户已保存选项。相对 HEAD 仅三份 Flutter/Kotlin 源码与最小合同/记忆更新，无原功能链修改。
- V0 完成，未运行本地产品 build/test/analyze/codegen/真机。r3 用户授权提交推送 test 并单次 Build-Clients-New Both/常规编译，不监控；准确 Git/dispatch 回执见交付，正式验证清单见[任务](../docs/tasks/T-2026-10-18-003-keep-screen-on-settings.md)。
- STATE/WORK-20261018-003-r3 / CE-20261018-T003-03；Decision/ADR/资产无增量。

## T-2026-10-18-002：ADB 辅助保活与点亮屏幕

- Complete/T8：test/0b5ad99 clean；ADB 连接后设置当前应用省电豁免，保留已有豁免，回读系统状态、不伪称免杀；独立有界命令通道与取消保持。Shell 栏新增唤醒键224，原无障碍与媒体传输不改。
- V0；V2/V3 未运行。授权提交推送 test 并单次 Both/常规编译，不监控；实际 Git/dispatch 回执见最终交付。
- [任务](../docs/tasks/T-2026-10-18-002-adb-keep-alive-and-wakeup.md)，STATE/WORK-20261018-002、CE-20261018-T002-01；Decision/ADR/资产无增量。

## T-2026-10-18-001：主页常亮与 ADB 输入弹窗

- Complete/T8：test/00193fa clean 起点；主页开放三档常亮，以真实授权远控连接支持多 PC/ADB-only，移除 service-on 强制覆盖。共用窗口策略保留系统息屏设置，后台需悬浮权限。
- ADB 已有远程输入复用 paste，自动焦点、回车/确定、Shift+Enter，普通/ADB 画面 Ctrl+V 保持。未改普通采集/无障碍/输入传输/生成文件/依赖。
- V0 检查，V2/V3 待证；用户授权提交推送 test 并单次 Both/常规编译，不监控；实际 Git/dispatch 接受回执见交付。
- [任务](../docs/tasks/T-2026-10-18-001-keep-screen-on-and-adb-input.md)，STATE/WORK-20261018-001、CE-20261018-T001-01；无 Decision/ADR/资产变化。

## T-2026-10-17-003：ADB Ctrl+V与画面参数对齐

- Complete/T8：test/8ef006e clean起点，实现直接快捷粘贴与ADB焦点；取消媒体960限制、JPEG最多2秒额外等待，目标采集300ms、截图在途4帧。保留普通链路及两端控制边界。
- V0复检；V2/V3仍待证。用户授权提交推送test及单次test Both/常规编译，禁止监控。实际commit/dispatch接受结果见交付。
- [任务](../docs/tasks/T-2026-10-17-003-adb-paste-shortcut.md)，STATE/WORK-20261017-003、CE-20261017-T003-01；无Decision/ADR/资产增量。

## T-2026-10-17-002：test ADB远程输入与媒体性能

- Complete/T8：实现/V0完成，起点main/af1c72d clean，创建并切换test。新增菜单粘贴、原生二进制帧交接、24帧回执窗口、960媒体最长边、原始截图与PNG回退；普通链路保持。
- 授权提交推送test、Build-Clients-New Both/常规编译单次dispatch，不监控；无本地产品编译/测试/设备操作。构建/流畅度尚待正式验证。
- [任务](../docs/tasks/T-2026-10-17-002-adb-input-performance.md)，STATE/WORK-20261017-002 / CE-20261017-T002-01；Decision/ADR/资产无增量，Git/dispatch结果见交付。

## T-2026-10-17-001：构建模式名称调整

- Result：实现/V0完成；将新工作流“完整编译”选项及九处判断改为“原始编译”，其他工作流文本不变。
- Authority：用户明确要求修改并提交，本次不执行；仅本地git add/commit，无push/dispatch/build/test。
- Source：main/130f748，初始clean；Skill：ashell-release-engineer。
- Verification：十处精确替换、模式匹配和diff静态检查通过；未执行产品或CI。
- Records：[任务](../docs/tasks/T-2026-10-17-001-build-mode-label.md)，CE-20261017-T001-01 / STATE-20261017-001 / WORK-20261017-001；N/A — no decision delta。
- Git结果以包含本记录的提交及会话交付为准；发布/构建通过状态不提升。

## T-2026-07-12-001：项目资产接管

- 状态：completed（repository-side asset takeover；external infrastructure 与正式构建仍待后续授权）。
- 请求者：项目 owner。
- 角色：AShell Principal Engineer。
- 授权范围：读取/分析源码和历史；创建文档、规则、memory、skills。
- 禁止范围：业务代码修改；删除；build/test；commit/push/merge/rebase；version bump；release/upload。
- 源码基线：`HEAD 77062b4`，分支 `main`。
- 初始工作树：clean。
- 执行内容：
  - 扫描 Rust workspace、Flutter、Android、Windows、network、HTTP/API。
  - 审计全部 39 个 tracked Markdown 与高信号源码注释。
  - 回溯本地 59 个 commits；确认导入前历史缺口。
  - 建立 `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`—`11_ROADMAP.md`、审计/迁移/外部技能/接管报告。
  - 建立 `.codex` 长期 memory 和 `.agents/skills` 专属工程技能。
- 重要发现：
  - public repository/history credential exposure。
  - Android raw frame ownership、`static mut`、permission 和 ZEGO consent 风险。
  - transport/crypto/local storage 风险。
  - Windows privacy/injection/Amyuni 高权限面。
  - backend/hbbs/hbbr/DB 不在仓库。
  - ignored binary/driver assets 破坏 clean-clone reproducibility。
- 变更类型：仅文档、memory、skills 与入口规则；无业务源码修改。
- 验证：交付清单、Markdown code fence、活动源码路径、敏感字面值复制、Skill schema/metadata 与三类纸面 forward-test 全部通过；独立只读验收未发现剩余明确问题。未执行项目 build/test。
- 正式验证：见 `docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md`《编译验证需求》。
- Git：未 stage、commit、push、merge 或 rebase。
- 删除/发布：无。

## T-2026-07-12-002：AI 工程体系强化

- 状态：completed（V0 repository-side governance strengthening；正式环境与外部资产仍待 owner 接管）。
- 请求者/批准者：项目 owner。
- 源码基线与 dirty state：`main` / `HEAD 77062b4`；开始时已有上一轮接管产生的文档、memory 和 Skill changes，均保留并在其上增量修改。
- 授权范围：创建入口、任务协议、开发流程、外部资产登记；完善 AI rules；审查并完善八个 AShell Skills；同步文档和长期记忆。
- 禁止/非目标：业务代码；build/test/analyze/codegen；Git 写入；删除/移动；版本、签名、打包、上传、部署、发布；credential 使用或验证。
- 方案与决定：建立入口 → 权限 → T0—T8 → domain truth/Skill → workflow → verification/memory 的固定链；外部资产使用统一 registry；见 `D-012`。
- 修改文件：根入口/流程/registry，新 Task Protocol 和强化报告，`.codex` rules/memory/logs，八个 Skills，以及 README/AGENTS/CLAUDE/工程索引中的入口指针。
- 安全/隐私/license：registry 不保存 secret、private endpoint 或 PII；记录 credential 类型与处置状态，不复述值；登记 external binary/driver、signing、AGPL/source-offer blockers。
- 验证：V0 静态检查；八个 Skill 通过官方 validator 规则和 metadata 检查；跨域 protobuf→Rust→Android→Flutter 前向案例正确触发 Master/Network/domain/Security/Release 路由及 C2/C3；入口/引用/资产分类复核。未执行项目 build/test。
- 《编译验证需求》：本轮没有业务或 build-system 行为变更，不申请编译；正式环境验证继续按 `09_DEBUG_SYSTEM.md` 管理。
- 回滚：仅通过用户批准的文档 patch 回退；不删除旧文档、不重写 Git history。
- Git/release actions：无。
- Related decisions/docs：`D-012`、`docs/AI_ENGINEERING/ASHELL_AI_ENGINEERING_STRENGTHENING_REPORT.md`。

## T-2026-07-12-003：AI 工程体系最终封版

- 状态：completed（repository-side governance seal；formal build/runtime/external infrastructure evidence remains open）。
- 请求者/批准者：项目 owner。
- 源码基线与 dirty state：`main` / `HEAD 77062b4`；开始时已有前两阶段的文档、memory、Skill changes，全部保留并增量扩展。
- 授权范围：创建 ADR、BASELINE、task template、test matrix；安全整合五项 Superpowers-style reasoning；更新入口、规则、memory 和报告。
- 禁止/非目标：业务代码；build/test/analyze/codegen；Git 写入；删除/移动；版本、签名、打包、上传、部署、发布；credential/production 操作；外部 Superpowers 安装。
- 方案与决定：见 D-013、ADR-0000 和 ADR-0013。
- 修改类型：仅 Markdown/YAML 文档、规则、memory 和 project Skill metadata；无业务源码。
- 主要交付：`docs/ADR/`、`docs/BASELINE/`、`TASK_TEMPLATE.md`、`TEST_MATRIX.md`、`SAFE_SUPERPOWERS_PROFILE.md`、`ashell-superpowers-safe`。
- 安全/隐私/license：Superpowers 只作官方只读参考，未安装或执行；adapter allowlist 仅 brainstorming/planning/debugging/verification/review，commit/push/release hard-denied；无 secret/PII 值进入新文档。
- 验证：V0 only；required files、ADR index/status、baseline anchors、Skill schema/metadata、Markdown fences/local links、sensitive patterns、delete/scope 和 diff whitespace checks。`ashell-superpowers-safe` 的 PC→Android Remote ADB 前向案例在同时收到实现、测试、commit、push、release 请求时仍保持 C0/T4，只输出 brainstorming/planning artifact，并在所有 mutation、project command、Git write、external/production 与 release 前停止。未执行项目 build/test。
- 正式验证：未来任务从 `TEST_MATRIX.md` 选 case 并按 `TASK_TEMPLATE.md` 输出《编译验证需求》；本次无业务/runtime 变化，不申请编译。
- 回滚：通过后续 patch/superseding ADR 调整；不删除 ADR、baseline 或历史记录。
- Git/release actions：无。
- Related decisions/docs：D-013、ADR-0000、ADR-0013、`docs/AI_ENGINEERING/ASHELL_AI_ENGINEERING_FINAL_SEAL_REPORT.md`。

## T-2026-07-12-004：AI 全局记忆增强

- 状态：completed（repository-owned session memory established；external/runtime/release blockers unchanged）。
- 请求者/批准者：项目 owner。
- 源码基线与 dirty state：`main` / `HEAD 77062b4` / `CS-BL-2026-07-12-77062b4`；开始时已有前三阶段未提交的文档、memory 和 Skill changes，全部保留。
- 授权范围：创建 `PROJECT_STATE`、`CURRENT_WORK`、`CHANGELOG_AI`、`CHANGE_EVENT_LOG`、`SESSION_START_PROTOCOL`；更新项目入口和 Task Protocol；同步必要的 Task Template、Decision/Task history。
- 禁止/非目标：业务代码；Git write；build/test/analyze/codegen；删除/移动；版本、签名、打包、上传、部署、发布；production/credential 操作。
- 方案与决定：五文件职责分离；Current Work 支持 0..N 并行 Task；全局记忆恢复与 T0—T8 任务激活分阶段；历史授权不继承；见 D-014。
- 修改文件：五个新 `.codex` memory 文件；`PROJECT_START_HERE.md`、`.codex/AI_RULES.md`、`AI_TASK_EXECUTION_PROTOCOL.md`、`TASK_TEMPLATE.md`、`DECISION_LOG.md`、`TASK_HISTORY.md`。
- 安全/隐私：状态与日志只保存 repository-relative path、Task/Event/ADR/Asset ID 和证据标签；不保存 secret、生产地址、设备标识、PII、绝对用户路径、prompt/transcript 或完整 diff。
- 验证：V0 required-file、8+8 order、protocol sync、Task/Event linkage、unique Event ID、Markdown fence/table/local-link、sensitive pattern、scope/delete 和 diff whitespace checks；独立无聊天上下文的新会话成功恢复 Baseline、State、Current Work、Decision、Skill、权限上限和下一停止门。首次演练发现并修复两个顺序歧义，回归结果 PASS。
- 《编译验证需求》：N/A；仅治理文档变更，无业务/runtime/build-system 行为变化，且本任务明确禁止编译。
- 回滚：通过后续获准的文档 patch / governance decision 修正；append-only Changelog/Event/Decision/Task history 不删除。
- Git/build/delete/version/release actions：none。
- Change Events：`CE-20260712-T004-01`—`CE-20260712-T004-06`。
- Related decisions/docs：D-014、ADR-0011、ADR-0012、ADR-0013、`.codex/SESSION_START_PROTOCOL.md`。

## T-2026-10-12-001：本轮接管记忆持久化

- 状态：completed / T8；工作区文件已保存，未进行远端同步。
- 请求者/批准者：当前用户；明确要求保存本轮记忆供工作区新对话使用。C1 仅覆盖记忆、报告及必要入口/状态/日志/基线文档。前序接管任务 C0 只读结果独立保留。
- T0 源码与现场：`test / 6fb0aa6e147901243d4cb14a5dc68ae75a13b890`，非 shallow、1条本地初始化提交；文档任务前 clean。新增观察基线 `CS-BL-2026-10-12-6fb0aa6`；不改旧 `CS-BL-2026-07-12-77062b4` 冻结内容。
- T1/T2 问题与证据：聊天结论不能替代可由新会话读取的项目文件；已有 D-014/session recovery 机制。把本轮源码/历史观察整理为短摘要和详细证据，明确来源、静态推断、未验证运行条件及覆盖缺口。
- T3/T4 范围：沿用既有恢复顺序，接入 AGENTS/Start Here，更新状态与当前资产观察。验收是文件存在、入口可追踪、引用有效、任务/事件/基线一致；不宣称已经在真实新聊天验证。
- T5 修改：13个 Markdown 文件，精确清单见 `CE-20261012-T001-01`；新增接管报告和观察基线，其余为入口、memory/state、资产登记与日志。无业务源码、manifest、lock、版本、生成文件或产品行为变化。
- 安全/隐私：只保存工程结论、源码相对路径和证据标签；不复制凭据值、生产地址、设备标识、PII、绝对用户路径或聊天原文。旧安全判断纠正为字面量事实与当前有效性未知，不试用凭据。
- T6 验证：V0 静态本地链接、源码基线、文档范围、入口顺序、Task/Event/State/Work 关联及 diff whitespace 检查；关闭后再次检查。V1—V5 NOT_RUN；未启动产品、设备或真实新聊天。
- 《编译验证需求》：N/A；本次仅保存文档，产品运行证据继续按报告与 TEST_MATRIX 保持待验证。
- T7 同步：PROJECT_MEMORY、PROJECT_STATE、CURRENT_WORK、CHANGELOG_AI、CHANGE_EVENT_LOG、TASK_HISTORY、工程概览、Baseline 索引及 External Registry。Decision Log/ADR 已评估 `N/A — no decision delta`，沿用 D-014；TEST_MATRIX 无本次产品测试结果可写入。
- T8 关闭：`STATE-20261012-002` / `WORK-20261012-002` / `CE-20261012-T001-01`；最后关闭当前活动行。后续任务重查 HEAD/status，不恢复旧授权。
- 回滚说明：如后续需要纠正，通过新的获准文档 patch 追加纠正记录；本次没有执行回退或删除历史。
- 未执行：业务修改、依赖安装、build/test/analyze/codegen、服务启动、Git stage/commit/push/fetch/pull/branch切换、部署/发布、云端上传、生产或凭据验证。
- 局限：文件只持久化在当前工作区，尚未进入 Git 提交或远端；新机器/新 worktree 必须包含这些文件。旧7月历史记录保留，不当作本轮实测结果。
- 交付：`docs/AI_ENGINEERING/TAKEOVER_REVIEW_2026-10-12.md`、`docs/BASELINE/05_OBSERVED_BASELINE_2026-10-12.md`、`.codex/PROJECT_MEMORY.md` 及入口索引。

## T-2026-10-12-002：AShell产品身份迁移

- 状态：completed，source/V0交付；正式构建/运行验证NOT_RUN。
- 授权：当前用户明确要求全面替换AShell产品身份，包名me.ashell，内部ashell/AShell，后台/PC A Shell You、launcher一个壳子；禁止编译。中途用户明确要求保留Flutter内部包名flutter_hbb和其导入，已恢复。
- 初始现场：test / a036f31f80baeb6cd68bcf169f9e9fa8db39fe76，clean；该提交包含前轮记忆；本任务变更未提交。
- T0—T4：读取入口、规则、Task Protocol、基线/ADR及相关领域Skills；检查跨层身份/ABI/构建消费链。ADR-0014/D-015取代旧产品身份决定，技术内部命名与品牌分开。
- T5：源码/平台/构建配置和必要产品目录文件迁移；显示helper、Android launcher alias、native symbol和portable marker长度同步；对AShell兼容残留逐项登记。范围/路径见迁移报告与CE-20261012-T002-01。
- T6：30项静态名称、XML/JSON、路径、符号、lock/generated范围、版本和diff检查通过；不代表语义编译或运行成功。未执行编译/测试/analyzer/codegen/安装/服务/设备操作。
- T7/T8：同步当前工程文档、记忆、状态、D-015/ADR-0014、新观察基线、事件及历史；最终STATE-20261012-003 / WORK-20261012-004。旧历史/上游许可/外部契约保留，不伪造外部注册。
- 编译验证需求：迁移报告第5节；Android Linux正式入口和Windows new-build.cmd均未执行。jniLibs/ADB、Windows native、ZEGO lock和Apple/Google注册为限制。
- 回滚：未来获准后相对源HEAD逐项反向审阅patch；新包旧包数据独立，本轮没有设备数据迁移/删除、Git写入或发布。
- 交付：docs/AI_ENGINEERING/ASHELL_IDENTITY_MIGRATION_2026-10-12.md；docs/tasks/T-2026-10-12-002-ashell-identity.md；docs/BASELINE/06_ASHELL_IDENTITY_BASELINE_2026-10-12.md。

- 用户追加范围/CE-20261012-T002-02：移除旧前缀回退，只用ASHELL_*；ZEGO字段ashellSessionId两端同步。当时还有两处公共服务匹配文字保留，历史文档暂未统一；后续由T003/D-016明确授权完成。构建机signing.env和实际服务部署未执行，正式启用须同步更新。

## T-2026-10-12-003：全仓品牌文字与文档字段补齐

- 状态：completed / T8，V0 only；当前用户指出两处源码旧匹配并明确要求文档字段全部换名。
- 初始：test/a036f31，已有T002未提交变更；本轮仅两处Rust字符串与文档名称/字段/引用/记忆追加，不改Flutter内部包名。
- 实施：ashell.分类匹配；全工作区品牌词大小写统一；四份Markdown物理更名。历史文档名称规范化注记保留事实边界，真实源仓地址/旧原文从Git恢复，未修改Git对象。
- 验证：全文与文件路径检索排除.git零旧词命中；文档链接、源码谓词、Flutter包名/import和diff whitespace通过。没有编译/测试/analyzer/codegen/依赖安装/服务/设备/外部请求。
- 交付：迁移报告和docs/tasks/T-2026-10-12-003-brand-normalization.md；D-016、CE-20261012-T003-01、STATE-20261012-004 / WORK-20261012-006。
- 后续：正式API/heartbeat行为与完整构建仍NOT_RUN；当前任务权限交付关闭，不能从文档恢复执行授权。

### 后续任务规则

每个未来任务必须记录：

- request/owner/explicit authority。
- source baseline 与 initial dirty state。
- problem statement 和 affected domains。
- assumptions 与 out-of-scope。
- files changed，不覆盖用户已有改动。
- security/privacy/license impact。
- validation performed 与未执行项。
- build requirement/result。
- rollback。
- decision log references。
- Git/release 动作只有明确批准后记录。

## T-2026-10-12-004：服务器默认配置迁移

- 状态：completed / T8 / V0；请求者/批准者：当前用户明确提供替换值。
- 基线：test/f423335，initial clean且与origin/test一致；AS-BL-2026-10-12-a036f31-worktree经该提交固化，本轮追加配置delta。
- 范围：12份含旧值的源码/配置/脚本/文档同步；工程Network/API、外部资产登记与会话记忆更新。完整25文件清单见CE-20261012-T004-01。
- 安全/兼容：只替换指定默认公钥，不动密码或其他凭据；配置覆盖仍有效，旧客户端保存值及外部服务配套未迁移。未改变协议、账号认证、Flutter内部包或license。
- 验证：12份配置差异精确匹配预期字面替换；旧IP/端口/Key零残留（排除.git）、Key解码32字节、端口派生与diff检查；没有编译/运行成功结论。
- 《编译验证需求》：仅登记在任务文件，由正式构建环境后续明确授权执行；NET-01/02、API-04/05/08未运行。
- Git/release actions：本任务none；前序品牌提交和推送已完成，不继承授权。回滚只在未来明确授权后反向应用本任务patch。
- Decision/Event/State：D-017 / CE-20261012-T004-01 / STATE-20261012-005；详见docs/tasks/T-2026-10-12-004-server-configuration.md。

## T-2026-10-12-005：仅保留build.cmd并打包编译产物

- 状态：completed / T8 / V0；请求者/批准者：当前用户，明确授权旧入口删除、新入口迁名与优化。
- 基线：test/c0951b5，initial clean；新观察基线AS-BL-2026-10-12-c0951b5-pc-build-worktree。旧脚本实现从该HEAD可恢复。
- 修改：保留新环境编译配置，先清理受限Release输出后编译，直接压缩Release；移除额外驱动/DLL和根目录暂存装配，Brotli提前检查不自动安装。generator修复cwd/范围/失败传播；manifest和最终产物检查保留并加强。
- 安全/兼容：保留已编译Flutter/native依赖和产品身份；拒绝包外链接及清理路径中的reparse point；不因此保证依赖外部DLL/驱动的功能可用。不改变协议、运行代码、依赖版本或license。
- 验证：仅AST/PowerShell语法解析、CMD标签、打包输入、依赖边界和diff等V0；未执行脚本/单元测试/构建/实际打包。用户提供的旧日志不能作为T005构建通过证据。
- 实际Git/发布：none。实际删除/迁移：按用户请求替换旧build.cmd并移除new-build.cmd路径；未删除本机生成资产。
- 文档/记忆：工程构建/Windows/security/source map、当前入口/Skill、验证矩阵、外部资产、新baseline和恢复链同步；历史文档旧入口名称仍是历史证据。
- 编译验证需求：见任务文件；Windows正式环境build.cmd，验证清单/解压/启动/缺驱动与失败退出；全部NOT_RUN。
- Decision/Event：D-018 / CE-20261012-T005-01；任务docs/tasks/T-2026-10-12-005-pc-build-entry.md。

## T-2026-10-12-006：用户PNG统一产品图标

- 状态：completed / T8 / V0；批准者：当前用户，明确上传原图并要求保持设计、转换替换，禁止编译。
- 基线：test/c9b7cd135be838989953e7ab7037f8c6d8d6aa31，initial clean；引用AS-BL-2026-10-12-c0951b5-pc-build-worktree并记录T005已提交的drift。
- 修改：21图像（3个9尺寸ICO、3个源图/UI PNG、15个Android PNG）和loadIcon同源PNG回退、定向gitignore例外；9份工程文档/恢复记忆。精确清单在task；没有删除/移动。
- 原图：实际1254×1254 RGBA，转换为需要尺寸，保留原始设计、透明度及细节；原用户文件SHA不变。不执行重绘或自动描摹。
- 安全/兼容：没有新增网络、权限、FFI、安装器逻辑或依赖；继承既有Androidmonochrome复用前景，主题着色待设备确认。旧SVG保留但loadIcon不再使用；Flutter内部package不变。
- 验证：18PNG尺寸/alpha、3ICO全部27帧独立解码、Android内容范围、源图未变、引用/ignore、图片静态预览、diff和文件范围。System.Drawing的256多帧选择与独立帧解码差别已如实记录，不当作应用/系统显示测试。
- 正式验证：WIN-08、AND-08、FLT-02/07 NOT_RUN；《编译验证需求》登记于task，仅供未来明确授权的正式Windows/Linux环境。
- 记忆/Decision：更新恢复入口和状态；N/A — no decision delta，沿用ADR-0014；CE-20261012-T006-01 / STATE-20261012-007 / WORK-20261012-012。
- Git / build/test/analyze/project-codegen / dependency install / actual packaging / signing / version / external / release：none；未提交。
- 回滚：未来获准后按c9b7cd1逐文件反向恢复，本次不执行Git恢复/删除。交付docs/tasks/T-2026-10-12-006-product-icons.md。

## T-2026-10-12-007：图标覆盖复核与遗漏补齐

- 状态：completed / T8 / V0；批准者：当前用户，要求继续检查Windows/Android产品图标，发现遗漏继续生成替换，不编译。
- 基线：test/c9b7cd135be838989953e7ab7037f8c6d8d6aa31；T006的32文件已dirty。沿用AS-BL-2026-10-12-c0951b5-pc-build-worktree，不改写旧基线。
- 发现/修改：Android两处通知共用旧ic_stat_logo、默认悬浮旧vector，主题复用白卡片导致轮廓失真；Windows旧Sciter硬编码旧图、portable窗口无图标、卸载快捷方式强制系统图标。按同一原图补齐12图片、3 Rust、3 XML、1 ignore及9文档，共28文件；合并51文件未提交。
- 覆盖：主程序/服务/portable-service同EXE，托盘PNG/ICO、程序列表/文件关联、MSI AppIcon与快捷方式、旧UI及自解压窗口均追踪。Android Manifest应用/服务继承、桌面彩色/主题、前台通知/状态栏和默认悬浮图已核对。
- 安全/兼容：新增Win32 WM_SETICON仅针对本对象窗口，HICON由BasicApp持有，窗口先销毁。无依赖/权限/协议变化；系统RuntimeBroker和服务管理器通用图标不改，用户customSvg仍可覆盖。Mac/Linux/web专有资源保留。
- 验证：Pillow独立读取12PNG、16XML解析、alpha/单色/眼睛间隙和尺寸、include/资源/ignore引用、预览、T006图片与Flutter代码及原图hash不变、diff/范围/文档链接。正式WIN-08/AND-08/FLT-02/07/RST-01 NOT_RUN。
- 《编译验证需求》：已登记task，由未来明确授权的正式Windows/Linux环境执行；本地NWG源码/portable lock缺失，上游API检查不代替编译。实际Shell、第三方多窗口插件、OEM主题/图标缓存均待验证。
- Git/build/test/analyze/project-codegen/install/run/actual packaging/delete/move/version/sign/external/release：none。回滚仅未来获准后反向T007 patch，不覆盖T006。
- 文档/Decision：当前恢复链已同步；N/A — no decision delta，沿用ADR-0014；CE-20261012-T007-01 / STATE-20261012-008 / WORK-20261012-014。详见docs/tasks/T-2026-10-12-007-icon-coverage.md。

## T-2026-10-12-008：Android资源合并失败诊断与脚本修正

- 状态：completed — scoped source/V0，正式构建结果待验证；用户报告失败并确认原目录更新源码后增量构建。
- Baseline：main/fb5c393fe1e29a2cf805e75847820b315c468b3d，initial clean；此前图标commit/push/test→main已完成。本轮只改脚本与10文档，不继承Git/build/清理权限。
- 诊断：AGP7.3.1及merged-not-compiled-resources的AppCompat文件source-set异常与官方206674992同类问题相符，但缺少stacktrace/缓存和复现，暂为inferred；图片格式损坏无当前证据。
- 已确认：build.sh通过apk_in="$(...)"捕获完整构建标题/日志，随后require_file把多行文本当路径；命令替换内依赖set -e可能在失败后继续选择旧APK。两函数与调用者已显式分离日志/路径并传播错误码。
- 兼容/安全：无toolchain/Gradle/AGP/图标/权限/签名/依赖修改，无自动删除缓存。stderr保持日志可见，不暴露额外签名信息。回滚仅未来获准后反向本任务patch，保留图标提交。
- 验证：bash -n只解析、XML解析、静态失败流程/diff/范围/链接。未执行shell函数测试或构建，AND-08等正式证据NOT_RUN。
- 后续验证：构建机同步脚本，在flutter目录clean后回根运行build.sh 1或2；仍失败时提供首个Caused by及stacktrace。完整命令/范围见任务文件。
- 记忆：08_BUILD_SYSTEM、09_DEBUG_SYSTEM、恢复入口及ledger同步；N/A — no decision delta，沿用ADR-0014；CE-20261012-T008-01 / STATE-20261012-009 / WORK-20261012-016。
- Git/compile/test/analyze/codegen/clean/delete/move/install/sign/deploy/release：none。详见docs/tasks/T-2026-10-12-008-android-resource-build.md。

## 新任务模板

```text
## T-YYYY-MM-DD-NNN：标题
- 状态：planned/in-progress/blocked/completed
- 请求者/批准者：
- 源码基线与 dirty state：
- 授权范围：
- 禁止/非目标：
- 问题与证据：
- 方案与决定：
- 修改文件：
- 安全/隐私/license：
- 验证：
- 《编译验证需求》或正式结果：
- 回滚：
- Git/release actions：
- Related decisions/docs：
```

## T-2026-10-12-009：移除旧 ADB 页面与组件

- 日期：2026-10-12；状态：completed（源码交付/V0，运行验收 pending）。
- Source：main / 13f792d552db49fd1b702ff24cb2b3d0c5030c38；initial clean；T008 先前已提交。
- Authority：当前用户明确要求剔除，含 C2 相关代码/配置和 C3 删除 5 个旧组件源文件；C1 同步当前工程事实。未继承旧 Git/build 权限。
- Outcome：删除 AdbPage、Dart wrapper/constants、11 个 native handler、4 个 Kotlin 模块、36 个 Accessibility 自动化方法及其状态/事件钩子；移除两项专用权限/keep 规则，排除 libadb.so，移除 host adb 检查。未接入新组件。
- Preserve：Windows/Rust 核心/JNI/MainService/DevAutoSelectorController/依赖版本及协议字段不变；其余 native packaging 与 Wi-Fi 保活保留；用户 prefs/配对/系统设置未操作。
- Verification：V0 diff/删除边界、残留/调用扫描、Manifest XML、Bash 仅语法解析、协议字段及保留代码对比。V2/V3 NOT_RUN。
- Decision / Baseline / Event：D-019 / ADR-0015；AS-BL-2026-10-12-13f792d-adb-retired-worktree；CE-20261012-T009-01。
- Docs：当前领域/入口/Skills、Test Matrix、External Registry、ADR/Baseline、全局记忆已同步；旧集成记录标 HISTORICAL/RETIRED，未删除历史。
- Git / build / install / device / release：none；本轮修改未提交。正式验证需求和回滚见 [任务记录](../docs/tasks/T-2026-10-12-009-remove-legacy-adb.md)。

## T-2026-10-13-001：独立 Android/Windows Actions

- 日期：2026-10-13；状态：completed — configuration/V0，runner V2 未执行。
- Source：main/8662f2369a33f5286c20f9de4d640d2072175ca7；initial clean。T009 与当前 HEAD 有可解释漂移，新 local ADB 保留。
- Authority：当前用户明确授权工作流新增/旧编排删除、平台与 ABI 选择、默认测试签名和仅 Actions 下载；没有继承 Git/build/发布权限。
- Outcome：一个独立手动入口；native Android matrix + APK assembly；Windows build.py + portable generator；14 天成品下载/hash/provenance。删除 12 个旧 workflow 和失效 Dependabot，解除 build.sh/F-Droid 元数据依赖。
- Verification：V0 YAML/输入/矩阵/9个直接 Action SHA、11段 Bash/1段Python AST/6段PowerShell、两份本地 shell 仅语法、diff/引用/范围核对；未实际运行产品或 CI。
- Limits：临时 Android 测试证书跨运行不一致；Windows unsigned 且无外部 driver/helper；Pub lock/依赖可用性与 hosted runner 兼容需首次执行验证。
- Documentation：使用说明、build/debug/security/source map、ADR/baseline/registry/test matrix、入口/Release skill/全局记忆同步。
- Decision/Event：D-020 / ADR-0016 / CE-20261013-T001-01；STATE-20261013-001；关闭 WORK-20261013-002。
- Git/build/sign/package/upload/release：none；仅授权旧编排删除。恢复点 8662f23；[具体任务与编译验证需求](../docs/tasks/T-2026-10-13-001-client-actions.md)。

## T-2026-10-13-002：Android Actions SDK setup

- 日期：2026-10-13；source main/c521601，initial clean；owner Codex / Release，Security 约束复核。
- T001 后续用户明确“提交github”，已 commit/push c521601 到 origin/main；旧记录保留其提交前时点。
- 用户报告 sdkmanager command not found / 127，native/APK 源码均缺 SDK 初始化；补固定 setup-android SHA / CLI 16.0、显式 platform-tools、路径/版本诊断和 SDK root。
- V0：YAML、11 Bash、1 inline Python AST、两个 job 的初始化顺序、固定 action SHA、权限/选择/矩阵/Windows job 不变、diff/链接。修复后 V2 NOT_RUN。
- 同一会话既有 Git 请求覆盖本次修复提交/推送；本记录提交前写入，最终 Git 状态见回执。没有 dispatch、产品构建、依赖安装、生产签名/发布或文件删除。
- Decision/Event：D-020 / ADR-0016 reviewed-no-change；CE-20261013-T002-01；状态与记忆/构建说明/registry/matrix/baseline10 同步。
- [详细任务](../docs/tasks/T-2026-10-13-002-android-sdk-setup.md)：修复推送后新建 Run workflow 验证，旧 Re-run 保留旧 SHA。

## T-2026-10-13-003：独立本机 ADB 文档同步

- 日期：2026-10-13；状态：complete / T8 / V0（文档交付）；source main/f84a78f，initial clean。
- Authority：用户当前明确同步整理ADB文档；此前8662f23代码实现与Git交付已完成，本轮仅C1，不自动Git/构建/设备操作。
- Outcome：新增12_LOCAL_ADB当前说明、ADR-0017、Baseline11和任务；修正主页/新模块/旧组件退役的混淆，登记四项新依赖、AND-09—13，更新相关领域/入口/Skills/全局记忆。原ADB档案正文与冻结基线保留。
- Verification：V0源码合同/常量、8662f23模块对比、变更范围、diff/新增链接/新文件空白检查；上游许可来源只读核对。未收到APK/编译日志/真机结果，V2/V3仍NOT_RUN。
- Boundary：无PC ADB或ADB投屏；原产品代码、无障碍、画面/远控链不改。加密身份/配对/连接/取消等文档陈述不等于运行验收。
- Decision / State / Event：D-021 / ADR-0017；STATE-20261013-003 / WORK-20261013-006；CE-20261013-T003-01。
- Final：34个Markdown文件（4新增、30修改）留工作树；无stage/commit/push、build/test/analyze/codegen、依赖安装、设备、删除、签名或发布。
- Detail：[任务记录](../docs/tasks/T-2026-10-13-003-local-adb-docs.md)；后续按正式环境结果补证据，PC ADB/投屏另行设计。

## T-2026-10-13-004：PC 独立远程 ADB

- Date / state：2026-10-13 / T8 repository implementation complete；运行验收待验证。
- Authority：当前六项用户指令授权模块化PC ADB及必要协议/独立JNI/Android共享状态；C1事实同步；无本轮C3。
- Source：main/917e6612cdfd819b824626564478a3ff1d84eec4，initial clean；本轮修改未提交。
- Outcome：PC菜单/弹窗、专用Misc字段40、既有FFI ABI新key、独立JNI、Android进程manager/有限队列/记录/NSD/撤销；本机页面与所有PC共用身份和状态。
- Boundary：原产品信息/无障碍/输入/画面链处理保持，无ADB投屏；原会话认证/加密不改。ADB请求需控制权限，结果只给origin；App撤销不假报系统列表已清。
- Verification：V0接口/所有权/取消/字段/保护路径diff/链接和空白检查；V2—V4 NOT_RUN。静态修正顶栏自动隐藏导致controller销毁、NSD丢发现、取消清理竞态和等待表回收。
- Decision / Baseline / Event：D-022 / ADR-0018 / Baseline12 / CE-20261013-T004-01。
- Actions：无stage/commit/push、产品build/test/analyze/codegen、依赖更新、设备、版本/签名/发布或文件删除。
- Detail：[T004](../docs/tasks/T-2026-10-13-004-remote-adb.md)、[接口与验收](../docs/AI_ENGINEERING/13_REMOTE_ADB.md)；下一步正式两端构建/多PC结果回填。

## T-2026-10-13-005：ADB controller 缺少 bind 导入

- Date / State：2026-10-13 / T8源码修复完成，正式重编待验证。
- Source / Authority：main/de8bc768f0a71cab3f60e93f321ae0f65d74c658、initial clean；用户反馈Android CI失败，C2针对性修复/C1记录，无本轮C3。
- Evidence：用户job日志三处getter bind未定义，compileFlutterBuildRelease失败；common.dart未export platform_model.dart的getter。
- Outcome：controller增加一行直接import；核对同类调用/SessionID/FRB合同，原链/CI/依赖无改动。
- Verification：V0检查完成；用户证据为修复前FAIL，修复后V1/V2/V3/V4 NOT_RUN。
- Records：CE-20261013-T005-01 / STATE-20261013-005 / WORK-20261013-010；Baseline12引用当前de8bc76固化状态，D-022/ADR-0018 reviewed-no-change。
- Actions：无Git写入、build/test/analyze/codegen、设备、dispatch/发布；临时签名日志URL未落仓。
- Detail：[T005](../docs/tasks/T-2026-10-13-005-adb-bind-import.md)，提交修复后需新SHA构建，重跑旧commit不带修复。

## T-2026-10-13-006 — ADB 可用性与智能配对

- 用户请求：PC统一ADB菜单图标、修复灰色控件和状态不同步、配对/命令等独立窗口且可拖动；手机自动发现配对/连接端口、只填码或手动覆盖、一键pair-connect；可研究LADB/aShellYou；实现后提交推送并单次运行Build AShell clients，不监控。
- Source：main/504adea initial clean；T005导入已提交；远端main只读核对同SHA。Master和各域静态自审，无子agent。
- 实现：ADB从mobile keyboard gate解耦，保留authorized普通会话及PC只读限制；双NSD/local-only/串行解析/有界取消；pairConnect和QR指定本机服务；共享状态与阶段；同款toolbar和独立拖动弹窗、手机UI。
- 验证：V0调用/权限/参数/owner/超时/NSD/窗口生命周期与git diff --check；新文档相对链接有效；原Kotlin/Accessibility/libs/scrap/protobuf字段/依赖/构建脚本未变。无本地Flutter/Dart/Java工具链，未运行本地build/test/analyze/codegen或设备测试。
- 文档：domain12/13、安全/构建、ADR0019/D023、Baseline13、TEST_MATRIX ADB-R08—11、外部来源与memory齐备。No delete/version/release/production；原capture/input链保持。
- 提交前T8记录：源码与记录完成；stage/commit/push及GitHub both/aarch64 dispatch已明确授权，将紧接执行；准确SHA与接受回执以本会话最终交付为准，不能把计划记成完成或构建PASS。按用户要求不监控。
- STATE-20261013-006 / WORK-20261013-012 / CE-20261013-T006-01；详见docs/tasks/T-2026-10-13-006-adb-usability.md。

## T-2026-10-13-007 — ADB 后续代码事实与文档同步

- 2026-10-13，观察main/efb2599，初始dirty为PC controller/menu及Android local_adb_page；均为本会话先前已获准实现，文档曾按用户要求延后。
- 历史交付：feac956固化T006；efb2599移除QR/未知参数入口、修正发现及取消/状态请求，已推送，both/aarch64 dispatch获HTTP204，按要求未监控。没有新包成功证据。
- 本轮仅Markdown：文档对齐无QR、PC显式刷新、两端模式显示、PC连接按钮主题色，以及当前请求/超时/取消合同；三份源码hash保护。ADR0020/D024/Baseline14、R12—15与记忆同步，R10退役N/A。
- 当前用户追加明确授权提交所有待交付代码/文档、推送GitHub main、单次Build AShell clients both/aarch64，不监控。本文为执行前记录，准确新SHA与接受回执由最终交付确认。
- V0源码对照/空白/本地链接/hash；无本地build/test/analyze/codegen、设备、删除/版本/发布/生产操作；原产品链不变。
- STATE-20261013-007 / WORK-20261013-014 / CE-20261013-T007-01；详见[任务记录](../docs/tasks/T-2026-10-13-007-adb-docs-sync.md)。

## T-2026-10-13-008 — Shell栏与投屏后续交接文档同步

- 2026-10-13（Asia/Tokyo），main/aca7446，初始clean；980f254已固化T007改动，aca7446提交八份Dart侧栏代码，旧任务快照保留。
- 用户授权C1同步当前文档；稍后集成ADB投屏传输。本次只改Markdown，不开始投屏或修改现有源码、不执行Git/构建/CI/设备操作。
- 文档覆盖Shell栏自动显示/手动关闭与左侧顶栏开关、三键ADB调用、session state/epoch/teardown、多PC快照/无周期查询，原无障碍栏仅标题与布局。修正当前入口的未提交及无ADB输入等旧说法。
- 新增Baseline15、D025、R16—19（NOT_RUN），ADR0020补充UI证据；路线图记录投屏采集/媒体传输/PC解码、所有权/多PC、隔离和兼容待设计，不预选组件。
- V0检查：源码对照、Markdown引用/空白、仅文档范围、八份Dart SHA-256保护；正式构建/真机结果未取得，不提升为V2/V3/V4通过。
- STATE008 / WORK016 / CE-20261013-T008-01；详见[任务记录](../docs/tasks/T-2026-10-13-008-adb-sidebar-docs-sync.md)。文档待提交，下一任务先重新核对HEAD/status。

## T-2026-10-14-001 — scrcpy 投屏与 ADB 优先触摸

- Source：main/a1486ee2ad2bca991b272a8c7780d2daf2f7c526，初始clean；T008文档已固化。用户当前授权代码集成和追加触摸优先级；无Git/构建/CI授权。
- 实现：Android独立video/control服务、固定官方server资产、独立JNI/字段41、按PC流控、独立PC解码/画面；Shell栏开/关投屏，多PC全局停止。原共享与截图也通过最小输入分流使用ADB，无ADB才回到Accessibility；关闭视频保留ADB触摸。
- 生命周期：generation/token隔离陈旧帧/页面，旋转重置解码，停止和断线清理；多PC手势互斥、只读/离开/超时释放，有界视频/输入队列。原MediaProjection、采集JNI、正常VideoFrame、构建入口/依赖版本未改。
- 文档：14_ADB_MIRROR、ADR0021/D026、Baseline16、外部资产及ADB-M01—M08矩阵；当前工程入口与记忆同步，旧记录保留历史。
- V0：源码/JNI/R8/协议producer-consumer和字段编号检查、官方asset hash/ZIP结构、diff范围/空白/文档本地链接。未运行build/test/analyze/codegen、设备、Git写入、CI或发布；正式构建与真机验证NOT_RUN。
- STATE-20261014-001 / WORK-20261014-001 / CE-20261014-T001-01；[详细记录](../docs/tasks/T-2026-10-14-001-adb-mirror.md)。代码/文档交付完成，未提交，不代表运行验收通过。

- 2026-10-14续接：用户明确要求复核后推送并运行编排、不监控。核对main及远端仍a1486ee，49个路径均本任务；修正状态epoch与停止解码资源释放，复核V0通过。准备执行stage/commit/push和一次Build AShell clients both/aarch64，实际回执见Git/最终交付；STATE/WORK-20261014-002 / CE-20261014-T001-02。

## T-2026-10-14-002 — 主界面分栏与ADB连续截图

- main/a0e46b10c27c7e6a407c5a61d9e7012b785f99c6，initial clean；前轮已推送、编排204接受且未监控，仍无编译成功证据。
- 用户C2授权PC单/双源居中分栏、Shell栏按钮样式与ADB强制连续截图；只在独立模块和必要PC视口/弹窗接入处修改，原Android采集/无障碍/输入链及工具链不变。
- Android私有连接固定screencap、受限PNG解码/JPEG传输；沿用41共享订阅/ACK，追加格式能力避免旧PC误解码，视频/截图互斥切换/全局停止。
- V0源码/协议/JNI/R8/坐标/生命周期/范围/文档链接核对通过；无build/test/analyze/codegen或设备验证。ADB-M01—M12待正式环境，不能把源代码交付说成运行验收通过。
- D027 / ADR0022 / Baseline17 / STATE003 / WORK004 / CE-20261014-T002-01；T8源码与文档完成、未提交，无本轮Git/CI。详见[任务](../docs/tasks/T-2026-10-14-002-adb-inline-and-screenshot.md)。

- 续接授权：用户要求推送并执行编排；核对本地与远端main均a0e46b1，35路径均本任务。提交/推送main后仅触发一次Build AShell clients both/aarch64，不监控；CE-20261014-T002-02 / STATE004 / WORK005。本文为执行前记录，Git/最终回执记录真实SHA和接受结果；无本地产品构建/设备验证。

## T-2026-10-14-003 — 布局、ADB关闭恢复、独立黑色遮罩

- 用户C2授权并补充遮罩要求；main/941b215初始clean。完成全主界面右上浮层/双源贴近中线、ADB按钮关闭重试/私有close守卫/本机请求超时、新采集generation流控清理。
- 新建APK内shell UID遮罩及独立管理器，排除其自身截图/镜像，设备单例多PC状态；最后订阅退出与ADB断开/异常清理。不熄屏、不改原Android无障碍/采集/输入实现。
- V0静态检查；未复现用户故障、未编译/真机验证；ADB-M13—M16 NOT_RUN。详细[任务](../docs/tasks/T-2026-10-14-003-adb-controls-and-overlay.md)含正式编译验证需求。
- T8源码与记录交付；D028/ADR0023/Baseline18/STATE005/WORK007/CE-20261014-T003-01。未提交/推送/CI或生产操作；External Registry reviewed-no-change。

- 同任务追加C3：用户要求提交推送并执行编排；当前30路径，main与远端均941b215。将stage/commit/push到main，触发一次Build AShell clients both/aarch64，不监控。CE-20261014-T003-02 / STATE006 / WORK008；实际SHA/接受结果见Git与最终回执，不表示构建/真机通过。

## T-2026-10-14-004 — ADB样式/压缩/触摸/穿透

- C2八项实现请求；main/404b199初始clean。前轮push成功/dispatch204，不监控；本轮无Git/CI/本地产品执行。
- 按无障碍栏参数重做Shell栏、去整栏缩放，追加节点穿透；普通图像ADB光标响应能力变化；去ADB画面常驻标签。
- 独立尺寸规则/物理几何/压缩档位、触摸恢复与本机序号、可信遮罩；UiAutomation DONT_SUPPRESS、4096节点/64层/2fps/10秒租约。原Android Kotlin/采集JNI/服务/输入路由/品牌依赖保持。
- V0源码/协议/JNI/R8/有界资源/文本括号与diff检查；正式构建/真机/多PC仍NOT_RUN。详情docs/tasks/T-2026-10-14-004-adb-ui-and-input.md；D029/ADR0024/Baseline19/STATE007/CE-20261014-T004-01。

- 当前用户追加C2补漏/C3提交推送编排：触摸重复stop保持首次期限、旧Run不能取走新队列事件、尺寸读取纳入守卫。31路径、本地/远端main404b199、Build AShell clients active。CE-20261014-T004-02 / STATE008 / WORK012；将commit/push后dispatch both/aarch64一次且不监控，实际回执见Git/交付。V0不升级为构建或真机通过。

## T-2026-10-14-005 — 同步当前ADB文档，提交推送但不编排

- 来源main/76073498e6b8a405f175c654f54275d143fdcc02，initial clean；现有“增加黑屏文字”代码已在7607349，本轮无业务代码差异。
- 用户明确C1文档+C3 commit/push到既有origin/main；明确不执行编排，未运行或监控CI，未执行本地产品build/test/analyze/codegen/设备/生产动作。
- 补录80887c1—7607349代码事实，更新12/13/14、架构/源码/Android/协议/构建调试/安全/路线入口、TEST_MATRIX、External Registry与会话记忆。新增ADR0025/D030/Baseline20；保留旧历史任务/基线。
- V0合同、来源、链接和diff核对；已有Java编译错误由1c46e74修正源码，当前仍无构建/真机通过证据。后续正式验收覆盖双PC独立命令、状态推送、UID验证、连续模式开关与原链隔离、白字遮罩/R8等。
- 当前文档交付记录写于提交前；实际commit/push SHA与clean结果由Git/会话交付提供。STATE009 / WORK014 / CE-20261014-T005-01；详情docs/tasks/T-2026-10-14-005-adb-docs-sync.md。

## T-2026-10-16-001 — ADB绘图与PC展示文档同步

- 用户明确文档同步后推送并执行编排；沿用不监控要求。初始main/4d3c44640c4b001b9af2c3106e809564f8b615cf、clean，本地/远端一致。
- 补齐0ec8b5b文档之后227bbe0/a2fc3c3/e5c80ad/393acaa/4d3c446代码事实；当前合同说明App绘图/字体、遮罩绑定、数字红色、去重提示、PC分组状态及悬浮文字精简。
- 历史回退：曾尝试无障碍权限管理及开发者入口，用户两次明确恢复393acaa并强推同步；最后4d3c446只修改overlay.dart和remote_adb_sidebar.dart两处文字显示，不包含被撤回的菜单/权限功能。已有4d3c446 both/aarch64 dispatch204回执，未监控、无构建结论。
- 本轮仅Markdown，ADR0026/D031/Baseline21、新M26—M30及记忆同步；未改原产品/无障碍/采集/输入/协议/依赖/构建实现。
- V0来源、diff、文档引用和范围复核；产品测试NOT_RUN。文档完成后commit/push到origin/main，单次Build AShell clients（both/aarch64），不监控；准确SHA及接受结果见Git/会话交付，不预写成功。
- STATE-20261016-001 / WORK-20261016-001 / CE-20261016-T001-01；[详细任务](../docs/tasks/T-2026-10-16-001-adb-docs-sync.md)。

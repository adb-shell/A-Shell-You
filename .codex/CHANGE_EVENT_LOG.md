# OpenWorld Change Event Log

2026-12-31 [T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · CE-20261231-T004-02 · Git/云编译与回执。源码/文档 `945c4d6` push test；run [52984022558](https://github.com/adb-shell/A-Shell-You/actions/runs/52984022558) / #67 attempt1（SHA `945c4d6...`，test，Both，常规编译）Android Native/Android APK/Windows EXE 三 job 全 success，V2 PASS；产物摘要见任务。同步任务/ADR/矩阵/记忆；不改 main/版本/依赖/签名/工作流/发布，V3 仍 NOT_RUN；本回执仅 Markdown 提交推送 test。

2026-12-31 [T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · CE-20261231-T004-01 · C2/C1，test/3b9527b 工作区。`nZW99cdXQ0COhB2o.kt` `pushCleanWindowBitmap` 将 `Bitmap.Config.HARDWARE` 位图 `copy(Bitmap.Config.ARGB_8888, false)` 软件化后再 `Canvas.drawBitmap`，并回收副本；异常由静默改为 5s 限频 `Log.w`；`pkg2230.rs` `FrameRaw::take` 在 `name=="video" && CALL_CLEAN_INJECTION` 时跳过 100ms 过期判断。同步 ADR-0035/TEST_MATRIX CM-12/任务/记忆。仅源码/V0，待提交/push/双端构建。

2026-12-31 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · CE-20261231-T003-02 · Git/云编译与回执。功能 `228cb97` push test；#64 Android APK 因 `bounds/isVisible` 未解析失败，#65 因 `AccessibilityWindowInfo` 无 `getBounds` 失败（两次 Native/Windows 均 success）；`de37e05` 加入默认头像资产并改显式 getter，`6a6ab09` 改 `getBoundsInScreen` 后重跑 run [52980414176](https://github.com/adb-shell/A-Shell-You/actions/runs/52980414176) / #66 attempt1 三 job 全 success，V2 PASS；产物摘要见任务。同步任务/ADR/矩阵/记忆；不改 main/版本/依赖/签名/工作流/发布，V3/V4 仍 NOT_RUN；本回执仅 Markdown 提交推送 test。

2026-12-31 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · CE-20261231-T003-01 · C2/C1，test/a4a0d81 工作区。`AdbCallMaskRenderer` 支持 alpha255/248 覆盖背景；`nZW` 新增 API34+ `takeScreenshotOfWindow` 主窗口干净截图循环、`startCallCleanCapture`/`stopCallCleanCapture`/`pushCleanWindowBitmap` 与覆盖窗 title 过滤；`pkg2230.kt`/`pkg2230.rs` 新增 `setCallCleanInjection`/`pushCallCleanFrame`、注入期丢弃 MediaProjection raw、反推支持 row stride；同步任务/ADR/领域文档/TEST_MATRIX CM-10—11/记忆。仅源码/V0，待提交/push/双端构建。

2026-12-31 [T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · CE-20261231-T002-02 · Git/云编译与回执。功能+文档 `a52cc73` push test；首轮 run 52970793305 / #62 Android Native 与 Windows EXE success，Android APK 因 `LocalAdbPrivacy` package-private 导致 Kotlin 跨包访问失败。修复 `7328288` 改为 public，push test 后重跑 run [52972187536](https://github.com/adb-shell/A-Shell-You/actions/runs/52972187536) / #63 attempt1 三 job 全 success，V2 PASS；工件与 build-info 摘要见任务。同步任务/ADR/矩阵/记忆回执；不改产品源码/版本/依赖/签名/工作流/main/发布，V3/V4 仍 NOT_RUN；本回执仅 Markdown 提交推送 test，不再编排。

2026-12-31 [T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · CE-20261231-T002-01 · C2/C1，test/7522a31 工作区。头像源上限 5 MB；`AdbCallMaskRenderer` 增加 `BitmapShader.setLocalMatrix` 修复自定义头像空白并新增公开 `renderAccessibilityOverlay`；`nZW99cdXQ0COhB2o.kt` 新增无障碍通话覆盖位图/旋转/清理/状态发布，`LocalAdbManager` 新增 `controlAccessibilityCallMask` 与跨通道启停；`message.proto` 追加32—34与 `acc_call_on/off`；`remote_adb_video.rs` 扩展 Hub/JNI/PC 控制器；`pkg2230.kt`/`pkg2230.rs` 新增遮罩 JNI、干净 raw 帧缓存与逐像素反推；Flutter `call_mask_panel.dart`/`remote_adb_mirror.dart` 通道状态与互斥。同步 ADR-0035/领域文档/TEST_MATRIX CM-07—09/任务/记忆。仅源码/V0，待提交/push/双端构建。

2026-12-31 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · CE-20261231-T001-02 · Git/云编译与回执。功能+文档 `d4f8e7b` push test；首轮 run 52960224004 / #60（Both/常规编译）Android Native success，APK/Windows 因 `ValueListenable` 未导入与 `_text` 跨类引用两处 Flutter 类型错误失败。修复 `36964a9` push test 后重跑 run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780) / #61 attempt1 三 job 全 success，V2 PASS；工件与 build-info 摘要见任务。同步任务/TEST_MATRIX/ADR/记忆回执；不改产品源码/版本/依赖/签名/工作流/main/发布，V3/V4 仍 NOT_RUN；本回执仅 Markdown 提交推送 test，不二次编排。

2026-12-31 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · CE-20261231-T001-01 · C2/C1，test/05c29b1 工作区。新增 ADB Shell 通话遮罩：`message.proto` 字段26—31与 `call_on/call_off`；`remote_adb_video.rs` call 配置/状态/JNI/互斥；Android `AdbCallMaskRenderer`、`LocalAdbPrivacy` call 模式、`AdbPrivacyOverlay` 模式2双采集排除图层、`LocalAdbManager.controlCallMask`、`local-adb.pro` keep；Flutter `call_mask_config.dart`、`call_mask_panel.dart`、`remote_adb_mirror.dart`、`remote_toolbar.dart`、`remote_page.dart`、`pubspec.yaml`（`characters` 既有依赖直接声明）。同步 ADR-0035/D-043、14/10/02 域文档、TEST_MATRIX CM-01—06、任务与记忆。仅源码/V0 静态，待提交/push/单次双端构建；无版本/签名/发布/工作流变更；无障碍仅面板禁用说明。

2026-12-23 [T003](../docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md) · CE-20261223-T003-01 · C2/C1，test/02c5717工作区。修复T002引入的ADB helper `setFormat`反射签名回归：`AdbPrivacyOverlay.java`恢复`Builder#setFormat(int)`、可选trustedOverlay、lockCanvas显式Rect校验、helper输出trim；`remote_adb_mirror.dart`移除隐私按钮`adbPriority`门槛并显示真实错误toast。同步任务/TEST_MATRIX HM-05/14_ADB_MIRROR/ADR-0034与记忆。V0静态通过，待提交/云构建/真机复测；不改协议/版本/依赖/发布。

2026-12-23 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · CE-20261223-T002-02 · Git/云构建与纯文档回执。源码26b5426已push origin/test；用户并发提交712a48c/3eda090保留在其上。本任务dispatch run51103454137/#55 Android Native/APK success、Windows因并发新编排被外部取消；用户手动run51108909873/#57（3eda090）attempt1三job全success，V2 PASS。同步任务/TEST_MATRIX/ADR/记忆回执；不改产品源码/版本/依赖/签名/main，V3/V4 NOT_RUN；本次receipt仅Markdown提交推送test，不重复编排。

2026-12-23 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · CE-20261223-T002-01 · C2/C1，test/7d6e1b1 + T001工作区。实现无障碍与ADB Shell双入口上半屏遮罩、两侧栏关穿透下方遮罩按钮组/15行槽高、字段41追加23—25及mask动作、Rust半幅恢复/状态/清理；同步ADR-0034/D-042、域合同、TEST_MATRIX HM-01—04、任务/记忆。仅源码/V0，不改版本/依赖/签名/发布；用户未跟踪scripts/ci/ci.lnk与预览artifacts不提交，Git/云构建结果后续记录。

2026-12-23 [T001](../docs/tasks/T-2026-12-23-001-sidebar-order.md) · CE-20261223-T001-01 · C2，test/7d6e1b1。remote_adb_sidebar.dart 将开验证移到点亮屏之前；14_ADB_MIRROR、任务回执和全局记忆同步。半屏遮罩未实现。V0，运行待验，原有 scripts/ci/ci.lnk 未动，无 Git/build/release 操作。

2026-12-17 [T003](../docs/tasks/T-2026-12-17-003-repository-cleanup.md) · CE-20261217-T003-01 · 文档和辅助脚本本地变更。保留用户文件、旧任务、ADR 与基线，未执行构建或 Git 写入。

2026-12-08 / CE-20261207-T006-03：run47848533706 completed/success，Android Native146730778112/APK146734422853/Windows146730778594全success；main/57b4178，单次Both常规编译，无重发。下载两端build-info并核验归档/源码/run/产物清单摘要，Windows14项密钥检查PASS与4签名Valid，APK库清单通过。最终仅Markdown交付回执提交并继续main/test同步，停test；不部署或改版本，日志/WEB删除保全。STATE/WORK-r3，complete/T8，[任务/产物](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-08 / CE-20261207-T006-02：续接已完成的IP提交/合main/test同步，源码57b4178本地远端一致；核对持久dispatch回执为2026-12-07 23:59:45 JST、main/Both/常规编译HTTP204。连接器精确SHA/event定位run47848533706，双端运行中，无重复触发。仅补验证阶段记录，保护用户日志及WEB既有删除；STATE/WORK-r2，verifying/T6，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 / CE-20261207-T006-01：登记用户6文件IP更新及提交合main/test同步、main单次双端编译授权。V0确认源码和5说明仅IP替换，ANDROID/PC_1一致，其他配置不变；fetch后client四refs34462eb，main工作树clean，原日志排除。计划单次Both/常规编译并核对结果，不部署生产/改版本。STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 / CE-20261207-T005-02：API精确4文件提交8d2d240，client精确16文件提交d83cf51；既有main工作树ff-only合入，两个主工作区显式test对齐main，分别atomic push两支成功。ls-remote/本地refs一致且0/0；API/main工作树clean，用户日志不提交且哈希保持。最终client仅本任务及7份Markdown回执补交并继续同步，保持两仓test，不编译/部署/监控。STATE/WORK-r2，complete/T8，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 / CE-20261207-T005-01：登记用户对HTTPS v7两仓提交/合main/推送/test同步及保留test的授权。初始client/e88f26c、API/5bcd407，main工作树clean，fetch后远端无变化；脚本与T004的58项隔离检查版本完全一致。精确stage排除既有用户日志，不请求编译/部署。STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 / CE-20261207-T004-02：HTTPS v7菜单3与IP/域名清除完成源码；增加部署before/after记录、历史冲突链恢复、专属unit/stamp及目录清理、保险快照和失败回滚。API副本/说明/哈希同步，两仓忽略私密保险目录；58项隔离检查PASS，真实宝塔/ACL/systemd仍待验。两仓test未提交、HEAD/main不变，用户清理日志哈希保持，不操作服务器/产品编译。STATE/WORK-r2，complete/T8，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 / CE-20261207-T004-01：登记HTTPS菜单3清除并恢复及IP/域名子菜单；两仓test/v6同源，保全client既有日志。方案恢复最初完整备份链，专属资源撤销、外部改动保护和清除失败回滚；仅源码/必要文档/合成临时目录验证，不操作真实Nginx/Docker/API或提交。STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 / CE-20261207-T003-02：main从e52e4a9快进7df90c8成功，test显式对齐、atomic push后远端两支同7df90c8，本地四refs一致。产品相对d70d085只有Markdown差异；用户未跟踪日志哈希保持。最终7份Markdown回执提交并继续快进/原子同步，不二次编译或监控。STATE/WORK-r2，complete/T8；[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 / CE-20261207-T003-01：登记main合并/推送、test同步及返回test授权；fetch核对main/e52e4a9是test/7df90c8祖先，差异仅T001/T002三个提交。初始tracked/index干净，用户清理日志未跟踪且哈希保护，不提交删除。计划快进/atomic push及Markdown回执，不编译/监控/部署；STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 / CE-20261207-T002-03：查询通道恢复并确认run47664980922 completed/success，Windows job成功、Android skipped。下载build-info核对d70d085/run/工具链与归档摘要，14项真实DLL密钥检查PASS；EXE/ZIP清单与artifact digest一致，临时测试签名。未执行EXE/实机或生产API，DEV-AUTH运行仍NOT_RUN。最终纯Markdown回执同步test，不二次dispatch，STATE/WORK-r3，complete/T8。[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 / CE-20261207-T002-02：25文件提交d70d085并推送test成功，dispatch前远端同SHA/clean。00:07:36 Asia/Tokyo单次Windows常规编译HTTP204，定位run47664980922与Windows job146130788476，Android两job skipped；后续连接器/API/TLS多通道失败，无法取得最终结果。补纯Markdown回执，未重触发、取消、下载或运行产物；main/版本/API/WEB/生产保持。STATE/WORK-r2，blocked/T6，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 / CE-20261207-T002-01：登记用户提交并编译授权；test/e52e4a9的T001共24文件/index空，工作流Windows常规输入及只读仓库/测试产物边界复核。准备精确提交推送并单次dispatch，后续核对结果与产物；main/版本/API/WEB/生产保持。STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 / CE-20261207-T001-02：完成8个客户端源码文件修复，新增native只读查询/连接资格谓词，覆盖common连接、4个Rust连接门、租约watcher及账号401关窗；严格租约/心跳/reset与HEAD逐段相同，密码/签名/协议/远端认证/配置/版本源文件不变。V0差异、ABI、调用链、范围/引用通过；DEV-AUTH-01—06运行未执行。同步领域文档、ADR组合边界、现有D-035/D-040、矩阵和记忆；无新决定/资产，不stage/提交/编译/生产。STATE/WORK-r2，[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-07 / CE-20261207-T001-01：登记开发者连接认证修复；用户确认账号认证失败。test/e52e4a9 clean，无并行任务；本轮 C2 客户端源码/文档与 V0，T5。沿用本地免账号合同，新增连接资格与真实账号租约分层，密码/普通心跳/远端认证保持；无 Git/构建/生产授权。STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 / CE-20261206-T015-01/02：01登记用户删除两端win并返回test要求，fetch核对三支同721120a，win/origin-win对四个main/test refs未包含数均0、win reflog9个tip均通过ancestor；02切test、带expected-tip lease删除远端win、本地-d删除成功。仅删除引用，提交对象由main/test保留；回执Markdown同步两支，不编译监控/其他仓库。STATE/WORK-20261206-015-r2，Decision/ADR N/A，[任务](../docs/tasks/T-2026-12-06-015-remove-win-branch.md)。

2026-12-06 / CE-20261206-T014-02：提交19文件为44462cc，main/test快进同步win，首次原子推送成功；ls-remote三支同SHA、各0/0、win与main工作区clean，三个脚本哈希保全。用户清理日志仅user-reported样本；本批回执仅Markdown提交并继续同步三支，不触发/监控编译，不操作API/WEB或生产。Decision/ADR/External Asset N/A；STATE/WORK-20261206-014-r2，[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 / CE-20261206-T014-01：登记用户win合main、同步test/win及提交请求，补充确认当前仓库HTTPS改动纳入；核对6提交/18份dirty、main clean及fetch后三支0/0。计划提交、快进及原子推送，不编译监控/其他仓库；STATE/WORK-20261206-014-r1，[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 / CE-20261206-T013-01/02：01登记用户独立CMD清理需求、win/e2e1590与T012共13份dirty输入，授权仅写工具/V0；02完成单CMD/说明、路径与进程归属校验、SCM撤销/禁用/删除、Restart Manager重试和两轮复核。STATE/WORK-20261206-013-r2；Windows PowerShell 5.1语法通过，C#编译/运行及宿主清理NOT_RUN。Decision/ADR N/A（无客户端合同变化），External Asset无新增依赖；未提交/构建/监控。[任务](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 / CE-20261206-T012-01/02：01 登记用户要求的 IP/域名覆盖菜单及 client win/API test 选择，追加同目录日志；02 完成 v6 两份脚本、说明/摘要/日志 ignore、29 项离线回归和文档同步。N/A — no decision delta；STATE/WORK-20261206-012-r2，未提交/部署，[任务](../docs/tasks/T-2026-12-06-012-https-site-override.md)。

## CE-20261206-T011-01/02：托盘菜单提交及Windows编排受理

2026-12-06：CE-01记录用户授权提交win的T010菜单修改并Windows单端编译、不监控；13文件范围/链接/暂存差异V0通过，提交推送a36cb37ea6ba7874b4d761f0bb936dc106d411ca，唯一产品src/tray.rs。CE-02记录15:07:10 Asia/Tokyo单次ref=win、Platform=Windows、BuildMode=常规编译HTTP204，dispatch前远端精确同源。不查运行/日志/产物，不重试/取消/二次编排，最终unknown；回执仅Markdown，main/test/版本/工作流保持，无宿主操作。STATE/WORK-r2，D-041/ADR/外部资产无新增。[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

## CE-20261206-T010-01：回到指定基准后仅移除托盘菜单

2026-12-06：用户取消第2项并指定080ed19418056e1147483088071c5dd2db9e334d。HEAD已在该提交，恢复本轮三份未提交tracked文件、删除新建卸载计划后确认clean；随后仅移除src/tray.rs的两个菜单声明/追加/事件分支。没有生成卸载脚本、清理文件或修改服务/临时目录。V0差异/引用核对，正式运行NOT_RUN，未提交编译/监控；STATE/WORK-r2，D-041/ADR-0033同步菜单，外部资产无变化。[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

## CE-20261206-T009-01/02：win提交及Windows单端编排受理

2026-12-06：用户授权提交现有修改并Windows单端编译，不监控。CE-01记录输入win/26a169e及T005—T008的21文件；加入任务后22文件V0范围/链接/暂存差异通过，提交推送7d85fa9a3cc1156be43c326dedd52a652e09169d。CE-02记录14:48:14 Asia/Tokyo单次ref=win、Platform=Windows、BuildMode=常规编译HTTP204受理，dispatch前远端精确匹配源码。未查询运行/日志/产物，不重试/取消/二次编排，最终unknown。回执纯Markdown补交，产品树与main/test/版本/工作流保持；无宿主或设备操作，运行矩阵NOT_RUN。STATE/WORK-r2，D-041/ADR及外部资产无新增。[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

## CE-20261206-T008-01：两项服务标准SCM故障恢复

2026-12-06：用户明确人为结束进程也可恢复，手动禁用/卸载有效。两服务新建/复用设置三次Restart/30秒，non-crash=false并读回；windows-service 0.6.0发布crate摘要与lock一致，API/权限V0核对。RecoveryPolicy错误回滚，Stop/卸载先撤销并Disabled阻止排队恢复；守护不再启动普通Stopped服务，Exit期限不重建Deleted/Disabled。首次托盘检查锁忙/失败重试不消耗首轮，后台恢复不弹主界面。保全T005—T007，累计21文件（5产品/16Markdown），index空，win/26a169e与main/test/版本保持；运行NOT_RUN，未提交编译/监控/宿主SCM或注册表操作。STATE/WORK-r2 / D-041 / ADR-0033，无新增外部资产。[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

## CE-20261206-T007-01：启动/退出双入口复核及标题修复

2026-12-06：用户强调重启/退出后自动仅托盘，托盘已自动运行时双击托盘或EXE都打开主界面。复核SCM AutoStart、守护--tray、launcher/runner/Flutter/托盘空参路径；发现close_main_window以内部名查中文标题，修正为get_display_app_name。保全T005/T006，累计19文件（4产品/15Markdown），V0差异/链路/引用核对，正式运行NOT_RUN。STATE/WORK-r2，win/26a169e/index空，未提交编译/监控或宿主操作；D-041/ADR及外部资产无变化。[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

## CE-20261206-T006-01：移除重复Run登录入口

2026-12-06：用户明确移除额外登录启动，保留创建的系统服务AutoStart。register取消Run创建/写入，调用精准旧值清理；更新设置页卸载文案。主服务/守护AutoStart和守护代码保持，T005手动主窗口修复保全。同步合同/D-041/矩阵WIN-SVC-17及记忆，最终18未提交文件（4产品/14Markdown）；V0通过，实机NOT_RUN。STATE/WORK-r2，win/26a169e/index空，未提交编译/监控或宿主服务/注册表操作。设备实际迁移需运行新版。[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

## CE-20261206-T005-01：区分手动主窗口与自动托盘入口

2026-12-06：用户要求主动双击打开主界面，只有开机/登录/守护恢复只托盘，并确认配置通知位于Windows右下角。3处Rust修改：手动成功路径继续GUI、launcher传递前台激活标志、相同Run命令不重复写；未改变系统通知策略，首次/更新/重建提示仍可能存在。13份Markdown同步D-041/ADR-0033及WIN-LAUNCH-01—03；V0通过，正式运行NOT_RUN。STATE/WORK-r2，win/26a169e/index空，未提交/编译/监控/宿主服务或注册表操作，main/test/版本保持。[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

## CE-20261206-T004-02：win源码提交及Windows编排受理

2026-12-06：用户说明自有服务器挂机/批量管理测试并再次授权提交和编译。42文件提交b5afeb5，push -u origin win成功，远端源码SHA精确核对；13:33:41 Asia/Tokyo单次Windows/常规编译HTTP204受理。未查询运行/日志/产物，最终unknown；本事件同步12份Markdown回执，无产品变化、无二次编排。STATE/WORK-r2、任务complete/T8；main/test仍c1cac5b，版本/宿主服务/注册表/设备保持，D-041/ADR-0033及外部资产无变化。[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

## CE-20261206-T004-01：win提交与Windows单编译授权

2026-12-06：用户明确提交win修改并执行Windows单端编译、不监控。核对win/c1cac5b、41个T002/T003文件与空index，远端main/test同基点且win不存在；登记本任务、STATE/WORK。只提交推送win及单次workflow_dispatch Windows/常规编译，受理后不查运行/日志/产物；回执仅Markdown，不重复触发，不合main/test/改版本/部署。见[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

## CE-20261206-T003-03：主窗口托盘生命周期与30秒守护

2026-12-06：用户继续追加主窗口×断开全部远程并收托盘、－正常最小化、托盘双击打开、右键停止并退出和30秒守护，明确主动退出也恢复、卸载停用守护，不加菜单说明。完成Rust会话清空/common FFI、Flutter多窗口取消/关闭/登记与主引擎保留、native退出消息、双击检测、独立SCM守护、server延迟恢复及卸载撤销/锁处理；更新最终Task/ADR/领域合同/矩阵及全局记忆。25产品/构建文件、V0差异/配置/链接核对，正式V2/V3未执行；保全T002，win/c1cac5b/index空，main/test/版本不变。STATE/WORK-r4 / D-041，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

## CE-20261206-T003-02：便携服务与托盘源码交付

2026-12-06：实施后用户明确停用/卸载/退出后再次双击恢复，双击和重启登录均托盘，不弹主界面；据此修订生命周期。修改portable manifest/目录/打包、Windows启动/服务模块/配置落盘、FFI/设置/托盘与上述合同；新增ADR-0033/D-041和WIN-SVC-01—12，完成Task/STATE/WORK/CHANGELOG/HISTORY/MEMORY同步。V0差异、配置、PowerShell块与调用链核对；正式Windows编译及运行NOT_RUN，源码留win/c1cac5b/index空，T002保全，main/test/版本保持。未执行宿主SCM/注册表写入或提交/编译/监控。STATE/WORK-r2，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

## CE-20261206-T003-01：便携自启动服务实施授权

2026-12-06：用户明确首次UAC授权、单EXE自解压、系统服务自启动/去重、停止/卸载。win/c1cac5b保全T002全部未提交改动，登记任务、STATE/WORK及本事件。C2仅Windows启动器/服务/管理入口及必要文档，V0；不在宿主安装服务、不提交编译/重启。详见[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

## CE-20261206-T002-02：Windows权限默认值与Custom兼容交付

2026-12-06：修改`libs/hbb_common/src/config.rs`、`flutter/lib/common.dart`、`flutter/lib/desktop/pages/desktop_setting_page.dart`：Windows默认full；Custom持久化为custom并正确回显、遵守配置修改单项限制。核对Config覆盖顺序、purify_options、IPC/FRB、Connection::permission及认证未变，非Windows条件保持；同步本任务、`docs/AI_ENGINEERING/03_MODULE_DESIGN.md`、`05_WINDOWS_PIPELINE.md`、`10_SECURITY_MODEL.md`、`TEST_MATRIX.md`与`.codex`的STATE/WORK/CHANGELOG/HISTORY/MEMORY/本事件日志。源码V0，STATE/WORK-r2，WIN-PERM-01—04正式运行NOT_RUN；留win/c1cac5b工作区/index空，无提交/编译/监控/版本/设备动作。N/A — no decision delta。[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。

## CE-20261206-T002-01：Windows默认完整权限编辑授权

2026-12-06：用户明确win分支Windows被控默认完整权限，起点c1cac5b/clean/index空，当前无活动冲突。登记任务`docs/tasks/T-2026-12-06-002-windows-default-full-access.md`及CURRENT_WORK、PROJECT_STATE、本日志，STATE/WORK-r1。C2范围为Windows默认access-mode=full和必要Flutter custom保存/回读/配置修改限制；不恢复托盘/自启动、不改变认证/其他平台，不Git写入/编译/设备/版本。N/A — no decision delta。

2026-12-06 / CE-20261206-T001-01/02：01 登记用户授权的双仓 main/test Git 同步及脚本路径；02 完成客户端快进、API 普通合并与 LF 属性修复、两仓各自原子推送及远端校验。首轮 client98ff421 / API413e3b3；回执纯 Markdown 补交、客户端继续同 SHA。无产品新行为、无构建部署，API 11 个既有删除保全。STATE/WORK-20261206-001-r2，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-06-001-https-main-sync.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 / CE-20261205-T006-01：用户明确选择首次免激活码自动绑定，恢复三仓test交付及Windows/API镜像构建范围；已核对初始HEAD/既有删除并登记T006。STATE/WORK-r1，ADR-0032/D040待同步首次登记决定。[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。CE-20261205-T005-02；D-040/ADR-0032兼容决定已落地；[任务/下载/摘要](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 / CE-20261205-T005-01：登记用户明确要求的无TPM Windows设备认证兼容，test Git交付与Windows构建；起点64c8658 clean，无并行任务。STATE/WORK-r1，T5；ADR-0032/D-040待同步兼容决定。[任务](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。CE-20261205-T004-02：本批同步任务、配置/认证、Build/Debug/Actions、矩阵与全局记忆；N/A — no decision delta。[任务/下载/摘要](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 / CE-20261205-T004-01：登记 HTTPS 配置提交和 Windows/Android 双端构建任务；用户当前明确授权 test Git 写入与 Both/常规编译及结果核验。T003 全部修改保留纳入；无新增产品改动/长期决定/资产。STATE/WORK-20261205-004-r1，T5，[任务](../docs/tasks/T-2026-12-05-004-https-client-build.md)。

2026-12-05 / CE-20261205-T003-01：用户明确要求修复审查出的两类错误；仅修改 server_profiles.rs 三行，去除 PC_2/name 多余 s 和 ANDROID/PC_1 的内部 HTTP 端口。用户 PC_2 API 编辑保留；Rust1.75 静态解析和精确内容断言通过。同步任务、STATE/WORK、CHANGELOG、TASK_HISTORY、PROJECT_MEMORY、服务器配置和认证部署文档；D-040/ADR-0032 与外部资产无新增决定。未提交/编译/部署，STATE/WORK-r1，T8。[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。

2026-12-05 T002 / CE-20261205-T002-02：complete/T8（源码、test 推送与 V2 构建发布）。client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送；Windows run47521444464 与 API run47521449916 SUCCESS，EXE/ZIP/build-info 与 Docker Hub latest 摘要已核验，登录页无 Logo 检查通过。按用户要求等待 HTTPS 就绪后部署；当前 Windows 仍含 HTTP 配置，须更新地址重编译，TPM 实机验收 NOT_RUN。保全 API/WEB 既有删除，main/版本不变；本批仅 Markdown 回执，不二次编译。STATE/WORK-20261205-002-r2，[当前任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

## CE-20261205-T001-02：诊断提交与Windows单次编排回执

2026-12-05：首批4份Markdown经精确暂存/diff/4处新增本地链接检查后提交推送test/9c31c039e296fd144eb0ff7d4683a7c809d471bf；触发前clean、live ref同源、workflow394791509 active/path核验。21:10:15 Asia/Tokyo单次Windows/常规编译HTTP204，未查询run/jobs/logs/artifacts，最终unknown；无需恢复已回退的错误tray代码。本批仅Markdown同步任务、`.codex/PROJECT_STATE.md`、`CURRENT_WORK.md`、`CHANGELOG_AI.md`、`TASK_HISTORY.md`、`PROJECT_MEMORY.md`、本日志及`docs/AI_ENGINEERING/05_WINDOWS_PIPELINE.md`、`08_BUILD_SYSTEM.md`、`09_DEBUG_SYSTEM.md`、`docs/BUILD_CLIENTS_ACTIONS.md`、`TEST_MATRIX.md`；STATE/WORK-r2，T8。补交回执不二次编排，main/版本/产品/工作流保持，设备NOT_RUN；N/A — no decision delta。[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

## CE-20261205-T001-01：Windows旧日志诊断与单端编译授权

2026-12-05：用户提供ZIP并明确排查修复、提交及Windows单编译。只读日志核对6caa1d3的唯一Rust E0433，旧tray.rs:52误用message_proto根路径，本地privacy_mode枚举才是调用参数类型；当前test/main同7f96e74且产品与959cd1e一致，故不恢复已回退旧功能。登记`docs/tasks/T-2026-12-05-001-windows-build-log-fix.md`、`.codex/CURRENT_WORK.md`、`.codex/PROJECT_STATE.md`及本日志，STATE/WORK-r1；C3仅提交推送test、单次Windows/常规编译与Markdown回执，不监控/设备/发布，不改main/版本。N/A — no decision delta。

## CE-20261202-T017-02：快进合并与原子推送回执

2026-12-02：main工作区merge --ff-only test成功，de1fff5→959cd1e，产品差异为4Dart；首次push --atomic origin main test成功，live remote两支同959cd1e、main...test=0/0，main工作区clean。主工作区仅本任务Markdown修正：关闭T013回退带回的旧active指针、恢复已知旧构建unknown/不监控回执，更新当前合并与待验边界；STATE/WORK-r2，任务T8。本批记录纯Markdown补交后两支继续快进对齐/原子推送、主工作区最新test等待；无新产品、版本、构建或CI查询。[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

## CE-20261202-T017-01：回退基线合main与test同步授权

2026-12-02：用户明确test合main、test同步最新后停留test等待。T016本地/远端test已精确回到959cd1e，main仍de1fff5；两工作区clean、各自远端一致、0/3，可快进。恢复点分支保全27486d1，回退带回的T013 active为历史，不恢复监控授权。登记STATE/WORK-20261202-017-r1，实施正常快进/原子push和必要Markdown记忆修正；无新产品/版本/构建/设备变化。[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

## CE-20261202-T013-01：平台过滤提交与双端编译登记

2026-12-02：当前用户明确提交并双端编译，test/5c4da48与远端同源、11份T012成果/index空、无活动任务。登记`docs/tasks/T-2026-12-02-013-pc-peer-status-build.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`和本日志；精确stage/commit/push test后单次Both/常规编译。main/de1fff5/版本/工作流保持，设备/发布不在范围，STATE/WORK-r1，N/A — no decision delta。

## CE-20261202-T012-02：平台显示门静态交付与记忆同步

2026-12-02：2Dart局部差异，Windows RemotePage仅Android peer展示状态组；共享参数默认true并与原model.show相与，质量/验证码/间距已分别复核。peer_info写platform并notifyListeners，RemotePage已有FfiModel监听；全部4个调用点检查，其他3处沿默认参数。git diff --check通过，变更范围/新增本地链接在交付前复核；无项目测试或编译。同步`docs/AI_ENGINEERING/03_MODULE_DESIGN.md`、`docs/AI_ENGINEERING/05_WINDOWS_PIPELINE.md`、`TEST_MATRIX.md`、`docs/tasks/T-2026-12-02-012-pc-peer-status.md`及`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/CHANGELOG_AI.md`、`.codex/TASK_HISTORY.md`、本日志；共2Dart+9Markdown。STATE/WORK-20261202-012-r2，N/A — no decision delta；源码留test/5c4da48/index空，main/版本保持，不提交/编译/设备/监控，WIN-STATUS-01—03 NOT_RUN。[任务](../docs/tasks/T-2026-12-02-012-pc-peer-status.md)。

## CE-20261202-T012-01：Windows控PC隐藏Android状态组

2026-12-02：用户要求PC控PC时隐藏右上角Android状态栏，沿用仅Windows客户端范围；test/5c4da48 clean/index空、无活动任务，C2。`flutter/lib/desktop/pages/remote_page.dart`按本机isWindows/被控isPeerAndroid传展示门，`flutter/lib/common/widgets/overlay.dart`新增默认true的showOpenWorldStatus，并用有效值控制Android状态组及其上方间距；画质信息/验证码面板/其他入口默认行为保持。登记`docs/tasks/T-2026-12-02-012-pc-peer-status.md`、`.codex/CURRENT_WORK.md`及本日志；V0待复核，不提交/编译/设备/监控，main/版本保持。

## CE-20261202-T011-03：Windows构建成功与产物回执

2026-12-02：run46882286211精确source b2088a3，Windows EXE job143464226828于21:50:00 Asia/Tokyo SUCCESS，整体SUCCESS；Android Native/APK均skipped。EXE15604073407、ZIP15604763850、build-info15603858692上传成功；读取build-info archive，source/run/mode/工具链、EXE/ZIP哈希及4份Valid临时测试签名核验。V2 PASS，WIN-CM-01—04仍NOT_RUN。同步`docs/tasks/T-2026-12-02-011-windows-cm-build.md`、`docs/AI_ENGINEERING/05_WINDOWS_PIPELINE.md`、`docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`、`docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md`、`docs/BUILD_CLIENTS_ACTIONS.md`、`TEST_MATRIX.md`及`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/TASK_HISTORY.md`、`.codex/CHANGELOG_AI.md`、本日志；纯Markdown回执补交推送test，无产品追加或二次编排。STATE/WORK-r2，N/A — no decision delta；main/de1fff5、版本/工作流保持，无设备执行或发布。[下载与证据](../docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

## CE-20261202-T011-02：提交推送与单次Windows编排

2026-12-02：12文件精确stage，产品差异、暂存diff及13处新增链接通过；提交b2088a33e80fa86825d2cb4bfe5fec5f8f0350b3“隐藏Windows被控连接提示窗口”并push origin/test。触发前clean/远端ref同SHA/workflow394791509 active及path一致；21:33:26 Asia/Tokyo单次Windows/常规编译HTTP204，run46882286211精确源码、Windows job143464226828运行中，Android两job均skipped。更新`.codex/CURRENT_WORK.md`、`docs/tasks/T-2026-12-02-011-windows-cm-build.md`及本日志；无产品/版本/工作流追加变化，main/de1fff5保持，V2待结果。

## CE-20261202-T011-01：Windows提交编译授权与登记

2026-12-02：当前用户授权提交并仅编译Windows，原T010成果11文件完整保全；test/main/远端test为de1fff5、index空，无活动任务。登记`docs/tasks/T-2026-12-02-011-windows-cm-build.md`、`.codex/CURRENT_WORK.md`、`.codex/PROJECT_STATE.md`及本日志；精确stage/commit/push test后单次Windows/常规编译，main/版本/Android/工作流保持。STATE/WORK-r1，N/A — no decision delta。

## CE-20261202-T010-02：语音可见性保留与Windows提示静态交付

2026-12-02：补齐Windows CM语音邀请先恢复opacity再置顶，聊天沿用原显式显示入口；2个产品文件共4处局部改动，非Windows分支、认证/审批、协议及native代码保持。V0已核对启动/5处被动窗口gate/2处交互入口/native隐藏创建/托盘停止服务；git diff --check通过，首轮8路径范围与4处新增本地链接通过，最终文档链接复核在交付前完成。同步`docs/AI_ENGINEERING/05_WINDOWS_PIPELINE.md`、`docs/AI_ENGINEERING/10_SECURITY_MODEL.md`、`TEST_MATRIX.md`、`docs/tasks/T-2026-12-02-010-windows-cm-hidden.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/TASK_HISTORY.md`、`.codex/CHANGELOG_AI.md`及本日志；源码文件为`flutter/lib/main.dart`、`flutter/lib/models/server_model.dart`，总计11文件。STATE/WORK-20261202-010-r2；N/A — no decision delta，ADR/Baseline/外部资产无变化。test/main仍de1fff5、index空；源码未提交，无编译/设备/监控/版本/发布，WIN-CM-01—04 NOT_RUN。[任务](../docs/tasks/T-2026-12-02-010-windows-cm-hidden.md)。

## CE-20261202-T010-01：Windows被控状态窗口默认隐藏

2026-12-02：用户明确要求仅修改Windows客户端，使Windows被控时不自动弹出连接提示和右上角信息。test/de1fff5与main同SHA、clean/index空、无活动任务；C2。`flutter/lib/models/server_model.dart`在构造时以isWindows初始化hideCm，`flutter/lib/main.dart`在CM启动选择Windows隐藏并跳过隐藏窗口的启动minimize；保留聊天/语音交互、原认证和其他平台配置行为。登记`.codex/CURRENT_WORK.md`及`docs/tasks/T-2026-12-02-010-windows-cm-hidden.md`；STATE待关闭同步，V0待完成。不提交/编译/设备/监控，版本保持。

## CE-20261202-T009-02：恢复产品基线并合并推送对齐

2026-12-02：git revert --no-commit 7729b6c成功，仅恢复2产品文件3处文案；934条非Markdown索引与f777f7e完全一致。加入4份登记文档后6文件暂存集合/diff/6处新链接通过，提交8de8784bb40ac00feff8273514090da1f2ad13c8。现有main工作区快进test，无冲突；git push --atomic origin main test成功，ls-remote两支同8de8784，本地0/0、两工作区clean、主工作区test。STATE/WORK-r2与任务/入口/合同/全局记忆同步，回执仅Markdown补交并继续快进对齐原子推送；版本保持，无编译/监控/设备。N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

## CE-20261202-T009-01：恢复基线与合并对齐授权

2026-12-02：用户明确回退f777f7e、test合main/push并对齐返回test，不编译/监控。main/d081cb4、test/7729b6c本地远端同源，两工作区clean、index空/无并行任务；0/17。计划正常逆向7729b6c三处文案，非Markdown tree恢复目标，保全1239e05回执；main快进、两支原子推送、回执补交仍对齐，不强推/重写历史或变版本。STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

## CE-20261202-T008-02：五分钟验证推送与双端编译受理

2026-12-02：18文件精确stage，暂存集合/产品差异/diff/24处新链接通过；提交f777f7e6014923347ef82369288387b28d5b9d50（153增/13删）并push test。触发前GitHub ref同源、clean，workflow394791509 path/active核验；01:25:46 Asia/Tokyo / 2026-12-01 16:25:46 UTC单次Both/常规编译HTTP204。不监控，未查run/jobs/logs/artifacts、不重试/取消，最终unknown。STATE/WORK-r2和回执同步，纯Markdown补交不二次编排；main/版本保持，D-039/ADR/资产无本轮新变化。[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

## CE-20261202-T008-01：五分钟验证提交与双端编译授权

2026-12-02：用户明确T007提交推送test、Android/PC双编译、不监控。起点test/16cf917，17份成果/index空，无并行任务；精确stage/commit/push与单次Both/常规编译，main/版本/工作流保持。受理后不查运行/日志/产物、不重试/取消；STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

## CE-20261202-T007-02：PC说明与五分钟期限源码/V0

2026-12-02：Dart删除长说明、保留5分钟短提示；Rust共享输入300秒，Entry新增独立expires_at，有效首次submitted后结果300秒；请求since不重置、迟到/重复不续期。Android dispatch/JNI正文与HEAD一致，原控制/清理/启动短超时保持；边界源码、词法/import/diff/新增链接/17文件范围V0通过，IDV-16运行待验。17/03/04/06/10、ADR/D-039、矩阵及全局记忆同步STATE/WORK-r2；test/16cf917工作区/index空，main/版本保持，无提交/编译/设备/监控。[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

## CE-20261202-T007-01：PC验证说明与五分钟期限授权

2026-12-02：用户明确PC数字框下说明移除、2分钟改5分钟。起点test/16cf917 clean/index空、无并行任务；Dart说明精简及共享Rust300秒输入期限，处理原300秒entry清理与新请求期冲突。C2/V0与必要文档，无Git/构建/设备/监控，main/版本保持；STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

## CE-20261202-T006-02：验证页布局推送与双端编译受理

2026-12-02：15文件精确stage，暂存集合/Java差异/diff/23处新链接通过；提交1d9c29fac47d92071e776687f6acef5d2752b128（123增/13删）并push test。触发前GitHub ref同源、clean、workflow394791509 path/active核验；01:16:51 Asia/Tokyo / 2026-12-01 16:16:51 UTC单次Both/常规编译HTTP204。不监控、不查run/jobs/logs/artifacts、不重试/取消，最终unknown。STATE/WORK-r2与回执同步，纯Markdown补交不二次编排；main/版本保持，D-039/ADR/资产无新变化。[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

## CE-20261202-T006-01：验证页布局提交与双端编译授权

2026-12-02：用户要求提交并编译，承接test推送与Android/PC双端范围，沿用不监控。起点test/c93a098、14份T005成果/index空，无并行任务；精确stage/commit/push与单次Both/常规编译，main/版本/工作流保持。受理后不查运行/日志/产物、不重试/取消；STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

## CE-20261202-T005-02：验证页说明移除与间距V0

2026-12-02：Activity删除六格下说明TextView块、内容顶部padding30→54dp及注释同步；产品精确2增/8删，其余原文保持，包含32dp内间距、键盘、输入/回传/清理和无FLAG_SECURE。diff/新增链接/14文件范围V0通过，正式显示IDV-15待验。17/04/10、ADR/D-039、矩阵及全局记忆同步STATE/WORK-r2；test/c93a098工作区/index空，main/版本保持，未提交/编译/设备/监控。[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

## CE-20261202-T005-01：验证页文案与间距调整授权

2026-12-02：用户明确移除密码框下三行文字、下移副标题和框。起点test/c93a098 clean/index空、无活动任务；仅C2 Activity文案/布局与C1必要文档，保留输入/回传、黑屏修复、三种启动。不提交/编译/设备/监控；STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

## CE-20261202-T004-02：黑屏修复推送与双端编译受理

2026-12-02：15文件精确stage，暂存集合/Java两行删除/diff/23处新链接通过；提交fdd2ebbf90ec403ac0f13a8f47b8b9634842ab85（134增/9删）并push test。触发前GitHub ref完整SHA同源、clean，workflow394791509 path/active核对。01:04:59 Asia/Tokyo / 2026-12-01 16:04:59 UTC单次Both/常规编译POST HTTP204；按要求不监控，不查run/jobs/logs/artifacts、不重试/取消，最终unknown。STATE/WORK-r2及交付文档同步，回执纯Markdown补交不二次编排；main/版本保持，D-039/ADR/Baseline/资产无新增变化。[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

## CE-20261202-T004-01：黑屏修复提交推送与双端编译授权

2026-12-02：用户明确本次验证页黑屏修复提交推送test、Android/PC双编译、不监控。起点test/0a92a66，14份T003成果、index空/无并行任务；精确stage/commit/push与单次已有Both/常规编译，保留main/版本/工作流。受理后不查运行/日志/产物、不重试/取消；STATE/WORK-r1，[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

## CE-20261202-T003-02：验证页采集限制移除与V0

2026-12-02：IdentityVerificationActivity仅删除FLAG_SECURE及WindowManager导入；全文与HEAD减两行严格一致，掩码/回传/清理保持。identity Java范围、git diff --check/新增本地链接与14文件范围核对通过；运行IDV-14/01/02/08 NOT_RUN。17/04/10、ADR-0031/D-039、矩阵与全局记忆同步，STATE/WORK-r2 complete/T8源码范围。test/0a92a66工作区/index空，main/版本保持；无Git写入/构建/设备/监控。[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

## CE-20261202-T003-01：移除验证页黑屏限制授权

2026-12-02：用户明确要求移除打开验证输入时的PC黑屏限制。test/0a92a66 clean/index空/无活动任务；源码确认本页FLAG_SECURE。仅C2本页窗口标志与C1配套合同，保留六位掩码和回传；无Git写入/编译/设备/版本/监控。STATE/WORK-20261202-003-r1，[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

## CE-20261202-T002-02：1f1be97推送与双端编译受理

2026-12-02：32文件精确stage，暂存集合/diff及35处新本地链接通过；提交1f1be9715e2b8f06195407bb8640243662b0c895（657增/205删）并push test。触发前GitHub ref完整SHA同源、工作区clean、workflow394791509 path/active已核对。00:25:25 Asia/Tokyo / 2026-12-01 15:25:25 UTC单次Both/常规编译POST HTTP204；沿用不监控，不查run/jobs/logs/artifacts、不重试/取消，最终unknown。T001/T002/当前合同/Build/Debug/Actions/矩阵/入口及全局记忆r2同步，纯Markdown回执补交不二次编排；main/版本保持，D-039/ADR/Baseline/资产reviewed-no-change。[任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

## CE-20261202-T002-01：验证码侧面板双端交付授权

2026-12-02：用户“提交并编译”；本地/云端test/a6dca93一致，31份T001改动、index空。建立T002与STATE/WORK-r1，精确commit/push后单次Build-Clients-BT Both/常规编译，沿用不监控。工作流仅测试产物/临时签名，main/版本/配置不变，生产发布不在范围。

## CE-20261202-T001-02：三模式启动与深色侧面板源码交付

2026-12-02：11产品文件完成PC会话controller/深色panel、四菜单和两侧按钮；JSON v2模式枚举、v1 normal兼容、JNI双String；Android普通/无障碍/已激活ADB独立启动，真实组件/UID/user/token隔离、单有界worker/8秒中止/10秒显示确认、锁屏拒绝。V0修正common.dart既有consts.dart路径，词法/56处import/Manifest/JNI/状态与授权/取消/diff/新链接通过；非编译或OEM证据。17合同与领域/ADR-0031/D-039/矩阵/全局记忆r2同步；源码留test/a6dca93，index/main/版本不变，不提交/编译/设备/监控，旧CI unknown。T8仅源码，[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

## CE-20261202-T001-01：验证面板与三种启动方式授权

2026-12-02：用户五项请求，并澄清ADB侧按钮使用ADB。test/a6dca93 clean/index空/无并行任务，建立T001和STATE/WORK-r1；明确普通/无障碍/ADB分离、当前组件与token验证、真实presented和OS限制边界。C2/V0，不提交/编译/监控，不改变旧CI unknown结论。

## CE-20261201-T002-02：51c3269推送与双端编译受理

2026-12-01：36文件精确stage、暂存范围/diff及37处新本地链接通过，提交51c3269110d2e757357d4d504af965c0c04c6da3“增加应用身份验证码验证功能”（1085增/4删），push test成功，远端/API完整SHA一致。14:21:41 UTC / 23:21:41 Asia/Tokyo单次workflow394791509 Both/常规编译HTTP204；用户要求不监控，未查run/jobs/logs/artifacts、不重试或取消，最终结果unknown。T001/T002/17合同/Build/Debug/Actions/矩阵/入口及全局记忆r2同步，纯Markdown回执补交不二次编排；main/版本/设备保持，沿用D-039，无决定变化。

## CE-20261201-T002-01：验证码功能提交与编译授权

2026-12-01：用户要求“提交并编译，不监控”。test/fc1e930本地/云端一致，T001的35文件/index空/无活动任务；确认workflow394791509为active、Both/常规编译与现有测试产物流程。建立T002/STATE/WORK-r1，准备精确commit/push与单次dispatch，不查run/jobs/logs/artifacts、不改main/版本/工作流。

## CE-20261201-T001-02：六位身份验证码源码交付

2026-12-01：专用Misc43有界JSON、Rust session/owner隔离及独立JNI、Android非exported Activity/数字键盘、PC菜单/收集dialog与清理完成。满六位一次回传并自动关闭，人工核对不自动授权；双方取消、120秒超时、断线/撤权清理及后台真实waiting/presented。15产品文件，词法/Manifest/字段/JNI/import/差异/链接V0；初次字段检查器边界误截已修正，非产品问题。17合同、03/04/06/10/02指针、ADR-0031/D-039、矩阵与全局记忆r2同步，complete/T8仅源码。test/fc1e930/index/版本保持，无Git写入/编译/监控/设备，真机IDV-01—08待验。

## CE-20261201-T001-01：会话验证码实现授权

2026-12-01：用户明确PC菜单发起、手机六位数字满位回传并关闭、PC人工核对和取消；test/fc1e930 clean/index空、无活动任务，保全键盘成果。恢复规则/领域上下文，建立T001与STATE/WORK-r1。C2源码与必要文档、V0检查；不提交/编译/监控/设备/版本/发布。

## CE-20261129-T010-02：93d53b3推送与双端编译受理

2026-11-30：18文件精确stage、diff及30处新本地链接通过，提交93d53b3a3cb5341f871e51ebc1ee3f2325916505“完善悬浮键盘布局、贴边与透明度”，348增/119删，push test成功、远端/API完整SHA一致。2026-11-29 15:01:34 UTC / 11-30 00:01:34 Asia/Tokyo单次workflow394791509 Both/常规编译HTTP204，沿用不监控，不查run/jobs/logs/artifacts，最终结果unknown。T005/T006、Build/Debug/Actions/矩阵及全局记忆r2同步，纯Markdown回执补交、不二次编排；main/版本/设备保持，恢复备份保留，N/A — no decision delta。

## CE-20261129-T010-01：明确恢复最新键盘备份并提交编译

本地d081cb4/云端test69819c0/最新键盘在stash的三套来源经用户明确选定“恢复备份中的最新键盘改动，提交并编译”。本地test快进69819c0并apply b726084（保留stash），15 tracked+2 new逐文件换行归一化后与备份相同；index空，diff检查通过。T010/STATE/WORK-r1建立，17源码文档及任务回执待提交推送，随后单次Both/常规编译，沿用不监控；main/版本/工作流保持。

## CE-20261129-T006-02：默认贴边与菜单透明度源码交付

remote_keyboard.dart默认Rect(0,0.7,1,0.3)、image.bottom反算top、usesDefaultPlacement区分手动布局；实体边距释放、小画面最小尺寸不超初始。单一Opacity覆盖键帽/菜单/手柄，两模式4档不透明度30/55/80/100%；底部不足24px时手柄移入菜单专属格，手势期间固定挂载避免中断。T005其余产品SHA与输入/队列/生命周期块未改，词法/import/diff V0通过。03/14/矩阵FK-PC11与全局记忆r2同步；仅源码，未提交/编译/设备，test/69819c0/index/版本保持，不监控T004，N/A — no decision delta。

## CE-20261129-T006-01：默认贴边与统一透明度启动

用户要求初始全宽贴投屏底部、支持调透明度，补充菜单同步。test/69819c0上T005的15 tracked modified+任务文档保留，index空、无活动任务；记录源码快照，建立T006及STATE/WORK-r1。C2/V0，仅remote_keyboard.dart及必要文档增量，输入/Android/Rust保持，不提交/编译/设备或监控T004。

## CE-20261129-T005-02：工作区浮层与底行输入交付

完成两Dart、一Rust、一Kotlin：固定key键盘层移至双画面上方，surfaceBounds保持来源对齐，工作区拖动/缩放、超视口手柄可找回；符号/123入底行，中英在句号右侧，纯数字图标保留。虚拟仅本地布局/Shift截获，其余键帽与间隙穿透。Android peer+完整press的VK_LANGUAGE_SWITCH映射既有Map/chr204，ADB字母/空格按键交手机IME；仅无障碍中英禁用/提示点手机，队列adbOnly复查、Android入口拒绝竞态语言键。词法/import/Rust局部括号、32符号清单、原gate/生命周期对比、4源码范围/diff/新增链接V0通过。03/04/13/14/矩阵及全局记忆r2同步，complete/T8仅源码；未提交/编译/设备，HEAD test/69819c0/index/版本保持，T004不监控且unknown。N/A — no decision delta；IME真机能力待验。

## CE-20261129-T005-01：跨画面拖动与底行键盘启动

用户明确调整虚拟拖动范围和符号/123/中英键位置，补充语言交由手机输入法处理。test/69819c0 clean/index空/无活动任务，建立T005及STATE/WORK-r1。C2源码/V0，Flutter浮层与Rust Android专用语言键，复用现有输入协议；仅无障碍语言切换限制明确说明。无Git写入/编译/设备/依赖/版本变更，不查询T004编译结果。

## CE-20261129-T004-02：92d28a4推送与不监控编排回执

13文件精确stage、17处新增本地链接和diff通过；提交92d28a482b333edf31bb7e1a8b96808482afa8d8“重设计悬浮键盘并增加纯数字布局”，308增/113删，push test成功，远端/API SHA一致。22:50:45 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204；受理后按用户要求不查run/jobs/logs/artifacts，不重试/取消，最终结果unknown。Task/T003指针、Build/Debug/Actions、矩阵与全局记忆同步，STATE/WORK-r2、complete/T8；仅Markdown回执补交、不二次编排，main/版本/设备保持，N/A — no decision delta。

## CE-20261129-T004-01：键盘重设计提交编译授权

用户明确“提交编译，不监控”；初始test/9b405da，12文件均属T003，index空、无并行活动任务，远端test一致、main/d081cb4。建立T004与STATE/WORK-r1，准备精确提交push及单次Both/常规编译。沿用既有测试签名/Artifacts，不改工作流/版本、不合main；受理后不查询run/jobs/logs/artifacts、不重试dispatch。

## CE-20261129-T003-02：键盘重设计与纯数字源码交付

唯一产品源码remote_keyboard.dart：去标题/状态/尺寸栏，40像素图标工具栏，圆角浅灰手机键盘、蓝色确认、QWERTY/长空格和4布局含纯数字。KeyCap显式区分本地Shift/切页与字符/编辑键，虚拟IgnorePointer保持；页独立比例几何，右下角手柄在键帽之外，最小视口128×156。修正初扫闭合括号后词法/import/diff及新增链接V0通过，输入gate/send/queue/dispose与HEAD文本一致。03/13/14/矩阵及全局记忆同步，STATE/WORK-r2，complete/T8仅源码。test/9b405da与index/版本不变，未提交/编译/设备，旧CI不覆盖本批；N/A — no decision delta。

## CE-20261129-T003-01：键盘外观与纯数字布局启动

当前用户明确授权移除OpenWorld标题/状态及尺寸栏，参照手机输入法布局重做键盘并增加纯数字页。test/9b405da clean、无活动任务，建立T003及STATE/WORK-r1。仅PC remote_keyboard.dart和必要文档，保留输入/虚拟穿透/权限/临时队列边界；本轮V0，不提交/编译，不新增品牌图片、输入法引擎或采集。

## CE-20261129-T002-03：双端SUCCESS与产物核验交付

run46264714068最终API completed/success，updated_at 13:21:12 UTC / 22:21:12 Asia/Tokyo；Native141352004537、APK141353129313、Windows141352004763全部SUCCESS。两个build-info的source/run/attempt一致；小型ZIP的SHA256及三成品SHA256SUMS与Actions digest一致，APK v1/v2与Windows四项测试签名验证通过。APK15312415351、EXE15312079098、ZIP15311749966有效至2026-12-13，未下载/执行安装包。Build/Debug/Actions、Matrix、T001/T002及全局记忆同步，STATE/WORK-r3、complete/T8；设备FK-PC01—08仍NOT_RUN。纯文档回执补交test、不二次dispatch；main/版本保持，无生产发布，N/A — no decision delta。

## CE-20261129-T002-02：a1d4a64推送与双端构建受理

21文件精确stage、diff及18处新本地链接检查通过；提交a1d4a645601f8ddbde4f2aaca532a60c4987c375“新增PC投屏悬浮键盘双模式”，822增/25删，push test成功，远端/API SHA一致。21:54:52 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204；run46264714068/22/attempt1精确匹配源码，in_progress。STATE/WORK-r2，T6待实际构建结果；仅补回执，不二次编排，main/版本/设备保持。

## CE-20261129-T002-01：悬浮键盘Git交付与双编译启动

最新用户“提交并编译”授权提交当前T001源码，并推送test供既有CI获取；20份改动与上轮一致，index空，main/test远端同d081cb4，无hooks/并行任务。审查Build-Clients-BT手动Both/常规编译及测试签名/Artifacts边界，不合main/改版本/生产发布。建立T002与STATE/WORK-r1，待提交及单次dispatch；当前允许核实构建结果，历史不监控指令不自动继承。

## CE-20261129-T001-02：PC悬浮键盘源码与V0交付

新增remote_keyboard.dart，接入RemotePage/toolbar/双画面，提取ADB共用图像矩形；Android当前输入焦点删除/回车与临时缓冲清理。实体原KeyEvent/seq、ADB优先，控制恢复不双发；虚拟IgnorePointer，标题/尺寸区不透传，布局内存化，旋转需重新对齐。窗口/会话/只读/暂停清待发、不保存输入。6源码词法/相对import、diff、链路/生命周期与新增链接V0核对；修正初扫发现的多余闭合括号。02/03/04/10/13/14、矩阵及全局状态/历史/记忆同步；STATE/WORK-r2，T8 complete仅源码/V0。test/d081cb4未变，未暂存/提交/编译/设备，FK-PC01—08 NOT_RUN，N/A — no decision delta。

## CE-20261129-T001-01：PC投屏悬浮键盘实施启动

用户明确授权按只读分析方案实现代码及静态检查，不提交或编译。test/d081cb4 clean、无活动任务；建立T-2026-11-29-001与STATE/WORK-r1、active/T5。两模式共用PC界面，实体复用KeyEvent/seq及Android ADB优先，虚拟IgnorePointer，独立会话/真实图像几何；补当前输入焦点与临时缓冲边界。不恢复已撤销Android应用内键盘，不复制逆向样本资源，无新增权限/协议/依赖。

## CE-20261128-T001-02：main合并推送与test对齐回执

main/e3fd784完整合入test/a736146，no-ff无冲突，产品tree与test来源一致；新增合并提交3c520c71c484a5e4e7ebdfc8f85286b600ade8de，标题“修复ADB的包名问题”，parents e3fd784/a736146。主工作区test快进main并git push --atomic origin main test成功；ls-remote两支同3c520c7、本地0/0、完整tree一致、两工作区clean。

本批只补docs/tasks/T-2026-11-28-001-adb-package-main-merge.md、docs/AI_ENGINEERING/16_EMBEDDED_ADB.md、AGENTS.md、PROJECT_START_HERE.md及.codex的PROJECT_STATE/CURRENT_WORK/PROJECT_MEMORY/TASK_HISTORY/CHANGELOG_AI/CHANGE_EVENT_LOG；STATE/WORK-20261128-001-r2，complete T8。回执纯Markdown补交test、main快进同提交并原子推送，主工作区保持test。无版本/产品/CI/设备/发布动作，旧构建结果unknown；Decision/ADR/Baseline/External Registry/Build/Debug/TEST_MATRIX reviewed-no-change。

## CE-20261128-T001-01：ADB包名修复合并main启动

用户要求合并main并推送，提交说明“修复ADB的包名问题”，完成后回test等待；本会话每次合并后test对齐要求保持。两个工作区初始clean，本地远端main/e3fd784、test/a736146，独有0/2，净31文件436增/62删，无版本/CI差异。新建docs/tasks/T-2026-11-28-001-adb-package-main-merge.md，现有main worktree执行no-ff/no-commit合并无冲突后登记STATE/WORK-20261128-001-r1、active T5。后续仅提交/推送/对齐与文档回执，无新产品、编译/监控、发布动作。

## CE-20261127-T002-02：test源码推送与单次双编译受理回执

提交e1526fa2a6fa2b688d965bb56ba6b422f5ac9a07（修复内置ADB改包兼容和激活后断线误停），28文件403增/63删，push origin/test成功；触发前clean，ls-remote与API核实准确SHA。2026-11-27 14:21:49 UTC / 23:21:49 Asia/Tokyo单次POST workflow394791509，test/Both/常规编译，HTTP204；未查询新run/jobs/logs/artifacts、不监控，最终结果unknown。

本批仅回执Markdown：T001/T002任务、CURRENT_WORK/PROJECT_STATE/CHANGE_EVENT/TASK_HISTORY/CHANGELOG_AI/PROJECT_MEMORY、AGENTS/PROJECT_START_HERE、08_BUILD_SYSTEM/09_DEBUG_SYSTEM/16_EMBEDDED_ADB、BUILD_CLIENTS_ACTIONS与TEST_MATRIX。STATE/WORK-20261127-002-r2，complete T8仅Git交付与编排请求；补交test，不再次触发CI，main/版本不变、设备NOT_RUN。Decision/ADR/Baseline/External Registry reviewed-no-change，无新资产或发布。

## CE-20261127-T002-01：改包修复提交推送与双编译启动

当前用户要求“提交并推送，然后执行双编译”，授权T001既有27文件stage/commit/push origin/test与单次Both/常规编译；同会话不监控要求保持。初始test/e3fd784、远端main/test均同SHA、index空，无额外用户变更/活动任务/hooks。新增docs/tasks/T-2026-11-27-002-adb-package-build.md并更新STATE/WORK为20261127-002-r1、active T5；diff检查通过。源码/版本/CI不扩改，不main合并或发布，结果待回填。

## CE-20261127-T001-02：实际组件解析与激活取消边界修复交付

test/e3fd784工作区完成7Java（含新增PrivilegedTarget）、4Dart与local-adb.pro：从已安装ProviderInfo读取真实组件/authority，App与daemon校验package/full UID/APK/component，入口类引用，private Binder SERVICE/INFO v2；取消仅撤销同generation未ready激活，ready后请求断线/超时不误停；明确停用仍全局生效。补组件/握手/回传/验证/记录/停止错误与apiVersion7原因码，双端等待已激活再切网提示。PC watch缓存重发/重订阅和epoch源码核对后保持；无用户命令重放。

V0 Java词法、源码安全/生命周期/协议配对、Dart差异、git diff和新文档链接检查完成。无现场设备，改包/蜂窝/OEM最终验收NOT_RUN，不将包名缺陷或取消竞态视为已复现的唯一根因。12/13/16领域文档、TEST_MATRIX新增P19—P22、ADR0030/D-038、任务及STATE/WORK/History/Changelog/Memory/AGENTS/Start同步；STATE/WORK-20261127-001-r2、complete T8仅源码。未Git写入/编译/CI监控/版本/发布；Baseline/外部资产/Build/Debug reviewed-no-change，无新增依赖。

## CE-20261127-T001-01：改包与切网恢复修复启动

用户明确授权在 test 修复实际 package/component、配对/激活/停止错误和蜂窝切网问题。初始 test/e3fd784 clean，已与 main 对齐，无并行任务。新建 docs/tasks/T-2026-11-27-001-adb-package-reconnect.md，更新 CURRENT_WORK 与 PROJECT_STATE 为 STATE/WORK-20261127-001-r1、active T5。C2 源码与配套文档/V0；不继承旧 Git/构建授权，不监控 CI，不改版本。

## CE-20261121-T005-02：main快进推送与两支对齐回执

现有main worktree从956ecf4快进合入test/e82f8df，无冲突且完整tree与test一致；push main成功，远端main/test均e82f8dfdc0a743c51e15be49ccd89ae38fc3ad05，本地0/0。主工作区保留test，64文件既有源码/文档合入；版本/CI保持，不触发或查询编译。

本批只改docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md、docs/AI_ENGINEERING/16_EMBEDDED_ADB.md、AGENTS.md、PROJECT_START_HERE.md、.codex/PROJECT_STATE.md、CURRENT_WORK.md、PROJECT_MEMORY.md、TASK_HISTORY.md、CHANGELOG_AI.md及本事件；回执补交两支并保持相同SHA，STATE/WORK-T005-r2、complete/T8。Decision/ADR/Baseline/External Registry/Build/Debug/TEST_MATRIX reviewed-no-change，无新增业务、外部资产或验证结论。

## CE-20261121-T005-01：main合并推送与test对齐启动

用户当前要求合并到main并推送GitHub；同会话合并后test保持最新main的要求仍有效。只读核实两个工作区clean、本地远端一致、main/956ecf4是test/e82f8df祖先（0/4），无版本/CI增量。新增docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md，更新.codex/PROJECT_STATE.md、CURRENT_WORK.md及本事件，STATE/WORK-T005-r1、active/T5；后续只快进合并、推送与回执，不编译/监控/发布，无新产品或依赖改动。

## CE-20261121-T004-03：按用户补充停止监控并交付回执

用户补充“不进行监控”，立即停止后续run/jobs/logs/artifacts查询，不取消已启动构建。最后读取09:40:22 UTC时Android Native/Windows EXE均in_progress，最终V2结论unknown；无本次日志/产物下载或设备操作。源码b12cbdb已推送test，单次dispatch run44890553076精确匹配；本批只补交文档，不二次编排。

同步docs/tasks/T-2026-11-21-004-adb-resilience-build.md及T002/T003交付链接、docs/AI_ENGINEERING/08_BUILD_SYSTEM.md、09_DEBUG_SYSTEM.md、16_EMBEDDED_ADB.md、docs/BUILD_CLIENTS_ACTIONS.md、TEST_MATRIX.md、AGENTS.md、PROJECT_START_HERE.md、.codex/PROJECT_MEMORY.md、PROJECT_STATE.md、TASK_HISTORY.md、CHANGELOG_AI.md、CURRENT_WORK.md及本事件。STATE/WORK-T004-r3、complete/T8仅用户调整后的交付范围；Decision/ADR/External Registry reviewed-no-change，无新决策/资产，Baseline29冻结不改，main/版本不变。

## CE-20261121-T004-02：源码推送与双编译受理

T002/T003及T004启动记录一并提交为b12cbdb8f216cc27491cae478d9accfb1898ab24（32文件757增/224删），push origin test成功，远端SHA一致。2026-11-21 09:38:40 UTC / 18:38:40 Asia/Tokyo单次dispatch Build-Clients-BT、Both/常规编译，HTTP204；run44890553076/attempt1精确head_sha匹配。同步docs/tasks/T-2026-11-21-004-adb-resilience-build.md、.codex/PROJECT_STATE.md、CURRENT_WORK.md及本事件；STATE/WORK-T004-r2、active/T6，实际编译结果待证。无main/版本/生产操作。

## CE-20261121-T004-01：合并两批修改的Git与双端构建授权

用户本轮明确要求T002保活与T003界面文案一起提交推送test并双编译、等待结果。只读核实test/e137d44与远端一致、31个既有改动路径及两个任务均已关闭；diff检查通过。新增docs/tasks/T-2026-11-21-004-adb-resilience-build.md并更新.codex/CURRENT_WORK.md、PROJECT_STATE.md及本事件；STATE/WORK-T004-r1、active/T5。采用既有Build-Clients-BT/Both/常规编译和临时测试产物流程；未改产品/版本/CI/依赖/资产，不涉及main或生产发布。Git与CI结果待后续事件，历史run不复用为本批证据。

## CE-20261121-T003-02：文案精简及Android卡片调整交付

按原请求及补充完成四份Dart：flutter/lib/mobile/adb/local_adb_page.dart、local_adb_bridge.dart、flutter/lib/desktop/adb/remote_adb_menu.dart、remote_adb_controller.dart。精简说明/按钮/结果，重复状态/错误去重、PC配对分组与窄端口布局；Android标题图标移除，刷新内嵌状态卡，圆角对齐主页13，移除Android停用按钮及双端Shell限制说明，原生错误/实际限制保持。与编辑前T002快照比较，bridge/controller仅文案变化，动作/回调/守卫保持（除用户要求移除的按钮）。词法/差异V0通过，V1—V3未运行。

本事件配套路径：docs/AI_ENGINEERING/12_LOCAL_ADB.md、13_REMOTE_ADB.md、docs/tasks/T-2026-11-21-003-adb-ui-copy.md、.codex/TASK_HISTORY.md、CHANGELOG_AI.md、PROJECT_STATE.md、CURRENT_WORK.md、CHANGE_EVENT_LOG.md。STATE/WORK-20261121-003-r2 / complete T8仅源码交付；T002并行内容保留，未Git写入/build/device/delete/version/release；N/A — no decision delta，Baseline/ADR/External Registry reviewed-no-change。

## CE-20261121-T002-02：保活恢复实现与源码交付

基于test/e137d44完成7份Java与4份Dart恢复语义：暂时系统/探测异常不误STOP，20s恢复/8s验证及退避，boot-count辅助识别、App lease授权/死亡检查、双observer/单维护任务与一次性注册线程，最终begin原子复用及取消所有权，本包电池豁免最多3次。未验证不connected，明确撤销/错身份拒绝，force-stop不拉起、无自动adbd激活或用户命令重放。11文件词法括号、差异与调用路径V0复核；正式构建/设备NOT_RUN。

同步16/08/09/10、TEST_MATRIX的ADB-P13—P18、D-038/ADR0030实施证据、入口与任务/全局记忆，STATE/WORK-20261121-002-r2，T8仅本轮源码交付。无新决策、依赖或资产，Baseline29与External Registry reviewed-no-change。四份Dart后续文案/布局由用户另行授权的T003负责，保留其活动段与全部修改；本批未提交推送或编译，旧run44883517881不覆盖。

## CE-20261121-T003-01：双端ADB文案精简与并发协调

用户明确授权精简Android/PC ADB说明与排版，并批准向T002聊天发送协调消息。test/e137d44存在T002 Java/四份Dart/文档修改；已发送展示与运行时分工，保留全部既有改动。本事件覆盖docs/tasks/T-2026-11-21-003-adb-ui-copy.md、.codex/CURRENT_WORK.md、.codex/PROJECT_STATE.md、.codex/CHANGE_EVENT_LOG.md任务激活。仅C2及配套文档，无Git/build/device/release，沿用Baseline29、D-038/ADR0030。

## CE-20261121-T002-01：保活续修授权与任务激活

用户明确继续完善关闭无线调试/切网/App退出重开后的内置ADB持续能力；clean test/e137d44，无其他活动任务。创建T002任务及STATE/WORK-r1，C2授权Android/Flutter与配套记录；本轮不自动Git写入、构建、设备操作或发布。静态定位验证异常STOP、系统查询异常退出、主Looper递送及恢复状态/豁免重试缺口；沿用D-038/ADR0030，上一轮CI不覆盖本轮。

## CE-20261121-T001-07：双端成功、使用说明与交付关闭

run44883517881于2026-11-21 08:46:24 UTC / 17:46:24 Asia/Tokyo以SUCCESS结束，源码febf7f0；Android Native/APK、Windows EXE全部成功，APK/EXE/ZIP与build-info已上传。同步任务产物链接/Actions digest、16_EMBEDDED_ADB操作步骤和实际边界、TEST_MATRIX的V2结果、08/09/BUILD_CLIENTS_ACTIONS、D-038/ADR0030实施证据、Baseline索引和入口/全局记忆；STATE/WORK-r5，T8关闭源码与编译交付范围。仅文档补交，不二次dispatch、不合main或改号。设备与安全验收仍NOT_RUN，现有临时签名不作为生产升级保证。没有新决策、依赖或外部资产，相关记录reviewed-no-change。

## CE-20261121-T001-06：源码推送与双端编译启动

test/febf7f0f20460a0bfffbc0ee0a2581828a30d7c0已提交推送，源码60文件，推送后HEAD与远端一致且clean。2026-11-21 08:09:13 UTC / 17:09:13 Asia/Tokyo提交394791509 / Build-Clients-BT.yml，ref=test、Platform=Both、BuildMode=常规编译，HTTP204；run44883517881精确head_sha匹配且Android Native、Windows EXE已启动，最终结论待核对。更新任务/16_EMBEDDED_ADB使用步骤与后续构建状态回执；不二次dispatch、不合main、不发布。代码语义不变，当前变化只属文档。

## CE-20261121-T001-05：test提交与双端编译授权

用户要求先提交推送、执行双编译、说明修改和使用。重新核对test/956ecf4、远端main/test一致、工作区完整任务文件和diff。授权stage/commit/push本任务到test、Build-Clients-BT.yml / Both / 常规编译以及结果核对；既有临时签名和Actions测试产物，不是生产发布。更新任务、STATE/WORK-r3，T7等待精确提交与运行回执，不自动合main或改号。

## CE-20261121-T001-04：按用户要求对齐 main/test 后继续开发

用户明确要求先同步对齐再test修改，并要求以后每次合test到main后、回test开发前先对齐最新main。已fetch核对两远端，保存58份任务文件至stash 3bd0f1e6f63a2d89c5f4b26aa7c8cf1da6f10aca，test由609aec9快进956ecf4并推送。ls-remote证实main/test均956ecf482ac173af710aa7b6ea0b9de2bc3b4d60，ahead/behind0/0，test02不存在。恢复改造：29份Java/Dart/Manifest/R8/许可文本Git规范化blob相同，16份文档顶部冲突保留主分支历史并合入本任务记录，索引无未合并或暂存。stash保留供恢复，不自动删除。

新增docs/BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md，保留同步前初稿快照；同步任务/ADR/领域文档当前基点、DEVELOPMENT_WORKFLOW.md/AGENTS.md分支流程及全局记忆。版本沿用main2.0.26/2.0.26+59、无额外改号。源码交付完成T8，STATE/WORK-20261121-001-r2；新ADB实现仍仅test工作区，未提交推送、未构建/设备/CI/发布。此事件后同步收尾属于同一事件。

## CE-20261121-T001-03：合同与源码交付

同步docs/AI_ENGINEERING的00/01/02、08/09/10/11、12/13/14及新增16_EMBEDDED_ADB.md，docs/ADR/0030及0018/0025/README、docs/BASELINE/27及索引、TEST_MATRIX.md、EXTERNAL_ASSET_REGISTRY.md、任务记录和全局记忆/入口指针。D-038 / STATE、WORK-20261121-001-r1；T8仅源码和已授权Git操作交付。新增ADB-P01—P12均NOT_RUN；没有构建/设备/CI/发布证据，不自动提交推送改造。分支追问核实test...main为0/14，基点功能源码无差异；main版本/文档未反向合入test。

## CE-20261121-T001-02：内置执行后端与双端状态

用户C2批准范围：flutter/android/app/src/main/java/com/openworld/me/localadb/新增AdbChannel、PrivilegedProtocol、PrivilegedSystem、OpenWorldPrivilegedService、PrivilegedBridge、PrivilegedProvider；既有AdbShell/AdbStreamCompat、LocalAdbClient/Manager/Commands/KeepAlive/Accessibility/Mirror/Touch/Privacy/Screenshot/ScreenshotSession/Layout/Paste/Keyboard改用独立FD，无线端口仅显式bootstrap。flutter/android/app/src/main/AndroidManifest.xml、local-adb.pro注册保留；assets/adb-privileged新增Apache-2.0 LICENSE/NOTICE。Flutter的mobile/adb/local_adb_bridge.dart、local_adb_page.dart和desktop/adb/remote_adb_controller.dart、remote_adb_menu.dart区分配对/激活/停用，旧端兼容。正常执行不自动adbd恢复，保留原relay认证/owner/只读/developer-priority/媒体和原Kotlin生命周期。21份Java括号、Manifest、资产hash/许可、调用点及diff审查；修正取消/死亡/旧服务退出/固定touch资产路径等边界。V0，不含编译或真机；新源码未提交/推送。

## CE-20261121-T001-01

2026-11-21 / T-2026-11-21-001：用户C3授权删除test02、合并test到main并推送、返回test；C2授权实施本应用专用内置特权服务。test02=609aec9无独有提交，仅本地存在，已安全删除。main既有merge956ecf4已包含test/609aec9，merge无新增提交；推送origin/main由d75a950至956ecf4并核实。当前test/609aec9。新增docs/tasks/T-2026-11-21-001-embedded-adb.md并登记.codex/CURRENT_WORK.md；本日志同事件。未构建/测试/设备操作，未提交推送新实现。

## CE-20261115-T002-02：配置选择与本地合并交付

2026-11-15 / T-2026-11-15-002：main/d75a950合入test/609aec9，提交说明“增加无障碍”。按用户明确选择采用test完整服务器配置，Android/PC1当前相同、PC2独立；UDID显示移除来自test，既有ADB无障碍功能及其余917个非Markdown文件保持main，版本2.0.26 / 2.0.26+59。AMG-02来源与文档冲突检查通过；complete/T8仅本地合并提交交付，具体SHA以Git为准。本轮未推送、未编译或监控，test工作区与分支保持。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r2 / CE-20261115-T002-01/02；Baseline28，沿用既有ADR。

10份Markdown冲突保留双方事件/任务历史；配置整文件采用test，不采用自动合并的混合结果。未写入原test工作区、未访问服务或查询CI运行。本记录随合并提交保存，最终提交状态由Git核对。

## CE-20261115-T002-01：本地main合并授权与范围

2026-11-15 / T-2026-11-15-002：按用户要求将test/609aec9合入main/d75a950，合并提交说明“增加无障碍”。主分支既有ADB本应用无障碍开关/暂停恢复保持，纳入PC右下角UDID显示移除；主分支版本2.0.26 / 2.0.26+59保持。当前active/T7，服务器配置取舍及最终V0/提交待记录。本轮只完成本地合并提交，不推送、不触发或监控编译。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r1 / CE-20261115-T002-01；Baseline28，N/A — no decision delta。

## CE-20261115-T001-03：test提交与双端编译受理

2026-11-15 / T001交付回执：源码696a87bb294088a57f59d89fce3f3d266ca3dab5已提交并推送origin/test，提交说明“移除PC右下角UDID显示”，触发前本地/远端SHA一致且工作区clean。2026-11-15 09:27:19 UTC（18:27:19 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求不监控，未查询新run/jobs/logs/artifacts，最终编译结果未知。 complete/T8仅关闭本次提交推送与触发范围；STATE、WORK-20261115-001-r3 / CE-20261115-T001-03。补回执只改文档，不二次编排。

## CE-20261115-T001-02：test提交与双端编译授权

2026-11-15 T001续接：用户明确授权提交并推送本次UDID显示移除到test，然后触发PC与Android常规编译，不监控。起点test/caf0702，远端一致；工作区仅本任务1份Dart源码和9份配套文档。使用Build-Clients-BT.yml（394791509，active），ref=test、Platform=Both、BuildMode=常规编译；先推送核对SHA再单次dispatch，不查询新run/jobs/logs/artifacts。当前active/T7，Git与触发回执待完成。STATE、WORK-20261115-001-r2 / CE-20261115-T001-02。

## CE-20261115-T001-01：PC右下角标识展示移除

2026-11-15 / T-2026-11-15-001：在clean test/caf0702上移除PC右下角识别码/UUID显示与双击复制，唯一产品源码为connection_page.dart两块展示代码（53行）。状态/服务器切换、账号UUID、Rust桥接、Android与配置保持。V0精确差异及diff检查通过；未编译/运行、未提交推送，complete/T8仅源码编辑交付。 [任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md) / STATE、WORK-20261115-001-r1 / CE-20261115-T001-01；DECISION_LOG、ADR、Baseline和外部资产reviewed-no-change。

## CE-20261113-T001-02：main推送及双端编排回执

合并提交`a9c7e1027849c296e2b8ed48b0cb5fae026ce0f9`已推送origin/main，两个parents为main/990a4aa和test/d9d30eb；提交说明“增加ADB无障碍开关快捷键”。触发前本地/远端SHA一致。2026-11-12 15:32:41 UTC（2026-11-13 00:32:41 Asia/Tokyo）向Build-Clients-BT.yml发送ref=main、Platform=Both、BuildMode=常规编译，HTTP204受理。未查询run/jobs/logs/artifacts，不监控，最终结果未知。

AMG-01通过：7个ADB源码与test一致，其余912个非Markdown文件与main一致，173个本地文档链接有效，无冲突标记，diff检查通过。原test未提交配置字节未变且未纳入提交；test分支保持d9d30eb。正式构建/多PC及OEM真机仍待证。

本事件仅更新本任务、PROJECT_STATE、CURRENT_WORK、PROJECT_MEMORY、CHANGELOG_AI、TASK_HISTORY与本日志；STATE/WORK-20261113-001-r2，T8。源码无增量，回执文档续交main，不再dispatch。D-037/ADR合同不变、外部资产N/A，不新增决策或操作原test配置。

## CE-20261113-T001-01：main合并授权与来源保护

2026-11-13 / T-2026-11-13-001：按用户授权将test/d9d30eb合入main/990a4aa，指定提交说明“增加ADB无障碍开关快捷键”，推送main并触发Both/常规编译一次、不监控。独立工作区保护原test的未提交服务器配置；业务自动合并，七份Markdown冲突保留双方记录，原版本/配置/采集/媒体/语音保持。当前T7，交付回执待补；[任务](../docs/tasks/T-2026-11-13-001-adb-accessibility-main-merge.md)。N/A — no decision delta，沿用D-037、ADR-0018/0028及Baseline28。

文件范围：七个ADB Java/Dart源码路径、13_REMOTE_ADB.md、TEST_MATRIX.md、T003任务及.codex状态记录；新建T-2026-11-13-001合并任务。原test配置修改按字节保留且不纳入提交；不重写历史、不合入test旧版本、不修改构建脚本/依赖。STATE/WORK-20261113-001-r1。

## CE-20261112-T002-02：main推送回执

合并提交`c30efd61449a0e02b5b0546a25ddf948c5ad5d4e`已推送origin/main，并核对远端SHA一致；两个parents分别为main/5d2d2e9、test/a8abdd4。test仍为a8abdd4，推送后工作区clean。提交说明“统一配置文件(大改造节点一)”。本次只补交付回执，不改变源码、不触发或监控编译。

66个路径的合并含32份Markdown；41个跨分支非文档差异与预期来源一致，375个本地链接有效、冲突清零、双方任务/事件引用保留、staged diff检查通过。STATE、WORK-20261112-002-r2 / complete/T8；本事件仅补7份任务/记忆回执。

## CE-20261112-T002-01：合并授权与来源保护

用户授权test→main合并推送，提交说明“统一配置文件(大改造节点一)”。输入main/5d2d2e9与test/a8abdd4，起始clean；保留main版本2.0.26 / 2.0.26+59与test最新服务器配置，15份文档冲突按双方记录整合。当前active/T7，V0与Git交付回执见[任务](../docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)。本轮不编译、不监控；STATE、WORK-20261112-002-r1 / CE-20261112-T002-01 / Baseline28。

## CE-20261112-T003-07：续检修复推送及双端编排回执

源码0e5cc3dfe567ffe0617849cea25c0e0eb5276797已推送origin/test，触发前SHA一致。2026-11-12 14:50:21 UTC（23:50:21 Asia/Tokyo）向Build-Clients-BT.yml发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204。未查询run/jobs/logs/artifacts、不监控，构建结果未知。STATE/WORK-20261112-003-r7，T8关闭指定交付；后续仅回执文档提交推送，不再次触发。

## CE-20261112-T003-06：续检修复交付授权

用户明确授权提交推送并编排；目标test，Build-Clients-BT.yml / Both / 常规编译一次，不监控。核对本地与origin/test均b25b9aa，待提交为已复检的五个ADB源码文件和相关记录，git diff --check通过，无新增业务修改。STATE/WORK-20261112-003-r6，T7。

## CE-20261112-T003-05：定向复检修复完成

两项确认问题已局部修复：未执行权限命令的失败还原操作前暂停记录；查询/完成回执合入菜单快照，处理进度推送改变epoch与旧revision晚到，共享监听仅消费状态。五个ADB源码文件变化；原系统列表命令逐字不变、旧命令错误文本/默认failure行为保持，原Kotlin/媒体/触摸/语音/协议无修改。24项静态检查及diff通过；无产品编译或真机。STATE/WORK-20261112-003-r5，T8本地复检范围完成；test/b25b9aa上的改动未提交推送，未触发/查询编排。

## CE-20261112-T003-04：交付后定向复检

test/b25b9aa clean输入，用户要求仅修确认的问题。发现commands.submit前保存暂停记录，命令未执行的失败仍会残留；PC apply回执未合入菜单snapshot。限定四个ADB模块文件修复，原Kotlin/媒体/语音/协议保持；本轮本地复检，不重复Git/编排或监控。STATE/WORK-20261112-003-r4，T5。

## CE-20261112-T003-03：test推送与双端编排回执

源码115d0bb3b26e441aa1d13e0f8bcbd79ef69acc42已推送origin/test，dispatch前本地/远端一致。2026-11-12 13:42:08 UTC（22:42:08 Asia/Tokyo）向Build-Clients-BT.yml发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204。按用户要求不查询run/jobs/logs/artifacts，不监控，构建结果未知。STATE/WORK-20261112-003-r3，T8关闭本次交付；后续仅提交推送回执文档，不再dispatch。

## CE-20261112-T003-02：独立权限控制实现与复检

新增LocalAdbAccessibility，Manager仅挂入口/状态/取消；PC菜单直接执行并按Android真实paused切换恢复，toolbar隐藏不取消。动态自身组件、保留他项列表、暂停记录独立持久化、同设备拒绝积压、设置与ctx绑定核实。已有Rust权限/开发者优先边界保持，原Kotlin/媒体/触摸/ZEGO/协议/构建文件未改。

25项静态合同/范围/词法与git diff --check通过；提取实际Java命令表达式在Git Bash下运行13项settings命令桩检查通过，不操作Android。真实构建与设备NOT_RUN。相关合同/TEST_MATRIX/记忆已同步；STATE/WORK-20261112-003-r2，T7待已授权test提交推送与一次Both/常规编译，不监控。

## CE-20261112-T003-01：本应用无障碍控制授权与基线

2026-11-12，test/a8abdd4 clean；用户批准既定方案并要求实现后 test 提交推送、双端编排、不监控。范围限定独立 ADB 模块与 PC 菜单：动态自身组件、暂停恢复、保留其他服务配置；原投屏/远控/语音不改造。STATE/WORK-20261112-003-r1，T5；[任务](../docs/tasks/T-2026-11-12-003-adb-accessibility-control.md)。

## CE-20261112-T001-06：续修与双端编译受理

源码c788e8d224433fc0e149d741d25ac174f7cb56df已推送origin/test，dispatch前远端一致。2026-11-11 16:33:34 UTC（2026-11-12 01:33:34 Asia/Tokyo）向Build-Clients-BT.yml（394791509）提交ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按要求未查询新run/jobs/logs/artifacts，不监控；最终结果未知。

STATE、WORK-20261112-001-r6，T8关闭指定交付范围；只补回执文档、不二次编排。13项离线回归不代表实际网络或编译通过。

## CE-20261112-T001-05：沙箱目录与镜像回退验证

2026-11-12 T001续修：f4a71c6的Android主源DNS仍失败且_apt无法穿过RUNNER_TEMP父路径。现改/tmp独立目录、root 0755父目录与_apt:root 0700 partial，实际以_apt检查目录/源文件/解析器配置访问；主源→kernel.org→MIT顺序探测完整Jammy三套索引，APT官方签名验证成功才使用。每候选索引隔离，全部失败禁止安装；索引更新每次3分钟、安装10分钟、步骤总限24分钟。

Bash语法及scripts/ci/test_install_ubuntu_dependencies.py的13项离线回归通过；测试不执行真实sudo/APT/curl，不证明Linux权限或runner DNS恢复。本机只读HTTP检查两后备镜像的六个InRelease均200且有签名文本头，未在本机验证GPG；CI继续用Ubuntu keyring执行实际验证。

STATE、WORK-20261112-001-r5 / active/T7。产品源码/配置/版本/依赖锁保持；只变CI辅助脚本、总时限、回归测试与文档。

## CE-20261112-T001-04：Android DNS与APT沙箱续修

用户补充f4a71c6错误；一次性核对既有run 43057903776，Android依赖步骤失败且APK跳过，Windows在观察时仍运行。主源DNS失败与RUNNER_TEMP父目录_apt不可访问均有日志证据。沿用当前任务授权续修、提交推送test、Both/常规编译，不监控新构建；起点bbebc74 clean，STATE、WORK-20261112-001-r4 / active/T5。改动限定APT镜像选择和沙箱目录，不修改系统DNS/hosts或产品配置。

## CE-20261112-T001-03：test修复与不监控双端编译回执

修复源码f4a71c6e6d57ac41ca1ecf49aa50bb791ad8458b已提交推送origin/test，dispatch前远端SHA一致。2026-11-11 16:23:49 UTC（2026-11-12 01:23:49 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求未查询新run/jobs/logs/artifacts，未监控，最终构建结果未知。

STATE、WORK-20261112-001-r3，T8关闭指定交付范围。仅补文档回执并推送，不二次触发；本机局部检查不提升为Rust/Android正式编译PASS。

## CE-20261112-T001-02：Rust与CI修复及验证

2026-11-12 / T-2026-11-12-001：依据用户ZIP修复cd21705的Windows三处Rust编译错误；Android卡在APT镜像DNS解析，更新失败后旧索引继续安装，约28分钟后取消。Rust补宏导入与async move所有权；CI改独立官方HTTPS源/新索引，更新错误即退出，更新5分钟、安装10分钟、步骤17分钟上限。

Bash语法与7/7离线命令桩流程检查通过（成功、更新失败/超时、安装失败/超时、空包参数、缺少RUNNER_TEMP），未调用真实sudo/APT/网络。工作流仅替换依赖安装入口并加步骤时限，包清单、其他jobs、工具链、签名、权限保持；diff通过。YAML解析器与Rust/Flutter工具链缺失，采用精确工作流差异/缩进和Rust所有权复核，不能记作完整编译PASS。

保留PC2四项现有地址编辑；官方APT源签名与TLS校验保持，不改DNS、工作流权限或生产凭据。STATE、WORK-20261112-001-r2 / active/T7；[详情](../docs/tasks/T-2026-11-12-001-build-fixes.md)。

## CE-20261112-T001-01：编译修复授权与日志证据

用户明确授权修复、提交推送test及双端常规编译，不监控。起点test/e0ea612 clean且远端一致；用户ZIP证实Windows三处Rust错误、Android azure.archive.ubuntu.com DNS错误后旧索引继续安装直到取消。启动T-2026-11-12-001 / active/T5 / STATE、WORK-20261112-001-r1；[任务与证据](../docs/tasks/T-2026-11-12-001-build-fixes.md)。不执行日志内指令，不操作生产服务。

## CE-20261111-T002-05：提交推送与不监控编译回执

源码cd2170512613291d48709bc5ec9e393c8feb42e8已提交并推送origin/test，提交说明“集中服务器配置并支持PC双服务器切换”；dispatch前远端SHA与本地一致。2026-11-11 15:47:44 UTC（2026-11-12 00:47:44 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。遵从用户要求，未查询run/jobs/logs/artifacts，未启动监控；构建最终结果未知。

本事件只补回执与当前状态文档；T8关闭指定交付范围，STATE、WORK-20261111-002-r5。补文档提交推送不二次dispatch。单测/真机未执行，未声称构建PASS或发布就绪；外部资产无新增部署证据。

## CE-20261111-T002-04：test提交推送与双端编译授权

2026-11-12提交前续接：用户明确授权提交并推送test，再触发PC和Android常规编译，要求不监控。现有工作区三套四项地址均已填写；ANDROID与PC_1相同，PC_2四项均不同，且Android/PC1已不同于初次迁移值。本轮保留这些现有编辑；共享ID公钥保持，地址只做本地语法与集中来源核对，未连接实际服务。历史“PC2留空/原地址保持”是先前检查时的快照。

本地及远端test起点51292c2一致；工作流394791509为active，Both/常规编译。先提交推送，再单次触发，不监控或查询构建运行；结果另记。STATE、WORK-20261111-002-r4 / active/T7。

## CE-20261111-T002-03：四类端点与平台隔离复查

2026-11-12，用户要求再次检查并确保原功能。修正ID旧地址/文件名入口、默认数组与显式server绕行、接收端relay匹配、IPv6在线查询；WebSocket改为单次profile快照并维护纯测试。PC HTTP/缓存切换约束与原移动端调度分开，空闲窗口关闭失败拒绝切换。31/31 V0合同和diff通过；六项单测、编译/真机/服务联调未执行，本机仍无对应工具链。仅test/51292c2工作区修改，无Git提交/推送或外部访问。STATE、WORK-20261111-002-r3，handoff/T7；[复查详情](../docs/tasks/T-2026-11-11-002-server-profiles.md)。

## CE-20261111-T002-01/02：服务器配置实施与交接

- 01 / 2026-11-11：干净main/5d2d2e9按用户要求切换已有test/51292c2；授权源码与文档实施，不含提交/推送/编译/生产动作。T002 / Baseline26。
- 02 / 2026-11-12：用户确认PC2留空；集中地址、空闲切换、服务确认与revision、账号/设备/密码隔离及配套文档完成。V0 27/27及diff通过；四项Rust单测未执行，正式编译/联调NOT_RUN。
- test HEAD51292c29a025ee3ad6a3915285b8f21e7e260ee8，未提交；STATE、WORK-20261111-002-r2 / D-036 / ADR-0029。没有远端/凭据/版本变更，handoff/T7等待正式验证证据。

## CE-20261111-T001-02：main合并推送回执

- 交付完成：合并`d58196214f5006da0e26cdce050f5229063f5194`已推送origin/main，两个parents保留main版本与test功能历史；远端核对一致，test保持51292c2，推送后clean。后续仅补回执文档，无编译/监控。STATE/WORK-20261111-001-r2 / CE-20261111-T001-02。
- 合并提交说明“同步项目文档并合并开发者画面优先”；51个路径含31份Markdown。V0身份122项、351个本地链接、来源/版本/差异与历史保留检查通过，冲突已全部解决；不把V0或历史HTTP204当作编译PASS。
- 本事件仅更新当前任务、PROJECT_STATE、CURRENT_WORK、PROJECT_MEMORY、TASK_HISTORY、CHANGELOG_AI和本日志共7份回执文档；其他文件与合并提交一致。版本2.0.26 / 2.0.26+59，构建号59保持，沿用Baseline27及D-034/035，无新外部资产。

> 名称规范化说明（2026-10-12）：按用户明确要求，本页品牌术语、字段和路径已统一为当前名称；历史日期、提交标识及验证结论不变。这不是当年文本的逐字副本，原文和真实历史源仓地址请从 Git 提交 a036f31 的对应文件恢复。

Schema Version：`1.0`  
Coverage Start：2026-07-12  
Last Updated：2026-11-12（统一配置合并）

Mode：`append-only logical persisted-change events`

## CE-20261111-T001-01：当前文档同步与main合并准备

- 当前用户授权文档更新、合并及push origin/main；起点main9040c53/test51292c2均与远端一致。no-ff合并仅十处文档冲突，历史日志保留双方条目；版本保留main的2.0.26 / 2.0.26+59，功能源码保持test/25bc2ce。
- 更新README、AGENTS、PROJECT_START_HERE、CLAUDE及00/01/02/03/06/08/14工程文档、Actions说明、ADR/Baseline索引与TEST_MATRIX；新增DEVELOPER_MODE、Baseline27及T-2026-11-11-001任务，状态/记忆/Current Work/Task History/Changelog同事务同步。
- 文档澄清密码重试、暂停范围、语音保持、恢复/旧版本兼容与角色信任边界；纠正当前快照和ADB在途参数陈旧描述，无产品逻辑增量。Decision Log、External Asset Registry reviewed-no-change。
- STATE/WORK-20261111-001；V0结果与Git回执由任务及后续事件补齐。本轮不触发编排、不监控旧运行；未执行编译、产品测试、设备或生产操作。

## CE-20261107-T004-05：test交付与不监控编排回执

- 源码25bc2ce04484c6d40f8c06325008d78a347432f7以“开发者模式画面优先”提交推送origin/test；dispatch前远端SHA一致。main9040c53无写入。
- 2026-11-07 09:26:23 UTC向workflow394791509发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204。单次运行定位未列出该SHA；遵从用户不监控，不再查询run/jobs/logs/artifacts，不启动helper。
- 本事件仅同步`docs/tasks/T-2026-11-07-004-developer-screen-priority.md`、`docs/BUILD_CLIENTS_ACTIONS.md`、`docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`、`docs/BASELINE/BASELINE_INDEX.md`、`TEST_MATRIX.md`、`AGENTS.md`、`PROJECT_START_HERE.md`及`.codex/PROJECT_STATE.md`、`PROJECT_MEMORY.md`、`CURRENT_WORK.md`、`DECISION_LOG.md`、`TASK_HISTORY.md`、`CHANGELOG_AI.md`、本日志。无产品/协议/工作流增量；补文档提交推送不再次编排。
- STATE、WORK-20261107-004-r4，T8仅关闭源码/文档/Git/触发范围；单测/真机未跑，构建结果未知，未声明发布就绪。

## CE-20261107-T004-04：test提交推送及双端编排授权

- 用户明确“提交test，并执行双端编译，不监控”；授权本任务stage/commit/push origin/test及Build-Clients-BT / Both / 常规编译，沿用工作流临时测试签名和Actions产物。无main合并/推送或生产发布。
- 本地HEAD和远端test均d9f111944da644b427f7fbfc5970de6f14604ef4；远端main9040c53保持。43个变更路径均为本任务；差异格式检查通过。workflow394791509处于active，参数与权限保持。
- 更新本任务记录、CURRENT_WORK及本日志；随后提交源码并触发，准确SHA与HTTP接受结果另记，不启动监控helper、不轮询jobs/logs/artifacts。

## CE-20261107-T004-03：用户确认暂停操作、保留语音

- 异步问题答复明确选择“同时暂停操作，保留语音（推荐）”；与已实现策略一致，无源码增量，不扩展为提交推送/编排授权。
- 更新`docs/tasks/T-2026-11-07-004-developer-screen-priority.md`、`docs/ADR/0028-developer-screen-priority.md`以及`.codex/DECISION_LOG.md`、`TASK_HISTORY.md`、`CHANGELOG_AI.md`、`PROJECT_STATE.md`、`CURRENT_WORK.md`和本日志；PROJECT_MEMORY行为摘要已一致，reviewed-no-change。
- STATE、WORK-20261107-004-r2，T6 handoff不变；仅文档差异静态检查，无构建/测试/外部动作。

## CE-20261107-T004-02：架构、验证与工程记忆同步

- 授权来自当前实现任务的必要文档同步。新增`docs/ADR/0028-developer-screen-priority.md`、`docs/BASELINE/26_DEVELOPER_SCREEN_PRIORITY_BASELINE_2026-11-07.md`，更新两目录索引、`TEST_MATRIX.md`和`docs/tasks/T-2026-11-07-004-developer-screen-priority.md`。
- 同步`docs/AI_ENGINEERING/01_ARCHITECTURE.md`、`02_SOURCE_MAP.md`、`03_MODULE_DESIGN.md`、`04_ANDROID_PIPELINE.md`、`06_NETWORK_PROTOCOL.md`、`09_DEBUG_SYSTEM.md`、`10_SECURITY_MODEL.md`、`14_ADB_MIRROR.md`及入口`AGENTS.md`、`PROJECT_START_HERE.md`；历史基线不覆盖。
- `.codex/PROJECT_STATE.md`、`PROJECT_MEMORY.md`、`CURRENT_WORK.md`、`DECISION_LOG.md`、`TASK_HISTORY.md`、`CHANGELOG_AI.md`与本日志同事务同步，D-035 / STATE、WORK-20261107-004；External Asset Registry reviewed-no-change。
- T6 handoff，V0与正式验证分开；未进行提交推送/云编排/构建/部署，没有把旧任务构建回执用作本轮结果。

## CE-20261107-T004-01：test工作区实现开发者画面优先

- 当前用户明确要求切换test并开始修改；main/9040c53 clean→test/d9f1119 clean，未合并main的版本改动，无其他Git写操作。
- 新增`src/developer_mode.rs`、`src/screen_policy.rs`，改`src/lib.rs`、`src/client.rs`、`src/client/io_loop.rs`、`src/flutter.rs`、`src/ui_session_interface.rs`、`src/remote_adb_video.rs`、`src/server/connection.rs`、`src/server/service.rs`、`src/server/video_qos.rs`、`src/server/video_service.rs`及`libs/hbb_common/protos/message.proto`。
- Flutter修改`flutter/lib/models/developer_login_bypass_model.dart`、`native_model.dart`、`web_model.dart`、`model.dart`、`flutter/lib/desktop/pages/connection_page.dart`、`remote_page.dart`、`flutter/lib/desktop/adb/remote_adb_mirror.dart`；任务与CURRENT_WORK同时建档。
- 增加进程角色、认证后成员策略、帧入队/出队过滤、暂停输入/ADB变更、ACK/QoS、客户端旧帧与Texture恢复；保留连接与ZEGO。无权限弹窗/服务重启，无口令值、依赖/版本/工作流变化。
- V0：122项身份合同、协议既有字段不变/新字段唯一、C ABI、摘要及generated/锁文件边界、diff通过；四项策略单测未执行，本机无Rust/Flutter。正式编译与设备验收NOT_RUN。

## CE-20261107-T003-02：版本提交推送main

- 用户在本地版本修改交付后明确“提交并推送”；重新核对main/c27368c、24份已复核版本/文档文件和diff后暂存提交。
- 源码df0e129c2431b39c38b0ac004d340737cd87bdce，说明“更新版本号为2.0.26”；push退出0，ls-remote确认origin/main一致，工作区clean。版本2.0.26 / 2.0.26+59，构建号59保持。
- 本事件只补交付回执/当前文档，产品及工作流不变；无编译触发、监控或发布。STATE/WORK-20261107-003 / T003 / T8。

## CE-20261107-T003-01：本地版本同步2.0.26

- 当前用户只要求5.2.1改为2.0.26；起点main/c27368cfb37f6e30217f06c8da7734065b0dccc5，clean。主Rust/portable版本和两份锁条目同步，Flutter2.0.26+59，Windows默认版本及现有静态检查预期同步；构建号59不改。
- 122项V0身份合同、版本及第三方锁条目不变检查通过；无功能、协议、依赖、工具链、工作流、凭据或外部资产变化。当前版本文档与Baseline25/任务/状态/记忆同步，历史回执保留原版本。
- 仅本地文件修改，无Git写入、构建/触发/监控或发布；N/A — no decision delta。STATE/WORK-20261107-003；Task T-2026-11-07-003。

## CE-20261107-T002-02：main交付与单次编排回执

- main no-ff合并提交482eda5cd1404617512009cd032cc87e202c8d16，说明“更新产品信息及指纹”；push退出0，远端main一致，test保持d9f1119。版本5.2.1 / 5.2.1+59保持，135项静态身份合同通过。
- 2026-11-07 17:38:48 +09:00，Build-Clients-BT.yml / workflow394791509 / main / Both / 常规编译单次dispatch获HTTP204，发起前核对远端main为482eda5。遵照用户“不监控”，不查询run/jobs/logs/artifacts，无构建成功结论。
- 本事件只同步任务/入口/薄记忆回执，产品和工作流与482eda5一致，沿用相同提交说明补文档推送，不再dispatch。T8关闭Git与触发交付，STATE/WORK-20261107-002；无新Decision/ADR/外部资产或生产/设备操作。

## CE-20261107-T002-01：保持版本合并main准备

- 用户最新要求保持版本，将当前test合并main推送，以“更新产品信息及指纹”提交后Both/常规编译，不监控；main7361d39/testd9f1119初始clean且远端一致。
- 先前未提交的版本修改及merge已撤销，本轮重新准备no-ff merge test；15处冲突均文档，按test当前内容解决，暂存树与test完全一致。仅补当前任务、入口与薄记忆。
- 版本Rust/portable5.2.1、Flutter5.2.1+59保持；无业务/协议/依赖/工作流变化，无新Decision/ADR/外部资产。准确SHA、push和单次dispatch回执待追加；不监控、不生产/设备操作。STATE/WORK-20261107-002。

## CE-20261107-T001-03：停止监控与交付回执同步

- 用户明确要求“不监控”，本地openworld_watch_build.py helper已停止，未调用取消云编译或再次dispatch；此后不查询run/jobs/artifacts/logs。
- 最后观察为run42350649478/head ad88665的Windows EXE、Android Native均在Build native dependencies；最终结果未知，不记录PASS。真机仍NOT_RUN。
- 仅同步任务/当前入口/领域文档头部和记忆回执，产品及工作流树与源码ad88665一致；同一test提交推送授权内交付文档，不因文档提交再次编排。T8仅源码/Git/触发交付关闭，验证边界保留。

## CE-20261107-T001-02：test交付与双端编译授权续接

- 用户对明确枚举的新分支提交推送、Both/常规编译/监控及临时测试签名/Actions产物确认单回复“切换到test分支，然后继续”；因此目标改为origin/test，main保持。
- 核对远端main7361d39、test48226fb；两分支产品树相同，仅17份文档不同。保留工作区switch到test，文档冲突以切换前快照恢复，保留Git自动恢复stash；没有丢弃产品修改或历史文档。
- 源码ad88665e74ef48e251a1faefda6461e3c0e8112b以“更新开放世界产品信息及指纹”提交推送origin/test并核对一致，main保持7361d39；单次dispatch HTTP204，workflow394791509 / run42350649478 / head ad88665 / Both / 常规编译。无部署、正式签名、生产发布或设备操作。后续用户停止监控见CE-20261107-T001-03。

## CE-20261107-T001-01：产品身份源码与文档同步

- 当前用户要求开放世界/OpenWorld/openworld/com.openworld.me；main/7361d39初始clean，参考f423335e历史迁移，不继承历史Git/构建授权。
- Rust/Flutter/Android、JNI/C ABI/ADB Shell/R8、portable、Windows/Linux/Apple及唯一BT编排完成身份同步；当前入口、领域文档、九个Skill、Task/ADR/Baseline/矩阵/外部资产/薄记忆同步，冻结历史不改。
- 135项身份合同与脚本语法V0通过；protobuf编号/类型、依赖checksum、认证输入/凭据/设备UUID保持。旧外部合同留兼容，新包独立安装；iOS原有XML模板缺陷单列。
- 仅工作区修改，T6 awaiting-confirmation；无Git写入、dispatch、产品构建/运行/发布，ID-03/04 NOT_RUN。STATE/WORK-20261107-001 / D-034 / ADR-0027 / Baseline24；[任务](../docs/tasks/T-2026-11-07-001-openworld-identity.md)。

## CE-20261025-T002-02：main合并与双端编排回执

- main合并42ba32cc7fcb3cf3cb05959a139d181e870a5691已提交推送，说明“开发者密码增加”，parents fd233fa/48226fb；远端main核对一致，test保持48226fb。
- main / Build-Clients-BT / Both / 常规编译HTTP204，run40204268722/head42ba32c；首次核对workflow、Windows EXE、Android Native均in_progress。仅一次dispatch，不声称构建或运行验收PASS。
- 此事件仅补 `docs/tasks/T-2026-10-25-002-developer-password-main.md` 与PROJECT_STATE/PROJECT_MEMORY/CURRENT_WORK/CHANGELOG_AI/TASK_HISTORY/本日志七份Markdown；同说明提交回执，无产品/工作流增量，不再次编排。STATE/WORK-20261025-002，T8关闭。

## CE-20261025-T002-01：密码文档同步与main合并准备

- 当前用户授权文档更新、test合并main、以“开发者密码增加”提交推送及main双端编排；test/48226fb、main/fd233fa与远端一致、clean，无并发活动任务。
- no-ff merge test已准备且无冲突；文档同步纳入同一merge commit，不新增产品实现。更新AGENTS/PROJECT_START_HERE、00/01/02/03/08领域文档、BUILD_CLIENTS_ACTIONS、Baseline23/index、新任务与六份.codex记忆；冻结旧基线保持。
- 修正当前唯一Build-Clients-BT入口，Both/常规编译；密码维护只记录UTF-8 SHA-256摘要步骤，不记录明文。无Decision/ADR/外部资产/版本增量。
- V0通过：20份Markdown/222本地引用、diff、产品/工作流树与test一致性；Git/CI实际回执待回填。STATE/WORK-20261025-002，无本机产品验证、生产发布或强推。

## CE-20261025-T001-04：双密码test交付与编排回执

- 源码356f53b8a1999b96bf3d8d821bf6fa1a22495f64已提交推送test，API核对一致；BT/test/Windows/常规编译HTTP204，run40203581056、head356f53b，首次核对in_progress。r3仅一次dispatch，不把运行中当作编译PASS。
- 只补原任务r3、PROJECT_STATE/PROJECT_MEMORY/CURRENT_WORK/CHANGELOG_AI/TASK_HISTORY/本日志七份Markdown；无产品或工作流增量，不再次编排。STATE/WORK-20261025-001-r3，T8关闭；FLT-08仍需正式双密码独立进程验收。

## CE-20261025-T001-03：同一功能追加第二个可接受密码

- 当前用户明确要求新增第二个密码并保留原密码；test/4694e78初始clean、远端一致。作为同一会话功能续接，交付继续使用已确认的test推送与Windows常规编排；不继承其他会话/任务授权。
- `flutter/lib/models/developer_login_bypass_model.dart` 从单摘要比较改为两个摘要const集合包含检查，原摘要原样保留；其余失败/成功状态、页面/连接/工具栏密码逻辑不变，不新增明文口令副本。
- 同步03_MODULE_DESIGN、10_SECURITY_MODEL、TEST_MATRIX、原任务r3节及PROJECT_STATE/PROJECT_MEMORY/CURRENT_WORK/CHANGELOG_AI/TASK_HISTORY/本日志；无新ADR/Decision/依赖/资产。
- V0 PASS：两个摘要/原摘要保留、唯一启用调用、diff和10份Markdown/111本地引用；Git/编排回执待回填。无本机产品build/test/analyze/设备/生产操作。STATE/WORK-20261025-001-r3。

## CE-20261025-T001-02：test推送与Windows编排回执

- 用户续接授权已执行：test快进fd233fa后提交fe3c7d445a531a11ebbe5c30c9e3b047e2874ba3，push/远端核对成功；main保持fd233fa，无main推送。
- Build AShell Clients-BT / workflow394791509，test / Windows / 常规编译，HTTP204；run40200073517、head fe3c7d4，首次核对in_progress。一次dispatch，未声称编译/交互PASS。
- 此记录只同步 `docs/tasks/T-2026-10-25-001-developer-login-password.md`、`.codex/PROJECT_STATE.md`、`PROJECT_MEMORY.md`、`CHANGELOG_AI.md`、`TASK_HISTORY.md`、`CURRENT_WORK.md`及本日志；无产品/工作流增量，不再次编排。
- STATE/WORK-20261025-001，T8关闭；本次无新Decision/ADR/外部资产，运行验收仍待证。

## CE-20261025-T001-01：PC开发者免登录入口密码确认

- 当前用户授权两份Dart实现与文档同步，续接授权提交推送test和一次Windows常规编排；main/fd233fa初始clean，test已从7e45842快进到当前main，原提交完整保留。
- `flutter/lib/desktop/pages/connection_page.dart`新增单实例隐藏密码框、统一确认/回车/取消和销毁清理；`flutter/lib/models/developer_login_bypass_model.dart`改为精确摘要校验后启用内存开关。
- 同步 `docs/AI_ENGINEERING/03_MODULE_DESIGN.md`、`10_SECURITY_MODEL.md`、`TEST_MATRIX.md`、本任务和PROJECT_STATE/PROJECT_MEMORY/CURRENT_WORK/TASK_HISTORY/CHANGELOG_AI及本日志；无新ADR/Decision/依赖/资产/版本/生成桥。
- V0调用与diff核对；本机build/test/analyze、设备/生产执行none；Git提交推送和dispatch结果待回填。固定本地校验不关闭SEC-016。
- STATE/WORK-20261025-001；[任务](../docs/tasks/T-2026-10-25-001-developer-login-password.md)。

## CE-20261019-T006-01：以0dbe202重整当前文档与记忆

- 用户明确授权文档同步及test→main交付，“文档更新”；源码回退已在本任务前完成。本次不再reset或强推，不执行CI。
- 当前恢复快照只指向0dbe202及其文档后继；工程事实由源码核对，历史聊天中的已撤回内容不进入当前合同。旧任务/基线保留历史含义。
- 仅Markdown，源/协议/构建/资产树保持；V0核对，未编译、真机、集成或生产执行。构建/性能/ROM结论仍待正式证据。
- STATE/WORK-20261019-006、D-033、Baseline22；[详细任务](../docs/tasks/T-2026-10-19-006-restored-docs-sync.md)。Git最终SHA/一致性以实际交付查询为准。

## CE-20261019-T004-01：ADB优化合并main

- 用户明确授权合并、提交、推送main并执行编排；本地/远端test=f28055c、main=e3b4454，初始clean。采用--no-ff合并保留五项提交，说明“完整优化adb投屏”；补记录前暂存树与test一致，diff检查通过。
- 本轮仅新增docs/tasks/T-2026-10-19-004-merge-adb-to-main.md并同步五份任务/记忆索引；业务及工作流无额外修改。推送后单次Build-Clients-New/main/Both/常规编译，不监控；准确Git/dispatch见交付，未本地产品验证，不预写构建成功。STATE/WORK-20261019-004。

## CE-20261019-T003-02：移除功能启动提示交付

- 用户授权提交并构建编排；执行前本地/远端test均2bbdf50，10路径包含三份Dart与必要任务记录。提交推送后单次Build-Clients-New/Both/常规编译，不监控；沿用测试签名及Actions产物下载。
- 无新增业务/配置或本地产品验证；准确Git/dispatch见会话交付，不预写构建/真机通过。STATE/WORK-20261019-003-r2；docs/tasks/T-2026-10-19-003-remove-feature-start-hints.md。

## CE-20261019-T003-01：移除功能启动提示

- 用户仅授权移除无障碍功能启动小字并保护原链；test/2bbdf50 clean，三份Dart删除专用提示，连接等待/ADB/T002恢复保持。V0原命令一致性、残留/词法/diff检查通过；无Git/CI/产品验证。STATE/WORK-20261019-003；docs/tasks/T-2026-10-19-003-remove-feature-start-hints.md。

## CE-20261019-T002-02：等待提示与显示恢复交付

- 用户授权推送并构建；本地/远端test均8e26f0b，15路径包含T001/T002源码与记录。提交推送后单次Build-Clients-New/Both/常规编译，不监控；测试签名/Actions下载沿用原编排。
- 无新增业务/配置或本地产品验证；准确Git/dispatch见会话交付，构建/真机不预写PASS。STATE/WORK-20261019-002-r2；docs/tasks/T-2026-10-19-002-ordinary-surface-resume.md。

## CE-20261019-T002-01：关闭ADB后的普通纹理恢复

- test/8e26f0b + T001 dirty，用户授权修复关闭ADB后三种模式共用的普通画面恢复；三份Dart增加本地Texture层重绘和下一帧通知，保留native生命周期、协议及原采集/输入。T001修改完整保留。
- V0完成；原报告未本机复现，用户也尚未试过重开ADB，冻结根因/效果待正式验证。无Git/CI/构建/设备操作。STATE/WORK-20261019-002；docs/tasks/T-2026-10-19-002-ordinary-surface-resume.md。

## CE-20261019-T001-01：PC画面区域等待提示

- test/8e26f0b初始clean，用户授权两项等待显示并强调不得破坏传输/功能；仅四份Dart展示与本机通知处理，原命令和native/protocol不改。无最短停留、清旧画面或新增采集操作。
- V0完成；Android合同、任务和五份索引同步。无Git/CI/构建/真机，无Decision/ADR/外部资产增量。STATE/WORK-20261019-001；docs/tasks/T-2026-10-19-001-inline-frame-wait.md。

## CE-20261019-T010-02：名称变更交付续接

- 用户授权提交推送并编译；test/4b729dd与远端一致，33个本任务文件。提交推送test后单次Build-Clients-New/Both/常规编译，不监控；无额外业务或构建配置修改。
- V0 diff与范围复检；准确Git/dispatch回执见交付，不预写构建通过。STATE/WORK-20261018-010-r2；docs/tasks/T-2026-10-18-010-display-name.md。

## CE-20261018-T010-01：产品显示名

- test/4b729dd + 既有Android app_name dirty；用户授权安全范围的显示名修改。产品显示“一个壳子”，默认品牌映射/平台元数据同步，Windows快捷方式和旧标题兼容；业务/权限/协议/身份保持。
- V0静态检查；未Git/CI/产品执行。当前总览、项目记忆、任务/决定/事件索引同步；无外部资产或依赖增量。STATE/WORK-20261018-010 / D-032；docs/tasks/T-2026-10-18-010-display-name.md。

## CE-20261018-T009-01：ADB媒体参数对齐

- 用户授权试验对齐后test提交推送、单次编排；test/66d0657初始clean。新增AdbVideoCapture/AdbVideoSurface、独立JNI参数/尺寸、ADB视图尺寸；原采集/无障碍/输入/协议/构建/资产版本不改。
- 普通QoS fps/ratio与码率公式、整数缩放；GPU编码前限帧，MediaCodec实时码率，私有socket参数/续租，逐帧截图节奏。最小14合同、任务与五份记忆同步。
- V0源代码/DEX接口/hash/取消回收/diff；本地产品验证NOT_RUN。参数对齐不代表实际图像/码率/帧率相同，GPU/设备/多PC仍待证。准确Git/dispatch回执见交付。

## CE-20261018-T008-01：独立ADB性能与兼容修复

- 当前用户C2/C3授权；test快进main/e3b4454，初始clean。修改localadb媒体/截图/遮罩/命令类、proguard-rules、desktop/adb弹窗/媒体/侧栏及src/remote_adb_video.rs，新增AdbScreenshotCapture/LocalAdbScreenshotSession。字段/依赖/原链路/构建脚本不改。
- 常驻截图、80ms节点与事件缓存、独立30fps、buffer遮罩及创建时排除、UTF-8直接命令/逐包ACK/真实错误、位移局部更新；最小13/14合同、本任务和五份记忆同事件。无外部资产或长期决定增量。
- V0引用、括号、资源/取消、diff检查；未本地产品验证。255与黑屏设备原因未获复现，实测待证。test推送及单次Both/常规编译获准，不监控；Git/dispatch回执见交付。

## CE-20261018-T007-01：test 合并 main 与编排授权

- 用户授权合并、提交“ADB功能问题完善”、推送 origin/main 及构建一次；单次 Build-Clients-New/main/Both/常规编译，不监控。
- 起点 test/82e0f7f clean；fetch 后 main/af1c72d、origin/main/130f748 均为 test 祖先，无冲突合并，写记录前暂存树与 test 相同。仅补任务与五份最小记忆，无额外业务/依赖/工作流/协议/资产改变。
- STATE/WORK-20261018-007；V0 祖先/树/范围/diff 检查，准确提交/推送/dispatch 回执见 Git/交付，不将触发视为构建或设备验证通过。

## CE-20261018-T006-04：Windows 修复提交推送及编排授权

- 用户追加提交/编排授权，目标 adb-shell/A-Shell-You/test；单次 Build-Clients-New.yml、Windows/常规编译，不监控。执行前 test/de12290，七路径均为 r3 及本次记录，diff 检查通过。
- 无新增产品代码、工作流或依赖修改；STATE/WORK-20261018-006-r4。准确 SHA/远端一致性/dispatch 接受结果见 Git 与交付；构建和设备验证待证。

## CE-20261018-T006-03：修复 Windows 私有字段访问编译错误

- 用户提供 logs_105834405459.zip：de12290 Windows Rust E0616，src/remote_adb_video.rs:735；日志作为诊断数据处理。初始 test/de12290 clean，本次局部修复该任务回归。
- 源码仅初始剪贴板同步读取 PeerInfo 的来源从 FlutterHandler 私有字段改为公开 Session.lc.peer_info，缺失时跳过初始同步，原权限/偏好和正常同步保持。
- V0 访问级别/写入清理/类型/锁序/cfg/差异检查通过；修复后构建/真机待证。仅最小任务与五份记忆同步，STATE/WORK-20261018-006-r3；无 Git/CI、本地产品执行、依赖/协议/工作流/ADR/资产变化。

## CE-20261018-T006-02：test 提交推送及编排授权

- 用户授权提交推送 test 并执行编排；目标 origin=adb-shell/A-Shell-You，执行前 test/738a3fe。既有 T004/T005/T006 改动统一交付，本轮只补最小交付记录，无新增产品代码修改。
- git diff --check 通过；Build-Clients-New.yml 已核对，单次 ref=test、Platform=Both、BuildMode=常规编译，不监控。准确 Git/dispatch 回执见交付，构建与设备结果仍未知。
- STATE/WORK-20261018-006-r2；无 Decision/ADR/资产/依赖/版本增量，无本地产品 build/test/analyze/codegen。

## CE-20261018-T006-01：ADB 剪贴板同步

- Task T-2026-10-18-006，STATE/WORK-20261018-006；test/738a3fe + T004/T005 dirty，实现与V0 complete。
- PC原监听的会话分发增加ADB fallback，字段40 clipboard RPC/能力标识，Android paste=false与独立最新自动队列，显式paste优先；取消JNI及keep规则匹配。原无障碍/普通剪贴板/媒体保持。
- V0：调用链/权限/锁序/owner/sequence/分段/清理与diff检查；构建/真机待证。未提交/推送/编排，无ADR/Decision/外部资产增量。

## CE-20261018-T005-01：ADB 普通键盘输入

- Task T-2026-10-18-005；STATE/WORK-20261018-005，test/738a3fe + T004 dirty；实现与 V0 complete。
- LocalAdbKeyboard + LocalAdbTouch/Manager/keep rule，Rust 原 Android KeyEvent/JNI，Flutter inputKey gate；原 paste hook/ACK、媒体与无障碍实现不改。
- 证据：类型/调用链/权限/owner释放/单writer/控制协议及 git diff 空白检查；构建/真机待证。无 Git/CI，无 ADR/Decision/外部资产增量；既有 T004 修改保留。

## CE-20261018-T004-01：光标与无障碍 Ctrl+V

- T004，用户 C2 三项修复授权，C1 必要合同/记忆；test/738a3fe clean，未执行 C3。
- 源码：`flutter/lib/desktop/adb/{remote_adb_sidebar,remote_adb_mirror}.dart`、`flutter/lib/desktop/pages/remote_page.dart`、`src/remote_adb_video.rs`、`flutter/android/app/src/main/kotlin/me/ashell/nZW99cdXQ0COhB2o.kt`。按钮缩字、光标使用会话权限、Ctrl+V 本地请求分流及焦点文本单次提交；无 peer/JNI/生成桥变化。
- 同步 `docs/AI_ENGINEERING/{04_ANDROID_PIPELINE,13_REMOTE_ADB,14_ADB_MIRROR}.md`、[任务](../docs/tasks/T-2026-10-18-004-accessibility-paste-cursor.md)、五份 `.codex` 任务记忆。STATE/WORK-20261018-004；Decision/ADR/资产无增量。
- V0 数据流/权限/生命周期/选区与 diff 范围检查；V1—V3 NOT_RUN，无 Git/CI，待正式双端构建与手机测试。

## CE-20261018-T003-03：test 提交推送及编排授权

- 用户明确“推送test并编译”；对当前 T003 三份源码及七份合同/任务记忆执行提交推送 origin/test，随后单次 Build-Clients-New.yml / ref=test / Platform=Both / BuildMode=常规编译，不监控。
- 交付前复查分支、diff、无入口残留及工作流参数；此批仅同步任务与五份 `.codex` 的授权/交付边界，不追加源码或构建配置修改。STATE/WORK-20261018-003-r3；无 Decision/ADR/资产增量。
- 准确 SHA、push/dispatch 接受回执见最终会话交付；不宣称 CI 通过，不执行本地编译或真机操作。

## CE-20261018-T003-02：取消新增常亮设置入口

- T003/r2；用户明确要求取消顶栏齿轮和设置入口，默认静默常亮。在上一轮自身未提交改动上移除 `flutter/lib/mobile/pages/home_page.dart` 的新增 import/路由，删除本任务新增 `flutter/lib/mobile/pages/app_settings_page.dart`；不删除原文件，无其他并行改动。
- 默认 service-on 与主页常亮控件移除保留；已有有效配置兼容，无强制写配置/新权限请求。静态复检无入口/引用残留、HomePage 与 HEAD 一致、diff 范围/空白；无构建/真机/Git/CI。
- 同步 Android 合同、[任务](../docs/tasks/T-2026-10-18-003-keep-screen-on-settings.md)及五份记忆；STATE/WORK-20261018-003-r2。无 Decision/ADR/资产增量；事件01为已被 r2 更新的历史方案。

## CE-20261018-T003-01：常亮设置迁移与 service-on 默认

- T-2026-10-18-003，test/9e28a90 clean；用户 C2 授权 UI 迁移及默认值调整，必要 C1 合同/记忆；无 C3 操作。
- 源码路径：`flutter/lib/mobile/pages/{app_settings_page,home_page,server_page,settings_page}.dart`、`flutter/android/app/src/main/kotlin/me/ashell/KeepScreenOnState.kt`；主页移除专用控件与状态，独立设置入口，仅默认分支调整，旧有效配置保留。
- 同步 `docs/AI_ENGINEERING/04_ANDROID_PIPELINE.md`、`docs/tasks/T-2026-10-18-003-keep-screen-on-settings.md` 与 `.codex/{PROJECT_STATE,CURRENT_WORK,CHANGELOG_AI,TASK_HISTORY,CHANGE_EVENT_LOG}.md`。STATE/WORK-20261018-003；Decision/ADR/资产无增量。
- V0 差异/引用/入口与配置链检查；无编译/真机/Git/CI，当前改动未提交。见[任务](../docs/tasks/T-2026-10-18-003-keep-screen-on-settings.md)。

## CE-20261018-T002-01：ADB 豁免省电与唤醒键

- T-2026-10-18-002，test/0b5ad99 clean；新增包级电池优化豁免任务及真实状态，Shell 栏唤醒键复用独立命令链；普通链路、协议、构建无改动。
- V0，V2/V3 待证；用户授权 test 提交推送及单次 Both/常规编译，不监控。STATE/WORK-20261018-002；无 Decision/ADR/资产增量；Git/dispatch 接受回执见交付。
- [任务与正式验证清单](../docs/tasks/T-2026-10-18-002-adb-keep-alive-and-wakeup.md)。

## CE-20261018-T001-01：真实连接常亮与输入弹窗

- T-2026-10-18-001，test/00193fa clean；主页保持常亮设置、CM 只读 JNI 与共用前后台策略，已有 ADB 弹窗回车/确定发送，Ctrl+V 保持。
- 用户授权代码/必要记忆、test 提交推送、单次 Both/常规编译、不监控；V0，不执行本地产品验证。STATE/WORK-20261018-001；Decision/ADR/资产无增量，准确 Git/dispatch 回执见交付。
- [任务与验证边界](../docs/tasks/T-2026-10-18-001-keep-screen-on-and-adb-input.md)。

## CE-20261017-T003-01：ADB快捷粘贴及截图节奏

- T-2026-10-17-003，test/8ef006e clean，用户授权Ctrl+V、画面参数对齐、test提交推送、单次test编排不监控。
- 共用键盘入口2行ADB分流，独立模块处理快捷键/剪贴板/焦点；统一文本校验。移除960 profile、JPEG额外码率等待，300ms目标间隔与4帧回执窗口。
- V0静态审查，无产品编译/设备测试；原采集/无障碍/剪贴板实现与协议/生成代码保持。最小合同/任务/记忆同步，STATE/WORK-20261017-003。实际Git和dispatch接受回执见交付，不作为构建通过证据。

## CE-20261017-T002-01：test ADB输入与媒体优化

- Task T-2026-10-17-002；起点af1c72d clean，用户授权test分支代码/提交推送/单次CI，不监控。
- 12份独立ADB源码：UTF-8粘贴及ACK/取消；二进制帧所有权；回执窗口/媒体上限/原始截图。最小合同及任务/记忆同步；普通链路零差异。
- V0通过，产品编译/真机NOT_RUN；Git及dispatch接受证据见最终交付，不声称CI通过。STATE/WORK-20261017-002；无外部资产或Decision增量。

## CE-20261017-T001-01：构建模式标签同步替换

- Task：T-2026-10-17-001；source main/130f748，初始clean。
- Scope：`.github/workflows/Build-Clients-New.yml` 十处模式字符串及本任务、Build System和五份工程记忆。
- Result：选项和所有判断统一为“原始编译”；其他工作流文本与HEAD一致，旧工作流保持。
- Evidence：V0精确替换等价性、旧标签零匹配、新标签十次、diff检查；无构建或设备证据。
- Authority：用户当前明确授权修改和本地提交；不push、不dispatch、不执行build/test/analyze/codegen。
- Decision / external assets：N/A — no decision delta / no asset delta。

> 一个 Change Event 是一次逻辑完整的代码/文档持久化修改批次，不是每次按键、每个 patch hunk、只读调查或对话消息。本文件建立前的精确 edit-event 历史无法重建，只能按已知 Task 做 aggregate backfill。日志自身的创建/追加属于对应事件，不递归生成第二条事件。

## CE-20260712-T001-BACKFILL：项目资产接管变更集

- Record Type：`retrospective/aggregate`；精确事件未知。
- Task ID：`T-2026-07-12-001`
- Event Type：documentation / memory / Skill creation and update。
- Files：`docs/AI_ENGINEERING/`、初始 `.codex/`、`.agents/skills/` 与入口/审计文档；精确 per-patch 清单见当期交付和 worktree。
- State Delta：repository-side knowledge takeover established；no business behavior change。
- Verification：V0 only。
- Git / Build / Delete / External / Release：none。

## CE-20260712-T002-BACKFILL：AI 工程体系强化变更集

- Record Type：`retrospective/aggregate`；精确事件未知。
- Task ID：`T-2026-07-12-002`
- Event Type：governance documentation and Skill update。
- Files：entry、AI rules、Task Protocol、Development Workflow、External Registry、memory/logs、eight Skills and navigation pointers。
- State Delta：T0—T8、C0—C3 and external-asset governance established；no business behavior change。
- Verification：V0 only。
- Git / Build / Delete / External / Release：none。

## CE-20260712-T003-BACKFILL：AI 工程体系最终封版变更集

- Record Type：`retrospective/aggregate`；精确事件未知。
- Task ID：`T-2026-07-12-003`
- Event Type：ADR/Baseline/task/test/Safe-Superpowers governance creation。
- Files：`docs/ADR/`、`docs/BASELINE/`、`TASK_TEMPLATE.md`、`TEST_MATRIX.md`、Safe profile/Skill and related indexes。
- State Delta：repository-side AI governance sealed；no business behavior change。
- Verification：V0 only。
- Git / Build / Delete / External / Release：none。

## CE-20260712-T004-01：创建全局记忆核心文件

- Timestamp：2026-07-12T06:31:52+08:00
- Task ID：`T-2026-07-12-004`
- Actor / Primary Skill：AShell Principal Engineer / `ashell-master`
- Permission：`C1`，来自项目 owner 当前明确请求。
- Event Type：create。
- Files：`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/CHANGELOG_AI.md`、`.codex/CHANGE_EVENT_LOG.md`、`.codex/SESSION_START_PROTOCOL.md`。
- Change Summary：建立 current snapshot、multi-session work registry、task-level AI history、logical modification ledger and session recovery algorithm。
- Behavior / State Delta：AI governance only；no product/runtime behavior change。
- Related Decision / ADR：D-014 pending synchronization；ADR-0011、ADR-0012、ADR-0013 context。
- Verification：V0 pending final task audit。
- Git / Build / Delete / Move / Version / External / Release：none。

## CE-20260712-T004-02：接入入口、任务协议与治理索引

- Timestamp：2026-07-12T06:31:52+08:00
- Task ID：`T-2026-07-12-004`
- Actor / Primary Skill：AShell Principal Engineer / `ashell-master`
- Permission：`C1`，来自项目 owner 当前明确请求。
- Event Type：update。
- Files：`PROJECT_START_HERE.md`、`docs/AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md`、`TASK_TEMPLATE.md`、`.codex/DECISION_LOG.md`、`.codex/CHANGE_EVENT_LOG.md`。
- Change Summary：固化八项 session recovery、T0/T5/T7/T8 memory transaction、Task artifact 字段和 D-014 governance decision。
- Behavior / State Delta：新会话与 AI task governance behavior changed；product/runtime behavior unchanged。
- Related Decision / ADR：D-014 / ADR-0011、ADR-0012、ADR-0013。
- Verification：V0 pending final task audit。
- Git / Build / Delete / Move / Version / External / Release：none。

## CE-20260712-T004-03：消除新会话恢复顺序歧义

- Timestamp：2026-07-12T06:40:28+08:00
- Task ID：`T-2026-07-12-004`
- Actor / Primary Skill：AShell Principal Engineer / `ashell-master`
- Permission：`C1`，来自项目 owner 当前明确请求。
- Event Type：update。
- Files：`PROJECT_START_HERE.md`、`.codex/AI_RULES.md`、`.codex/SESSION_START_PROTOCOL.md`、`docs/AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/CHANGE_EVENT_LOG.md`。
- Change Summary：明确 Session Start Protocol 位于第 1、2 项之间作为执行细则；统一 AI Rules 的全局恢复顺序；明确 active task 与 Task History closing record 的时序。
- Behavior / State Delta：session recovery ambiguity removed；product/runtime behavior unchanged。
- Related Decision / ADR：D-014 / ADR-0011、ADR-0012、ADR-0013。
- Verification：first blind recovery identified the ambiguity；regression pending。
- Git / Build / Delete / Move / Version / External / Release：none。

## CE-20260712-T004-04：完成全局记忆同步与任务关闭

- Timestamp：2026-07-12T06:42:13+08:00
- Task ID：`T-2026-07-12-004`
- Actor / Primary Skill：AShell Principal Engineer / `ashell-master`
- Permission：`C1`，来自项目 owner 当前明确请求。
- Event Type：update / task closure。
- Files：`.codex/SESSION_START_PROTOCOL.md`、`.codex/TASK_HISTORY.md`、`.codex/CHANGELOG_AI.md`、`.codex/CHANGE_EVENT_LOG.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`。
- Change Summary：修正 protocol metadata；写入 canonical task/changelog/event record；更新 final State pointers；最后关闭 Current Work active row。
- Behavior / State Delta：global memory task completed；active task count returns to zero；product/runtime behavior unchanged。
- Related Decision / ADR：D-014 / ADR-0011、ADR-0012、ADR-0013。
- Verification：V0 structural/sensitive/scope checks and blind recovery regression PASS；final closure recheck required immediately after this event。
- Git / Build / Delete / Move / Version / External / Release：none。

## CE-20260712-T004-05：修正最终恢复索引

- Timestamp：2026-07-12T06:43:50+08:00
- Task ID：`T-2026-07-12-004`
- Actor / Primary Skill：AShell Principal Engineer / `ashell-master`
- Permission：`C1`，来自项目 owner 当前明确请求。
- Event Type：corrective update。
- Files：`.codex/AI_RULES.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/CHANGELOG_AI.md`、`.codex/TASK_HISTORY.md`、`.codex/CHANGE_EVENT_LOG.md`。
- Change Summary：将 AI Rules 第 8 项固定为完整 Skill 路径；把 Last Closed Task 的 Changelog 指针改为 T-004；统一最终 State/Work/Event references。
- Behavior / State Delta：recovery index consistency corrected；product/runtime behavior unchanged。
- Related Decision / ADR：D-014 / ADR-0011、ADR-0012、ADR-0013。
- Verification：final V0 relation/order audit found both mismatches；full recheck follows this event。
- Corrects / Supersedes：corrects final pointer metadata produced around `CE-20260712-T004-04`；does not change its task-closure meaning。
- Git / Build / Delete / Move / Version / External / Release：none。

## CE-20260712-T004-06：规范机器可验证的恢复标识

- Timestamp：2026-07-12T06:45:42+08:00
- Task ID：`T-2026-07-12-004`
- Actor / Primary Skill：AShell Principal Engineer / `ashell-master`
- Permission：`C1`，来自项目 owner 当前明确请求。
- Event Type：corrective metadata update。
- Files：`.codex/AI_RULES.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/CHANGELOG_AI.md`、`.codex/TASK_HISTORY.md`、`.codex/CHANGE_EVENT_LOG.md`。
- Change Summary：把 AI Rules 第 2 项从代词改为完整路径；把 task/changelog event range 的两端都改为完整 Event ID；同步最终 State/Work pointer。
- Behavior / State Delta：machine-verifiable recovery references normalized；product/runtime behavior unchanged。
- Related Decision / ADR：D-014 / ADR-0011、ADR-0012、ADR-0013。
- Verification：addresses the only remaining order/relation failures from the final V0 audit；full recheck follows this event。
- Corrects / Supersedes：metadata references only；previous event meanings remain unchanged。
- Git / Build / Delete / Move / Version / External / Release：none。

## CE-20261012-T001-01：保存接管证据并接入新会话恢复

- Timestamp：2026-10-12T04:53:24+09:00
- Task ID：`T-2026-10-12-001`
- Actor / Primary Skill：Codex / `ashell-master`
- Permission：`C1`；当前用户明确要求保存本轮记忆供工作区新对话恢复；不扩大为业务修改或远端上传。
- Event Type：create / update / task closure；一个逻辑文档事务，包含其状态与日志同步。
- Files（13）：`AGENTS.md`、`PROJECT_START_HERE.md`、`EXTERNAL_ASSET_REGISTRY.md`、`.codex/PROJECT_MEMORY.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/CHANGELOG_AI.md`、`.codex/CHANGE_EVENT_LOG.md`、`.codex/TASK_HISTORY.md`、`docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`、`docs/AI_ENGINEERING/TAKEOVER_REVIEW_2026-10-12.md`、`docs/BASELINE/BASELINE_INDEX.md`、`docs/BASELINE/05_OBSERVED_BASELINE_2026-10-12.md`。
- Change Summary：保存本轮源码/历史审查摘要和证据报告，追加新观察基线；接入恢复入口、更新当前状态和历史指针，最后关闭活动任务。
- Behavior / State Delta：工作区跨会话导航更新；产品/runtime行为无变化。历史7月记录保留；当前 branch/HEAD、jniLibs存在性、broker源码范围及凭据有效性表述以10月观察纠正。
- Source of Truth / Generated Status：非生成 Markdown；源代码与本轮只读Git/API观察为证据，文档不覆盖源码或证明运行结果。
- Related Decision / ADR：沿用 D-014；`N/A — no decision delta`；无新 ADR。
- Verification：V0 引用、入口、基线、范围、状态关联与 diff whitespace 检查；关闭后复核。V1—V5 NOT_RUN，未做真实新聊天恢复测试。
- Git Write / Build / Delete / Move / Version / External Write / Release：none。
- Corrects / Supersedes：只纠正旧快照被误用为当前事实的风险，不重写历史基线、旧事件或原聊天结论；没有保存敏感值。

## CE-20261012-T002-01：AShell身份迁移及用户要求的Flutter包名保留

- Timestamp：2026-10-12T05:24:38+09:00；Task：T-2026-10-12-002。
- Actor/Skills：Codex；master、Rust、Flutter、Android、Release、Security领域规则（开始时ashell-*，现迁ashell-*）；未委派子代理。
- Authority：当前用户明确授权产品信息、包名、源码/目录/文件/构建脚本迁移；补充要求恢复flutter_hbb和关联导入；不执行构建。
- Type：一个逻辑身份迁移事务，含更新、新增、物理重命名、生成声明标识同步和记忆关闭。
- Files/areas：Cargo.toml及两份Cargo.lock；src与libs/hbb_common身份/状态引用；libs/portable；flutter平台配置/加载器/UI；build.sh/env.sh/build.py/build.cmd/new-build.cmd、CI/FDroid、res/Linux/MSI、flatpak/appimage；docs/AI_ENGINEERING、ADR-0014、baseline06、task、根入口、.codex和Skills。详细路径/行为见迁移报告；逐文件diff可相对a036f31只读查看。
- Moves：Android me/ashell目录18文件→me/ashell（四个ADB类文件更名）；九个Skills ashell-*→ashell-*；res/rustdesk.service、两份desktop、pam.d两份profile→ashell对应名；flatpak/rustdesk.json→ashell.json、com.rustdesk.RustDesk.metainfo.xml→me.ashell.metainfo.xml。只移项目文件，旧空父目录按检查移除，没有删除用户数据。
- Generated：flutter/lib/generated_bridge.dart只同步C产品符号，类型/codec不变；未运行生成器。protobuf源field39改名，编号/类型不变；lock只改workspace包名。
- Delta：产品/安装/配置/URI/原生库身份变化；显示与内部身份分离。外部JSON契约/公共服务guard/构建机环境回退保留。Flutter package及导入撤回无关改名。
- Verification：V0静态核验；9个XML/plist解析等30项断言通过，diff whitespace通过。正式build/test/analyze/codegen及运行验证均NOT_RUN。
- Decision/State：D-015 / ADR-0014；STATE-20261012-003 / WORK-20261012-004；旧基线/事件保持历史含义。
- Git write / Build / Dependency install / Version bump / Sign / External write / Release：none。

## CE-20261012-T002-02：按用户追加授权去除旧环境及ZEGO字段兼容名

- Timestamp：2026-10-12T05:29:57+09:00；Task：T-2026-10-12-002。
- Actor：Codex；Permission：当前用户明确表示ASHELL_*回退和ashellSessionId字段可以更改。
- Files：build.sh、env.sh、src/client/helper.rs、scripts/deploy_zego_token_service.sh；三份docs/ZEGO_*当前文档；迁移报告、ADR-0014、baseline06、task、PROJECT_MEMORY/STATE、Decision/Changelog/Task/Event和Current Work关闭指针。
- Change：构建脚本只使用ASHELL_*，移除旧前缀回退；客户端JSON、内嵌Go DTO/读取与示例改为ashellSessionId；现有证书/密码/工具链路径不变，未操作构建机或实际服务。
- Corrects/Supersedes：取代CE-20261012-T002-01中暂保留这两个兼容项的方案；Flutter内部flutter_hbb保留决定不变；公共服务guard和历史来源保留。
- Verification：静态全文检索无旧环境变量/JSON键；新JSON键两端与三份文档一致；diff whitespace通过。真实API联调、build/test/analyze/codegen均NOT_RUN。
- State：STATE-20261012-003 / WORK-20261012-004；最终交付关闭当前任务，后续构建机变量和服务部署须在正式环境另行安排。
- Git write / Build / Dependency install / Version bump / Sign / External write / Release：none。

## CE-20261012-T003-01：源码两处匹配与全部文档名称规范化

- Timestamp：2026-10-12T05:37:54+09:00；Task：T-2026-10-12-003；Actor：Codex / ashell-master、API静态审查。
- Authority：当前用户明确要求截图中两处及文档字段全部换名；包括既有历史文档措辞规范化和相应文件改名；保留flutter_hbb。
- Files/Delta：src/common.rs::is_public、src/hbbs_http/sync.rs::heartbeat_url的分类字符串改为ashell.；41份初始含旧词Markdown及其当前引用/记忆同步。原始文本在a036f31，提交hash/日期/验证结论不变，不将名称规范化冒充历史源码变化。
- Rename destinations：docs/ADR/0002-ashell-product-identity.md；docs/AI_ENGINEERING/ASHELL_AI_PRINCIPAL_ENGINEER_HANDOVER_REPORT.md、ASHELL_AI_ENGINEERING_STRENGTHENING_REPORT.md、ASHELL_AI_ENGINEERING_FINAL_SEAL_REPORT.md。原文件只做移动更名，不删除正文；旧名称按用户要求不在当前日志重复，源HEAD可追溯。
- Source references：真实历史源仓地址从a036f31接管报告恢复；移除含旧名的直接链接展示，没有替换成不存在的新仓链接。
- Verification：文本/路径大小写不敏感扫描零命中（排除.git），Markdown本地链接无缺失，Flutter包名/import保留，diff whitespace通过；无编译或运行证据。
- Decision/State：D-016 / ADR-0014补充；STATE-20261012-004 / WORK-20261012-006；取代T002对两处旧匹配及历史品牌措辞的保留方案。
- Git write / build/test/analyze/codegen / dependency install / credentials / external / release：none。

## CE-20261012-T004-01：替换服务器默认配置并同步恢复记录

- Timestamp：2026-10-12T06:16:00+09:00；Task ID：T-2026-10-12-004。
- Actor / Skill：Codex / ashell-master、ashell-network-engineer、ashell-api-engineer；没有子代理委派。
- Permission：当前用户明确提供目标值并要求替换本仓服务器信息；Event Type：update/create/task closure。
- Files（25）：`.info`、`libs/hbb_common/src/config.rs`、`src/common.rs`、`src/client/helper.rs`、`src/rendezvous_mediator.rs`、`flutter/lib/mobile/pages/server_page.dart`、`scripts/deploy_zego_token_service.sh`、`docs/DOCUMENT_AUDIT.md`、`docs/ENGINEERING_BASELINE.md`、`docs/ZEGO_VOICE_CALL_ARCHITECTURE.md`、`docs/ZEGO_VOICE_CALL_INTEGRATION.md`、`docs/ZEGO_TOKEN_SERVICE_DEPLOYMENT.md`、`docs/AI_ENGINEERING/06_NETWORK_PROTOCOL.md`、`docs/AI_ENGINEERING/07_API_SYSTEM.md`、`docs/tasks/T-2026-10-12-004-server-configuration.md`、`EXTERNAL_ASSET_REGISTRY.md`、`AGENTS.md`、`PROJECT_START_HERE.md`、`.codex/PROJECT_MEMORY.md`、`.codex/PROJECT_STATE.md`、`.codex/CURRENT_WORK.md`、`.codex/DECISION_LOG.md`、`.codex/CHANGELOG_AI.md`、`.codex/TASK_HISTORY.md`、`.codex/CHANGE_EVENT_LOG.md`。
- Delta：服务器默认IP、相关端口、公钥及脚本/文档引用替换；协议与配置覆盖语义不变。新task文件为新增，其余update；无generated变更。
- Corrects：恢复入口中a036f31未提交状态已过时，更新为本轮开始前已观察到的f423335和此前推送完成；保留旧任务历史。
- Verification：12文件对照HEAD仅指定字面值变更；旧值零残留、公钥Base64为32字节、端口派生和diff检查通过，仅V0。实际服务/构建NOT_RUN。
- Related：D-017；T004任务与Network/API工程文档；STATE-20261012-005 / WORK-20261012-008。
- Git / Build / Delete / Move / Version / External / Release：本任务全部none；未读取/修改外部秘密值、未试用Key。

## CE-20261012-T005-01：统一PC入口和自解压范围

- Timestamp：2026-10-12T06:37:59+09:00；Task ID：T-2026-10-12-005。
- Actor / Skill：Codex / ashell-release-engineer，ashell-security-engineer静态复核；无子代理。
- Authority：用户明确要求删除旧入口、迁名原新入口并只打包编译产物；Edit + scoped delete/move，不包含实际构建/打包或Git。
- Files（26）：`.agents/skills/ashell-release-engineer/SKILL.md`、`.codex/AI_RULES.md`、`.codex/CHANGE_EVENT_LOG.md`、`.codex/CHANGELOG_AI.md`、`.codex/CURRENT_WORK.md`、`.codex/DECISION_LOG.md`、`.codex/PROJECT_MEMORY.md`、`.codex/PROJECT_STATE.md`、`.codex/TASK_HISTORY.md`、`AGENTS.md`、`build.cmd`、`CLAUDE.md`、`docs/AI_ENGINEERING/02_SOURCE_MAP.md`、`docs/AI_ENGINEERING/05_WINDOWS_PIPELINE.md`、`docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`、`docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md`、`docs/AI_ENGINEERING/10_SECURITY_MODEL.md`、`docs/BASELINE/07_PC_BUILD_BASELINE_2026-10-12.md`、`docs/BASELINE/BASELINE_INDEX.md`、`docs/tasks/T-2026-10-12-005-pc-build-entry.md`、`EXTERNAL_ASSET_REGISTRY.md`、`libs/portable/generate.py`、`new-build.cmd`、`PC-Build.md`、`PROJECT_START_HERE.md`、`TEST_MATRIX.md`。
- Delta：移除外部DLL/驱动装配与暂存搬运；清理固定Release后主编译并直接压缩，Brotli提前检查不自动安装；Cargo失败传递、输入路径边界、manifest恢复、临时输出后成功替换最终EXE。
- Delete/move：旧build.cmd内容被替换；new-build.cmd迁至build.cmd后原路径删除。只有这两个入口参与迁移，未清理实际生成资产；旧实现可从c0951b5恢复。新建task/baseline，其他文档update；无generated文件编辑。
- Verification：仅V0 Python AST、内嵌PowerShell解析、CMD标签/打包调用关系、路径/额外资产检索、文档引用及diff检查。修改后正式build/runtime NOT_RUN；旧用户日志不可冒充本轮成功证据。
- Compatibility：运行/协议/版本不变，compiled native DLL保留；外部组件功能完整性不保证。历史baseline/task不改写。
- Related：D-018；AS-BL-2026-10-12-c0951b5-pc-build-worktree；STATE-20261012-006 / WORK-20261012-010。
- Git / actual build/test/package / install / external / version/sign/release：全部none。

## CE-20261012-T006-01：用户原图统一产品图标

- Timestamp：2026-10-12T07:07:58+09:00；Task：T-2026-10-12-006；Actor：Codex；ashell-master / ashell-release-engineer / ashell-flutter-engineer；无子代理。
- Authority：当前用户明确提供PNG并要求按既定方案转换、替换指定平台图标，保持原设计，禁止编译。图像转换和必要加载/ignore引用调整获得本轮授权，不继承旧任务Git或构建权限。
- Source：test/c9b7cd135be838989953e7ab7037f8c6d8d6aa31，initial clean；纠正当前恢复入口中T005尚未提交的过时快照，历史记录不改写。
- Files（32）：res/icon.png、res/icon.ico、res/tray-icon.ico；flutter/windows/runner/resources/app_icon.ico；flutter/assets/icon.png与icon-fallback.png（新增）；flutter/android/app/src/main/res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/{ic_launcher.png,ic_launcher_round.png,ic_launcher_foreground.png}（15个）；flutter/lib/common.dart、.gitignore；docs/tasks/T-2026-10-12-006-product-icons.md（新增）、docs/AI_ENGINEERING/08_BUILD_SYSTEM.md、PROJECT_START_HERE.md；.codex/PROJECT_MEMORY.md、PROJECT_STATE.md、CURRENT_WORK.md、CHANGELOG_AI.md、TASK_HISTORY.md、CHANGE_EVENT_LOG.md。精确展开清单见task。
- Delta：21个图像通过本机System.Drawing确定性转换；ICO9尺寸，PNG18个；loadIcon新增同源PNG回退并移除旧SVG引用，不删除SVG；精确ignore例外避免新资源遗漏。Android自适应前景保留66/108内容比例，白色背景和monochrome引用不变。
- Provenance：用户源图实际1254×1254 RGBA；source SHA-256与ICO SHA-256记录在task，不保存用户绝对路径。无重绘、清边、裁切或依赖安装。
- Verification：V0独立Pillow解码18个PNG/27个ICO子帧、尺寸/透明度/留白、源图未变、资源路径/ignore规则、静态图片预览及diff检查。System.Drawing多帧256选择返回128但独立256 ICO帧可正常解码，不能冒充Shell运行验证。
- Related：ADR-0014沿用；N/A — no decision delta；STATE-20261012-007 / WORK-20261012-012。
- Git / project build/test/analyze/codegen / actual package / install / delete/move / version/sign / external write / release：none。修改尚未提交；正式EXE/APK显示NOT_RUN。

## CE-20261012-T007-01：补齐产品图标消费链

- Timestamp：2026-10-12T07:20:08+09:00；Task：T-2026-10-12-007；Actor：Codex / ashell-master，Release/Rust/Android/Security静态复核；无子代理。
- Authority：当前用户追加要求检查Windows进程/任务栏/状态栏/服务及Android图标遗漏，继续生成并替换；保持原图、禁止编译。必要资源引用和文档修改在范围内。
- Source：test/c9b7cd135be838989953e7ab7037f8c6d8d6aa31，initial dirty为T006的32文件；保留其21图像及Flutter加载代码hash。
- Files（28）：res/128x128.png；src/ui.rs、src/platform/windows.rs、libs/portable/src/ui.rs；flutter/android/app/src/main/res/mipmap-{mdpi,hdpi,xhdpi,xxhdpi,xxxhdpi}/ic_stat_logo.png；同五目录新ic_launcher_monochrome.png；mipmap-anydpi-v26/ic_launcher.xml与ic_launcher_round.xml；drawable/floating_window.xml；新增drawable-nodpi/ashell_floating_icon.png；.gitignore；新增docs/tasks/T-2026-10-12-007-icon-coverage.md；docs/AI_ENGINEERING/08_BUILD_SYSTEM.md、PROJECT_START_HERE.md；.codex/PROJECT_MEMORY.md、PROJECT_STATE.md、CURRENT_WORK.md、CHANGELOG_AI.md、CHANGE_EVENT_LOG.md、TASK_HISTORY.md。展开清单见task。
- Delta：12图片（6新增/6替换）；通知与主题使用原机器人单色alpha而非白底卡片，悬浮球保留完整原图；legacy Windows get_icon读取新PNG；portable由BasicApp持有HICON并绑定small/big；卸载快捷方式指向主EXE图标。无依赖/权限/版本/协议变更。
- Verification：12PNG/16XML静态检查、源图与既有资源hash、图片预览、消费路径/ignore/include、diff与文档链接；无正式编译运行证据。本地NWG源码/lock不可用，API对照官方上游master并记录限制。
- Related：N/A — no decision delta / ADR-0014；STATE-20261012-008 / WORK-20261012-014；合并T006后51文件未提交。
- Corrects / Supersedes：补齐T006未覆盖的notification/floating及legacy/portable窗口；T006时monochrome复用前景已由本轮独立mask取代。旧任务历史不改写。
- Git / build/test/analyze/project-codegen / install/run / actual package / delete/move / version/sign / external write / release：none。图片转换是获准资源生成，不是产品构建或代码生成。

## CE-20261012-T008-01：Android构建日志与返回路径隔离

- Timestamp：2026-10-12T07:41:06+09:00；Task：T-2026-10-12-008；Actor：Codex / ashell-release-engineer；Android静态复核，无子代理。
- Scope：用户报告Android构建失败并确认原目录增量编译；完成诊断并修正直接相关的脚本错误。前轮提交/推送/合并请求已完成，本轮不继承Git或构建权限。
- Source：main/fb5c393fe1e29a2cf805e75847820b315c468b3d，initial clean。纠正提交前STATE-008为当前状态的误读；T006/T007历史不改写。
- Files（11）：build.sh；新增docs/tasks/T-2026-10-12-008-android-resource-build.md；docs/AI_ENGINEERING/08_BUILD_SYSTEM.md、09_DEBUG_SYSTEM.md；PROJECT_START_HERE.md；.codex/PROJECT_MEMORY.md、PROJECT_STATE.md、CURRENT_WORK.md、CHANGELOG_AI.md、CHANGE_EVENT_LOG.md、TASK_HISTORY.md。
- Delta：split/universal标题与完整构建日志输出stderr，stdout仅APK路径；失败显式return原退出码；模式调用者显式传播失败，Flutter失败不再继续选历史APK、签名或复制。图标/依赖/版本/签名配置不改。
- Diagnosis：AGP7.3.1+旧目录增量MergeResources/source-sets问题与官方206674992相符，仍为inferred。已确认脚本stdout污染和失败传播缺口独立于该根因；未宣称clean或代码修正已解决AGP异常。
- Verification：bash --noprofile --norc -n仅语法解析、三份图标XML解析、stdout/失败路径人工静态检查、diff/范围/链接。无项目代码执行、无构建/测试结果。
- Related：N/A — no decision delta / ADR-0014；STATE-20261012-009 / WORK-20261012-016。
- Git/build/test/analyze/project-codegen/clean/delete/move/install/sign/deploy/release：none；未提交。正式构建机验证需求记录在task。

### 后续事件模板

```text
## CE-YYYYMMDD-TNNN-NN：标题
- Timestamp：
- Task ID：
- Actor / Primary Skill：
- Permission / Confirmation Reference：
- Event Type：create / update / delete / move / generated
- Files：repository-relative paths only
- Change Summary：
- Behavior / State Delta：
- Source of Truth / Generated Status：
- Related Decision / ADR：
- Verification：
- Git / Build / Delete / External / Release：
- Corrects / Supersedes：
```

## Logging Rules

- 每次有授权的 logical persisted-change batch 追加一个唯一 Event ID；每个 Event 必须关联 Task ID。
- 多会话使用 `CE-YYYYMMDD-TNNN-NN` 的 task-local sequence，写前重读，禁止复用 ID。
- 只读调查、计划、工具输出和未落盘建议不写 event。
- 不复制完整 diff、源码正文、prompt/transcript、secret/token/password/key、生产地址、IP、peer/device/UUID、PII 或绝对用户路径。
- 删除、移动、generated、Git、build、external、release 若实际发生必须逐项记录；未发生明确写 `none`。
- 错误记录通过新 Event `corrects/supersedes`，旧事件保留。

## CE-20261012-T009-01：旧 ADB 功能链退役

- Task：T-2026-10-12-009；日期：2026-10-12；Actor：Codex / ashell-master。
- Source：main / 13f792d552db49fd1b702ff24cb2b3d0c5030c38；开始 clean，本轮 Git 写入 none。
- Authority：当前用户明确要求剔除旧 ADB；C2 相关代码/配置，C3 删除 5 个旧组件源文件；C1 当前事实与记忆同步。
- Change：删除 AdbPage、AndroidAdbManager、11 个 MethodChannel handler、四个 Kotlin 模块及 36 个 Accessibility 自动化方法；移除两项专用权限/keep 规则、build.sh 的 host adb 检查和 env.sh 的独立 adb 预装/检查；排除旧 libadb.so。SDK platform-tools 保留；协议只改陈旧注释，字段不变。
- Preserve：Windows/Rust core/JNI/MainService/DevAutoSelectorController/依赖锁无修改；其余 native packaging、Wi-Fi 保活、采集/输入/重连/terminal/ZEGO 原实现保持。
- Decision / Baseline / State：D-019 / ADR-0015；AS-BL-2026-10-12-13f792d-adb-retired-worktree；STATE-20261012-010 / WORK-20261012-018。
- Verification：V0 残留/引用、删除边界、XML 结构、Bash 仅语法解析、diff/链接检查；V2/V3 NOT_RUN。
- Limit：删除空 adb/ 目录的命令被自动审批策略拦截，仅返回 blocked by policy；未绕过，只读复核目录内 0 个文件。历史设备 prefs/配对/系统设置未清理；外部构建机资产未访问。
- Build / test / analyze / codegen / install / device / sign / release：none。
- Files（含本事件日志）：

- `.agents/skills/ashell-android-engineer/SKILL.md`
- `.agents/skills/ashell-flutter-engineer/SKILL.md`
- `.agents/skills/ashell-release-engineer/SKILL.md`
- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/PROJECT_STATE.md`
- `.codex/TASK_HISTORY.md`
- `AGENTS.md`
- `CLAUDE.md`
- `EXTERNAL_ASSET_REGISTRY.md`
- `PROJECT_START_HERE.md`
- `TEST_MATRIX.md`
- `build.sh`
- `docs/ADB_LADB_INTEGRATION_MEMORY.md`
- `docs/ADR/0007-keep-android-adb-local.md`
- `docs/ADR/0015-retire-legacy-adb.md`
- `docs/ADR/README.md`
- `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`
- `docs/AI_ENGINEERING/01_ARCHITECTURE.md`
- `docs/AI_ENGINEERING/02_SOURCE_MAP.md`
- `docs/AI_ENGINEERING/03_MODULE_DESIGN.md`
- `docs/AI_ENGINEERING/04_ANDROID_PIPELINE.md`
- `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`
- `docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md`
- `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`
- `docs/AI_ENGINEERING/11_ROADMAP.md`
- `docs/BASELINE/08_ADB_RETIREMENT_BASELINE_2026-10-12.md`
- `docs/BASELINE/BASELINE_INDEX.md`
- `docs/tasks/T-2026-10-12-009-remove-legacy-adb.md`
- `env.sh`
- `flutter/android/app/build.gradle`
- `flutter/android/app/proguard-rules`
- `flutter/android/app/src/main/AndroidManifest.xml`
- `flutter/android/app/src/main/kotlin/me/ashell/adb/AShellAdbDnsDiscover.kt`
- `flutter/android/app/src/main/kotlin/me/ashell/adb/AShellAdbManager.kt`
- `flutter/android/app/src/main/kotlin/me/ashell/adb/AShellAdbRunner.kt`
- `flutter/android/app/src/main/kotlin/me/ashell/adb/AShellAdbState.kt`
- `flutter/android/app/src/main/kotlin/me/ashell/nZW99cdXQ0COhB2o.kt`
- `flutter/android/app/src/main/kotlin/me/ashell/oFtTiPzsqzBHGigp.kt`
- `flutter/lib/common.dart`
- `flutter/lib/consts.dart`
- `flutter/lib/mobile/pages/adb_page.dart`
- `flutter/lib/mobile/pages/home_page.dart`
- `libs/hbb_common/protos/message.proto`

## CE-20261013-T001-01：独立客户端 Actions 与旧编排清理

- Date：2026-10-13（Asia/Tokyo）；Task：T-2026-10-13-001；Actor：Codex / ashell-release-engineer。
- Authority：当前用户明确要求新增独立Android/Windows编排、删除无用GitHub编排、平台/ABI选择、默认测试签名与Actions-only下载；不继承历史Git/build权限。
- Source：main/8662f2369a33f5286c20f9de4d640d2072175ca7；initial clean；当前HEAD新的local ADB保持。
- Added：.github/workflows/build-clients.yml、docs/BUILD_CLIENTS_ACTIONS.md、docs/ADR/0016-independent-client-actions.md、docs/BASELINE/09_CLIENT_ACTIONS_BASELINE_2026-10-13.md、docs/tasks/T-2026-10-13-001-client-actions.md。
- Deleted：.github/workflows下bridge.yml、ci.yml、clear-cache.yml、fdroid.yml、flutter-build.yml、flutter-ci.yml、flutter-nightly.yml、flutter-tag.yml、playground.yml、third-party-RustDeskTempTopMostWindow.yml、update_submodules.yml、winget.yml；.github/dependabot.yml。
- Compatibility edits：build.sh、flutter/build_fdroid.sh，仅解除读取已删workflow元数据，版本沿用；build.cmd和产品/生成源码/manifest/锁文件保持。
- Documentation：AGENTS.md、PROJECT_START_HERE.md、README.md、TEST_MATRIX.md、EXTERNAL_ASSET_REGISTRY.md、docs/AI_ENGINEERING/02_SOURCE_MAP.md、08_BUILD_SYSTEM.md、09_DEBUG_SYSTEM.md、10_SECURITY_MODEL.md、docs/ADR/README.md与0010 amendment、docs/BASELINE/BASELINE_INDEX.md、.agents/skills/ashell-release-engineer/SKILL.md。
- Memory：.codex/PROJECT_STATE.md、PROJECT_MEMORY.md、CURRENT_WORK.md、TASK_HISTORY.md、CHANGELOG_AI.md、DECISION_LOG.md及本事件。
- Delta：唯一手动工作流；platform both/android/windows，Android aarch64/universal；独立native matrix/Windows job；临时测试APK与unsigned Windows EXE/ZIP仅上传Actions，最终14天，中间1天；无自动Git/Release/production secrets。
- Verification：V0 YAML/矩阵/9种Action SHA、11段Bash/1段Python AST/6段PowerShell与两份本地shell语法、引用/路径/权限/diff；runner V2 NOT_RUN。
- Decision/Baseline/State：D-020 / ADR-0016；AS-BL-2026-10-13-8662f23-client-actions-worktree；STATE-20261013-001 / WORK-20261013-002。
- Actual actions：删除13份旧编排；无Git写入、产品build/test/analyze/codegen、实际签名/打包、远端dispatch/上传/发布；全部变更未提交。
- Recovery：按8662f23对应路径和本任务patch审阅恢复，不整仓reset或重写历史。运行签名/依赖/安装限制见任务与使用说明。

## CE-20261013-T002-01：Android SDK 初始化修复

- Date / Actor：2026-10-13 / Codex / Release；Task T-2026-10-13-002；source main/c521601，initial clean。
- Authority：原客户端 Actions 实现、当前失败反馈及同一会话“提交github”要求；T001 后续已提交推送 c521601，补充旧事件的提交前状态。
- Workflow：新增 ANDROID_CMDLINE_TOOLS_VERSION=12266719；两 Android job 使用 setup-android v3.2.2 固定 SHA，显式 platform-tools；去除重复 licenses 命令，打印路径/版本，安装固定 SDK root；Android build-info 记录 CLI。
- Files：.github/workflows/build-clients.yml；docs/BUILD_CLIENTS_ACTIONS.md；docs/AI_ENGINEERING/08_BUILD_SYSTEM.md、09_DEBUG_SYSTEM.md；EXTERNAL_ASSET_REGISTRY.md；TEST_MATRIX.md；docs/BASELINE/BASELINE_INDEX.md、10_ANDROID_SDK_SETUP_BASELINE_2026-10-13.md；docs/tasks/T-2026-10-13-002-android-sdk-setup.md；.codex/PROJECT_STATE.md、PROJECT_MEMORY.md、CURRENT_WORK.md、CHANGELOG_AI.md、TASK_HISTORY.md 及本 ledger。
- Review：用户日志证明初版初始化失败；修复后 V0 YAML/Bash/Python、初始化顺序/权限/Action SHA/Windows不变/diff/引用。无产品构建/远端 dispatch；仅按既有请求交付 commit/push，结果以 Git 回执为准。
- Decision：D-020 / ADR-0016 reviewed-no-change；baseline AS-BL-2026-10-13-c521601-android-sdk-setup-worktree；STATE-20261013-002 / WORK-20261013-004。
- Recovery / Next：按 c521601 对本次 patch 逐文件恢复；新运行选择修复 SHA，等待实际 SDK/NDK 安装、编译与 artifacts 证据。

## CE-20261013-T003-01：独立本机 ADB 文档回填与整理

- Date / Actor：2026-10-13 / Codex / ashell-master；Task T-2026-10-13-003。
- Authority：当前用户明确同步ADB文档（C1）；原实现8662f23已提交。本轮无C2产品改动、Git写入、编译/设备/发布动作。
- Source：main/f84a78f87d1009c24acfdff478cf95bb463547e5，initial clean；后续CI修复保留，localadb模块相对8662f23未变。
- Delta：当前说明取代入口中“新组件未接入”的陈旧断言，新增ADR-0017/Baseline11/四项依赖登记/AND-09—13，旧集成档案仅加跳转。正文保持当前、历史、未实现和未验证四者分明。
- Verification：V0源码/接口/常量/钩子对照、实现commit范围、上游license只读来源、diff/新增相对链接/新增文档空白/全Markdown范围；V2/V3 NOT_RUN。
- Decision / State / Registry：D-021 / ADR-0017；STATE-20261013-003 / WORK-20261013-006；AS-BL-2026-10-13-f84a78f-local-adb。
- Recovery：仅按本事件路径和文档diff审阅恢复；不回滚8662f23产品代码或后续CI提交，不删除历史资产。
- Final actions：34个Markdown文件（4新增、30修改），无文件删除；本轮未stage/commit/push、build/test/analyze/codegen、依赖安装、设备、版本、签名、上传或发布。

新增路径：

- `docs/AI_ENGINEERING/12_LOCAL_ADB.md`
- `docs/ADR/0017-isolated-local-adb.md`
- `docs/BASELINE/11_LOCAL_ADB_BASELINE_2026-10-13.md`
- `docs/tasks/T-2026-10-13-003-local-adb-docs.md`

修改路径：

- `AGENTS.md`
- `CLAUDE.md`
- `PROJECT_START_HERE.md`
- `README.md`
- `EXTERNAL_ASSET_REGISTRY.md`
- `TEST_MATRIX.md`
- `docs/ADB_LADB_INTEGRATION_MEMORY.md`
- `docs/ADR/README.md`
- `docs/ADR/0015-retire-legacy-adb.md`
- `docs/BASELINE/BASELINE_INDEX.md`
- `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`
- `docs/AI_ENGINEERING/01_ARCHITECTURE.md`
- `docs/AI_ENGINEERING/02_SOURCE_MAP.md`
- `docs/AI_ENGINEERING/03_MODULE_DESIGN.md`
- `docs/AI_ENGINEERING/04_ANDROID_PIPELINE.md`
- `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`
- `docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md`
- `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`
- `docs/AI_ENGINEERING/11_ROADMAP.md`
- `.agents/skills/ashell-android-engineer/SKILL.md`
- `.agents/skills/ashell-flutter-engineer/SKILL.md`
- `.agents/skills/ashell-release-engineer/SKILL.md`
- `.codex/ARCHITECTURE_MEMORY.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/PROJECT_STATE.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/TASK_HISTORY.md`
- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`

## CE-20261013-T004-01 — PC 独立远程 ADB

- Date / Owner：2026-10-13 / Codex ashell-master，领域约束与Security/Release静态自审。
- Task / Authority：T-2026-10-13-004；当前用户六项请求授权模块化PC ADB与多PC共享Android状态，C2实现/C1文档；无本轮C3。
- Source：main/917e6612cdfd819b824626564478a3ff1d84eec4，initial clean；下列新增功能在未提交工作树，不属于917e661提交。
- Delta：PC菜单与dialog-owned controller、Misc.remote_adb字段40、原FFI ABI新key、专用JNI、Android singleton/有限队列/配对记录/NSD/撤销。原session dispatcher只增加ADB分支与owner取消钩子。
- Boundary：原产品身份、无障碍/采集JNI/视频/输入/terminal实现、构建脚本/CI/锁文件无改动；无ADB投屏；原会话加密/认证策略保持。
- Verification：V0跨层接口/字段/JNI/权限/有界所有权/取消时序审查，保护路径diff、新增链接/空白和event清单核对；ADB-R01—07的V2/V3/V4 NOT_RUN。
- Decision / State / Registry：D-022 / ADR-0018；STATE-20261013-004 / WORK-20261013-008；AS-BL-2026-10-13-917e661-remote-adb-worktree。
- Recovery：未来经授权按本事件路径审阅回退独立模块/钩子并恢复旧local plugin生命周期，保留其他CI/产品改动；shell系统副作用或已撤销身份不能靠代码回退恢复。
- Final actions：51个路径，零文件删除；未stage/commit/push、build/test/analyze/codegen、依赖更新、设备、版本/签名、上传或发布。
- Detailed record：docs/tasks/T-2026-10-13-004-remote-adb.md。

修改/新增路径（包含本事件文件）：

- `.agents/skills/ashell-android-engineer/SKILL.md`
- `.agents/skills/ashell-flutter-engineer/SKILL.md`
- `.codex/ARCHITECTURE_MEMORY.md`
- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/PROJECT_STATE.md`
- `.codex/TASK_HISTORY.md`
- `AGENTS.md`
- `CLAUDE.md`
- `EXTERNAL_ASSET_REGISTRY.md`
- `PROJECT_START_HERE.md`
- `README.md`
- `TEST_MATRIX.md`
- `docs/ADR/0017-isolated-local-adb.md`
- `docs/ADR/0018-device-owned-remote-adb.md`
- `docs/ADR/README.md`
- `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`
- `docs/AI_ENGINEERING/01_ARCHITECTURE.md`
- `docs/AI_ENGINEERING/02_SOURCE_MAP.md`
- `docs/AI_ENGINEERING/03_MODULE_DESIGN.md`
- `docs/AI_ENGINEERING/04_ANDROID_PIPELINE.md`
- `docs/AI_ENGINEERING/06_NETWORK_PROTOCOL.md`
- `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`
- `docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md`
- `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`
- `docs/AI_ENGINEERING/11_ROADMAP.md`
- `docs/AI_ENGINEERING/12_LOCAL_ADB.md`
- `docs/AI_ENGINEERING/13_REMOTE_ADB.md`
- `docs/BASELINE/12_REMOTE_ADB_BASELINE_2026-10-13.md`
- `docs/BASELINE/BASELINE_INDEX.md`
- `docs/tasks/T-2026-10-13-004-remote-adb.md`
- `flutter/android/app/local-adb.pro`
- `flutter/android/app/src/main/java/me/ashell/localadb/AdbIdentity.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/AdbPortDiscovery.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbManager.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbPlugin.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/RemoteAdbNative.java`
- `flutter/lib/desktop/adb/remote_adb_controller.dart`
- `flutter/lib/desktop/adb/remote_adb_menu.dart`
- `flutter/lib/desktop/widgets/remote_toolbar.dart`
- `flutter/lib/mobile/adb/local_adb_bridge.dart`
- `flutter/lib/mobile/adb/local_adb_page.dart`
- `libs/hbb_common/protos/message.proto`
- `src/client/io_loop.rs`
- `src/flutter_ffi.rs`
- `src/lib.rs`
- `src/remote_adb.rs`
- `src/server/connection.rs`

## CE-20261013-T005-01 — 修复ADB controller缺少bind导入

- Date / Owner：2026-10-13 / Codex；Release定位日志，Flutter符号可见性修复。
- Task / Authority：T-2026-10-13-005，当前用户反馈GitHub Android失败；C2修复/C1记录，无C3。
- Source：main/de8bc768f0a71cab3f60e93f321ae0f65d74c658，initial clean；前序T004已提交，本轮未提交。
- Evidence：用户job日志显示remote_adb_controller.dart原44/57/64行getter bind未定义，compileFlutterBuildRelease失败；不保存临时签名URL或完整日志。
- Delta：一行import platform_model.dart show bind；不改原功能、协议、JNI/Java、依赖/CI或生成文件。
- Verification：V0声明/import/export、ADB调用、SessionID/FRB合同、diff空白/范围/链接；修复前CI FAIL，修复后V2 NOT_RUN，功能V3/V4待验。
- Decision / State / Registry：D-022 / ADR-0018 reviewed-no-change；STATE-20261013-005 / WORK-20261013-010；Baseline12引用与当前de8bc76关系见任务。
- Recovery：审阅本事件一行导入与文档diff回退，不整仓reset；去掉导入会恢复已知编译错误，无数据迁移。
- Actions：10路径（一个源码，其余记录），零删除；未stage/commit/push/build/test/analyze/codegen/device/dispatch/sign/release。

修改/新增路径：

- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/PROJECT_STATE.md`
- `.codex/TASK_HISTORY.md`
- `docs/AI_ENGINEERING/13_REMOTE_ADB.md`
- `docs/tasks/T-2026-10-13-005-adb-bind-import.md`
- `flutter/lib/desktop/adb/remote_adb_controller.dart`

## CE-20261013-T006-01 — ADB discovery and remote usability

- Date/Owner：2026-10-13 / Codex，T-2026-10-13-006；用户C1/C2与C3 stage/commit/push/Build AShell clients单次dispatch明确授权，不监控。
- Source：main/504adea0119d9ff96d33a16cd27e559d1492a723 initial clean；旧T005已提交，本事件为当前任务。
- Delta：独立ADB gate、NSD双端口、pairConnect/QR、分窗拖动与手机UI；原peer/FRB/identity合同兼容扩展，state apiVersion=2。文档同步ADR0019/D023/Baseline13/TEST_MATRIX/外部研究来源与memory。
- V0：静态caller/type/API/权限/NSD取消/窗口生命周期、diff whitespace、新文档相对链接、保护路径范围；本机无正式工具链。V1/V2/V3/V4未在本地执行；用户只授权CI触发，不监控。
- Actions：无删除、版本、依赖/工具链/工作流修改、原Accessibility/capture/input处理修改。此记录为提交前快照；随后Git/dispatch精确回执以Git与最终交付为准。
- Recovery：按下面明确路径审阅回退，无record/identity schema迁移；不能回滚已执行shell系统副作用。STATE006 / WORK012。

修改/新增路径：

- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/PROJECT_STATE.md`
- `.codex/TASK_HISTORY.md`
- `AGENTS.md`
- `EXTERNAL_ASSET_REGISTRY.md`
- `PROJECT_START_HERE.md`
- `TEST_MATRIX.md`
- `docs/ADR/0018-device-owned-remote-adb.md`
- `docs/ADR/0019-adb-discovery-and-independent-control.md`
- `docs/ADR/README.md`
- `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`
- `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`
- `docs/AI_ENGINEERING/12_LOCAL_ADB.md`
- `docs/AI_ENGINEERING/13_REMOTE_ADB.md`
- `docs/BASELINE/13_ADB_USABILITY_BASELINE_2026-10-13.md`
- `docs/BASELINE/BASELINE_INDEX.md`
- `docs/tasks/T-2026-10-13-006-adb-usability.md`
- `flutter/android/app/src/main/java/me/ashell/localadb/AdbPortDiscovery.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbManager.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbPlugin.java`
- `flutter/lib/desktop/adb/remote_adb_controller.dart`
- `flutter/lib/desktop/adb/remote_adb_menu.dart`
- `flutter/lib/desktop/widgets/remote_toolbar.dart`
- `flutter/lib/mobile/adb/local_adb_bridge.dart`
- `flutter/lib/mobile/adb/local_adb_page.dart`
- `src/remote_adb.rs`
- `src/server/connection.rs`

## CE-20261013-T007-01 — ADB code-pairing and UI documentation sync

- Date/Owner：2026-10-13 / Codex，T-2026-10-13-007；用户先允许同步文档，再明确追加提交代码/文档、推送与单次Build AShell clients both/aarch64，不监控。
- Source：main/efb2599d05ba5b3a08a9c63ee00bec20e2ce9c5b，initial三份Dart dirty；源码SHA-256见Baseline14，本轮仅Markdown同步、不追加源码修改。
- Delta：当前文档去除QR正向能力/PC三秒同步承诺；说明两端模式显示、PC按钮主题色、刷新/参数拒绝/请求取消/时限。新ADR0020/D024/Baseline14/测试R12—15与恢复记忆；旧QR R10=N/A，旧Baseline13保持。
- Evidence：V0源码与文档对照、diff空白/本地链接/hash保护。efb2599历史push及HTTP204 dispatch已确认，未监控、无V2/V3/V4 PASS；本轮交付回执待执行后由最终答复确认。
- Boundaries：无本地build/test/analyze/codegen、设备、原链/工具链/依赖修改、删除/版本/发布/生产动作。文档回退只限下列路径，不能抹去后续或其他任务记录。
- Related：STATE007 / WORK014 / D024 / ADR0020 / T007；准确交付SHA以Git回执为准，不冒充提交后的实时状态。

本轮文档路径：

- `AGENTS.md`
- `PROJECT_START_HERE.md`
- `EXTERNAL_ASSET_REGISTRY.md`
- `TEST_MATRIX.md`
- `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`
- `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`
- `docs/AI_ENGINEERING/12_LOCAL_ADB.md`
- `docs/AI_ENGINEERING/13_REMOTE_ADB.md`
- `docs/ADR/0019-adb-discovery-and-independent-control.md`
- `docs/ADR/0020-adb-code-pairing-and-explicit-refresh.md`
- `docs/ADR/README.md`
- `docs/BASELINE/14_ADB_CODE_PAIRING_BASELINE_2026-10-13.md`
- `docs/BASELINE/BASELINE_INDEX.md`
- `docs/tasks/T-2026-10-13-007-adb-docs-sync.md`
- `.codex/PROJECT_STATE.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/TASK_HISTORY.md`
- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`

交付一并包含先前用户授权的三份源码改动（本轮未重写）：

- `flutter/lib/desktop/adb/remote_adb_controller.dart`
- `flutter/lib/desktop/adb/remote_adb_menu.dart`
- `flutter/lib/mobile/adb/local_adb_page.dart`

## CE-20261013-T008-01 — Shell栏与ADB后续交接文档同步

- Task/Owner：T-2026-10-13-008 / Codex；2026-10-13启动、2026-10-14完成（Asia/Tokyo）。用户本轮授权同步文档，下一阶段投屏待设计。
- Source：main/aca74467a3f83392c6a440e6507a63508f9294f6，initial clean；980f254固化前轮记录，aca7446提交八份Dart侧栏代码。当前只改Markdown，源码hash见Baseline15。
- Delta：Shell栏位置/开关/三键、会话状态/查询/生命周期、原链边界、正式验收R16—19；修正当前未提交/无ADB输入旧表述，历史基线与任务不重写。
- Records：D025 / ADR0020 UI补录 / Baseline15 / STATE008 / WORK016；后续投屏采集/传输/解码与多PC所有权仅记待设计，无新选型或资产。
- Verification：V0源码对照、Markdown链接/差异、范围及八份Dart SHA-256；正式V2/V3/V4 NOT_RUN。无Git写入、CI触发/监控、产品执行、设备、删除/版本/发布或生产操作。
- Rollback：只限本批Markdown差异；不覆盖其他任务，不改变运行中的ADB身份/状态，不把文档同步当投屏实现。

本轮文档路径（26份）：

- `.codex/CHANGELOG_AI.md`
- `.codex/CHANGE_EVENT_LOG.md`
- `.codex/CURRENT_WORK.md`
- `.codex/DECISION_LOG.md`
- `.codex/PROJECT_MEMORY.md`
- `.codex/PROJECT_STATE.md`
- `.codex/TASK_HISTORY.md`
- `AGENTS.md`
- `CLAUDE.md`
- `EXTERNAL_ASSET_REGISTRY.md`
- `PROJECT_START_HERE.md`
- `TEST_MATRIX.md`
- `docs/ADR/0020-adb-code-pairing-and-explicit-refresh.md`
- `docs/ADR/README.md`
- `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md`
- `docs/AI_ENGINEERING/01_ARCHITECTURE.md`
- `docs/AI_ENGINEERING/02_SOURCE_MAP.md`
- `docs/AI_ENGINEERING/03_MODULE_DESIGN.md`
- `docs/AI_ENGINEERING/08_BUILD_SYSTEM.md`
- `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`
- `docs/AI_ENGINEERING/11_ROADMAP.md`
- `docs/AI_ENGINEERING/12_LOCAL_ADB.md`
- `docs/AI_ENGINEERING/13_REMOTE_ADB.md`
- `docs/BASELINE/15_ADB_SIDEBAR_BASELINE_2026-10-13.md`
- `docs/BASELINE/BASELINE_INDEX.md`
- `docs/tasks/T-2026-10-13-008-adb-sidebar-docs-sync.md`

## CE-20261014-T001-01 — 独立 scrcpy 视频和 ADB 优先触摸

- Task/Owner：T-2026-10-14-001 / Codex，2026-10-14，ashell-master跨域静态自审；无子agent。
- Authority：用户原请求scrcpy集成、多PC投屏/全局关闭，追加ADB触摸优先于Accessibility。C2代码/协议/资产/文档；未授权Git写入或产品构建/测试/CI。
- Source：main/a1486ee2ad2bca991b272a8c7780d2daf2f7c526，initial clean；未提交工作树。
- Delta：Android LocalAdbMirror/LocalAdbTouch及几何适配、独立JNI、Misc41、Rust广播/背压/独立PC解码、Flutter独立画面与Shell栏两按钮。最小原输入分流/能力gate、旧Accessibility手势释放；原视频和截图采集、身份/版本/工具链保持。
- Asset：EXT-BIN-SCRCPY-001，官方v5.0.1，733930字节，SHA256 `764eb6f79811d5211fe9df341120882ba9994c7a61b897d7bf3fb662e53bc536`；官方元数据比对和ZIP结构检查，未签名验证/重建。
- Records：D026 / ADR0021 / Baseline16 / STATE-20261014-001 / WORK-20261014-001；ADB-M01—M08全部NOT_RUN。
- Verification：V0源码/JNI/R8/上下游合同、字段40保持/41无重复、空白/范围/本地文档链接；正式编译、设备和双PC均未执行。
- Rollback：仅撤回下列本事件增量/新增文件，保留历史基线和原ADB身份；不停止原共享，不运行killall或关闭adbd。运行时私有连接停止只释放自身资源；中断上传可残留两个固定临时文件，下次覆盖。

代码与资产路径：

- `flutter/android/app/local-adb.pro`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbClient.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbManager.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbMirror.java`
- `flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbTouch.java`
- `flutter/android/app/src/main/kotlin/me/ashell/localadb/AdbTouchCoordinates.kt`
- `flutter/android/app/src/main/kotlin/me/ashell/nZW99cdXQ0COhB2o.kt`
- `flutter/android/app/src/main/assets/adb-mirror/`（server / LICENSE.scrcpy / NOTICE.md）
- `libs/hbb_common/protos/message.proto`
- `src/remote_adb_video.rs`
- `src/lib.rs`
- `src/client/io_loop.rs`
- `src/flutter_ffi.rs`
- `src/server/connection.rs`
- `flutter/lib/models/input_model.dart`
- `flutter/lib/desktop/pages/remote_page.dart`
- `flutter/lib/desktop/adb/remote_adb_sidebar.dart`
- `flutter/lib/desktop/adb/remote_adb_mirror.dart`
- `flutter/lib/desktop/adb/remote_adb_mirror_view.dart`

文档与记忆路径：`.codex/{CURRENT_WORK,PROJECT_STATE,PROJECT_MEMORY,CHANGELOG_AI,CHANGE_EVENT_LOG,DECISION_LOG,TASK_HISTORY}.md`；`AGENTS.md`、`PROJECT_START_HERE.md`、`EXTERNAL_ASSET_REGISTRY.md`、`TEST_MATRIX.md`；`docs/AI_ENGINEERING/{00_PROJECT_OVERVIEW,01_ARCHITECTURE,02_SOURCE_MAP,03_MODULE_DESIGN,04_ANDROID_PIPELINE,06_NETWORK_PROTOCOL,08_BUILD_SYSTEM,10_SECURITY_MODEL,11_ROADMAP,12_LOCAL_ADB,13_REMOTE_ADB,14_ADB_MIRROR}.md`；`docs/ADR/{README,0021-independent-scrcpy-mirror}.md`；`docs/BASELINE/{BASELINE_INDEX,16_ADB_MIRROR_BASELINE_2026-10-14}.md`；`docs/tasks/T-2026-10-14-001-adb-mirror.md`。

## CE-20261014-T001-02 — 复核补漏与 Git/CI 授权交付

- 用户同会话追加明确授权：查漏补缺后提交/推送GitHub main并运行编排，不监控。目标adb-shell/A-Shell-You；Build AShell clients / platform=both / android_arch=aarch64。
- 只读复核：本地main/远端main均a1486ee；工作树49个路径均为01事件，无其他任务改动；workflow存在且active。无本地产品build/test/analyze/codegen。
- 修补：`flutter/lib/desktop/adb/remote_adb_sidebar.dart`推送变更推进epoch，避免旧查询回执覆盖；`src/remote_adb_video.rs`空闲250ms检查停止状态并释放decoder/RGB，不移除订阅。原采集/编译依赖/协议字段不变。
- 记录同步：14_ADB_MIRROR、任务与.codex状态/记忆/日志；STATE/WORK-20261014-002。V0通过，正式V2—V4未取得结果。
- 本事件为stage/commit/push及单次dispatch执行前记录；实际SHA/HTTP接受回执见Git与会话交付。遵守不监控，不读取构建进度；不发布release、不修改生产系统。
- 最终补充：`flutter/lib/desktop/adb/remote_adb_mirror.dart`触摸经FIFO桥接并复验owner/epoch，防止异步native调用乱序；域文档和任务记录同步。

## CE-20261014-T002-01 — 主界面分栏、Shell按钮与ADB连续截图

- Task：T-2026-10-14-002；main/a0e46b1初始clean；用户明确要求本事件代码功能，未新授权Git/CI，未执行产品构建/设备操作。
- 新增源码：`flutter/lib/desktop/adb/remote_display_layout.dart`、`flutter/android/app/src/main/java/me/ashell/localadb/LocalAdbScreenshot.java`。
- 修改源码：`flutter/lib/desktop/adb/{remote_adb_mirror,remote_adb_mirror_view,remote_adb_sidebar}.dart`、`flutter/lib/desktop/pages/remote_page.dart`、`flutter/lib/models/model.dart`（CanvasModel可选视口）、`flutter/android/app/src/main/java/me/ashell/localadb/{LocalAdbMirror,LocalAdbManager}.java`、`src/remote_adb_video.rs`、`libs/hbb_common/protos/message.proto`。
- Delta：单源/双源居中显示、去ADB浮动外壳、同款蓝/红按钮；视频/系统截图互斥、JPEG能力协商、多PC共享及全局停止；只关闭已被ADB画面替代的等待提示，保留原首帧状态/弹窗层。
- Evidence：V0源码接口/权限/资源/坐标/字段/文档链接/空白；原Android采集/无障碍/输入路由、构建入口/依赖与HEAD一致；正式V2—V4 NOT_RUN。
- Docs：14_ADB_MIRROR、ADR0022/D027、Baseline17、TEST_MATRIX、任务、相关域摘要与入口/memory；STATE-20261014-003 / WORK-20261014-004。无新binary或外部依赖，EXT-BIN-SCRCPY-001保持。
- 前轮回执补录：a0e46b1已提交推送、Build AShell clients both/aarch64获HTTP204且未监控。本事件无Git写入/编排，不推断历史CI成功。

## CE-20261014-T002-02 — 用户授权推送并触发客户端编排

- 当前用户明确要求推送并执行编排；范围为本任务35个代码/文档路径，目标adb-shell/A-Shell-You的main，Build AShell clients / platform=both / android_arch=aarch64，单次dispatch、不监控。
- 核对本地HEAD和远端main均a0e46b1，暂存区为空，V0差异空白检查通过，无额外业务代码修改或本地构建/设备操作。
- 同步任务与状态/记忆/日志执行边界，STATE004 / WORK005；D027/ADR0022/Baseline17不变。此事件为执行前记录，准确提交SHA与接受结果见Git/最终回执；不宣称构建成功，不创建Release/tag。

## CE-20261014-T003-01 — 布局/ADB控件恢复与独立黑屏遮罩

- Task T-2026-10-14-003；main/941b215初始clean；用户授权本轮四项代码修改，追加明确遮罩而非熄屏。无本轮Git/CI授权或执行。
- 新增Java AdbPrivacyOverlay/LocalAdbPrivacy；修改独立LocalAdbClient/Mirror/Manager、R8、协议41、Rust独立媒体模块；PC mirror/controller/sidebar/layout/view与remote_page/CanvasModel最小显示适配。
- 恢复：有界私有close、停止守卫/旧Run隔离、PC桥接及操作超时、关闭可重试、旧帧额度清理；视频固定jar缓存避免旧trap误删新运行文件。
- 新黑层排除采集、Android11/12+分支、独立租约、设备单例与多PC状态；原Android采集/Accessibility/输入实现无差异，未改工具链/依赖/品牌。
- Docs：14_ADB_MIRROR、任务、ADR0023/D028、Baseline18、TEST_MATRIX与入口/记忆；STATE005/WORK007。External Registry reviewed-no-change，无新外部资产。
- Verification：V0源码/边界/接口/权限/生命周期/坐标/文档链接/diff；ADB-M13—M16 NOT_RUN。未build/test/analyze/codegen/设备/生产操作。

## CE-20261014-T003-02 — 用户授权提交推送与单次编排

- 本轮用户明确要求提交推送并执行编排；当前30路径均T003，目标adb-shell/A-Shell-You/main。核对本地/远端941b215、暂存区为空、V0 diff通过，Build AShell clients active。
- 同步本任务/状态/记忆/日志执行边界，STATE006/WORK008；D028/ADR0023/Baseline18 reviewed-no-change。将commit/push后dispatch一次both/aarch64、不监控；本条为执行前记录，最终SHA/接受回执见Git与交付。
- 无额外业务源码修改、本地产品构建/设备操作、Release/tag或生产变更；不将dispatch接受作为构建通过。

## CE-20261014-T004-01 — ADB栏、几何、输入与节点穿透

- Task：T-2026-10-14-004；权限C2用户当前八项请求；main/404b199初始clean；单次逻辑实施事件。
- 源码：flutter/lib/desktop/adb/{remote_adb_sidebar,remote_adb_mirror,remote_adb_mirror_view}.dart；flutter/lib/desktop/pages/remote_page.dart；flutter/lib/models/input_model.dart；flutter/android/app/src/main/java/me/ashell/localadb/{AdbCaptureProfile,AdbLayoutCapture,LocalAdbLayout,AdbPrivacyOverlay,LocalAdbManager,LocalAdbMirror,LocalAdbScreenshot,LocalAdbTouch}.java；flutter/android/app/proguard-rules；src/remote_adb_video.rs；libs/hbb_common/protos/message.proto。
- 记录：docs/tasks/T-2026-10-14-004-adb-ui-and-input.md；docs/ADR/0024-adb-layout-and-geometry.md与README；docs/BASELINE/19_ADB_LAYOUT_INPUT_BASELINE_2026-10-14.md与INDEX；docs/AI_ENGINEERING/{14_ADB_MIRROR,10_SECURITY_MODEL}.md；TEST_MATRIX.md；EXTERNAL_ASSET_REGISTRY.md；.codex/{PROJECT_STATE,CURRENT_WORK,DECISION_LOG,TASK_HISTORY,CHANGELOG_AI,CHANGE_EVENT_LOG}.md。
- Delta：去整栏FittedBox、沿用原控件样式；三种ADB源/源几何/统一尺寸档位/限额；去常驻标签、ADB光标；有界触摸恢复/本机递增序号；自身可信遮罩；不抑制原服务的节点helper。
- V0：跨层权限/协议字段/JNI/R8/旧端/资源生命周期/原链范围/差异与文本结构检查。未执行本地build/test/analyze/codegen、真机、多PC或CI；ADB-M17—M20 NOT_RUN。
- 无Git写入/依赖变更/新外部binary/删除文件/版本/发布/生产操作。D029/ADR0024/Baseline19/STATE007；详细证据及正式验证命令见任务文件。

## CE-20261014-T004-02 — 触摸回收复核与授权推送编排

- 用户当前授权查漏补缺、提交推送GitHub并执行编排；C2/C3同任务续接。31路径均T004，目标adb-shell/A-Shell-You/main；执行前本地/远端均404b199，workflow382599743 active。
- LocalAdbTouch补首次stop期限保持、wait后旧Run检查、metrics纳入超时；同步任务及薄记忆。D029/ADR0024/Baseline19 reviewed-no-change，STATE008/WORK012。
- V0复核调用链/JNI/R8/协议/资源回收/几何与原链差异；不运行本地产品构建/测试/分析/codegen。真机场景补ADB-M18，正式验证仍NOT_RUN。
- 紧接stage/commit/push当前31路径，单次Build AShell clients both/aarch64、不监控。此为执行前记录，最终SHA与接受结果见Git/交付，不宣称构建通过；无Release/tag/依赖/生产变更。

## CE-20261014-T005-01 — 同步7607349的ADB当前文档

- Task：T-2026-10-14-005；用户明确文档更新后提交推送，明确不执行编排。初始main/7607349、clean；没有新增代码变更。
- 当前合同：docs/AI_ENGINEERING/12_LOCAL_ADB.md、13_REMOTE_ADB.md、14_ADB_MIRROR.md。
- 关联导航：AGENTS.md、PROJECT_START_HERE.md、docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md、01_ARCHITECTURE.md、02_SOURCE_MAP.md、03_MODULE_DESIGN.md、04_ANDROID_PIPELINE.md、06_NETWORK_PROTOCOL.md、08_BUILD_SYSTEM.md、09_DEBUG_SYSTEM.md、10_SECURITY_MODEL.md、11_ROADMAP.md。
- 验证/资产：TEST_MATRIX.md、EXTERNAL_ASSET_REGISTRY.md；没有新增或替换外部资产。
- 决定/基线/任务：docs/ADR/0025-adb-lanes-and-state-sync.md、0020-adb-code-pairing-and-explicit-refresh.md后继说明、README.md；docs/BASELINE/20_ADB_CURRENT_BASELINE_2026-10-14.md、BASELINE_INDEX.md；docs/tasks/T-2026-10-14-005-adb-docs-sync.md。
- 记忆：.codex/PROJECT_STATE.md、PROJECT_MEMORY.md、CURRENT_WORK.md、CHANGELOG_AI.md、DECISION_LOG.md、TASK_HISTORY.md、CHANGE_EVENT_LOG.md；STATE009 / WORK014 / D030。
- Delta：真实推送/独立命令/UID及OPEN修复、模式化停止/全局触摸、RGBA和动态截图节奏、节点边界、白字遮罩/无视启动文案；将旧当前描述修正为源码事实，冻结历史记录不冒充现状。
- Verification：V0源码/提交/本地链接/范围/diff；不把日志修复或历史dispatch204当当前构建通过。文档commit/push按当前授权执行，最终SHA与结果见Git/交付。
- 未执行：业务代码/依赖/版本/工作流修改、构建编排及监控、本地产品build/test/analyze/codegen、设备/生产/Release/tag/删除操作。

## CE-20261016-T001-01 — 同步4d3c446的ADB绘图与PC展示合同

- Task：T-2026-10-16-001；用户授权文档更新/提交推送/单次编排，延续不监控要求。初始main/4d3c446、clean，本地与远端一致。
- 当前合同12/13/14及相关架构/模块/源码/Android/协议/构建/调试/安全/路线入口更新；TEST_MATRIX新增M26—M30全部NOT_RUN；External Registry无新资产。
- ADR0026/D031补录helper只采集节点、App绘图及黑屏PNG职责；Baseline21冻结当前源码与回退边界，旧Task/Baseline正文保留历史。
- PC当前状态顺序、未知值、桌面两行删除及Shell栏无悬浮说明写实；无被回退的无障碍权限控制或开发者菜单。AGENTS/PROJECT_START及.codex薄记忆同步STATE-20261016-001 / WORK-20261016-001。
- 本轮仅Markdown；V0源码/差异/本地链接核对。无本地产品build/test/analyze/codegen、设备、依赖/版本/生产/Release/tag或删除操作。
- 按授权提交推送后单次Build AShell clients both/aarch64，不监控；实际提交SHA和dispatch接受结果见Git/会话交付，本条不预写成功、不证明构建通过。

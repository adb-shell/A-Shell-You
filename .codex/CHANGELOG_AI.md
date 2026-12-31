# OpenWorld AI Changelog

2026-12-31 [T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · 交付回执：源码/文档提交 `945c4d6` 已 push test；run [52984022558](https://github.com/adb-shell/A-Shell-You/actions/runs/52984022558) / #67 attempt1（SHA `945c4d6...`，test，Both，常规编译）Android Native `164049936956`、Android APK `164052078928`、Windows EXE `164049936557` 三 job 全 success，**V2 PASS**。产物：APK 38,975,173 bytes sha256 `fa7c7087...`；EXE 41,980,824 bytes sha256 `f4145874...`；ZIP 49,820,593 bytes sha256 `840d1999...`；android-native 11,513,273 bytes sha256 `c698f169...`；临时测试签名不发布。V3 真机仍 NOT_RUN；回执纯文档提交推送 test。

2026-12-31 [T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · implementing/T6：用户反馈无障碍通话开启后 PC 卡在最后一帧。根因：`takeScreenshotOfWindow` → `wrapHardwareBuffer` 返回 HARDWARE 位图，`pushCleanWindowBitmap` 在软件 Canvas `drawBitmap` 抛 `Software rendering doesn't support hardware bitmaps` 被静默吞掉，注入帧从未送达 VIDEO_RAW；另原生 `FrameRaw::take` 100ms 过期判断在 340ms 注入节奏/低帧率下会丢帧。修复：HARDWARE→ARGB_8888 `copy` 后绘制并回收，绘制异常 5s 限频 `Log.w`；注入期 `VIDEO_RAW` 跳过过期判断。源码/V0 静态，待 push 与双端构建回执；无版本/签名/发布/工作流变更。

2026-12-31 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · 交付回执：功能 `228cb97`（API34+ alpha255 + takeScreenshotOfWindow 干净窗口注入；API<34 row stride 回退）→ `de37e05`（用户默认头像资产 + 显式 getter）→ `6a6ab09`（getBoundsInScreen 修复）均 push test；前序 #64/#65 APK 因 Kotlin 窗口 API 未解析/方法名错误失败，Native/Windows success；修复后 run [52980414176](https://github.com/adb-shell/A-Shell-You/actions/runs/52980414176) / #66 attempt1（SHA `6a6ab09...`，test，Both，常规编译）Android Native/Android APK/Windows EXE 全 success，**V2 PASS**。产物：APK 38,974,898 bytes sha256 `4267afa1...`；EXE 41,980,824 bytes sha256 `25186553...`；ZIP 49,820,577 bytes sha256 `f52f0104...`；临时测试签名不发布。V3/V4 真机仍 NOT_RUN；回执纯文档提交推送 test，不再编排。

2026-12-31 [T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · implementing/T6：修复无障碍透色与 PC 看到遮罩。API34+ 覆盖改 alpha255 不透明 + `takeScreenshotOfWindow` 主应用窗口干净截图 → `pushCallCleanFrame` 注入，`setCallCleanInjection(true)` 期间丢弃 MediaProjection 遮罩帧；API<34 回退修复 ImageReader row_stride 反推并避免写坏 clean 缓存。源码/V0 静态，待 push 与双端构建回执；无版本/签名/发布/工作流变更。

2026-12-31 [T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · 交付回执：功能/文档 `a52cc73` push test；首轮 run 52970793305 / #62 Android Native 与 Windows EXE success，Android APK 因 `LocalAdbPrivacy` 为 package-private（Kotlin 跨包访问）失败。修复提交 `7328288` 将其改为 public 后重跑 run [52972187536](https://github.com/adb-shell/A-Shell-You/actions/runs/52972187536) / #63 attempt1（ref=test，Both，常规编译，SHA `73282885...`）Android Native/Android APK/Windows EXE 三 job 全 success，**V2 PASS**。产物：APK 38,925,691 bytes sha256 `0670104d...`；Windows EXE 41,957,784 bytes sha256 `d4f91e6c...`；ZIP 49,798,114 bytes sha256 `a242e759...`；临时测试签名不发布。V3/V4 真机仍 NOT_RUN；回执纯文档提交推送 test，不再编排。

2026-12-31 [T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · implementing/T6：头像源上限 2 MB→5 MB；修复自定义头像 `BitmapShader` 缺少本地矩阵导致安卓头像空白；实现无障碍通话遮罩——PC 通道选择、字段41追加32—34与 `acc_call_on/acc_call_off`、`nZW` 覆盖位图、`pkg2230` 遮罩 ARGB/干净 raw 帧缓存/逐像素反推（头像/文字不透明区旧帧补齐）、跨通道互斥与原生状态 Hub。源码/V0 静态，待 push 与双端构建回执；无版本/签名/发布/工作流变更。

2026-12-31 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · 交付回执：功能提交 `d4f8e7b` 已 push `origin/test`；首轮 run 52960224004 / #60 的 Android Native success，Android APK/Windows EXE 因两处 Flutter 类型错误失败；修复提交 `36964a9` 后重跑 run [52961673780](https://github.com/adb-shell/A-Shell-You/actions/runs/52961673780) / #61 attempt1（ref=test，Both，常规编译，SHA `36964a90...`）Android Native/Android APK/Windows EXE 三 job 全 success，**V2 PASS**。产物：`openworld-android-aarch64.apk`（38,921,935 bytes，sha256 `dcc1f7df...`）、`openworld-windows-x64.exe`（41,944,984 bytes，sha256 `2cb8fcbd...`）、`openworld-windows-x64.zip`（49,796,029 bytes，sha256 `97415227...`）及两端 build-info；均临时测试签名，不发布。V3/V4 真机与安全仍 NOT_RUN；回执纯文档提交推送 test，不二次编排。

2026-12-31 [T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · implementing/T6：按用户确认的 ADB 主方案实现通话遮罩——PC 顶栏电话按钮与 `CallMaskPanel`（头像≤2 MB/512 PNG、名称1–16字、三套样式默认客服式）、字段41追加 `call_on/call_off` 与字段26—31、Android `AdbCallMaskRenderer` 透明 PNG、`AdbPrivacyOverlay` 模式2黑层+UI层均排除采集、`LocalAdbPrivacy` `full/half/call` 单活动互斥；无障碍仅面板禁用说明。源码/V0 静态，待 push 与单次双端编译回执；无版本/签名/发布/工作流变更。

2026-12-23 [T003](../docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md) · verifying/T6：用户报告ADB开黑屏/关黑屏无作用且开遮罩异常；源码确认T002重写helper误改`SurfaceControl.Builder#setFormat(int)`为双参数`(int,int)`导致运行期NoSuchMethodException、helper在stage3退出。已恢复单参数并与基线逐项核对全部`getMethod`；可选`setTrustedOverlay`不再阻断遮罩创建，`lockCanvas`显式Rect/null检查，helper行trim，移除隐私按钮的`adbPriority`前置条件，PC新增真实`privacyError/maskError` toast。保留`setSkipScreenshot`/Android11元数据排除采集，PC继续见底层。V0静态通过，Git/云构建/真机复测待续。

2026-12-23 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · 交付回执：源码`26b5426`已push origin/test；本人run51103454137/#55 Android双job success、Windows被并发新编排取消（非编译失败）；用户随后手动提交最新run51108909873/#57（SHA`3eda090`，含26b5426及服务器配置712a48c/3eda090）attempt1 Android Native/Android APK/Windows EXE三job全部success，V2 PASS；APK/EXE/ZIP/build-info产物已列任务。未重复dispatch/取消用户编排；V3/V4真机仍NOT_RUN，tests仅Markdown回执提交推送test，不改版本/签名/main/生产。

2026-12-23 [T002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · complete/T8（源码/V0阶段记录；最终V2回执见上条）。无障碍栏与ADB Shell栏在关穿透下方新增独立分隔线及开/关遮罩、槽高15行；无障碍用上半屏`TYPE_ACCESSIBILITY_OVERLAY`近黑无文字层+仅上半幅raw/截图恢复，ADB用helper模式1排除采集`SurfaceControl`上半屏纯黑层，PC仍见底层；整屏/半屏互斥，字段41追加23—25与`mask_on/off`，旧端忽略/禁用。CE-20261223-T002-01，D-042/ADR-0034，V0静态，不改版本/依赖/发布。

2026-12-23 [T001](../docs/tasks/T-2026-12-23-001-sidebar-order.md) · blocked/T8，Shell栏开验证位置已改，半屏遮罩未实现。CE-20261223-T001-01，V0，运行待验。N/A — no decision delta。

2026-12-17 [T003](../docs/tasks/T-2026-12-17-003-repository-cleanup.md) · 整理 OpenWorld 导航和构建资料，去除冗余记录与未使用的工具代码。

2026-12-08 T006 complete/T8：用户IP更新已提交57b4178并合main/test推送，main单次Both常规编译run47848533706全SUCCESS。APK/EXE/ZIP来源/摘要和两端构建信息核验通过，Windows14项密钥检查PASS；测试签名沿用，服务器联调未做。仅Markdown回执继续同步两支，主工作区test，不二次编译/部署，保全用户日志及WEB既有删除。[任务/下载](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T005 complete/T8：HTTPS v7清除恢复修改已提交client/d83cf51及API/8d2d240，并快进合main、atomic推送main/test，首轮各四refs一致、0/0。client最终Markdown回执继续两支对齐，两个主工作区保持test；既有清理日志未纳入提交，不编译/部署/监控。[任务](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 T004 complete/T8：HTTPS脚本v7增加3清除并恢复，再选IP/域名、核对清单并确认；依据完整备份恢复部署前配置并撤销专属续签/证书/验证目录，失败回滚，保留保险副本和运行日志。两仓test副本/说明/摘要同步未提交；58项隔离检查及语法通过，真实服务器待验，API/客户端业务不变。[任务](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 T003 complete/T8：Windows开发者连接修复及构建回执已从test快进合main，首轮两支本地/远端同7df90c8；最终Markdown回执继续同步两支，原工作区保持test且显式对齐main。产品与成功构建d70d085一致，不二次编译/监控；用户未跟踪清理日志原样保留，不提交删除。[任务](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 T002 complete/T8：源码test/d70d085的Windows常规编译run47664980922最终SUCCESS，Android跳过；真实DLL密钥14项PASS，EXE/ZIP/build-info已上传，来源与元数据摘要核对通过。早期查询网络错误已恢复，最终结果取代unknown；回执仅Markdown，不二次编译，main/版本/生产保持，DEV-AUTH实机NOT_RUN。[任务/下载/校验值](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002：开发者连接修复d70d085已推送test，Windows常规编译run47664980922启动，Android跳过。结果查询受TLS/网络故障阻断，V2/产物unknown；纯Markdown回执不二次编排，main/版本/部署保持，DEV-AUTH实机NOT_RUN。[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T001 complete/T8：Windows开发者模式连接被新增账号租约拦截的源码回归已修复，含新建/重连/多窗口及看门狗/401误关。真实账号认证不伪造，普通账号与远端认证保持。test/e52e4a9留未提交修改，V0通过，构建/DEV-AUTH运行NOT_RUN；N/A — no new decision delta，D-035/D-040补交叉边界。[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 T015 complete/T8：确认win全部提交及9个历史tip都在四个main/test refs后，切换test、远端lease删除win及本地-d删除成功。原tip721120a仍在main/test历史；回执仅Markdown同步两支，产品/版本不变，不编译监控。[任务](../docs/tasks/T-2026-12-06-015-remove-win-branch.md)。

2026-12-06 T014 complete/T8：Windows清理工具及HTTPS站点配置提交44462cc，win已有Windows改动完整合main并同步test/win；首轮本地远端三支同SHA/0-0、两工作区clean。回执仅Markdown继续同步，主工作区win；版本不变，不编译/监控/部署，API/WEB未操作。STATE/WORK-r2，[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 T013 complete/T8（源码/V0）：新增独立Windows cleanup-openworld.cmd和说明，清理两服务、已知运行/配置/临时目录及可归属启动项，按PID/创建时间/路径核对文件占用者并重试；两次无残留才成功。Windows PowerShell 5.1语法通过，实际清理/C#运行未测；保全T012，不改客户端/提交/编译/监控。[任务](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T012 complete/T8：HTTPS v6 增加 IP/域名站点占用原因、覆盖/停止菜单、备份回滚、同目录独立运行日志。两份脚本/说明/摘要同步，29 项离线回归 PASS；client win/API test 工作区未提交，Git refs/产品源码/语音/生产保持。STATE/WORK-r2，[任务](../docs/tasks/T-2026-12-06-012-https-site-override.md)。

2026-12-06 T011交付：仅移除两个托盘菜单的源码win/a36cb37已推送；15:07:10 Asia/Tokyo单次Windows/常规编译HTTP204。不监控，最终unknown；回执仅Markdown，不二次触发，main/test/版本/工作流保持。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T010源码/V0：先恢复080ed19并确认clean，再移除Windows托盘“启动后台服务”“卸载后台服务”菜单及分支；第2项卸载脚本方案撤销，无相关产品代码变更。仅src/tray.rs产品改动，未提交编译/监控，运行待验。[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

2026-12-06 T009交付：win/7d85fa9已提交推送启动主界面、清理额外Run、退出窗口标题和SCM故障恢复；14:48:14 Asia/Tokyo单次Windows/常规编译HTTP204。不监控、最终unknown；回执纯Markdown不二次编排，main/test/版本/工作流保持。WIN-LAUNCH/WIN-SVC运行NOT_RUN。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 T008源码/V0：两项可见服务增加SCM异常退出30秒Restart，首/次/后续均恢复，复用也配置且读回核对/失败回滚。去除守护对正常Stopped的重建，保留管理员停止/禁用；应用Stop持续禁用两服务，Exit临时30秒恢复，卸载撤销/禁用/删除。恢复首轮托盘不叠加30秒，自动无GUI、双击主界面保留。累计21未提交文件，WIN-SVC-18—21等运行NOT_RUN；未提交编译/监控/宿主操作。STATE/WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 T007源码/V0：复核重启/退出恢复仅托盘，以及自动驻留后托盘/EXE双击打开主界面；修复退出查找使用内部名导致中文主窗口可能残留，改与runner共用显示名。WIN-SVC-06、WIN-LAUNCH-02扩充，累计19未提交文件保全T005/T006，运行NOT_RUN；未提交编译/监控/宿主操作。STATE/WORK-r2 / CE-01，[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

2026-12-06 T006源码/V0：按用户要求取消额外Run登录启动项，新版服务配置仅清理旧OpenWorldPortableTray；主服务/守护AutoStart、主动双击主界面及自动仅托盘保持，卸载文案同步。含T005共18未提交文件，V0通过、实机待验；未提交编译/监控/宿主操作。STATE/WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 T005源码/V0：便携手动双击配置服务后继续打开/恢复主界面，自动启动/守护恢复仍只托盘；相同Run值跳过重复写入。Windows系统通知未关闭，首次/更新/重建仍可能显示，用户系统偏好控制。3产品/13Markdown，V0通过，运行NOT_RUN；win/26a169e，未提交编译/监控。STATE/WORK-r2 / CE-01 / D-041，[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 T004：Windows默认权限及便携服务/托盘/守护修改已提交推送win/b5afeb5；13:33:41 Asia/Tokyo单次Windows/常规编译HTTP204。按要求不监控，最终结果unknown；回执仅Markdown不二次触发，main/test/版本保持，运行用例待验。STATE/WORK-r2 / CE-02，[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

2026-12-06 T003最终源码/V0：追加主窗口×关闭全部远程会话和窗口后收托盘、－仅最小化、双击托盘打开；右键停止运行并退出主GUI/托盘，独立SCM守护按用户确认30秒恢复，卸载同时撤销守护并禁止重建，菜单不加恢复说明。已有服务复用并切换受保护payload，保留单EXE/UAC、认证与T002。25产品/构建文件与合同/ADR/矩阵，V0配置/差异/引用核对；V2/V3全部待验，未提交编译/监控/宿主服务操作。STATE/WORK-r4 / CE-03 / D-041，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。下方r2交付为前阶段快照。

2026-12-06 T003 complete/T8（源码/V0）：win便携单EXE新增独立UAC manifest、受保护版本目录、SCM服务复用/自启动、登录托盘、真实状态与停止/卸载入口。用户补充停止/卸载/退出后再次双击恢复，已落实为显式启动行为；双击/登录不进主界面，无后台重建。打包不再临时修改共享manifest，版本/认证/非Windows保持，T002保全。V0配置/差异/调用链核对，正式编译与重启等WIN-SVC用例NOT_RUN；未提交/编译/监控/宿主服务操作。D-041/ADR-0033，STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T002 complete/T8（源码/V0）：win/c1cac5b工作区Windows默认access-mode=full，已保存view/custom/强制配置优先；缺省模式旧配置采用新默认，单项值保留。Dart Windows Custom保存custom、回显与配置修改限制同步修正，其他平台/认证/托盘/版本保持。3产品文件及必要Markdown，V0调用链/diff/范围/链接核对，WIN-PERM-01—04运行待验；未提交/编译/监控/设备。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。

2026-12-06 T001 complete/T8：客户端/API 的 HTTPS 脚本入库、main 合并与 test 同步已推送。首轮客户端 main/test=98ff421，API=413e3b3；API 普通合并保留双方历史且产品树等于既有 test，11 个未提交删除保全。V0 与脚本语法/摘要通过，不构建部署，WEB 未操作；纯 Markdown 回执继续同步两支。STATE/WORK-20261206-001-r2，[任务](../docs/tasks/T-2026-12-06-001-https-main-sync.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-06 T006实施：用户选择首次免激活码，账号密码和设备证明通过后在账号锁内自动绑定，已绑定指纹不覆盖；客户端及后台撤下激活码入口。原账户/绑定/密钥/心跳/限额/封禁保持；旧无密钥绑定由首次成功登录补齐，存在密码持有人抢先占空名额的已确认取舍。隔离Go service/cmd/http回归与WEB生产构建PASS，Windows/API正式构建待证；保全API/WEB既有删除，main/版本保持。[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。complete/T8；[任务/下载/摘要](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005实施：Windows软件KSP持久设备身份、旧TPM兼容、并发初始化与身份固定、Dart分类型错误，新增CI实际DLL安全负例；Rust1.75/Dart语法与Python解析检查通过，正式Windows编译待证。test/main/版本范围保持。[任务](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。complete/T8。[任务/下载/摘要](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 / T003：修复集中配置 PC_2/name 语法以及 ANDROID/PC_1 HTTPS 默认端口，保留用户其他编辑；Rust 静态解析/精确差异通过，源码和记录留 test 工作区，未提交/编译/部署。STATE/WORK-r1 / CE-20261205-T003-01，[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。

2026-12-05 T002 / CE-20261205-T002-02：complete/T8（源码、test 推送与 V2 构建发布）。client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送；Windows run47521444464 与 API run47521449916 SUCCESS，EXE/ZIP/build-info 与 Docker Hub latest 摘要已核验，登录页无 Logo 检查通过。按用户要求等待 HTTPS 就绪后部署；当前 Windows 仍含 HTTP 配置，须更新地址重编译，TPM 实机验收 NOT_RUN。保全 API/WEB 既有删除，main/版本不变；本批仅 Markdown 回执，不二次编译。STATE/WORK-20261205-002-r2，[当前任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-05 / T-2026-12-05-001：用户ZIP定位旧6caa1d3的Windows E0433，tray.rs:52误用message_proto路径，调用需要crate::privacy_mode本地枚举。当前959cd1e产品已随回退移除此代码，无新产品修改；诊断提交推送test/9c31c03。21:10:15 Asia/Tokyo单次Windows/常规编译HTTP204，不监控、最终unknown；回执纯Markdown补交，不二次编排，main/版本保持，设备待验。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 / T-2026-12-02-017：回退后的959cd1e已快进合入main并原子推送，首次两支同SHA/0-0；纯Markdown回执补交并继续同步，主工作区最新test等待。产品基线保持，T013旧active已改为历史complete，不监控、构建最终unknown；不恢复T014/T015功能，不编译/设备/改版本。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 / T-2026-12-02-012：Windows控PC时隐藏右上角Android状态组，控Android保留原显示选项，QualityMonitor/验证码leadingStatus不受影响；平台信息沿原监听刷新，其他平台/入口默认行为保持。2Dart+9Markdown源码/V0，未提交留test/5c4da48、index空，main/版本保持；未编译/设备/监控，WIN-STATUS-01—03待验。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-012-pc-peer-status.md)。

2026-12-02 / T-2026-12-02-011：Windows被控提示12文件已提交推送test/b2088a3，21:33:26 Asia/Tokyo单次Windows/常规编译run46882286211精确source；21:50:00 Windows SUCCESS，Android两job均skipped。EXE/ZIP/build-info及source/哈希/临时测试签名核验，V2 PASS，设备WIN-CM-01—04待验。回执纯Markdown补交推送，不二次编排，main/de1fff5与版本/工作流保持。STATE/WORK-r2 / CE-01/02/03，N/A — no decision delta，[交付及下载](../docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 / T-2026-12-02-010：Windows被控CM默认隐藏，覆盖初始化早到事件、连接/重连、定时同步与tab置顶；隐藏启动不minimize。保留主动聊天、语音人工处理、托盘停止服务及系统提示，仅2Dart的Windows行为变化。V0调用链/diff/范围/链接通过，正式构建与WIN-CM-01—04 NOT_RUN；11文件未提交留test/de1fff5，main/index/版本保持，无编译/监控/设备。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-010-windows-cm-hidden.md)。

2026-12-02 / T-2026-12-02-009：按用户要求正常逆向7729b6c，以8de8784恢复全部非Markdown产品tree至f777f7e，保留文档与历史；main快进合入、原子push两支，远端同8de8784、本地0/0、两工作区clean。回执纯文档补交，main/test继续对齐，主工作区test；版本保持，不编译/监控/设备。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。

2026-12-02 / T-2026-12-02-008：PC说明/五分钟期限18文件提交推送test/f777f7e；暂存集合/差异/diff/24处新链接通过。01:25:46 Asia/Tokyo单次Both/常规编译HTTP204，按要求不监控，最终unknown；回执仅Markdown补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 / T-2026-12-02-007：PC框下说明精简为5分钟短提示；共享Rust输入300秒，独立结果清理deadline避免近截止码立即消失，收到有效结果后最多展示300秒，关闭/断线仍清除。2产品+15Markdown，源码/词法/import/diff/新链接V0通过，IDV-16待验；test/16cf917工作区/index空，main/版本保持，无提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / D-039、ADR-0031，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

2026-12-02 / T-2026-12-02-006：验证页布局15文件提交推送test/1d9c29f“调整验证页面文案与布局”；暂存范围/diff/23处新链接通过。01:16:51 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，最终unknown；回执纯Markdown补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 / T-2026-12-02-005：按用户要求删除App验证页六格下三行，顶部padding30→54dp令副标题/六格整体下移24dp，32dp内间距与标题/X/键盘保持；输入/回传/黑屏修复未改。1Java+13Markdown，精确差异/diff/新链接V0通过，IDV-15待验；test/c93a098工作区/index空，main/版本保持，无提交/编译/设备/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

2026-12-02 / T-2026-12-02-004：验证页黑屏修复15文件提交推送test/fdd2ebb，说明“修复验证界面导致PC黑屏的问题”；暂存范围/源码精确差异/diff/23处新链接通过。01:04:59 Asia/Tokyo单次Both/常规编译HTTP204，不监控、未查运行/日志/产物，最终unknown。回执仅Markdown补交、不二次编排，main/版本保持；STATE/WORK-r2 / CE-01/02，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 / T-2026-12-02-003：按用户报告移除身份验证页自身FLAG_SECURE及唯一导入，避免本页主动禁止投屏导致PC黑屏；六位圆点、满位回传与关闭清理逐字保持。源码精确两行删除、identity范围、diff/新增链接V0通过；14文件（1Java+13Markdown）留在test/0a92a66工作区/index空，main/版本保持。未提交/推送/编译/设备/监控，IDV-14及01/02/08待验；STATE/WORK-r2 / CE-01/02 / ADR-0031、D-039，[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

2026-12-02 T002：32文件提交推送test/1f1be97“完善身份验证侧面板及三种拉起方式”；00:25:25 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控、最终unknown，IDV-01—13待验。回执仅Markdown补交，不二次编排，main/版本/工作流保持。STATE/WORK-r2 / CE-01/02，complete T8仅Git与编排，N/A — no decision delta，[任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-02 T001：PC验证码白色dialog改为监控样式侧面板、位于状态组左侧；四项菜单，两侧开验证分别走无障碍/ADB。JSON v2显式方式与v1 normal兼容，Android真实组件/token/单worker/取消与真实显示错误；不自动启用权限或改采集。11产品文件及必要文档，修正common.dart既有consts.dart路径，V0通过，正式编译/设备NOT_RUN。test/a6dca93工作区/index空/main和版本保持，不提交/编译/监控。STATE/WORK-r2 / CE-01/02 / ADR-0031/D-039补充，complete T8仅源码，[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

2026-12-01 T002：身份验证码功能36文件提交推送test/51c3269“增加应用身份验证码验证功能”；23:21:41 Asia/Tokyo单次Both/常规编译HTTP204。按要求不监控、未查运行/日志/产物，结果unknown，IDV-01—08仍待验。回执纯Markdown补交、不二次dispatch，main/版本/工作流保持。STATE/WORK-r2 / CE-01/02 / complete T8仅Git与编排，[任务](../docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 T001：PC菜单“验证身份”及独立验证码收集窗口、Android全屏六格/数字键盘，满六位自动回传并关闭、PC人工核对。新增Misc43/独立Rust-JNI，owner/id/sender隔离、双方取消/超时/断线清码；不依赖ADB、不自动授权。15产品源码与必要文档，V0通过，未提交/编译/监控/设备；test/fc1e930工作区、index/main/版本保持，键盘成果保留。STATE/WORK-r2 / CE-01/02 / D-039/ADR-0031，[任务](../docs/tasks/T-2026-12-01-001-identity-verification.md)。

2026-11-30 T010：恢复T005/T006最新键盘备份并提交推送test/93d53b3，含跨画面拖动/底行布局/ADB语言键/默认贴边与菜单同步透明度。00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，结果unknown；无运行/产物查询。回执纯Markdown补交、不二次编排；main/版本/设备保持。STATE/WORK-r2 / CE-01/02 / complete T8仅Git与编排，[任务](../docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 T006：remote_keyboard.dart默认100%宽/30%高贴底，首次/复位与手动布局区分；实体/虚拟统一4档透明度，同步键帽/菜单/手柄。缩放柄在底部空间不足时进入菜单且手势中不换位置；输入gate/send/生命周期及T005其他产品保持。V0词法/import/diff通过，未提交/编译/设备，STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 T005：PC键盘浮层改为工作区顶层，可跨手机边界/双画面分隔线移动缩放；底行符号/123/逗号/空格/句号/中英/确认，纯数字图标入口。虚拟绘制层穿透、Shift/布局格子本地截获。ADB中英使用现有Map/chr204，字母/空格按键交手机IME；单无障碍语言键禁用/提示点选，PC队列复查与Android拒绝防竞态。2Dart+1Rust+1Kotlin，V0词法/局部import/差异/链接及输入链检查通过；未提交/编译/设备，T004unknown不监控，HEAD/版本不变。STATE/WORK-r2 / CE-01/02 / complete T8源码，[任务](../docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。

2026-11-29 T004：键盘重设计/纯数字源码92d28a4已提交推送test，22:50:45 Asia/Tokyo单次Both/常规编译HTTP204；按要求不监控，最终结果unknown，无本次run/产物核实，不以T002旧成功代替。回执纯文档补交，不二次编排；main/版本/设备保持。STATE/WORK-r2 / CE-01/02 / complete T8仅Git与编排，Decision/ADR/Baseline/资产reviewed-no-change，N/A — no decision delta。[交付任务](../docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 T003：PC悬浮键盘去标题/状态/底部尺寸栏，改40像素紧凑图标页签、浅灰圆角白键/蓝色确认；ABC错位QWERTY、数字符号和新增纯数字0—9+删除确认，各页内存几何、独立拖动缩放。实体本地Shift/页切换与实际输入分开，虚拟全部键帽穿透，输入gate/queue/生命周期未变。1Dart与必要文档，V0词法/import/diff/链接核对通过；未提交/编译，test/9b405da与版本保持，FK-PC01—09运行NOT_RUN。STATE/WORK-r2 / CE-01/02，complete T8仅源码，N/A — no decision delta，[任务](../docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。

2026-11-29 T002：悬浮键盘源码a1d4a64已提交推送test，Both/常规编译run46264714068精确匹配，于22:21:12 Asia/Tokyo全部SUCCESS；Android Native/APK和Windows EXE均通过。构建信息/source/哈希/临时测试签名核实，APK/EXE/ZIP至2026-12-13有效。回执纯文档补交，不二次编排；main/d081cb4、版本与工作流保持，设备FK-PC01—08未执行。STATE/WORK-r3 / CE-01—03 / complete T8，Decision/ADR/Baseline/资产reviewed-no-change，N/A — no decision delta。[交付任务](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-29 T001：完成PC工具栏悬浮键盘两模式、可拖动/独立缩放/3页/OpenWorld；实体复用原输入ADB优先，虚拟键帽穿透原触摸，不收集/保存内容。补Android当前输入焦点编辑与临时缓冲清理。6份源码V0词法/import/diff、输入/命中/几何/生命周期与新增链接检查通过；无analyze/测试/编译/设备，未暂存/提交/推送。test/d081cb4与版本不变，配套新PC/Android的FK-PC01—08待验。领域/矩阵/状态/历史/事件/记忆同步，STATE/WORK-r2、CE-01/02、complete T8仅源码/V0，N/A — no decision delta；Baseline/ADR/资产等reviewed-no-change。[任务](../docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

2026-11-28 T001：按“修复ADB的包名问题”创建合并提交3c520c7，main/e3fd784完整合入test/a736146，无冲突、产品与test一致；test快进main并原子推送，两支本地远端同SHA、0/0。回执纯文档补交两支保持对齐，主工作区test等待工作；无版本变化、编译或监控，e1526fa结果unknown。STATE/WORK-20261128-001-r2 / CE-01/02 / complete T8，[任务](../docs/tasks/T-2026-11-28-001-adb-package-main-merge.md)。

2026-11-27 / T002：T001源码已提交推送test/e1526fa，远端一致；23:21:49 Asia/Tokyo单次Both/常规编译HTTP204。按要求不监控、未查新运行，最终结果unknown。回执仅文档补交、不二次编排；main/版本保持，设备NOT_RUN。STATE/WORK-20261127-002-r2 / CE-01/02 / complete T8（Git与编排），[任务](../docs/tasks/T-2026-11-27-002-adb-package-build.md)。

2026-11-27 / T001：test/e3fd784工作区修复内置ADB按安装ProviderInfo/component/authority解析、实际类入口、private Binder v2双向验证；generation限定未ready取消，避免激活刚完成时PC断线误停；补配对/激活/组件/服务停止提示与apiVersion7原因码。7Java、4Dart、local-adb.pro及相关文档，V0通过，正式构建/改包/蜂窝真机NOT_RUN。未提交推送/编译/监控，main/版本不变。STATE/WORK-20261127-001-r2 / CE-01/02 / D-038、ADR0030 / complete T8（源码）。[任务](../docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)。

2026-11-21 / T005：按用户要求将test完整合入main并推送；main/956ecf4快进到e82f8df，保留内置ADB、保活恢复和界面文案全部4提交，无冲突/产品增改。远端main/test均e82f8df，本地0/0、完整tree一致；回执纯文档补交两支，主工作区保留test。版本不变，无本轮构建/监控或设备操作，b12cbdb构建结果unknown。STATE/WORK-T005-r2 / CE-01/02 / complete T8，N/A — no decision delta。[任务](../docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md)。

2026-11-21 / T004：T002保活与T003文案一并提交推送test/b12cbdb8f216cc27491cae478d9accfb1898ab24，32文件757增/224删，远端SHA一致。18:38:40 Asia/Tokyo单次Both/常规编译HTTP204，run44890553076精确匹配。用户随后要求不监控，立即停止查询；最后观察两平台准备环境中，最终结果unknown，不取消构建。回执只改文档并补交、不二次编排；main/版本保持，设备NOT_RUN。STATE/WORK-T004-r3 / CE-01—03 / complete T8仅调整后的交付范围；N/A — no decision delta。[任务](../docs/tasks/T-2026-11-21-004-adb-resilience-build.md)。

2026-11-21 / T003：双端ADB短文案、状态去重与配对分组完成；Android移除标题图标和停用按钮，刷新内嵌状态卡、三卡圆角13与主页一致；双端移除Shell限制常驻说明，PC状态行对齐、窄窗口端口纵排。用户已授权跨聊天协调，T002恢复/运行时保留。V0通过，未编译/真机，未提交推送。STATE/WORK-20261121-003-r2 / CE-01/02 / complete T8仅源码交付；N/A — no decision delta，相关ADR/Baseline/外部资产reviewed-no-change。[任务](../docs/tasks/T-2026-11-21-003-adb-ui-copy.md)。

2026-11-21 / T002保活续修源码交付：test/e137d44工作区完成暂时异常不误停、App重建恢复/boot-count、lease授权及死亡检测、维护线程/双observer、激活复用取消竞态和有限电池豁免重试。7份Java、4份Dart恢复语义，V0结构/差异/权限与竞态复核；ADB-P13—P18正式NOT_RUN，旧CI不覆盖，未提交推送或构建。T003并行负责四份Dart文案排版，保留其工作；STATE/WORK-T002-r2 / CE-T002-01/02，complete T8仅源码范围。沿用D-038/ADR0030，N/A — no new decision；Baseline29/外部资产reviewed-no-change。[任务](../docs/tasks/T-2026-11-21-002-embedded-adb-resilience.md)。

2026-11-21 / T001提交与双编译交付：源码febf7f0已推送test，单次Both/常规编译run44883517881精确匹配，于17:46:24 Asia/Tokyo以SUCCESS结束；Android Native/APK、Windows EXE及包校验/上传全部成功。补使用步骤、产物链接/Actions digest及临时签名边界；设备激活/切网/OEM与安全负例仍NOT_RUN。回执文档同轮补交，不二次编译、不合main、不改版本。STATE/WORK-r5 / CE-05—07 / complete T8；D-038/ADR0030仅补证据，N/A — no decision delta，Baseline29冻结及外部资产reviewed-no-change。详见[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)；下方为前阶段。

2026-11-21 / T001最终交付：用户补充要求先对齐main再test开发，已保存改造、快进并推送test至956ecf4；远端main/test同SHA、0/0。恢复29份代码/许可内容无变化，16份文档冲突合并保全，主分支版本2.0.26继承，分支流程写入长期规则。内置ADB源码和配套文档在test工作区完成，未提交/编译；ADB-P01—P12正式验收NOT_RUN。Baseline29 / CE-20261121-T001-04 / STATE、WORK-20261121-001-r2，complete/T8仅已授权源码/Git范围；下方为同步前及更早记录。

2026-11-21 / T-2026-11-21-001：完成test02删除、已有main merge956ecf4推送及返回test。内置本应用专属shell服务、Binder验证/FD通道、正常执行去除无线端口、双端配对/激活/停用语义和合同文档已在test/609aec9工作区实现。21份Java词法括号、Manifest、固定资产hash、调用点/身份/取消/死亡/旧版本边界及diff检查完成；V0不是编译或设备PASS。新增ADB-P01—P12全部NOT_RUN，未触发CI/提交推送改造。用户询问behind14，核实功能源码基点相同，main版本与历史独有，未反向合并。D-038、ADR-0030、Baseline27；STATE/WORK-20261121-001-r1、CE-20261121-T001-01—03，T8仅指定源码/Git范围交付。

2026-11-15 / T-2026-11-15-002：main/d75a950合入test/609aec9，提交说明“增加无障碍”。按用户明确选择采用test完整服务器配置，Android/PC1当前相同、PC2独立；UDID显示移除来自test，既有ADB无障碍功能及其余917个非Markdown文件保持main，版本2.0.26 / 2.0.26+59。AMG-02来源与文档冲突检查通过；complete/T8仅本地合并提交交付，具体SHA以Git为准。本轮未推送、未编译或监控，test工作区与分支保持。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r2 / CE-20261115-T002-01/02；Baseline28，沿用既有ADR。

以下记录按原观察时点保留：

2026-11-15 / T001交付回执：源码696a87bb294088a57f59d89fce3f3d266ca3dab5已提交并推送origin/test，提交说明“移除PC右下角UDID显示”，触发前本地/远端SHA一致且工作区clean。2026-11-15 09:27:19 UTC（18:27:19 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求不监控，未查询新run/jobs/logs/artifacts，最终编译结果未知。 complete/T8仅关闭本次提交推送与触发范围；STATE、WORK-20261115-001-r3 / CE-20261115-T001-03。补回执只改文档，不二次编排。

2026-11-15 T001续接：用户明确授权提交并推送本次UDID显示移除到test，然后触发PC与Android常规编译，不监控。起点test/caf0702，远端一致；工作区仅本任务1份Dart源码和9份配套文档。使用Build-Clients-BT.yml（394791509，active），ref=test、Platform=Both、BuildMode=常规编译；先推送核对SHA再单次dispatch，不查询新run/jobs/logs/artifacts。当前active/T7，Git与触发回执待完成。STATE、WORK-20261115-001-r2 / CE-20261115-T001-02。

2026-11-15 / T-2026-11-15-001：在clean test/caf0702上移除PC右下角识别码/UUID显示与双击复制，唯一产品源码为connection_page.dart两块展示代码（53行）。状态/服务器切换、账号UUID、Rust桥接、Android与配置保持。V0精确差异及diff检查通过；未编译/运行、未提交推送，complete/T8仅源码编辑交付。 [任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md) / STATE、WORK-20261115-001-r1 / CE-20261115-T001-01；DECISION_LOG、ADR、Baseline和外部资产reviewed-no-change。

2026-11-13 / T-2026-11-13-001 / complete/T8：合并提交`a9c7e1027849c296e2b8ed48b0cb5fae026ce0f9`已推送origin/main，两个parents为main/990a4aa和test/d9d30eb；提交说明“增加ADB无障碍开关快捷键”。触发前本地/远端SHA一致。2026-11-12 15:32:41 UTC（2026-11-13 00:32:41 Asia/Tokyo）向Build-Clients-BT.yml发送ref=main、Platform=Both、BuildMode=常规编译，HTTP204受理。未查询run/jobs/logs/artifacts，不监控，最终结果未知。 AMG-01通过：7个ADB源码与test一致，其余912个非Markdown文件与main一致，173个本地文档链接有效，无冲突标记，diff检查通过。原test未提交配置字节未变且未纳入提交；test分支保持d9d30eb。正式构建/多PC及OEM真机仍待证。 STATE/WORK-20261113-001-r2 / CE-20261113-T001-02。N/A — no decision delta；后续仅文档回执提交推送main，不二次编排。下方active/T7为此前历史快照。

2026-11-13 / T-2026-11-13-001：按用户授权将test/d9d30eb合入main/990a4aa，指定提交说明“增加ADB无障碍开关快捷键”，推送main并触发Both/常规编译一次、不监控。独立工作区保护原test的未提交服务器配置；业务自动合并，七份Markdown冲突保留双方记录，原版本/配置/采集/媒体/语音保持。当前T7，交付回执待补；[任务](../docs/tasks/T-2026-11-13-001-adb-accessibility-main-merge.md)。N/A — no decision delta，沿用D-037、ADR-0018/0028及Baseline28。

## T-2026-11-12-002：统一配置合并main

用户授权test→main合并推送，提交说明“统一配置文件(大改造节点一)”。输入main/5d2d2e9与test/a8abdd4，起始clean；保留main版本2.0.26 / 2.0.26+59与test最新服务器配置，15份文档冲突按双方记录整合。现已complete/T8（合并交付）；合并提交`c30efd61449a0e02b5b0546a25ddf948c5ad5d4e`已推送origin/main，并核对远端SHA一致；两个parents分别为main/5d2d2e9、test/a8abdd4。test仍为a8abdd4，推送后工作区clean。提交说明“统一配置文件(大改造节点一)”。本次只补交付回执，不改变源码、不触发或监控编译。 V0与Git交付回执见[任务](../docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)。本轮不编译、不监控；STATE、WORK-20261112-002-r2 / CE-20261112-T002-01/02 / Baseline28。

Schema Version：`1.0`  
Coverage Start：2026-07-12  
Last Updated：2026-11-12（统一配置合并）

2026-11-12 / T003续检交付：源码0e5cc3dfe567ffe0617849cea25c0e0eb5276797已推送test；14:50:21 UTC触发Both/常规编译，HTTP204。未监控或查询结果，正式编译/设备待证；后续回执仅文档，不再次编排。STATE/WORK-20261112-003-r7 / CE-20261112-T003-07，T8。

2026-11-12 / T003本地续检：仅修命令未执行时遗留新暂停记录、查询回执未合入菜单快照两处问题；合并快照时共享监听不回写旧权限。24项静态与diff通过，真实编译/设备NOT_RUN。五个ADB文件及相关记录变化，test/b25b9aa上未提交；无推送、编排或监控。STATE/WORK-20261112-003-r5 / CE-20261112-T003-04/05。

2026-11-12 / T003交付回执：源码115d0bb3b26e441aa1d13e0f8bcbd79ef69acc42已推送test；Both/常规编译于13:42:08 UTC获HTTP204，未查询运行进度/结果。T8仅关闭本次源码/文档/Git/触发范围，正式构建与设备验收待证。STATE/WORK-20261112-003-r3 / CE-20261112-T003-03；仅补回执文档，不再编排。

2026-11-12 / T-2026-11-12-003：新增独立LocalAdbAccessibility与PC三个菜单，暂停动态切恢复；动态本包/服务、只改自身启用项、保留其他服务、设备端暂停记录、多PC真实推送、独立命令/取消。原Kotlin生命周期/采集/触摸/语音和Rust协议不改。25项静态合同/范围/词法与13项离线Shell检查、diff通过；Java/Dart完整编译及真机NOT_RUN。T7待test提交推送和一次Both/常规编译，不监控。STATE/WORK-20261112-003-r2 / CE-20261112-T003-01/02 / D-037。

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

Mode：`append-only task-level index`

## T-2026-11-11-001：项目文档同步与main合并

- 用户要求更新项目文档后合并推送主分支；起点test/51292c2与main/9040c53均clean且远端一致。保留主分支2.0.26 / 2.0.26+59，纳入源码25bc2ce的开发者画面优先。
- 十处冲突仅文档；保留两分支历史任务/事件及Baseline25/26，统一当前入口、架构、模块、协议、构建说明和薄记忆；新增使用说明与Baseline27。无新产品、依赖、生成桥或工作流改动。
- 仅V0核验和Git交付，不触发/监控编译；旧HTTP204不视为PASS。静态结果、合并SHA与push回执见[任务](../docs/tasks/T-2026-11-11-001-docs-main-merge.md)。沿用D-034/035，Decision Log及External Asset Registry reviewed-no-change；STATE/WORK-20261111-001 / CE-20261111-T001-01。

## T-2026-11-07-004：开发者画面优先（正式验证待证）

- 最新交付：用户授权test提交推送、双端编译且不监控；源码25bc2ce已推送，说明“开发者模式画面优先”；Both/常规编译HTTP204，单次定位尚无run，未轮询后续状态，无编译PASS结论。T8关闭指定交付范围，仅补回执文档不二次编排；CE-20261107-T004-04/05 / STATE、WORK-20261107-004-r4。

- 续接：用户明确选择同时暂停操作、保留语音，与现有源码一致；仅确认记录同步，CE-20261107-T004-03 / STATE、WORK-20261107-004-r2。提交推送及编排仍待确认，验证等级未提升。

- 用户指定切换现有test并实现。起点main/9040c53 clean，切换test/d9f1119 clean；保留test版本，未合main版本提交。
- 实现Android认证后连接策略、普通/截图/ADB帧过滤、ACK/QoS、暂停输入/采集操作；PC进程模式、状态通知、旧帧清理、Texture恢复与多窗缓存。连接与ZEGO生命周期保持。
- V0：身份合同122项、协议编号/类型兼容、C ABI、既有口令摘要/依赖/generated边界、diff通过。四项纯策略单测存在但未跑，本机无Rust/Flutter工具链；双端编译和真机/语音矩阵NOT_RUN。
- T6 handoff，源码和T7文档就绪；test未提交，无push/merge/编排/部署。STATE/WORK-20261107-004，CE-20261107-T004-01/02，D-035 / ADR-0028 / Baseline26；[任务](../docs/tasks/T-2026-11-07-004-developer-screen-priority.md)。

## T-2026-11-07-003：产品版本2.0.26与main交付

- 用户重新要求将5.2.1改为2.0.26；main/c27368c初始clean，主Rust/portable及锁条目、Flutter2.0.26+59、Windows默认版本和静态校验同步，构建号59保持。
- 122项静态身份合同通过；7份非文档文件仅版本/校验差异，第三方依赖/checksum、产品功能及工作流不变。当前版本文档、Baseline25及薄记忆同步；不改历史Task/Baseline。
- 用户续接“提交并推送”，源码df0e129已提交推送main，说明“更新版本号为2.0.26”，远端一致；随后仅补回执文档，未编译或监控。N/A — no decision delta，无外部资产变化。STATE/WORK-20261107-003 / CE-20261107-T003-01/02；[任务](../docs/tasks/T-2026-11-07-003-openworld-version.md)。

## T-2026-11-07-002：保持版本合并main与双端编排

- 用户明确版本先不改，test/d9f1119合并main/7361d39并推送，提交说明“更新产品信息及指纹”，Both/常规编译不监控；两分支初始clean且远端一致。
- 15处文档冲突按test当前内容解决，合并树先核对与test一致，再只补交付文档/记忆；版本仍5.2.1 / 5.2.1+59，撤销的2.0.26/2026方案未恢复，无产品/工作流增量。
- main合并482eda5已推送，说明“更新产品信息及指纹”；2026-11-07 17:38:48 +09:00一次Both/常规编译HTTP204，未监控或查询run/结果。135项静态身份合同通过，T8仅Git/触发交付；后续只补文档回执，不二次dispatch。N/A — no decision delta，沿用Baseline24，设备运行未验。STATE/WORK-20261107-002 / CE-20261107-T002-01/02；[任务](../docs/tasks/T-2026-11-07-002-openworld-main.md)。

## T-2026-11-07-001：开放世界产品身份迁移

- main/7361d39初始clean；当前源码、ADB、native/FFI/包路径、平台资源、构建编排与当前工程文档统一新品牌；71个必要文件路径重命名，PNG内容不变。
- 135项V0合同及四份Shell、CI 14段Bash/14段PowerShell语法通过；锁文件版本/checksum、协议编号/类型、认证输入、依赖与工作流执行结构保持。外部ZEGO请求键/签名输入/域名分类兼容，历史记录保留原名。
- 用户确认test交付后，源码ad88665已提交推送，Both/常规编译HTTP204/run42350649478/head ad88665；main保持7361d39。用户随后要求“不监控”，helper已停、云编译未取消；最终构建结果未知，真机NOT_RUN，不声称编译PASS。
- T8源码/文档/Git/触发交付完成；仅补回执文档，不再次dispatch。STATE/WORK-20261107-001 / CE-20261107-T001-01/02/03 / D-034 / Baseline24；[任务](../docs/tasks/T-2026-11-07-001-openworld-identity.md)。

## T-2026-10-25-002：开发者密码文档同步与main双端交付

- 用户明确要求同步文档、合并main、提交说明“开发者密码增加”并推送，然后main双端编排。起点test/48226fb、main/fd233fa与远端一致、clean；no-ff merge已无冲突准备，保留test四项提交。
- 更新密码维护说明、入口/总览/架构/源码地图、当前BT构建文档，新增Baseline23和任务薄记忆；无新产品/协议/版本/依赖/资产变更，no decision delta。
- V0通过：20份Markdown/222个本地引用、diff及产品树与test一致性；main合并42ba32c已推送，说明“开发者密码增加”。Both/常规编译HTTP204，run40204268722/head42ba32c；首次核对Windows EXE/Android Native均in_progress。后续仅补交付文档，FLT-08交互仍NOT_RUN，无构建PASS或生产发布。
- T8文档/Git/触发交付完成；STATE/WORK-20261025-002 / CE-20261025-T002-01/02；[任务](../docs/tasks/T-2026-10-25-002-developer-password-main.md)。

## T-2026-10-25-001：PC开发者免登录入口密码确认

- r3交付完成：保留原密码，新增第二个可接受密码；一个model改为摘要集合，页面/连接边界保持。test/4694e78 clean起点，V0与文档同步完成；源码356f53b已推送test，BT Windows/常规编译HTTP204、run40203581056/head356f53b，首次核对in_progress。后续仅补交付文档，不二次编排。STATE/WORK-20261025-001-r3 / CE-20261025-T001-03/04；no decision delta；V1/V3未验。

- 实现与V0、test推送及编排触发完成：Ctrl+Shift+H先弹密码框，确认/回车精确校验；错误/取消不启用，重复不叠窗、关闭不保留输入、进程重启复位。
- 两份Dart及领域/安全/矩阵/记忆同步，保留原产品/endpoint认证与工具栏入口；固定本地gate不是服务端授权。
- test快进至main/fd233fa后，源码提交fe3c7d4推送成功；BT Windows/常规编译HTTP204，run40200073517、head fe3c7d4，首次核对in_progress；后续仅补交付文档，无二次dispatch。main未推送，无本机产品验证或生产发布。
- N/A — no decision delta；Baseline22作参考，实际HEAD漂移已记录。STATE/WORK-20261025-001 / CE-20261025-T001-01/02；[任务](../docs/tasks/T-2026-10-25-001-developer-login-password.md)。

## T-2026-10-19-006：回退基线后的文档与记忆同步

- 用户指定0dbe202为当前实现；开始时本地/远端test、main一致且clean。整理当前合同与恢复指针，历史任务只作追溯；撤回的后续实现/诊断不作为当前事实。
- 纠正ADB视频/截图参数、二进制帧桥、键盘/剪贴板、静默常亮、保活、PC显示恢复及现有CI入口说明；仅Markdown，无业务/依赖/工作流或资产变更。
- V0：源码对照、引用/格式及差异范围；不运行产品验证或编排。用户授权提交“文档更新”、push test、fast-forward main并push；准确SHA与最终引用见Git交付记录。
- STATE/WORK-20261019-006 / CE-20261019-T006-01 / D-033 / Baseline22；[任务](../docs/tasks/T-2026-10-19-006-restored-docs-sync.md)。

## T-2026-10-19-004：ADB优化合并main

- 用户授权将test/f28055c合并main、提交“完整优化adb投屏”、推送后单次Both/常规编译，不监控。保留test五项提交，仅补交付记录；V0祖先关系及合并树一致性通过，准确Git/dispatch见交付。STATE/WORK-20261019-004 / CE-20261019-T004-01；[任务](../docs/tasks/T-2026-10-19-004-merge-adb-to-main.md)。

## T-2026-10-19-003：移除功能启动提示

- r2：用户授权提交推送test并单次Both/常规编译，不监控；本地/远端起点2bbdf50、10路径范围和diff复检通过，无新增源码修改。准确Git/dispatch见交付；CE-20261019-T003-02 / STATE/WORK-20261019-003-r2。

- 移除T001开共享/无视/穿透启动小字及专用状态/发送钩子；连接等帧提示与T002恢复保留。V0确认原InputModel实现一致，native/协议/ADB不改；未Git/CI/产品执行。STATE/WORK-20261019-003 / CE-20261019-T003-01，[任务](../docs/tasks/T-2026-10-19-003-remove-feature-start-hints.md)。

## T-2026-10-19-002：关闭ADB后的普通纹理恢复

- r2：用户授权T001/T002提交推送test后单次Both/常规编译，不监控；本地/远端起点和15路径范围复检，无额外源码修改。准确Git/dispatch见交付；CE-20261019-T002-02 / STATE/WORK-20261019-002-r2。

- 双栏退回普通单栏后本地重绘Texture层，复用原桥获取下一真实帧通知；native纹理/解码器和Android普通采集不变，无远程刷新。保留T001等待提示。
- V0词法/diff/原链边界检查完成；未Git/CI/构建/设备验证，原冻结根因和修复效果待复测。STATE/WORK-20261019-002 / CE-20261019-T002-01，[任务](../docs/tasks/T-2026-10-19-002-ordinary-surface-resume.md)；沿用D030，无新ADR/资产。

## T-2026-10-19-001：PC画面区域等待提示

- 移除PC普通Android等待画面弹窗，改区域内小字；开共享/无视/穿透使用仅展示的等待状态，下一真实普通帧即清，无强制时长。原命令、Android/Rust、协议与ADB独立链保持。
- V0词法/diff/身份与控制边界检查完成，未产品构建/运行/Git/CI。STATE/WORK-20261019-001 / CE-20261019-T001-01，[任务](../docs/tasks/T-2026-10-19-001-inline-frame-wait.md)；无Decision/ADR/资产增量。

## T-2026-10-18-010：产品显示名

- 2026-10-19 r2：授权提交推送test后单次Both/常规编译、不监控；无产品实现增量，实际Git/CI回执见交付。CE-20261019-T010-02 / STATE/WORK-20261018-010-r2。

- 界面/通知/窗口/产品描述显示“一个壳子”，保留原运行身份、翻译键、署名、2FA和快捷方式名；Windows旧标题兼容，MSI文字编码同步。V0通过，构建/运行待证；无Git/CI。
- STATE/WORK-20261018-010 / CE-20261018-T010-01 / D-032，[任务](../docs/tasks/T-2026-10-18-010-display-name.md)。

## T-2026-10-18-009：ADB媒体参数对齐

- 对齐普通整数缩放、实时QoS帧率/质量与码率预算；新增独立GPU/MediaCodec helper复用已固定scrcpy采集，参数更新不重启视频，无视/布局节奏动态跟随。原采集/无障碍保持，字段41不变。
- V0/DEX签名/hash/资源复检，构建与真机待证；授权test推送后单次Both/常规编译、不监控。STATE/WORK-20261018-009 / CE-20261018-T009-01，[任务](../docs/tasks/T-2026-10-18-009-adb-media-alignment.md)。参数一致不等于编码结果/实测性能一致。

## T-2026-10-18-008：ADB运行与性能排查

- 独立截图常驻Shell压缩及兼容回退、穿透刷新/缓存、视频独立帧率、黑屏buffer创建排除、命令协议分包/实际诊断、PC弹窗位移与重绘优化；原共享/无障碍/输入实现未改。
- V0实现复检；255具体设备原因、厂商黑屏与流畅度实测未取得，不宣称全部运行通过。授权test推送后单次Both/常规编译、不监控，回执见交付。STATE/WORK-20261018-008 / CE-20261018-T008-01；[任务](../docs/tasks/T-2026-10-18-008-adb-runtime-performance.md)。Decision/ADR/资产：N/A — no decision delta。

## T-2026-10-18-007：ADB 功能合并 main

- 用户授权 test/82e0f7f → main，--no-ff 合并说明“ADB功能问题完善”，推送后单次 Both/常规编译、不监控。合并无冲突、树与 test 一致，无新增产品修改；准确 Git/dispatch 回执见交付。
- STATE/WORK-20261018-007 / CE-20261018-T007-01；[任务](../docs/tasks/T-2026-10-18-007-merge-adb-to-main.md)。V0，不宣称构建或运行通过。

## T-2026-10-18-006 r4：Windows 修复交付

- 用户授权提交推送 test 并单次编排 Windows/常规编译、不监控；无新增产品修改。执行前范围/diff 检查通过，准确 Git/dispatch 回执见交付。STATE/WORK-20261018-006-r4 / CE-20261018-T006-04。

## T-2026-10-18-006 r3：Windows 编译修复

- 用户日志证实 de12290 的 remote_adb_video.rs 跨模块读取私有 peer_info 导致 E0616；改为已有公开 Session.lc.peer_info，不调整功能或字段可见性。
- V0 通过，修复后构建/设备待证，未提交/推送/编排。STATE/WORK-20261018-006-r3 / CE-20261018-T006-03；[任务](../docs/tasks/T-2026-10-18-006-adb-clipboard-sync.md)。

## T-2026-10-18-006 r2：test 交付

- 用户授权提交推送 T004/T005/T006 到 test，单次触发 Build-Clients-New Both/常规编译，不监控；无新增产品代码修改。
- 执行前 test/738a3fe，V0 diff 检查通过；构建/真机待证，准确 Git/dispatch 回执见交付。STATE/WORK-20261018-006-r2 / CE-20261018-T006-02。

## T-2026-10-18-006：ADB 剪贴板同步

- test/738a3fe + T004/T005 dirty；原PC监听增加仅ADB文本同步分支，clipboard/text RPC 与 paste=false，显式粘贴优先；原无障碍/模拟输入/监听实现保留。
- V0完成；构建/真机待证，未提交/推送/编排。Decision/ADR/资产 N/A — no decision delta。
- [任务](../docs/tasks/T-2026-10-18-006-adb-clipboard-sync.md)，STATE/WORK-20261018-006 / CE-20261018-T006-01。

## T-2026-10-18-005：ADB 普通键盘输入

- test/738a3fe + T004 dirty；补齐原 KeyEvent→独立 ADB 输入连接与 Flutter gate，owner 修饰键/有界队列，保留 Ctrl+V 和无ADB无障碍回落；不改媒体、认证或协议字段。
- V0 完成，构建/设备待证；未提交/推送/编排。Decision/ADR/资产 N/A — no decision delta。
- [任务](../docs/tasks/T-2026-10-18-005-adb-keyboard.md)，STATE/WORK-20261018-005 / CE-20261018-T005-01。

## T-2026-10-18-004：光标与无障碍粘贴

- test/738a3fe clean；“点亮屏”文案、ImagePaint 会话权限同源，Ctrl+V 无 ADB 时按需读取 PC 文本，经现有 Seq 主线程提交 IME/焦点节点；选区替换与单次提交，ADB 优先。
- V0；媒体/手势/普通剪贴板/协议未改，构建/真机待证；未提交/推送/编排。Decision/ADR/资产：N/A — no decision delta。
- [任务](../docs/tasks/T-2026-10-18-004-accessibility-paste-cursor.md)，STATE/WORK-20261018-004 / CE-20261018-T004-01。

## T-2026-10-18-003：静默常亮与默认值

- test/9e28a90 clean 起点；主页移除常亮控件/缓存。r2 按用户补充删除本任务新增 AppSettingsPage 和齿轮路由，HomePage 恢复 HEAD；Kotlin/Dart 默认 service-on 静默生效，保存的有效选项不覆盖，不开放旧设置页。
- V0 完成，V2/V3 待证；原无障碍/采集/传输/ADB 保持。r3 用户授权提交推送 test 后单次 Build-Clients-New Both/常规编译，不监控；准确回执见交付。Decision/ADR/资产：N/A — no decision delta。
- [任务](../docs/tasks/T-2026-10-18-003-keep-screen-on-settings.md)，STATE/WORK-20261018-003-r3 / CE-20261018-T003-03（事件01/02保留历史）。

## T-2026-10-18-002：ADB 辅助保活与点亮屏幕

- test/0b5ad99 clean；LocalAdbKeepAlive 通过独立命令设置本应用 Doze 豁免，动态包名、单次尝试/取消、已有豁免保留；PowerManager 回读并在手机/PC 状态中展示。Shell 栏复用鉴权 shell 下发唤醒键224，已亮屏不切换成息屏。
- V0 完成，原无障碍/采集/传输及媒体链保持，无新依赖/权限/协议；V2/V3 待证。用户授权 test 提交推送及单次 Both/常规编译、不监控。
- [任务](../docs/tasks/T-2026-10-18-002-adb-keep-alive-and-wakeup.md)，STATE/WORK-20261018-002、CE-20261018-T002-01；Decision/ADR/资产 N/A，无增量。

## T-2026-10-18-001：主页常亮与 ADB 输入弹窗

- test/00193fa clean；主页三档 keep-screen-on，移除四处覆盖，前后台共用只读 CM 授权连接状态（排除文件等非远控），core-service 档独立于共享。设置持久化、后台权限说明、JNI/R8 保留。
- ADB 原 paste 弹窗增加自动焦点、回车/确定、Shift+Enter，保留输入法与 Ctrl+V 原链；无媒体/无障碍/普通采集改动。
- V0 完成，V2/V3 待证；授权提交推送 test、单次 Both/常规编译不监控。见[任务](../docs/tasks/T-2026-10-18-001-keep-screen-on-and-adb-input.md)，STATE/WORK-20261018-001、CE-20261018-T001-01。Decision/ADR/资产 N/A，无增量。

## T-2026-10-17-003：ADB Ctrl+V与画面参数对齐

- test/8ef006e clean起点。原键盘共用入口仅增加ADB Ctrl+V分流；ADB视口焦点、两种输入来源、按键释放、会话取消及共享文本校验。普通剪贴板/无障碍/采集未改。
- 移除960限制，恢复统一profile；JPEG对齐普通300ms截图节奏，取消复杂画面的额外码率等待，独立截图在途4帧。性能须真机测量，不能等同编码效果。
- V0源码及diff复检；授权test提交推送与单次test编排、不监控。见[T003](../docs/tasks/T-2026-10-17-003-adb-paste-shortcut.md)，STATE/WORK-20261017-003、CE-20261017-T003-01。无Decision/ADR/资产变化。

## T-2026-10-17-002：test ADB远程输入与媒体性能

- 从main/af1c72d创建test，保留既有CI提交；新增显式Unicode粘贴、二进制帧交接、24帧窗口、960媒体上限及原始截图/PNG回退。普通采集/无障碍/剪贴板链保持。
- V0范围、ABI、编码和diff检查通过；未运行本地产品验证，设备流畅度待证。按当前授权提交推送test并单次Build-Clients-New Both/常规编译，不监控；最终结果见交付。
- [任务](../docs/tasks/T-2026-10-17-002-adb-input-performance.md) / STATE-20261017-002 / CE-20261017-T002-01。Decision/ADR/资产：N/A — no decision delta，延伸既有ADB边界。

## T-2026-10-17-001：构建模式“原始编译”

- Source：main/130f748，初始clean；仅新工作流标签及必要记录。
- Delta：BuildMode选项及Android/Windows九处条件统一由“完整编译”改为“原始编译”；默认“常规编译”和构建/缓存命令保持。
- Verification：V0十处精确替换与diff检查通过；无产品测试或构建。
- Authority：用户授权修改并本地提交；不push、不执行或监控CI。
- Records：CE-20261017-T001-01 / STATE-20261017-001 / WORK-20261017-001；N/A — no decision delta。
- Task：[记录](../docs/tasks/T-2026-10-17-001-build-mode-label.md)。Git提交结果以Git和会话交付为准。

## T-2026-10-16-001：ADB绘图、状态展示与回退边界文档同步

- Source：main/4d3c446，初始clean、本地/远端一致；本轮仅Markdown。
- Delta：节点helper与App绘图分离、App预渲染遮罩PNG/字体回退、layerStack、红色数字与单处启动提示；PC状态分组、移除视频/特殊文字和Shell悬浮小字。已回退无障碍权限控制/开发者菜单明确不属于当前实现。
- Records：ADR0026 / D031 / Baseline21 / STATE-20261016-001 / WORK-20261016-001 / CE-20261016-T001-01；新增M26—M30待验项。
- Authority：文档提交推送后单次Build AShell clients both/aarch64，不监控；无业务代码、本地产品验证、版本/发布/生产变化。V0检查与Git/dispatch准确结果见任务/会话交付；不把204写成构建通过。
- Task：[T001](../docs/tasks/T-2026-10-16-001-adb-docs-sync.md)。下方记录保留原时点含义。

> 本文件记录可由 `.codex/TASK_HISTORY.md` 和交付物证明的 AI-assisted engineering task 结果。它不是产品 changelog、Git history、Decision Log 或逐文件修改日志。2026-07-12 之前的提交没有可靠 AI attribution，因此不补猜；精确修改事件在本日志建立前不可重建，统一标记为 retrospective/backfill。

## T-2026-07-12-001：项目资产接管

- Record Type：`retrospective/backfill`
- Status：`completed — repository-side only`
- Scope：全仓 archaeology、架构/文档审计、长期 memory 与八个领域 Skills。
- Outcome：建立 `docs/AI_ENGINEERING/`、初始 `.codex/` 和 `.agents/skills/`；识别外部资产、安全与可复现性缺口。
- Business Behavior Change：none。
- Highest Verification：V0；未执行项目 build/test。
- Decisions：D-001—D-011；ADR backfill 由后续任务完成。
- Detailed Record：`TASK_HISTORY.md` 的同 Task ID。

## T-2026-07-12-002：AI 工程体系强化

- Record Type：`retrospective/backfill`
- Status：`completed — repository-side governance`
- Scope：统一入口、AI rules、T0—T8、Development Workflow、External Asset Registry 与八个 Skills 审查。
- Outcome：形成固定任务/权限/外部资产链路；未扩大业务或外部权限。
- Business Behavior Change：none。
- Highest Verification：V0；未执行项目 build/test。
- Decisions：D-012 / ADR-0012。
- Detailed Record：`TASK_HISTORY.md` 的同 Task ID。

## T-2026-07-12-003：AI 工程体系最终封版

- Record Type：`retrospective/backfill`
- Status：`completed — repository-side governance seal`
- Scope：ADR、Baseline、Task Template、Test Matrix 与只读 Safe Superpowers adapter。
- Outcome：建立 14 项 ADR、工程 Baseline、52-case test matrix 和安全推理边界。
- Business Behavior Change：none。
- Highest Verification：V0；V1—V5 未执行。
- Decisions：D-013 / ADR-0000 / ADR-0013。
- Detailed Record：`TASK_HISTORY.md` 的同 Task ID。

## T-2026-07-12-004：AI 全局记忆增强

- Record Type：`contemporaneous`
- Status：`completed — repository-owned global session memory`
- Scope：Project State、multi-session Current Work、AI Changelog、Change Event ledger、Session Start Protocol，以及入口/任务协议同步。
- Outcome：新 Codex 会话可按项目文件恢复 Baseline、当前状态、并行任务、AI 历史、重大决定、相关 ADR/Skill 和下一确认门；旧会话权限明确不继承。
- Persistent Changes：五个新 `.codex` 文件；入口、AI Rules、Task Protocol、Task Template、Decision/Task history integration。
- Business Behavior Change：none。
- Change Event IDs：`CE-20260712-T004-01`—`CE-20260712-T004-06`。
- Highest Verification：V0；blind session recovery + ambiguity-fix regression PASS；未执行项目 build/test。
- Decision / ADR：D-014；ADR-0011、ADR-0012、ADR-0013 context。
- Residual Risk：file-based memory is as-of and cooperative, not a lock or production telemetry；每个新会话仍须重查 HEAD/dirty state 和当前授权。
- Next Gate：下一个用户任务从 Session Start Protocol + T0 开始；无 standing C2/C3。
- Detailed Record：`TASK_HISTORY.md` 的同 Task ID。

## T-2026-10-12-001：本轮接管记忆持久化

- Record Type：`contemporaneous`
- Status：`completed — workspace-local documentation`
- Authority：当前用户要求将本轮记忆保存供本工作区新对话恢复；C1 文档编辑。前序接管审查为 C0，期间保持只读。
- Source：`test / 6fb0aa6e147901243d4cb14a5dc68ae75a13b890`；初始工作树 clean。
- Outcome：保存带源码锚点的接管报告、短记忆和新观察基线；接入 AGENTS/Start Here/工程索引，纠正旧 HEAD、branch、本机 ADB 资产与凭据有效性表述。
- Baseline：`CS-BL-2026-10-12-6fb0aa6`；旧7月基线和历史记录保留。
- Business Behavior Change：none；仅13个 Markdown 文件新建/更新。
- Change Event：`CE-20261012-T001-01`。
- Highest Verification：V0 文件/引用/基线/变更范围/状态关联检查；无实际新聊天恢复测试，无项目 build/test/analyze/codegen。
- Decision / ADR：沿用 D-014；`N/A — no decision delta`；无新 ADR。
- Residual Risk：记忆是带日期的静态证据；同一检出可读，其他机器/worktree需实际包含这些文件；未提交、推送或上传云端。
- Next Gate：本任务关闭；新请求重查 HEAD/status 并从 T0 开始，不继承权限。
- Detailed Record：`TASK_HISTORY.md` 的同 Task ID；完整修改清单见同 Event。

## T-2026-10-12-002：AShell产品身份迁移

- Record Type：contemporaneous；Status：completed — source/V0 only。
- Authority：当前用户明确要求改产品身份/包名/文件/构建引用；后续明确保留flutter_hbb及其导入；禁止执行编译等命令。
- Source：test / a036f31f80baeb6cd68bcf169f9e9fa8db39fe76；initial clean；当前变更未提交。
- Outcome：AShell/ashell、me.ashell、后台/PC A Shell You、launcher一个壳子；跨层native加载和打包消费端、状态事件、当前文档/Skills同步。Flutter内部package不改。
- Decision/Baseline/Events：D-015 / ADR-0014；AS-BL-2026-10-12-a036f31-worktree；CE-20261012-T002-01、CE-20261012-T002-02。
- Verification：30项静态断言及引用/范围复核；V1—V5 NOT_RUN，无编译/运行成功结论。
- Residual：公共服务guard和来源记录保留；按追加授权只用ASHELL_*变量与ashellSessionId字段，实际构建机/服务待同步。新包不继承旧数据和权限；native资产、ZEGO lock、签名及Apple/Google注册待验证。
- Detail：TASK_HISTORY同ID；docs/tasks/T-2026-10-12-002-ashell-identity.md；迁移报告含编译验证需求。
- Next Gate：新用户任务从T0重新核对；没有standing build/Git/release权限。

## T-2026-10-12-003：统一全部品牌残留与文档字段

- Status：completed — source/V0；用户明确要求补齐截图两处匹配和所有文档字段/文件名。
- Source：test/a036f31；保留T002未提交变更。新增两处ashell.匹配；41份初始含旧词文档统一品牌，四份文档改名/引用同步；历史文本加规范化说明，原文/真实源仓地址留在Git。
- Boundary：Flutter内部flutter_hbb保留；不改上游RustDesk技术名，不编造新源仓URL，不操作远端/部署。
- Verification：排除.git后全文/路径零旧词命中，本地链接/两处谓词/Flutter包名和diff检查通过；未build/test/analyze/codegen。
- Decision/Event/State：D-016补充ADR-0014；CE-20261012-T003-01；STATE-20261012-004 / WORK-20261012-006。
- Detail：docs/tasks/T-2026-10-12-003-brand-normalization.md；迁移报告；TASK_HISTORY同ID。

## T-2026-10-12-004：更新服务器默认配置

- Status：completed — source/V0；用户明确提供新IP、七端口映射和服务器Key。
- Source：test/f423335，开始时clean且与origin/test一致；此前品牌变更已由用户提交并按请求推送。
- Outcome：12份原配置/源码/脚本/文档仅作指定值替换，旧值排除.git后零残留；同步工程文档与恢复入口。本轮未提交。
- Verification：逐文件对照HEAD的预期字面替换一致；端口派生、公钥格式和diff检查通过；运行/构建/握手/部署均NOT_RUN。自定义配置和构建环境仍可覆盖默认值。
- Decision/Event/State：D-017；CE-20261012-T004-01；STATE-20261012-005 / WORK-20261012-008。
- Detail：docs/tasks/T-2026-10-12-004-server-configuration.md；TASK_HISTORY同ID；无standing Git/build/external权限。

## T-2026-10-12-005：PC入口合并和编译产物打包

- Status：completed — source/V0；用户明确授权旧脚本删除与新入口迁名、移除外部驱动装配。
- Source：test/c0951b5，initial clean。build.cmd现为唯一PC入口；generator修正失败传播与输入边界；同步工程说明、入口、Skill和恢复记忆。
- Verification：Python AST与3段内嵌PowerShell仅解析，CMD label/调用关系与diff静态检查；不执行产品脚本、安装、构建、测试或打包。
- Limits：Python Brotli需预置；未附带组件的运行功能不保证可用；其他历史workflow未改，旧基线保留。
- Decision/Event/State：D-018 / CE-20261012-T005-01 / STATE-20261012-006 / WORK-20261012-010。
- Detail：docs/tasks/T-2026-10-12-005-pc-build-entry.md；新baseline07；本轮未提交/推送。

## T-2026-10-12-006：原图统一Windows与Android产品图标

- Status：completed / T8 / V0；用户明确授权保持原图设计做尺寸/格式转换及指定资源替换，禁止编译。
- Source：test/c9b7cd1，initial clean；T005已由该HEAD固化。本任务32文件未提交：21图片、2加载/ignore配置、9任务/工程/恢复文档。
- Outcome：3个9尺寸ICO，1024源图/UI主图、256备用PNG；Android五密度普通/备用圆形/自适应前景。loadIcon不再回退旧SVG，两个新增PNG可被Git发现。
- Verification：文件解码、PNG/ICO尺寸与alpha、内容留白、源图SHA未变、资源引用和ignore例外、静态预览及diff检查；无build/test/analyze/codegen/安装/实际打包/Git写入。
- Limits：正式Windows Shell/EXE与Android APK/主题/启动器显示未验证；通知、悬浮球、横向Logo、动画和其他平台专有资源不在范围。
- Decision：N/A — no decision delta，沿用ADR-0014；Event：CE-20261012-T006-01；STATE-20261012-007 / WORK-20261012-012。
- Detail：docs/tasks/T-2026-10-12-006-product-icons.md；后续构建/Git按新的明确请求执行。

## T-2026-10-12-007：Windows / Android 图标覆盖补齐

- Status：completed / T8 / V0；用户追加授权检查所有Windows/Android产品图标并继续生成替换，继续禁止编译。
- Source：test/c9b7cd1；initial dirty为T006的32文件，本轮28文件，与T006重叠9文件，合并51文件未提交。
- Outcome：Android五密度通知小图/独立monochrome、默认悬浮球；Windows旧Sciter同源图、自解压窗口small/big、卸载快捷方式品牌图标；精确ignore例外。主EXE/服务/托盘/MSI路径已核对。
- Verification：12PNG/16XML、尺寸/alpha/遮罩空洞、图片预览、include/资源引用、T006图片及Flutter加载代码hash保护、范围/diff/记忆链接。仅V0；无build/test/analyze/codegen/安装/运行/打包/Git写入。
- Limits：系统服务管理器与OS RuntimeBroker图标不改；用户自定义悬浮图可覆盖默认；其他平台专有资源不在范围。本地NWG依赖源码缺失，正式编译与Shell/设备显示仍待验证。
- Decision：N/A — no decision delta，沿用ADR-0014；Event CE-20261012-T007-01；STATE-20261012-008 / WORK-20261012-014。
- Detail：docs/tasks/T-2026-10-12-007-icon-coverage.md；本条补充T006历史范围，不改写当时结论。

## T-2026-10-12-008：Android资源错误诊断与脚本结果通道

- Status：completed — scoped source/V0；资源合并根因及构建机验证仍verification-required。
- Source：main/fb5c393（修改图标），initial clean；前轮test/main已同步，本轮11文件未提交。
- Evidence：用户确认旧目录增量构建；AGP7.3.1的source-sets异常与官方同类问题相符，未复现。脚本Missing file混入早先打包标题，则由stdout捕获路径可直接解释。
- Outcome：build.sh split/universal日志送stderr、stdout仅路径、构建失败和调用者保留非零退出，不再失败后选择旧APK。没有自动clean或版本升级，图标不改。
- Verification：bash -n、XML解析、静态输出/失败链、diff/范围与链接；build/test/运行/清缓存/Git全部none。构建机后续clean/retry步骤见task。
- Decision/Event：N/A — no decision delta；CE-20261012-T008-01；STATE-20261012-009 / WORK-20261012-016。
- Detail：docs/tasks/T-2026-10-12-008-android-resource-build.md；源码修正未宣称资源合并已恢复。

### 后续索引更新规则

- 每个 completed、blocked 或 cancelled AI task 追加一条；长任务仅在正式 handoff milestone 时追加。
- 只保存 scope、outcome、state delta、event IDs、verification、decision/ADR、residual risk 和 next gate 的摘要。
- 完整授权、设计、文件、验证与 rollback 仍以 `TASK_HISTORY.md` / Task artifact 为准。
- 历史纠正使用新的 `corrects/supersedes` 条目，不静默删除旧条目。
- 不保存 prompt/transcript、完整 diff、secret、生产地址、peer/device ID、PII 或绝对用户路径。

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

## T-2026-10-13-001：独立客户端 GitHub Actions

- Status：completed — workflow/configuration/V0；runner V2 NOT_RUN。
- Source：main/8662f23，initial clean；新 local ADB 已在 HEAD，本轮不改。
- Outcome：清理12个旧 workflow 与失效 submodule Dependabot；唯一 build-clients.yml 手动选择 Android/Windows/both、aarch64/universal，默认 both+aarch64，Android 临时测试签名，Windows unsigned EXE/ZIP；仅 Actions artifacts，14 天。
- Compatibility：不调用本地 Bash/CMD 入口；build.sh 和历史 F-Droid 解除对删除文件的版本读取；产品源码/manifest/locks/generated bridge 保持。
- Verification：V0 YAML、矩阵、固定SHA、shell/Python/PowerShell语法、引用和diff；没有编译、远端运行、签名、上传或Git写入。
- Decision/Event/State：D-020 / ADR-0016；CE-20261013-T001-01；STATE-20261013-001 / WORK-20261013-002。
- Details：[使用说明](../docs/BUILD_CLIENTS_ACTIONS.md)、[任务](../docs/tasks/T-2026-10-13-001-client-actions.md)、baseline09。临时签名不能跨次覆盖安装，Windows驱动能力/依赖解析/runner兼容仍需正式验证。

## T-2026-10-13-002：修复 Android SDK 初始化

- Source：main/c521601，initial clean；corrects T001 交付后的状态：用户随后明确要求“提交github”，T001 已提交并推送。
- Outcome：两个 Android job 显式 setup-android v3.2.2 / CLI 16.0，配置 PATH/SDK root/许可证；后续 sdkmanager 打印路径/版本并固定安装根目录。仅配置修复，Windows job 和原编译选项保持。
- Evidence：用户报告旧流程 command not found / 127；修复后 V0 YAML/11 Bash/1 Python、步骤顺序/固定 SHA/不变量与 diff/引用检查。runner 未重跑。
- Authority：延续同一会话工作流修复与 Git 提交要求；无远端 dispatch/产品编译/签名/发布。
- Decision/State/Event：D-020 reviewed-no-change；STATE-20261013-002 / WORK-20261013-004 / CE-20261013-T002-01。
- Details：[任务](../docs/tasks/T-2026-10-13-002-android-sdk-setup.md)、baseline10；需用新 SHA 发起 Run workflow。

## T-2026-10-13-003：同步独立本机 ADB 文档

- Source：main/f84a78f、initial clean；8662f23模块无后续差异。
- Outcome：12_LOCAL_ADB集中说明使用、源码/桥接、生命周期、身份、依赖、排查与验证；ADR-0017/D-021补记新模块；Baseline11/External Registry/AND-09—13/入口/Skills/记忆同步。历史LADB正文不重写。
- Authority / verification：当前文档同步请求C1；仅Markdown/V0，无产品代码、Git写入、构建测试或设备操作。V2/V3未提供结果，不标PASS。
- State / Event：STATE-20261013-003 / WORK-20261013-006 / CE-20261013-T003-01；文档交付complete，修改未提交。
- Detail：[当前ADB](../docs/AI_ENGINEERING/12_LOCAL_ADB.md)、[任务](../docs/tasks/T-2026-10-13-003-local-adb-docs.md)。PC ADB与ADB投屏未实现；新依赖hash/NOTICE/JNI与ROM验证待补。

## T-2026-10-13-004：PC 远程 ADB 与 Android 共享状态

- Record Type / status：current / completed repository implementation；运行待验证。
- Source：main/917e661初始clean，工作树未提交。
- Change：PC顶栏配对/连接/命令/撤销/刷新/断开；专用Misc.remote_adb和独立JNI；Android共享身份/状态、有限队列与owner取消。
- Scope boundary：不改原无障碍/画面/输入处理，不加入ADB投屏，不降低原会话加密；撤销只清App身份，系统列表需手工忘记。
- Evidence：V0静态；ADB-R01—07的V2/V3/V4待正式环境，无Git/构建/设备/发布。
- Decision / event / state：D-022 / ADR-0018；CE-20261013-T004-01；STATE-20261013-004 / WORK-20261013-008。
- Detailed record：docs/tasks/T-2026-10-13-004-remote-adb.md；docs/AI_ENGINEERING/13_REMOTE_ADB.md。

## T-2026-10-13-005：修复远程 ADB Dart 编译失败

- Source：main/de8bc76，initial clean；当前修复未提交。
- Evidence / fix：Android用户job日志三处bind未定义；controller补platform_model.dart显式导入，产品代码仅一行。
- Verification：V0，修复前CI FAIL、修复后NOT_RUN；无Git/build/test/device/dispatch/release。
- Decision / Event：D-022 reviewed-no-change；CE-20261013-T005-01 / STATE-20261013-005 / WORK-20261013-010。
- Detail：docs/tasks/T-2026-10-13-005-adb-bind-import.md。

## T-2026-10-13-006 — ADB pairing and remote usability

- 2026-10-13 / source-complete / V0。main/504adea initial clean；mobile keyboard=N导致ADB被拒已通过独立gate修正；双NSD/一键连接/PC系统QR/独立拖动弹窗/Android UI。
- Source与文档完成；C3提交推送及both/aarch64 CI dispatch已授权，实际回执见本会话最终交付；不监控，不声称V2/V3通过。
- STATE006 / WORK012 / CE-20261013-T006-01 / D-023 / ADR-0019 / Baseline13；Task History与docs/tasks/T-2026-10-13-006-adb-usability.md。无原无障碍/画面/输入/身份/版本/依赖或构建脚本变更。

## T-2026-10-13-007 — 同步 ADB 配对与刷新交互文档

- Source：main/efb2599 + 三份Dart dirty；二维码已在该提交移除，后续UI待交付。本轮不追加源码变更，保护hash。
- Docs：PC无三秒刷新/无预扫描、两端模式控件分离、连接按钮主题色；六位码/手动端口步骤、参数拒绝、取消和时限与多PC快照语义同步。
- Evidence：V0；历史efb2599 push/HTTP204 dispatch已确认，未监控，无新包成功结果。用户本轮追加提交推送/单次both/aarch64构建授权，实际回执见最终答复。
- Records：ADR0020/D024/Baseline14、STATE007/WORK014/CE-20261013-T007-01；R10=N/A，R12—15 NOT_RUN。原链/工具链/依赖保持。
- Detail：docs/tasks/T-2026-10-13-007-adb-docs-sync.md。

## T-2026-10-13-008 — 同步Shell栏与ADB投屏后续交接

- Source：main/aca7446，初始clean；仅Markdown，侧栏八份Dart hash保护。
- Docs：当前Shell栏开关/三键/可用性/生命周期与多PC查询限制；原链保持；投屏为下一阶段待设计，未实施。
- Records：D025 / ADR0020补录 / Baseline15 / STATE008 / WORK016 / CE-20261013-T008-01；R16—19全部NOT_RUN。
- Evidence：V0文档与源码对照/链接/差异/hash，未运行产品build/test/analyze/codegen或设备，不Git/CI操作。
- Detail：[T008](../docs/tasks/T-2026-10-13-008-adb-sidebar-docs-sync.md)。

## T-2026-10-14-001 — 独立 ADB 投屏与触摸优先级

- Source：main/a1486ee，初始clean；当前源码/官方asset/文档未提交。
- Delta：固定scrcpy-server v5.0.1，Android独立投屏与触摸连接，Misc41多PC流控，PC Shell栏开/关和独立画面。ADB触摸最高优先级，作用于原共享/截图；无ADB才用原Accessibility，原采集保持。
- Records：D026 / ADR0021 / Baseline16 / STATE-20261014-001 / WORK-20261014-001 / CE-20261014-T001-01。
- Evidence：V0调用/协议/生命周期/权限与资产hash、范围/文档检查；ADB-M01—M08均NOT_RUN。未编译、真机、Git写入或CI，不宣称投屏性能/ROM兼容已通过。
- Detail：[T001](../docs/tasks/T-2026-10-14-001-adb-mirror.md)、[使用与链路](../docs/AI_ENGINEERING/14_ADB_MIRROR.md)。

- 同任务后续复核：修正旧status回执覆盖推送的epoch时序和停止视频后的decoder/RGB缓存释放。用户新增明确stage/commit/push main、单次both/aarch64 dispatch授权，不监控；CE-20261014-T001-02，STATE/WORK-20261014-002。此记录先于执行，实际Git/dispatch回执见最终交付；未本地构建或真机验证。

## T-2026-10-14-002 — 主界面ADB与连续截图

- Source：main/a0e46b1，初始clean；前轮已推送/CI204且未监控。本轮未提交、无新Git/CI。
- Delta：单源居中/双源分栏，移除ADB浮动外壳；Shell栏同款蓝/红按钮；独立有界系统截图、JPEG格式协商、视频/截图切换和多PC共享停止。原Android采集/无障碍/输入优先级保持，PC视口和弹窗最小适配。
- Records：D027 / ADR0022 / Baseline17 / STATE003 / WORK004 / CE-20261014-T002-01。
- Evidence：V0接口/生命周期/权限/坐标/范围/本地链接检查，正式构建/双PC真机未验证；ADB-M01—M12 NOT_RUN。
- Detail：[T002](../docs/tasks/T-2026-10-14-002-adb-inline-and-screenshot.md)、[当前合同](../docs/AI_ENGINEERING/14_ADB_MIRROR.md)。

- T002续接：用户授权提交/推送当前main并单次触发Build AShell clients both/aarch64，不监控。本地/远端a0e46b1、35路径均本任务，diff检查通过；CE-20261014-T002-02 / STATE004 / WORK005。实际SHA/接受回执见Git/交付，不将dispatch当成构建成功。

## T-2026-10-14-003 — ADB控件与独立黑色遮罩

- main/941b215，初始clean；全窗口状态浮层/双图窄间隔、ADB停止与本机桥超时恢复、独立排除采集的黑色遮罩。原Android采集/无障碍/输入实现保持。
- D028/ADR0023/Baseline18/STATE005/WORK007/CE-20261014-T003-01；V0，源码与记录未提交，构建/真机ADB-M13—M16 NOT_RUN，无Git/CI。
- 详情：[T003](../docs/tasks/T-2026-10-14-003-adb-controls-and-overlay.md)。外部资产/依赖无变化；前轮941b215推送与dispatch204仅为历史执行回执。

- T003续接：用户授权提交/推送当前30路径并执行一次Build AShell clients both/aarch64，不监控。核对本地/远端main均941b215、workflow active；CE-20261014-T003-02 / STATE006 / WORK008。准确提交与接受结果以Git/交付回执为准，无本地产品验证。

## 2026-10-14 / T-2026-10-14-004

- ADB栏严格采用原栏样式参数，普通缩放规则/画质档位同步ADB，物理几何独立传递，去底部标签；普通ADB光标、黑屏触摸、间歇控制恢复；新增独立节点穿透与多PC开关。
- 新helper/R8/JNI/协议20—22，原采集/无障碍/输入路由未修改。V0，未构建/真机/CI/提交；新测试ADB-M17—M20 NOT_RUN。
- D029/ADR0024/Baseline19/STATE007/CE-20261014-T004-01；领域文档/安全/资产评估/任务薄记忆同步。当前源码为404b199上的未提交变更。

- T004续接：复核并修正触摸关闭期限、旧writer隔离、尺寸读取超时；用户授权提交推送当前31路径到main，并执行一次Build AShell clients both/aarch64、不监控。CE-20261014-T004-02 / STATE008 / WORK012；本地/远端404b199、workflow active，V0，最终SHA与dispatch接受回执见Git/交付。

## T-2026-10-14-005：当前ADB合同与修复文档同步

- Record Type：current docs sync + retrospective code-change backfill；source main/7607349，初始clean。
- Outcome：重整12/13/14，纠正旧串行/无push/固定2fps/JPEG本机视频桥/统一stop；补齐独立命令、UID/OPEN修复、状态推送、触摸/模式隔离、节点限制、黑屏白字和无视文案。同步领域导航、验证矩阵、ADR0025/D030/Baseline20及记忆。
- Business Behavior Change：none；仅Markdown，未改产品代码。无新依赖/资产，原有源码保持。
- Verification：V0源码、提交、文档引用/差异范围；产品构建/真机结果仍待证，历史dispatch204不等于通过。
- Authority：用户明确要求文档更新后提交推送；本次不执行编排或监控。最终Git结果见实际提交/会话回执，文档记录不预写成功。
- Detailed record：docs/tasks/T-2026-10-14-005-adb-docs-sync.md；STATE009 / WORK014 / CE-20261014-T005-01。

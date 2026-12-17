# OpenWorld 构建系统 / Build System

2026-12-17 [T002](../tasks/T-2026-12-17-002-android-apt-retries.md)：Android Native 的 Install native build prerequisites 步骤上限 70 分钟，作业仍为 180 分钟。Ubuntu 官方、Kernel.org、MIT、Princeton 最多两轮，间隔 15 秒。每个 InRelease 探测连接 15 秒、总计 20 秒、外层 25 秒。每次独立更新索引最多 5 分钟，跳过翻译索引，保留 _apt 和官方签名验证。首个成功源只安装一次，安装上限 10 分钟。下方 2026-11-12 的三源单轮参数为历史记录。

2026-12-17 [T001](../tasks/T-2026-12-17-001-windows-automake.md)：Build-Clients-BT.yml 的 Windows 作业安装 automake-wrapper。若 usr/share/automake-1.16 不存在，Configure vcpkg 在 runner 上创建目录联接，指向含 compile 的最新已安装版本，供 res/vcpkg/ffmpeg 与 vcpkg_configure_make 共用。保留工具文件检查。

2026-12-08 T006：main源码57b4178的单次Both常规编译run47848533706最终SUCCESS，Android Native/APK与Windows EXE全部成功，APK/EXE/ZIP已上传。两端build-info及产物metadata源码/摘要匹配；Windows14项设备密钥检查PASS、4项测试签名Valid。工作流/工具链/版本未改，产物沿用临时测试签名；真实新服务器联调未验。最终仅Markdown回执同步main/test，不重复构建。[任务/下载/摘要](../tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T002最终：源码test/d70d085的Windows常规编译run47664980922 SUCCESS，Android跳过；编译、密钥策略/真实DLL检查、测试签名、EXE/ZIP打包上传和证书清理通过。build-info来源/digest与EXE/ZIP artifact摘要匹配；不是生产签名/部署或实机验收。期间查询网络故障已恢复，下方unknown为历史；最终Markdown回执不二次编排。[任务/下载/校验值](../tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002：开发者连接认证修复源码test/d70d085，00:07:36 Asia/Tokyo单次Windows/常规编译HTTP204，run47664980922的Windows job已启动，Android两job skipped。随后查询通道TLS/网络失败，最终结论/产物unknown，无重复编排；本次仅编译，不发布或部署，待恢复后核对同一run。[任务](../tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-06 T011：win/a36cb37已推送且dispatch前精确核对远端；15:07:10 Asia/Tokyo单次Build-Clients-BT.yml，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204。按要求不监控，run/最终结果/产物unknown；回执纯Markdown不二次编排，main/test/版本/工作流保持。[任务](../tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T009：win/7d85fa9已提交推送且dispatch前远端精确匹配；14:48:14 Asia/Tokyo单次Build-Clients-BT.yml，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204受理。按要求不监控，run/最终结果/产物unknown；回执纯Markdown，不改变产品树、不二次编排。main/test/版本/工作流保持。[任务](../tasks/T-2026-12-06-009-windows-recovery-build.md)。下方为历史时点。

2026-12-06 T004：win/b5afeb5已提交推送；13:33:41 Asia/Tokyo单次Build-Clients-BT.yml，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204受理。按用户要求不监控，不查询运行/日志/产物；最终结果及产物证据unknown。纯Markdown回执不改变产品树、不二次触发，main/test/版本保持。[任务](../tasks/T-2026-12-06-004-windows-build.md)。下方为历史时点。

2026-12-06 T003工作区：portable `build.rs`嵌入独立`libs/portable/manifest.xml`，`requireAdministrator/uiAccess=false`且不含DPI声明；`build.cmd`与Build-Clients-BT Windows打包阶段只校验此manifest，不再修改/备份/还原共享`res/manifest.xml`。单EXE输出仍为本地`PC-Bulid/openworld.exe`及CI`openworld-windows-x64.exe`，Release ZIP保留。仅增加现有winapi feature，无新crate/版本/签名策略变化；inner runner manifest保持原样。V0配置检查通过，未执行编译/打包/签名或监控，不能继承旧CI成功结论。[任务及编译验证需求](../tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。Windows单平台，Rust1.75.0/Flutter3.24.5；[任务/下载/摘要](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005：Build-Clients-BT的Windows任务增加编译前独立Rust provider策略测试、编译后真实openworld.dll软件密钥回归；只使用随机.invalid本地身份，不访问生产API，成功后device-key-tests.json进入build-info和SHA256SUMS。版本/工具链/签名策略保持，本轮Windows构建待回执。[任务](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。Rust1.75.0/Flutter3.24.5，Android arm64、Windows x64。[任务/下载/摘要](../tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 T002 / CE-20261205-T002-02：complete/T8（源码、test 推送与 V2 构建发布）。client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送；Windows run47521444464 与 API run47521449916 SUCCESS，EXE/ZIP/build-info 与 Docker Hub latest 摘要已核验，登录页无 Logo 检查通过。按用户要求等待 HTTPS 就绪后部署；当前 Windows 仍含 HTTP 配置，须更新地址重编译，TPM 实机验收 NOT_RUN。保全 API/WEB 既有删除，main/版本不变；本批仅 Markdown 回执，不二次编译。STATE/WORK-20261205-002-r2，[当前任务](../tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-05 T001：用户ZIP对应旧6caa1d3，Windows Rust因tray.rs错误PrivacyModeState路径失败；当前959cd1e产品已移除该代码。诊断提交推送test/9c31c039e296fd144eb0ff7d4683a7c809d471bf，21:10:15 Asia/Tokyo单次Build-Clients-BT / Windows / 常规编译HTTP204。触发前ref同源/clean；不监控，最终unknown，未核实新run/产物。回执仅Markdown补交，不二次编排，main/版本/工作流保持。[任务](../tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 T017合并回执：959cd1e源码基线已合入main并与test同步，补充仅Markdown记录；本次不触发/监控/取消编译，版本/工作流保持。T013曾于22:14:43 Asia/Tokyo单次Both/常规编译HTTP204、run46889421395精确源码，后按用户要求停止监控，最终unknown。T015的6caa1d3旧编译不覆盖当前已回退源码；没有本次新的构建或产物结论。[任务](../tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 T011：源码test/b2088a3已推送，21:33:26 Asia/Tokyo单次Build-Clients-BT / Windows / 常规编译；run46882286211精确HEAD、Windows EXE于21:50:00成功，Android Native/APK均skipped。EXE/ZIP/build-info上传成功，source/run/哈希与临时测试签名记录核验，V2 PASS；设备WIN-CM-01—04待验。版本/工作流/main保持，回执纯Markdown补交不二次编排。[交付与下载](../tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 T008：PC说明/五分钟期限test/f777f7e6014923347ef82369288387b28d5b9d50已推送；01:25:46 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204，触发前ref同源。按要求不监控，未查运行/日志/产物，最终unknown；回执纯Markdown补交不二次编排，main/版本/工作流保持。[交付任务](../tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 T006：验证页布局test/1d9c29fac47d92071e776687f6acef5d2752b128已推送；01:16:51 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204，触发前ref同源。沿用不监控，未查运行/日志/产物，最终unknown；回执纯Markdown补交不二次编排，main/版本/工作流保持。[交付任务](../tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 T004：验证页黑屏修复test/fdd2ebbf90ec403ac0f13a8f47b8b9634842ab85已推送；01:04:59 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204，触发前ref完整SHA同源。按要求不监控，未查run/jobs/logs/artifacts，最终unknown；回执仅Markdown补交不二次编排，main/版本/工作流保持。[交付任务](../tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 T002：验证码侧面板/三种拉起源码test/1f1be9715e2b8f06195407bb8640243662b0c895已推送；00:25:25 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204。触发前ref/源码一致，沿用不监控，最终unknown；未查run/jobs/logs/artifacts，回执仅Markdown补交、不二次编排，main/版本/工作流保持。[交付任务](../tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-01 T002：身份验证码源码test/51c3269110d2e757357d4d504af965c0c04c6da3已提交推送，23:21:41 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204。按要求不监控，未查运行/日志/产物，最终结果unknown；仅补Markdown回执不二次编排，main/版本/构建配置保持。[交付任务](../tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-11-30 T010：备份中最新键盘布局/贴边/透明度已恢复并提交推送test/93d53b3a3cb5341f871e51ebc1ee3f2325916505，00:01:34 Asia/Tokyo单次Build-Clients-BT / Both / 常规编译HTTP204。沿用不监控，未查本次run/jobs/logs/artifacts，最终结果unknown；不以T002旧成功或T004受理代替。回执仅Markdown补交、不二次编排，main/版本/工作流保持。[交付任务](../tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 T004：键盘新外观/纯数字源码test/92d28a4已提交推送，22:50:45 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204；准确远端源码已核对。按用户要求不监控，未查run/jobs/logs/artifacts，最终结果unknown；T002成功CI不覆盖新外观。回执纯文档补交、不二次编排，main/版本/工作流保持。[交付任务](../tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 T002：悬浮键盘源码test/a1d4a64已提交推送，21:54:52 Asia/Tokyo单次Build-Clients-BT/Both/常规编译；[run46264714068](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068)精确匹配完整源SHA，于22:21:12以SUCCESS结束，Android Native/APK与Windows EXE全部通过。APK/EXE/ZIP及build-info上传，哈希/临时测试签名证据核实。版本/工作流/工具链未改，设备FK-PC01—08仍NOT_RUN；回执纯文档补交，不二次编排。[交付任务及下载](../tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-27 T002：ADB改包/切网取消修复test/e1526fa已推送；23:21:49 Asia/Tokyo单次Build-Clients-BT/test/Both/常规编译HTTP204，准确源码SHA已核对。按要求不监控、未查询run/jobs/logs/artifacts，最终结果unknown；回执只改文档、不二次编排。旧CI不覆盖，工具链/版本保持，[交付任务](../tasks/T-2026-11-27-002-adb-package-build.md)。

2026-11-21 T004：ADB保活T002与文案T003已一起推送test/b12cbdb；18:38:40 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204，run44890553076精确匹配。用户补充不监控后停止查询，不取消构建，最终结果未知；没有本批成品/签名/hash结果。回执只改文档、不再编排，[交付任务](../tasks/T-2026-11-21-004-adb-resilience-build.md)；下方为历史时点。

2026-11-21 T002保活续修：7份Java与4份Dart恢复语义在test/e137d44工作区完成，无工具链/Manifest/依赖/版本变更；本批未提交或构建，旧run44883517881不覆盖。正式入口和ADB-P01—P18验证需求见[任务](../tasks/T-2026-11-21-002-embedded-adb-resilience.md)。并行T003的界面文案以其独立记录为准。

2026-11-21 T001：内置ADB源码test/febf7f0已推送，17:09:13 Asia/Tokyo触发Build-Clients-BT.yml / Both / 常规编译，HTTP204。[run44883517881](https://github.com/adb-shell/A-Shell-You/actions/runs/44883517881)精确head_sha匹配，17:46:24以SUCCESS结束；Android Native/APK与Windows EXE全部通过。Android arm64、Windows x64 EXE/ZIP及build-info已上传，沿用临时测试签名，不代表生产发布或设备验收。最终回执见[任务](../tasks/T-2026-11-21-001-embedded-adb.md)，下方为实施阶段快照。

2026-11-21 T001：内置ADB服务新增Java入口/provider、Manifest和R8规则，以及Shizuku Apache-2.0 LICENSE/NOTICE资产；无Gradle/Maven/native工具链或二进制升级，无FRB/JNI签名生成。正式Release必须验证app_process入口可加载、provider身份核对、Android30/31/33+隐藏接口适配及APK许可打包。当前test未提交实现，仅V0，未编译或触发CI；[任务与验证需求](../tasks/T-2026-11-21-001-embedded-adb.md)。此前构建结果不覆盖此改造。

2026-11-15 T001：UDID展示移除源码test/696a87b已推送；09:27:19 UTC / 18:27:19 Asia/Tokyo触发Both/常规编译，HTTP204受理。按用户要求不监控，不查询新运行/日志/产物，最终结果未知；只补回执文档、不二次编排。见[任务](../tasks/T-2026-11-15-001-hide-desktop-udid.md)。

当前整合输入为main/5d2d2e9与test/a8abdd4，见[Baseline28](../BASELINE/28_UNIFIED_CONFIG_MAIN_BASELINE_2026-11-12.md)及[合并任务](../tasks/T-2026-11-12-002-unified-config-main-merge.md)。保留Rust/portable 2.0.26、Flutter 2.0.26+59与OpenWorld产品身份，纳入服务器配置、PC切换及编译/CI修复。本轮只合并推送；历史编排受理及离线检查不能证明合并后编译或运行通过。

2026-11-12 T001续修回执：源码c788e8d224433fc0e149d741d25ac174f7cb56df已推送origin/test，dispatch前远端一致。2026-11-11 16:33:34 UTC（2026-11-12 01:33:34 Asia/Tokyo）向Build-Clients-BT.yml（394791509）提交ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按要求未查询新run/jobs/logs/artifacts，不监控；最终结果未知。 仅补文档回执，不二次编排；此前f4a71c6的Android失败已明确，不能沿用其受理记录推定成功。

2026-11-12 T001续修：f4a71c6的Android主源DNS仍失败且_apt无法穿过RUNNER_TEMP父路径。现改/tmp独立目录、root 0755父目录与_apt:root 0700 partial，实际以_apt检查目录/源文件/解析器配置访问；主源→kernel.org→MIT顺序探测完整Jammy三套索引，APT官方签名验证成功才使用。每候选索引隔离，全部失败禁止安装；索引更新每次3分钟、安装10分钟、步骤总限24分钟。 curl探测以_apt身份进行，连接5秒/总10秒（外层15秒）；固定三候选失败后退出，无无限重试。离线检查13/13通过，真实runner DNS/文件权限仍待新构建。较早5分钟/17分钟及RUNNER_TEMP描述为上一版快照。

2026-11-12 / T-2026-11-12-001重新触发回执：修复源码f4a71c6e6d57ac41ca1ecf49aa50bb791ad8458b已提交推送origin/test，dispatch前远端SHA一致。2026-11-11 16:23:49 UTC（2026-11-12 01:23:49 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求未查询新run/jobs/logs/artifacts，未监控，最终构建结果未知。 只补文档回执，不二次编排。

2026-11-12 / T-2026-11-12-001：依据用户ZIP修复cd21705的Windows三处Rust编译错误；Android卡在APT镜像DNS解析，更新失败后旧索引继续安装，约28分钟后取消。Rust补宏导入与async move所有权；CI改独立官方HTTPS源/新索引，更新错误即退出，更新5分钟、安装10分钟、步骤17分钟上限。 `scripts/ci/install_ubuntu_dependencies.sh`使用APT::Update::Error-Mode=any、下载重试2次/超时30秒、锁等待60秒，保留Ubuntu签名验证。离线流程7/7通过；新构建结果待证。[修复记录](../tasks/T-2026-11-12-001-build-fixes.md)。

2026-11-12 / T-2026-11-11-002：源码cd2170512613291d48709bc5ec9e393c8feb42e8已提交并推送origin/test，提交说明“集中服务器配置并支持PC双服务器切换”；dispatch前远端SHA与本地一致。2026-11-11 15:47:44 UTC（2026-11-12 00:47:44 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。遵从用户要求，未查询run/jobs/logs/artifacts，未启动监控；构建最终结果未知。 仅补回执文档，不二次dispatch；详见[任务](../tasks/T-2026-11-11-002-server-profiles.md)。

## 2026-11-12：服务器地址编译输入

地址唯一输入改为`libs/hbb_common/src/server_profiles.rs`；`.info`保留为`build.cmd`兼容文件但不再含API/ID端点。旧环境变量/文件名端点覆盖不改变有效地址；修改配置需重新编译，构建脚本、版本、锁文件保持。当前仅V0，无本轮构建结果；命令和环境见[15_SERVER_PROFILES](15_SERVER_PROFILES.md)。

2026-11-07 T004：源码test/25bc2ce已推送并触发唯一BT工作流，Platform=Both、BuildMode=常规编译，HTTP204；沿用既有临时测试签名和Actions产物。用户要求不监控，单次定位尚无run，最终编译/产物未验证；无工作流、依赖或版本变更。后续文档提交不重复编排，详见[任务回执](../tasks/T-2026-11-07-004-developer-screen-priority.md)。

唯一手动CI为Build-Clients-BT，正式Windows/Android本地入口不变。2026-11-07 T004为源码test/25bc2ce请求Platform=Both、BuildMode=常规编译，HTTP204；沿用既有临时测试签名和Actions产物。用户要求不监控，单次定位尚无run，最终产物未验证。该旧test版本回执不能证明当前main的2.0.26整合版本已编译；本轮不再次编排。详见[历史任务回执](../tasks/T-2026-11-07-004-developer-screen-priority.md)和[Actions说明](../BUILD_CLIENTS_ACTIONS.md)。

历史接管基线：2026-07-12；当前实现基线见页首
状态：`verified` + `verification-required`

> 本机未执行产品构建/测试。下列命令是正式环境入口，CI执行证据必须绑定具体run/head SHA，不能从命令存在推断已通过。

版本、依赖、lock hashes 与正式 host contract 的当前冻结值见 `docs/BASELINE/`；正式验证 case 和 evidence schema 见根目录 `TEST_MATRIX.md`。本文解释构建链路，不替代 baseline snapshot。

## 1. 版本与工具链锚点

| 项目 | 当前源码值 |
|---|---|
| Rust package/crate | `openworld` |
| Rust version | `2.0.26` |
| Rust edition | `2021` |
| Rust MSRV | `1.75` |
| Flutter package | `flutter_hbb`（内部包名保留） |
| Flutter version | `2.0.26+59` |
| Android applicationId | `com.openworld.me` |
| Android compile/target/min SDK | `34 / 33 / 21` |
| Android native library | `libopenworld.so` |
| Windows native library | `openworld.dll` |

2026-11-07 T003按用户明确指令同步主Rust/portable版本2.0.26、Flutter2.0.26+59和build.cmd默认值；构建号59、依赖及工作流保持。源码df0e129已按后续指令提交推送main，未编译；见[Baseline25](../BASELINE/25_OPENWORLD_VERSION_BASELINE_2026-11-07.md)。版本号是发布资产，后续变更仍需用户明确指令。

## 2. Cargo Workspace

根 `Cargo.toml` 同时是主 crate 与 workspace root。成员：

1. `libs/scrap`
2. `libs/hbb_common`
3. `libs/enigo`
4. `libs/clipboard`
5. `libs/virtual_display`
6. `libs/virtual_display/dylib`
7. `libs/portable`
8. `libs/remote_printer`

`workspace.exclude` 仍列出当前不存在的 `vdi/host` 与 `examples/custom_plugin`，属于构建元数据漂移。

主 feature 组合跨平台差异较大，`flutter` feature 引入 Flutter Rust Bridge；默认 feature 是 `use_dasp`。实际发布命令还叠加 `hwcodec`、`vram`、`portable` 等选项。不要仅用 `cargo build` 的默认结果替代产品构建验证。

## 3. 生成文件

以下文件需要区分“source of truth”和“generated artifact”：

| 产物 | 来源/生成器 |
|---|---|
| `src/bridge_generated.rs` | Flutter Rust Bridge codegen |
| `src/bridge_generated.io.rs` | Flutter Rust Bridge codegen |
| `flutter/lib/generated_bridge.dart` | Flutter Rust Bridge codegen |
| protobuf Rust output | `.proto` + build script/tooling |
| `src/version.rs` | 构建期生成/忽略，不是 tracked source |

FRB 文件带 1.80.1 生成标记，且 Git 历史显示 Rust FFI 后续仍有修改。任何 `src/flutter_ffi.rs` 签名变更都必须执行正式 codegen 并检查三方 diff；手工编辑 generated file 只能作为紧急诊断，不能作为最终方案。

## 4. Android 正式入口

推荐入口是 Linux 构建机仓库根目录的：

```bash
./build.sh 1
./build.sh 2
```

- mode 1：`aarch64` signed APK。
- mode 2：universal signed APK，包含 arm64-v8a、armeabi-v7a、x86_64。

脚本默认工具链根位于 `/opt/rustdesk-toolchain`，负责：

- Rust Android targets。
- Android SDK/NDK、vcpkg 与 native dependencies。
- 构建 `libopenworld.so`。
- 复制到 `flutter/android/app/src/main/jniLibs/<abi>/libopenworld.so`。
- Flutter/Gradle packaging、zipalign/signing 和产物命名。

签名环境是发布机机密，不得复制到仓库或诊断输出。

### Android打包错误传播（T008 / 2026-10-12）

`build.sh::flutter_build_split_abi_apk` 和 `flutter_build_universal_apk` 供调用者命令替换捕获，stdout仅返回APK路径；阶段标题、verbose与Flutter日志均输出stderr。Flutter构建失败显式保留退出码，两个模式调用者立即return，不再进入旧APK查找、签名和成品复制。此前全局set -e不能可靠保护命令替换内部，日志也曾污染apk_in；详见 [T008](../tasks/T-2026-10-12-008-android-resource-build.md)。

用户在原目录增量构建时遇到AGP7.3.1的mergeReleaseResources/source-sets异常，与官方206674992同类问题相符，根因仍需完整stacktrace和构建机验证。建议该机先对Flutter生成目录执行flutter clean再用修正后的build.sh重试；本轮未自动清理、未改AGP/Gradle/Kotlin版本、未构建。新图标配置保持不变，不能把脚本通道修正等同于资源合并错误已复现解决。

### 独立本机 ADB 依赖（8662f23）

T008核对：当前main/aca7446；980f254已固化配对UI和显式刷新，aca7446新增Shell栏的八份Dart改动，不改依赖/SDK/工具链/生成桥/工作流。双NSD使用Android API；ADB不再消费qr_flutter，全局依赖仍供其他页面使用。历史dispatch接受不代表当前源码V2通过；本轮只同步文档，未触发/监控CI，未取得对应安装包或成功日志。见[Baseline15](../BASELINE/15_ADB_SIDEBAR_BASELINE_2026-10-13.md)与[T008](../tasks/T-2026-10-13-008-adb-sidebar-docs-sync.md)。

T004远程扩展不改依赖/工具链/脚本。local-adb.pro新增RemoteAdbNative JNI、manager回调与固定libadb SslUtils反射保留；protobuf字段40由正常hbb_common build生成，两端Rust都须重编，FRB签名未变、tracked bridge无需codegen。正式Android Release/R8/各ABI与Windows构建见 [13_REMOTE_ADB.md](13_REMOTE_ADB.md)，当前源码对应的成功结果尚未取得。

`app/build.gradle` 加载 `local-adb.gradle`：固定 libadb-android 3.1.1、spake2-android 2.2.1、bcprov-jdk15to18 1.81、conscrypt-android 2.5.3；前两项关闭传递依赖，JitPack/Maven Central 各按指定 module/group 隔离。`local-adb.pro` 保留 Conscrypt 反射和 SPAKE2 JNI 类。未升级 SDK/AGP/Gradle/Java 或改变 Rust/Flutter 生成链。见 [当前模块](12_LOCAL_ADB.md)、[Baseline 11](../BASELINE/11_LOCAL_ADB_BASELINE_2026-10-13.md) 与 EXT-LIB-ADB-004—007。固定版本不代表构建已经通过，正式 Release 各 ABI 解析、R8、JNI 和产物 hash 尚待证据。

### 旧 ADB 打包依赖已退役（T009）

已删除旧 ADB 源码/混淆规则；build.sh 不再检查从未调用的 host adb，env.sh 也删除独立 adb 的 apt 安装/强制检查，保留标准 Android SDK platform-tools。app/build.gradle 通过 `jniLibs.excludes += ["**/libadb.so"]` 排除旧构建目录可能留下的二进制；其余库仍沿用 `useLegacyPackaging = true`。这是 [AGP 7.3 官方 excludes API](https://developer.android.com/reference/tools/gradle-api/7.3/com/android/build/api/dsl/JniLibsPackagingOptions) 支持的打包过滤。

当前检出没有 jniLibs、ADB-CODE 或 LADB 资产；不会下载或删除外部构建机资产。忽略规则和历史 provenance/许可记录保留。运行时主库/JNI、工具链版本、两种打包模式与 T008 错误传播保持；此修改只经 V0，须正式构建检查 APK 排除结果。

## 5. Windows 正式入口

推荐入口是 Windows 正式构建机仓库根目录：

```bat
build.cmd
```

该脚本按 `C:\DevEnv` + `C:\DevTool` 布局调用：

- Visual Studio Build Tools/MSVC。
- Rust 1.75 MSVC toolchain。
- Flutter 3.24.x 环境。
- LLVM/libclang。
- vcpkg dependencies。
- `build.py --portable --hwcodec --flutter --vram --skip-portable-pack`。
- portable self-extract packer。

最终自解压产物固定为 `PC-Bulid\openworld.exe`。这个目录名当前拼写就是 `PC-Bulid`，不要在未迁移所有脚本前擅自更正。

2026-10-12 T005：旧PC入口由原新环境脚本替换，仓库只保留 `build.cmd`。脚本先检查Python Brotli、工具链与manifest恢复状态；对固定的 `flutter/build/windows/x64/runner/Release` 路径和reparse point做检查后清除旧bundle，再编译。Rust/Flutter增量缓存保留，`CARGO_TARGET_DIR` 固定为仓库 `target`。

自解压直接消费本次Release目录，不再搬运到根目录暂存文件夹，也不复制 `WindowInjection.dll`、`usbmmidd_v2`、打印驱动/adapter或外部Driver.ps1。`dylib_virtual_display.dll` 是 `build.py` 从本仓源码生成并放入Release的DLL，仍随编译产物打包；Flutter插件/运行库和data资源同样保留。这不是全功能驱动安装包，依赖未附带组件的隐私模式、虚拟显示和打印功能仍需单独验证。

打包阶段不自动pip安装；Brotli需预装。Rust/Flutter正常构建仍可能解析/下载编译依赖，不承诺完全离线。`libs/portable/generate.py` 检查输入目录/启动文件及范围，拒绝指向bundle外的链接，压缩时不切换全局cwd；Cargo失败通过异常返回非零，CMD停止交付。脚本在正常和已处理失败路径恢复manifest，检测到旧备份则停止以保留恢复材料。最终只有成功且非空的packer产物才复制到输出目录。

验证范围：仅V0；用户提供的旧脚本日志只证明此前主编译成功，不能证明本次修改后的构建或自解压成功。任务及正式环境验证要求见 [T005](../tasks/T-2026-10-12-005-pc-build-entry.md)。

`PC-Build.md` 包含大量历史/环境搭建材料，其中仍有上游 RustDesk 名称和旧命令；当前入口以 `build.cmd` 源码为准。

## 6. 其他平台

通用历史入口包括：

```bash
python3 build.py --flutter --release
cd flutter && flutter pub get
cd flutter && flutter build apk --release
cargo build --release --features flutter
```

但 `build.py` 的 macOS/Linux 分支仍有 `librustdesk` 等上游命名残留，未在本轮验证。iOS、Linux、macOS、Web 的源码存在不等于 OpenWorld 当前发布矩阵已经覆盖这些平台。

发布支持矩阵必须由产品 owner 明确：

- Tier 1：实际发布并有回归设备。
- Tier 2：可构建但不承诺生产支持。
- Source retained：仅保留上游代码。

## 7. CI/CD 现状

当前唯一手动入口：[Build-Clients-BT.yml](../../.github/workflows/Build-Clients-BT.yml)，名称Build OpenWorld Clients-BT。Platform为Both/Android/Windows，BuildMode为“常规编译”（默认）/“原始编译”；Android固定aarch64，不提供android_arch或universal参数。工作流区分编译缓存和下载缓存，不改变产品协议；旧Build-Clients/Build-Clients-New入口已不在当前源码中。

CI在GitHub-hosted Ubuntu22.04/Windows2022独立配置工具链，不调用本地build.sh/env.sh/build.cmd。Android使用vcpkg/cargo-ndk/Flutter，Windows使用build.py与portable generate.py，只打包本次Release。Actions固定SHA、contents: read、checkout不保存凭据，不自动写仓库或创建Release/tag。

Android为临时测试key签名的Release APK；Windows为临时自签名Authenticode测试EXE/ZIP，不能等同生产可信签名。成品和hash/provenance保留14天，Android中间native artifact保留1天。tracked bridge直接使用，退役libadb.so排除，新localadb依赖及固定scrcpy资产保留。

本地build.sh的FRB/vcpkg版本解析独立于CI文件；build.cmd仍是正式Windows入口。完整参数、缓存边界、工具链、签名与下载方式见[Actions说明](../BUILD_CLIENTS_ACTIONS.md)。无push/PR自动质量门；本次没有新的runner、构建或真机通过证据。

## 8. 依赖与供应链

风险点：

- 多个 Cargo Git dependency 在 manifest 中未固定 `rev`，尽管 `Cargo.lock` 固定当前 snapshot。
- Flutter/Gradle/vcpkg/下载脚本形成多套 dependency resolver。
- ignored native binary 无可复现来源。
- Windows driver、DLL injection helper 和 virtual display driver 属于高权限第三方资产。
- 根 license 为 AGPL-3.0，商业分发还需要完整 third-party notices、source offer 与修改披露策略。

目标产物应包含 SBOM、dependency lock snapshot、binary hashes、toolchain versions、signing identity 和 source commit。

## 9. 构建变更规则

- 不在开发机“顺手升级”Rust、Flutter、NDK、Gradle、ZEGO 或 vcpkg baseline。
- toolchain 升级单独决策，先列兼容矩阵和 rollback。
- 更改 crate/package/SO/DLL/applicationId/deep link 必须全链搜索。
- 生成文件由指定 codegen 更新并与 source signature 一起审查。
- 签名 secret、keystore、token 和证书绝不进入仓库。
- 构建脚本不得静默下载未校验 executable。
- release artifact 必须能追溯到 commit、lockfile、toolchain 和 SBOM。
- AI 不得自动执行 build、sign、upload、release、version bump 或 Git 写操作。

## 10. 当前静态疑点

1. `src/cli.rs` 与当前 `LoginConfigHandler::initialize(...)` 参数/Interface 定义可能漂移；`cli` feature 需要正式编译验证。
2. `src/version.rs` 被旧结构文档当作 source，但实际为生成/ignored 文件。
3. `workspace.exclude` 引用不存在目录。
4. FRB generated files 与最近 FFI 修改可能不同步。
5. 非 Windows/Android build naming 尚有 RustDesk 残留。
6. 旧 libadb.so 已被排除（T009）；正式产物仍须检查排除生效及其他 ABI/JNI 库完整。
7. workflow 全手动，当前没有可证明的 required check。

## 11. 发布交付清单

正式发布至少需要：

- 明确 release request 和批准人。
- clean source baseline 与 reviewed diff。
- 正式环境完整构建和测试记录。
- 版本、渠道、平台和回滚策略。
- secret scan、dependency audit、SBOM、license review。
- artifact hash 与签名验证。
- Android 权限/targetSdk/store policy 复核。
- Windows driver/privacy/injection 行为复核。
- staging smoke test 和 upgrade/rollback test。
- release notes、known issues、owner/on-call。

本轮不具备也未执行上述发布动作。

## 产品图标资源（T006 / 2026-10-12）

- Windows主程序由 `flutter/windows/runner/Runner.rc` 读取 `resources/app_icon.ico`；自解压EXE由 `libs/portable/build.rs` 读取 `res/icon.ico`。两者与 `res/tray-icon.ico` 均已同步为同源9尺寸ICO（16/20/24/32/40/48/64/128/256）。
- `flutter/lib/common.dart::loadIcon` 优先读取 `flutter/assets/icon.png`（1024），失败读取独立同源 `icon-fallback.png`（256），再次失败保留布局空位；旧 `icon.svg` 保留但不再作为该入口回退。`src/tray.rs` 也优先读取已打包的Flutter主PNG，备用ICO保持同源。
- Android五密度 `ic_launcher.png` / `ic_launcher_round.png` 为48/72/96/144/192；`ic_launcher_foreground.png` 为108/162/216/324/432，按66/108比例居中保留完整原图。T006时anydpi-v26的monochrome复用前景，T007已改为独立机器人单色层（见下）；白色背景及Manifest的roundIcon指向ic_launcher保持不变。
- `res/icon.png` 同步为1024源图。现有构建脚本不会自动运行launcher icon生成器；两个新增Flutter PNG已加入根.gitignore的定向例外，pubspec沿用assets/声明。新增源图也会被其他使用共有Flutter角标的界面消费，不等于Apple/Linux/web专有图标迁移。
- 本次仅将用户提供的1254×1254 RGBA图做确定性尺寸/格式转换，未重新设计或修改原文件。21个图片资源及加载链的V0检查见 [T006](../tasks/T-2026-10-12-006-product-icons.md)，正式EXE/APK构建与显示均NOT_RUN。

### 图标覆盖补充（T007 / 2026-10-12）

- Android通知/前台服务的两处 `setSmallIcon(R.mipmap.ic_stat_logo)` 已替换五密度白色机器人alpha图（24/36/48/72/96）。两个adaptive XML的monochrome改用新 `ic_launcher_monochrome.png`（108/162/216/324/432），避免白底板变成唯一主题轮廓；彩色桌面图不变。
- 默认悬浮球 `drawable/floating_window.xml` 改为引用 `drawable-nodpi/openworld_floating_icon.png`（320），原Kotlin消费资源名保持不变。已有用户 `customSvg` 仍优先，未清理用户配置。六个新增Android PNG均有精确ignore例外。
- Windows旧Sciter `src/ui.rs::get_icon` 的Windows分支改为嵌入同源 `res/128x128.png`，覆盖其主窗/远程窗/CM/聊天窗消费链。portable `BasicApp.window_icon` 持有同一PNG生成的HICON，窗口builder绑定small，并通过WM_SETICON绑定big；不改变已有加载文字/动画。
- Windows EXE安装路径的卸载快捷方式 `IconLocation` 改为主程序exe索引0。服务及portable-service复用主EXE，程序列表/文件关联/普通快捷方式使用主EXE图标；MSI的AppIcon由preprocess从 `res/icon.ico` 复制。当前没有实际生成MSI资源副本或EXE。
- services.msc通用图标和OS派生RuntimeBroker辅助进程不属于项目品牌资源；未修改系统或第三方签名二进制。其他平台专用图标保留，通用 `res/128x128.png` 的既有bundle消费者也会看到新图。
- 详见 [T007覆盖表与28文件清单](../tasks/T-2026-10-12-007-icon-coverage.md)。12PNG/16XML及引用V0检查通过，T006图片hash不变；本地NWG源码/portable lock缺失，API仅对照官方上游源码。无编译、产品测试、运行、打包或Git写入，Windows实际Shell与Android设备显示待验证。

## 12. 2026-10-12身份迁移历史补充（名称已映射到当前产品）

当前命名和静态证据见 [迁移报告](ASHELL_IDENTITY_MIGRATION_2026-10-12.md)。Rust crate/native artifact迁为openworld，Flutter内部package保留flutter_hbb。Android与Windows正式脚本、portable marker长度、加载端和C符号已同步；未执行任何脚本/编译。FRB generated_bridge.dart仅做C符号的机械同步，与手写导出对应，未改API类型；正式环境仍需重生成核对，不能把V0检查当成codegen或构建通过。jniLibs缺失、ZEGO lock drift、外部签名/驱动及Apple/Google注册仍待验证。

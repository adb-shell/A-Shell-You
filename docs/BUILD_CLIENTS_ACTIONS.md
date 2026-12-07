# GitHub Actions 客户端编译

2026-12-08 T006：用户服务器IP更新源码57b4178已合main/test推送，2026-12-07 23:59:45 JST从main单次Both/常规编译HTTP204；run47848533706最终Android Native/APK、Windows EXE全SUCCESS。APK/EXE/ZIP及两端build-info已上传，来源/摘要核对，Windows密钥14项PASS及4项测试签名Valid；未部署或实机联调。最终仅Markdown回执同步main/test，不二次dispatch，主工作区保留test。[任务/下载/校验值](tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-06 T011：win/a36cb37已提交推送并核对远端；15:07:10 Asia/Tokyo单次POST Build-Clients-BT.yml dispatch，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204。Windows选择排除Android jobs；不监控，run/结果/产物unknown。回执纯Markdown、不二次编排，main/test/版本/工作流保持。[任务及回执](tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T009：win/7d85fa9已提交推送并核对远端；14:48:14 Asia/Tokyo单次POST Build-Clients-BT.yml dispatch，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204。本次不监控，run/结果/产物unknown；Windows输入排除Android jobs，回执纯Markdown不二次触发，main/test/版本/工作流保持。[任务及回执](tasks/T-2026-12-06-009-windows-recovery-build.md)。下方为历史时点。

2026-12-06 T004：win/b5afeb5已提交推送并精确核对远端；13:33:41 Asia/Tokyo单次POST Build-Clients-BT.yml dispatch，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204。本次不监控，run/结果/产物unknown；未编排Android，回执纯Markdown不二次触发，main/test/版本保持。[任务及回执](tasks/T-2026-12-06-004-windows-build.md)。下方为历史时点。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。run36/attempt1证据包含device-key-tests.json；[任务/下载/摘要](tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005：Windows编译前运行src/device_auth/policy.rs独立单测，编译后运行scripts/ci/test_windows_device_key.py实际DLL认证检查；失败阻止签名/打包，成功证据device-key-tests.json收入build-info。测试仅生成随机.invalid本地测试密钥，缺失负例仅删除该测试命名空间的密钥。无新CI secret、工具链或依赖。[任务](tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。APK/EXE/ZIP与build-info保留至2026-12-19。[任务/下载/摘要](tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 T001：test/9c31c039e296fd144eb0ff7d4683a7c809d471bf已推送，仅记录旧Windows日志根因，产品仍为959cd1e。21:10:15 Asia/Tokyo（12:10:15 UTC）单次workflow394791509、ref=test、Platform=Windows、BuildMode=常规编译HTTP204受理；Windows选择按workflow排除Android jobs。未查询新run/jobs/logs/artifacts，最终unknown、无本次已核实run/产物链接；回执仅Markdown补交不二次编排。附件旧6caa1d3的Windows失败已证实，与当前编排分开记录。[任务](tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 T017：959cd1e回退基线已合main并同步test，当前仅Git与纯Markdown交付；不触发/监控/取消编译。959cd1e对应的T013曾于22:14:43 Asia/Tokyo单次Both/常规编译HTTP204，旧run46889421395后按用户要求停止监控、最终unknown；未补查结果。T015的6caa1d3构建对应已回退源码，不能作为当前产物。[合并任务](tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 T011：提交推送test/b2088a3，21:33:26 Asia/Tokyo单次ref=test、Platform=Windows、BuildMode=常规编译，HTTP204；[run46882286211](https://github.com/adb-shell/A-Shell-You/actions/runs/46882286211)精确source，Windows EXE于21:50:00 SUCCESS，Android两job均skipped。EXE/ZIP/build-info上传并核对source/哈希/临时测试签名，V2 PASS；设备行为待验。回执纯Markdown补交，不二次编排，main/版本/工作流保持。[回执与下载](tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 T008：PC说明/五分钟期限test/f777f7e6014923347ef82369288387b28d5b9d50已推送；01:25:46 Asia/Tokyo / 2026-12-01 16:25:46 UTC单次workflow394791509、ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。触发前ref同源、workflow path/active核验；按要求不监控，未查运行/日志/产物，最终unknown。回执纯Markdown补交不二次编排，main/版本/工作流保持。[交付任务](tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 T006：验证页布局test/1d9c29fac47d92071e776687f6acef5d2752b128已推送；01:16:51 Asia/Tokyo / 2026-12-01 16:16:51 UTC单次workflow394791509、ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。触发前ref同源、workflow path/active核验；不监控，最终unknown。回执仅Markdown补交不二次编排，main/版本/工作流保持。[交付任务](tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 T004：验证页黑屏修复test/fdd2ebbf90ec403ac0f13a8f47b8b9634842ab85已提交推送；01:04:59 Asia/Tokyo / 2026-12-01 16:04:59 UTC单次workflow394791509、ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。触发前ref同源、workflow path/active核验；按要求不监控，未查运行/日志/产物，最终unknown。回执仅Markdown补交不二次编排，main/版本/工作流保持。[交付回执](tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 T002：test/1f1be9715e2b8f06195407bb8640243662b0c895已推送，00:25:25 Asia/Tokyo单次workflow394791509、Both/常规编译HTTP204。沿用用户不监控，未查运行/产物，最终unknown；仅补Markdown回执，不二次编排。[任务](tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-01 T002：test/51c3269110d2e757357d4d504af965c0c04c6da3已提交推送，含应用身份验证码功能；23:21:41 Asia/Tokyo单次Both/常规编译HTTP204受理。按要求不监控，未查run/jobs/logs/artifacts，最终结果unknown，没有本次已核实run ID/产物链接。回执仅Markdown补交、不二次编排，main/版本/CI配置保持。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml) / [任务](tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-11-30 T010：test/93d53b3a3cb5341f871e51ebc1ee3f2325916505已提交推送，包含备份恢复的最新键盘布局/贴边/统一透明度；00:01:34 Asia/Tokyo单次Both/常规编译HTTP204。沿用不监控，未查run/jobs/logs/artifacts，最终结果unknown，无已核实本次run/产物链接；回执纯文档补交、不二次编排，main/版本/CI配置保持。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml) / [交付任务](tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 T004：test/92d28a482b333edf31bb7e1a8b96808482afa8d8已提交推送；22:50:45 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204。按要求不监控，未查run/jobs/logs/artifacts，最终结果unknown；无已核实的本批run或产物链接。回执纯文档补交、不二次编排，版本/CI配置保持。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml) / [交付任务](tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 T002：test/a1d4a645601f8ddbde4f2aaca532a60c4987c375已推送；21:54:52 Asia/Tokyo单次Both/常规编译，[run46264714068](https://github.com/adb-shell/A-Shell-You/actions/runs/46264714068)精确源码匹配，22:21:12全部SUCCESS。Android APK、Windows EXE/ZIP与build-info上传并核实源码/哈希/测试签名；成品至2026-12-13有效。版本/CI配置不变，设备验收未执行，回执纯文档不二次dispatch。[交付任务及下载](tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-27 T002：test/e1526fa2a6fa2b688d965bb56ba6b422f5ac9a07已推送，远端一致；14:21:49 UTC / 23:21:49 Asia/Tokyo单次Build-Clients-BT/Both/常规编译HTTP204。不监控，未查询新run/jobs/logs/artifacts，最终结果unknown。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml) / [交付任务](tasks/T-2026-11-27-002-adb-package-build.md)。回执仅文档补交，不二次编排；版本/CI配置保持。

2026-11-21 T004：保活与界面文案源码test/b12cbdb已推送，18:38:40 Asia/Tokyo单次Both/常规编译获HTTP204；[run44890553076](https://github.com/adb-shell/A-Shell-You/actions/runs/44890553076)精确匹配源码。用户补充不监控后停止查询，不取消构建；最终编译/产物结果未知。回执文档补交不再dispatch，见[任务](tasks/T-2026-11-21-004-adb-resilience-build.md)。

2026-11-21 T001：test/febf7f0已推送，17:09:13 Asia/Tokyo单次触发Both/常规编译；[run44883517881](https://github.com/adb-shell/A-Shell-You/actions/runs/44883517881)精确匹配源码，于17:46:24以SUCCESS结束，Android Native/APK和Windows EXE全部通过。APK、EXE、Release ZIP和build-info已上传，成品有效期至2026-12-05；临时测试签名不保证覆盖旧安装，不是生产发布。下载/哈希及未执行的设备验收见[任务](tasks/T-2026-11-21-001-embedded-adb.md)。本批回执只改文档，不二次dispatch；下方历史结论保持原观察时点。

2026-11-15 T001：UDID展示移除源码test/696a87b已推送；09:27:19 UTC / 18:27:19 Asia/Tokyo触发Both/常规编译，HTTP204受理。按用户要求不监控，不查询新运行/日志/产物，最终结果未知；只补回执文档、不二次编排。见[任务](tasks/T-2026-11-15-001-hide-desktop-udid.md)。

2026-11-12 T002：本轮main/5d2d2e9合并test/a8abdd4，只执行Git交付，不触发或监控构建。版本2.0.26 / 2.0.26+59保持；[合并任务](tasks/T-2026-11-12-002-unified-config-main-merge.md)。以下回执属于历史提交。

2026-11-12 T001续修回执：源码c788e8d224433fc0e149d741d25ac174f7cb56df已推送origin/test，dispatch前远端一致。2026-11-11 16:33:34 UTC（2026-11-12 01:33:34 Asia/Tokyo）向Build-Clients-BT.yml（394791509）提交ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按要求未查询新run/jobs/logs/artifacts，不监控；最终结果未知。 仅补文档回执，不二次编排；此前f4a71c6的Android失败已明确，不能沿用其受理记录推定成功。

2026-11-12 T001续修：f4a71c6的Android主源DNS仍失败且_apt无法穿过RUNNER_TEMP父路径。现改/tmp独立目录、root 0755父目录与_apt:root 0700 partial，实际以_apt检查目录/源文件/解析器配置访问；主源→kernel.org→MIT顺序探测完整Jammy三套索引，APT官方签名验证成功才使用。每候选索引隔离，全部失败禁止安装；索引更新每次3分钟、安装10分钟、步骤总限24分钟。 curl探测以_apt身份进行，连接5秒/总10秒（外层15秒）；固定三候选失败后退出，无无限重试。离线检查13/13通过，真实runner DNS/文件权限仍待新构建。较早5分钟/17分钟及RUNNER_TEMP描述为上一版快照。

2026-11-12 / T-2026-11-12-001重新触发回执：修复源码f4a71c6e6d57ac41ca1ecf49aa50bb791ad8458b已提交推送origin/test，dispatch前远端SHA一致。2026-11-11 16:23:49 UTC（2026-11-12 01:23:49 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求未查询新run/jobs/logs/artifacts，未监控，最终构建结果未知。 只补文档回执，不二次编排。

2026-11-12 / T-2026-11-12-001：依据用户ZIP修复cd21705的Windows三处Rust编译错误；Android卡在APT镜像DNS解析，更新失败后旧索引继续安装，约28分钟后取消。Rust补宏导入与async move所有权；CI改独立官方HTTPS源/新索引，更新错误即退出，更新5分钟、安装10分钟、步骤17分钟上限。 `scripts/ci/install_ubuntu_dependencies.sh`使用APT::Update::Error-Mode=any、下载重试2次/超时30秒、锁等待60秒，保留Ubuntu签名验证。离线流程7/7通过；新构建结果待证。[修复记录](tasks/T-2026-11-12-001-build-fixes.md)。

2026-11-12 / T-2026-11-11-002：源码cd2170512613291d48709bc5ec9e393c8feb42e8已提交并推送origin/test，提交说明“集中服务器配置并支持PC双服务器切换”；dispatch前远端SHA与本地一致。2026-11-11 15:47:44 UTC（2026-11-12 00:47:44 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。遵从用户要求，未查询run/jobs/logs/artifacts，未启动监控；构建最终结果未知。 仅补回执文档，不二次dispatch；详见[任务](tasks/T-2026-11-11-002-server-profiles.md)。

2026-11-11 T001：主分支合并保留2.0.26 / 2.0.26+59并纳入开发者画面优先，见[文档与合并任务](tasks/T-2026-11-11-001-docs-main-merge.md)。本轮不触发或监控编译；以下历史回执都不能证明本次合并版本已编译通过。

2026-11-07 T004回执：开发者画面优先源码test/25bc2ce04484c6d40f8c06325008d78a347432f7已推送，Build-Clients-BT / Both / 常规编译POST HTTP204（09:26:23 UTC）。单次定位尚未列出run；用户要求不监控，未继续查询结果。仅补回执文档不再dispatch；具体边界见[任务](tasks/T-2026-11-07-004-developer-screen-priority.md)，不据HTTP204宣称编译成功。

T003版本源码df0e129已提交推送main，版本2.0.26 / 2.0.26+59，构建号59保持；未触发编译，见[版本任务](tasks/T-2026-11-07-003-openworld-version.md)。以下T002及T001是旧版本触发回执，不表示本版本已构建。

历史T002已将test/d9f1119合并main并推送482eda5，版本保持5.2.1 / 5.2.1+59；2026-11-07 17:38:48 +09:00一次Both/常规编译获HTTP204，按要求不监控，不查询run或结果。准确源码SHA与回执见[main交付任务](tasks/T-2026-11-07-002-openworld-main.md)。以下test运行属于迁移来源历史，不能替代本次main结果。

2026-11-07产品身份迁为开放世界/OpenWorld，唯一手动工作流Build OpenWorld Clients-BT。jobs/输入/工具链/actions pins/权限保持，native/缓存/签名展示/产物名同步。已按用户要求交付test并运行Both/常规编译；准确head/run与结果见本次迁移回执，旧run不能替代。见[身份迁移](AI_ENGINEERING/OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。

## 入口与参数

| 入口 | 文件 | 参数 |
|---|---|---|
| Build OpenWorld Clients-BT | [Build-Clients-BT.yml](../.github/workflows/Build-Clients-BT.yml) | Platform：Both / Android / Windows，默认Both；BuildMode：常规编译 / 原始编译，默认常规编译 |

在Actions选择Build OpenWorld Clients-BT、Run workflow，再选择实际已推送的分支。双端编译选Platform=Both；仅PC选Windows；通常使用BuildMode=常规编译。参数区分大小写，旧Build-Clients/Build-Clients-New入口及platform/android_arch参数不适用。Android固定aarch64/arm64-v8a；需要universal时使用正式Linux本地入口build.sh 2，并另行授权/验证。

“常规编译”复用受key约束的依赖/native构建缓存；“原始编译”跳过构建产物缓存恢复并清理相应输出，仍可复用工具和源码下载缓存，不等于断网或绝对无缓存编译。两种模式以实际workflow条件为准，不改变产品功能开关。

## 产物

| 平台 | 文件 |
|---|---|
| Android | openworld-android-aarch64.apk（Release编译、临时测试签名） |
| Windows | openworld-windows-x64.exe自解压程序；openworld-windows-x64.zip完整Release bundle |

成品从Actions运行页Artifacts/下载链接获取，保留14天；Android内部native中间产物保留1天，过期后需重新执行完整相关job。另有build-info、SHA256SUMS、解析依赖/锁文件和签名证据，准确清单以产物为准。Android APK等待native完成；Windows独立job，分别上传ZIP与EXE。

Android每次运行生成临时测试keystore并执行apksigner verify，证书不同的包不能直接覆盖安装；卸载会清除应用数据，保留数据需另行设计稳定签名。当前Windows也使用临时自签名Authenticode测试证书，签名只在runner临时信任环境验证，不代表用户设备信任或生产发布签名。私钥不随artifact上传。ZIP应完整解压运行，不能只取其中主EXE。

## 工具链和边界

源码固定Rust 1.75.0、Flutter 3.24.5、cargo-ndk 3.1.2、NDK 27.2.12479018、Android API21/Build Tools34、JDK17、command-line tools12266719；vcpkg baseline为6f29f12e82a8293156836ad81cc9bf5af41fe836。Hosted runner为Ubuntu22.04/Windows2022，Windows LLVM15.0.6；宿主patch/下载源仍可能变化，不能由版本固定推定完全可复现。

- CI独立配置SDK/NDK/vcpkg并直接调用cargo-ndk、Flutter，Windows调用build.py和portable/generate.py，不运行本地build.sh/env.sh/build.cmd。
- Android检查目标ABI、核心native库与scrcpy资产；退役libadb.so继续排除，新LocalAdb及SPAKE2/Conscrypt依赖保留。
- Windows只打包本次Release及其插件/库；原有外部驱动功能的可用性仍需正式验收。
- 沿用tracked FRB桥，不以本任务自动生成或修改协议/桥文件。
- contents: read、checkout不保存凭据、直接Actions引用固定SHA；没有push/PR自动构建触发器，没有生产签名Secrets依赖。
- 本地构建机继续使用[build.sh](../build.sh) / [build.cmd](../build.cmd)，流程与CI相互独立。

## 验证记录

此页反映48226fb的BT workflow配置，V0。历史sdkmanager、Java或Windows失败记录留在各任务中；不以旧失败证明当前失败，也不以dispatch接受证明当前构建通过。正式结果必须记录源SHA、分支/参数、run/job、artifact/hash、签名和实际结论；T001的test Windows运行不替代T002的main双端运行，当前回执见各任务。

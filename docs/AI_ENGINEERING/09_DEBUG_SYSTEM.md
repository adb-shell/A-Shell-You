# OpenWorld 调试与验证体系 / Debug System

2026-12-08 T006：服务器IP更新57b4178对应main/Both run47848533706全SUCCESS；两端构建信息和产物摘要核对通过，Windows真实DLL密钥14项PASS。APK内容清单四库与退役libadb排除通过；未安装运行客户端或探测新服务器。排查连接问题仍需核对部署/TLS/ID/中继/API/语音，不能用构建结果代替实机联调。仅Markdown回执继续同步main/test，[任务](../tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T004：HTTPS v7清除恢复在脚本旁保留`openworld-api-https-restore-时间-随机值/`（700，含私钥）及运行日志；`restore-plan.json`保存清除前文件/恢复目标，`0/`和`1/`分别保存BASE/WEBROOT，`READY`表示快照完成。失败自动尝试回滚；外部改动/副本损坏则停止覆盖并提示人工恢复，断电/kill -9无法自动回滚。新部署备份的`deployment.json`保存before/after及结果；原站点冲突仍在conflicts/manifest.json。仅完整历史链可自动清除，不得删除备份后强制重试。29项新恢复隔离测试+29项旧冲突测试PASS，真实宝塔及POSIX ACL/systemd待验；[任务](../tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 T002最终：run47664980922 Windows SUCCESS、Android skipped，源码d70d085，14项真实DLL密钥检查PASS；build-info/产物元数据来源与摘要已核对，V2 PASS。查询网络故障已恢复，下方unknown为历史。DEV-AUTH-01—06仍NOT_RUN，构建成功不能代替开发者免账号连接/重连/多窗口及普通租约回归；未运行成品或生产API。[任务](../tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002：test/d70d085已提交推送并启动Windows构建run47664980922，初次Windows任务in_progress、Android skipped；后续状态查询TLS/网络失败，最终V2和产物unknown，不等同构建失败或成功。无重复触发或后台监控；网络恢复后核对原run，DEV-AUTH-01—06实机NOT_RUN。[任务](../tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T001 排障：已解锁开发者仍提示账号认证失败时，检查 common.connect 的连接资格、native Client/start/reconnect 和租约看门狗是否都使用共享进程状态；API 401 仍应清理账号，但不误关已解锁的开发者远控窗口。新增只读 C ABI 与 EXE/DLL 必须配套，旧 DLL 缺符号拒绝解锁。V0 调用链/差异检查，正式 Windows 根目录 build.cmd 与 DEV-AUTH-01—06 待执行；未触发构建、设备或生产调用。[任务及编译验证需求](../tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 T014：只进行提交/快进/原子推送，首轮main/test/win本地远端同44462cc、0/0、两工作区clean；范围/引用/暂存差异/脚本哈希V0通过。不重跑T012测试、不编译/监控，旧CI最终unknown。用户T013清理日志显示两轮SUCCESS，仅单次user-reported，OS版本/30秒后/重启/锁场景未验；CLEAN-WIN正式矩阵保持。[任务](../tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 T013：独立cleanup-openworld.cmd支持--preview、预检查后同目录OpenWorld-cleanup-*.log、失败非零和最多30轮残留报告；连续两次服务/目录/进程/启动登记均无目标才成功。Windows PowerShell 5.1 AST语法V0通过；未执行脚本/内嵌C#，Win10/11隔离VM的CLEAN-WIN-01—08全部NOT_RUN，不继承客户端CI证据。[任务](../tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T012：HTTPS v6 每次部署在脚本所在目录创建 openworld-api-https-YYYYMMDD-HHMMSS-XXXXXX.log（600 权限），终端/错误输出、冲突选择、阶段、退出码及回滚同步记录；续签后台仍查看 systemd journal。冲突配置原件与路径/摘要/权限清单在本次备份目录 conflicts/manifest.json；检测到并行改动时保留现场、不重载，按清单人工恢复。29 项离线回归通过，真实 Nginx/ACME 未验证；见 [任务](../tasks/T-2026-12-06-012-https-site-override.md)。

2026-12-06 T011：win/a36cb37的Windows/常规编译于15:07:10 Asia/Tokyo单次HTTP204受理；不监控，未读run/job/log/artifact，V2最终unknown。产品范围/相对引用/暂存差异V0通过，WIN-SVC-05/14与菜单界面NOT_RUN；受理及旧CI均不能证明本批成功。[任务](../tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T009：win/7d85fa9的Windows/常规编译14:48:14 Asia/Tokyo单次HTTP204受理；不监控，未读run/job/log/artifact，V2最终unknown。提交前范围/差异/相对引用V0通过，WIN-LAUNCH-01—03和WIN-SVC-01—21运行NOT_RUN；不以受理或旧CI作为成功证明。回执纯Markdown、不二次编排。[任务](../tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 T004：win/b5afeb5的Windows/常规编译于13:33:41 Asia/Tokyo单次HTTP204受理；按要求不监控，未读run/job/log/artifact，最终unknown。V0差异及源码复核已完成，受理不等于编译通过；WIN-PERM-01—04、WIN-SVC-01—16运行验收仍NOT_RUN，不继承下方旧CI成功证据。回执纯Markdown、不二次编排。[任务](../tasks/T-2026-12-06-004-windows-build.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。源码、CI签名前DLL与下载后签名DLL验证分别记录；[任务/下载/摘要](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。用户部署404发生在正式申请证书前的本机HTTP文件检查；回滚后的nginx -t成功不表示部署成功。独立脚本v4增加有限重试/诊断，真实服务器原因仍待确认。[任务/下载/摘要](../tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 T001：离线读取用户ZIP，确认checkout6caa1d3及唯一Rust E0433（tray.rs:52），历史调用需crate::privacy_mode本地枚举；当前产品934条非Markdown与959cd1e一致，错误已随回退移除。V0日志来源/函数签名/差异/链接检查通过；test/9c31c03单次Windows/常规编译HTTP204，不监控、新V2unknown，设备用例NOT_RUN。旧失败只覆盖6caa1d3，不代表当前失败或通过。[诊断与边界](../tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 T017验证：main快进到959cd1e并与test原子推送/同步；仅Git和Markdown V0，不运行编译/设备或查询CI。T013已交付，旧run46889421395按要求停止监控、最终unknown；回退带回的active记录已纠正，不能据此恢复监控或重触发。WIN-CM-01—04、WIN-STATUS-01—03仍待验，T011旧成功不能覆盖959cd1e。[任务](../tasks/T-2026-12-02-017-windows-main-merge.md)。

2026-12-02 T011：Windows被控提示修改源码b2088a3已通过单次Windows/常规编译run46882286211，Android两job均skipped。Windows编译/打包/测试签名/上传成功，V2 PASS；EXE/ZIP/source及build-info哈希已核对。WIN-CM-01—04仍NOT_RUN，编译成功不证明CM无闪现、焦点、重连、多连接或聊天/语音交互；需Windows10/11 installed/portable回归。[证据与下载](../tasks/T-2026-12-02-011-windows-cm-build.md)。

2026-12-02 T008：PC说明/五分钟期限test/f777f7e已推送；01:25:46 Asia/Tokyo单次Both/常规编译HTTP204，不监控、V2unknown。T007源码计时/清理V0与本轮暂存/diff/新链接通过，IDV-01/02/05/16仍NOT_RUN；不得以受理或旧构建替代实际边界计时验证。[回执](../tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 T006：验证页布局test/1d9c29f已推送；01:16:51 Asia/Tokyo单次Both/常规编译HTTP204，不监控、V2unknown。源码精确差异/暂存/diff/新链接V0通过，IDV-01/02/06/14/15仍NOT_RUN；不以受理或旧构建代替设备显示证据。[回执](../tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 T004：验证页黑屏修复test/fdd2ebb已推送；01:04:59 Asia/Tokyo单次Both/常规编译HTTP204，不监控，V2unknown。源码精确两行删除/暂存差异/新链接V0通过；IDV-01/02/08/14仍NOT_RUN，不以受理或旧构建代替本批证据。[回执](../tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 T002：三模式验证源码test/1f1be97已推送，00:25:25 Asia/Tokyo单次Both/常规编译HTTP204；不监控，V2unknown，IDV-01—13仍NOT_RUN。受理仅说明请求接受，不提供编译/界面/OEM证据，旧构建不可覆盖本批。[回执](../tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-01 T002：test/51c3269验证码功能已提交推送，23:21:41 Asia/Tokyo单次Both/常规编译HTTP204；按用户要求不监控，V2unknown，不查询运行/日志/产物。静态V0通过，IDV-01—08仍NOT_RUN，旧构建不覆盖本批。见[回执](../tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 T001会话验证码：当前仅V0（词法、字段唯一性、Manifest/JNI、局部import、完整链路/owner/期限/清理、差异/链接），无编译或设备执行。正式Linux根目录`./build.sh 1`与Windows根目录`build.cmd`需配套验证proto43/Release JNI/Activity及PC收集窗口；IDV-01—08均NOT_RUN，勿把旧CI作为本批证据。查看[任务及编译验证需求](../tasks/T-2026-12-01-001-identity-verification.md)，诊断仅记录状态/时序，不输出实际验证码。

2026-11-30 T010：test/93d53b3最新键盘布局/贴边/透明度源码已推送，00:01:34 Asia/Tokyo单次Both/常规编译HTTP204；沿用不监控，不查运行/日志/产物，V2结果unknown。恢复17文件与备份精确一致、diff/本地链接V0通过；FK-PC01—11仍NOT_RUN，旧构建不覆盖本批。[交付任务](../tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 T004：test/92d28a4键盘重设计与纯数字布局已推送，单次Both/常规编译HTTP204；不监控、不查运行日志或产物，V2结果unknown。FK-PC01—09仍NOT_RUN，T002旧成功不能证明本批编译或UI通过。[交付任务](../tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 T002：悬浮键盘源码test/a1d4a64的Both/常规编译run46264714068精确head_sha，Android Native/APK与Windows EXE全部SUCCESS，V2 PASS；产物/哈希/临时测试签名核对完成。FK-PC01—08真机/隐私负例仍NOT_RUN，编译成功不证明焦点编辑、OEM注入或虚拟层穿透效果，见[交付任务](../tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-27 T002：test/e1526fa已推送并单次触发Both/常规编译HTTP204；不监控、未读取新运行/日志/产物，V2结果unknown，ADB-P19—P22与既有真机回归NOT_RUN。HTTP204不等于编译通过；详见[回执](../tasks/T-2026-11-27-002-adb-package-build.md)。

2026-11-21 T004：保活与界面源码test/b12cbdb已推送并启动Both/常规编译run44890553076。用户随后要求不监控，停止查询；最终V2结果unknown，设备与视觉用例NOT_RUN，不能把旧成功run或本次HTTP204当作PASS。[回执](../tasks/T-2026-11-21-004-adb-resilience-build.md)。

2026-11-21 T002：排障区分reconnecting与activation_required、暂时系统查询/探测失败与确认服务死亡。记录恢复前后服务PID/实际UID、状态时序和重启计数是否可读即可，不记录generation、配对码或完整命令。ADB-P13—P18覆盖误停、退避、lease撤销、App重建及激活取消竞态；当前仅V0，旧CI不覆盖本批。[任务](../tasks/T-2026-11-21-002-embedded-adb-resilience.md)。

2026-11-21 ADB排障先分离 paired / wirelessConnected / activationState / connected：端口只用于激活，能力是否可用以验证后的Binder存活为准。激活失败检查Release入口/provider、SDK隐藏API、包/完整UID/APK/generation、真实id -u；运行期失效检查服务死亡，不自动扫描无线调试或重放命令。诊断不得记录配对码、身份密钥、完整命令或设备标识。[16_EMBEDDED_ADB](16_EMBEDDED_ADB.md)列正式Linux/Windows命令；test/febf7f0的CI run44883517881已通过Android arm64与Windows x64 V2构建及既有包校验，TEST_MATRIX的设备与安全验收仍NOT_RUN。不得将编译成功当作激活/切网存活证明。

2026-11-12 T001续修：f4a71c6的Android主源DNS仍失败且_apt无法穿过RUNNER_TEMP父路径。现改/tmp独立目录、root 0755父目录与_apt:root 0700 partial，实际以_apt检查目录/源文件/解析器配置访问；主源→kernel.org→MIT顺序探测完整Jammy三套索引，APT官方签名验证成功才使用。每候选索引隔离，全部失败禁止安装；索引更新每次3分钟、安装10分钟、步骤总限24分钟。 curl探测以_apt身份进行，连接5秒/总10秒（外层15秒）；固定三候选失败后退出，无无限重试。离线检查13/13通过，真实runner DNS/文件权限仍待新构建。较早5分钟/17分钟及RUNNER_TEMP描述为上一版快照。

2026-11-12 T001：若Android Native停在Install native build prerequisites，先读APT源/DNS与索引日志；此次azure.archive.ubuntu.com解析失败，旧apt-get update仅警告后继续install，不是Rust编译或Android应用死锁。现用独立官方HTTPS源/新索引，索引失败即退出，更新/安装分别5/10分钟，步骤17分钟。Windows源码编译错误另核对anyhow!宏作用域及异步future变量所有权。见[日志与修复](../tasks/T-2026-11-12-001-build-fixes.md)。

2026-11-07 T004增加`screenPausedByDeveloper`与`screenResumePending`：前者是端点策略暂停，后者等待恢复后的真实普通/ADB帧，均不代表断连或共享服务停止。先查LoginRequest角色、Features能力、ScreenAccess revision，再查发送资格、ACK/QoS、解码generation和Texture首帧通知；不要用重启采集/挂断语音“修复”策略暂停。DSP-01—DSP-10见TEST_MATRIX；当前仅V0，本机无Rust/Flutter工具链，正式命令/环境/停止边界见[任务验证需求](../tasks/T-2026-11-07-004-developer-screen-priority.md)。

2026-11-07当前身份：开放世界 / OpenWorld / openworld / com.openworld.me。原功能合同保持，ADB及构建引用同步；实施起点为main/7361d39，已交付test；准确源码SHA、编译run与验收结果以本次迁移回执为准。见[本次迁移](OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。下文旧日期记录为功能沿革，产品术语/路径按当前名称映射；冻结原文以对应Task/Baseline为准。

2026-10-16 T001：当前4d3c446；区分paired、握手、UID验证、touchReady、媒体phase与首帧，命令忙不等于ADB失联。穿透排查按节点连接/读取、私有流、App绘图、helper退出阶段；exit134通常为SIGABRT但不单凭退出码定根因。黑屏先查App PNG生成、默认显示layerStack、READY及ROM截图排除；无节点与不支持/失败分开，不伪造就绪。V0，构建/真机待证。 当前详细合同：[本机ADB](12_LOCAL_ADB.md)、[远程ADB](13_REMOTE_ADB.md)、[媒体与触摸](14_ADB_MIRROR.md)。

接管基线：2026-07-12  
状态：`verified` + `verification-required`

## 1. 调试原则

OpenWorld 的故障通常跨 Flutter、Rust、JNI、Kotlin、驱动和外部服务。调试必须先回答三个问题：

1. 失败发生在哪个状态层或 trust boundary？
2. 能否用同一个 correlation ID 串起控制端、受控端和外部服务？
3. 当前证据是源码事实、日志事实、复现事实还是推测？

禁止用“服务在线”“连接成功”“画面黑”概括多个状态。特别是 Android 必须分开 core service、screen share、frame source、PC waiting。

## 2. 证据等级

| 等级 | 定义 | 可用于 |
|---|---|---|
| E1 | 源码静态证据 | 建立路径、风险假设 |
| E2 | 有时间/版本/设备的日志 | 定位阶段与时序 |
| E3 | 可重复的正式环境复现 | 确认 bug |
| E4 | 自动化回归或攻击复现 | 关闭风险 |
| E5 | 生产观测与回滚验证 | 发布完成 |

本次接管多数风险为 E1，少数历史问题只有无原始日志的观察记录。不得把 E1 写成“已经发生”，也不得用一次无法追溯的 E2 宣布修复。

## 3. 日志安全

不得记录或上传：

- password、permanent/default password。
- API access/refresh token、Authorization header。
- ZEGO secret、client credential 或 room token。
- signing key、keystore、private key。
- 完整剪贴板、文件正文、终端命令输出和联系人数据。
- 未脱敏的生产地址、设备 UUID、peer ID、IP 或用户名。

统一采用 session correlation ID；peer/device/address 只保留不可逆短 hash 或受控脱敏值。诊断包生成前必须执行 secret/PII redaction。

## 4. 通用会话分段

按以下 checkpoint 记录结果和耗时：

```text
process start
  -> configuration loaded
  -> rendezvous registered/resolved
  -> relay connected
  -> secure handshake
  -> peer authentication
  -> capability/permission
  -> service started
  -> first payload/frame
  -> steady state
  -> reconnect/close
```

每个 checkpoint 至少记录：component、version、platform、monotonic timestamp、result class、sanitized error、retry count。

## 5. Android 调试树

### 5.1 无 ID/离线

检查顺序：

1. MainService `_isReady` 和进程是否存在。
2. JNI `MAIN_SERVICE_CTX` 是否初始化。
3. Rust rendezvous `mainGetConnectStatus()` 原始状态。
4. 网络、relay/rendezvous 连接和 2.5 秒 reconnect timer。
5. 不要因为 `_connectStatus` 波动自动重启 core service。

### 5.2 已连接、无首帧

检查四层：

- Core：MainService/JNI/relay。
- Share：`_isStart`、`mediaProjection`、VirtualDisplay、`captureStarting`。
- Source：normal、SKL、ignore/one-shot 中哪一条实际产帧。
- PC：`waitForFirstImage`、timer、最后真实 RGBA/Texture 时间。

允许发送 normal `sessionRefreshVideo(...)`；禁止通过调试脚本自动切 ignore、截图、重绑 VirtualDisplay 或弹 MediaProjection 权限。

### 5.3 Android 14/15

需要记录：token 创建次数、permission result、VirtualDisplay create/release、projection stop reason、lock/unlock、是否清除 saved intent。任何 hidden reconnect path 出现新授权框都判定失败。

### 5.4 Native frame memory

专项关注：

- `ImageReader.acquireLatestImage().use` 生命周期。
- DirectBuffer 地址保存与 Rust `FrameRaw::take()` 的时间差。
- `static mut PIXEL_SIZE*` 的跨线程读写。
- screenshot/Accessibility shared buffer 并发。

正式设备建议开启 CheckJNI 和可用的 native memory/thread sanitizer；如果平台不支持 sanitizer，至少用高帧率、静态帧、旋转、锁屏、后台、内存压力组合复现。

### 5.5 输入权限

在 keyboard/input permission 开与关两种状态下分别注入 Mouse、Touch、Key 和 command mask 37/39/40/41/43/44，记录受控端是否拒绝。UI 按钮隐藏不计为通过。

## 6. Flutter 调试树

- 启动分流：确认 mobile/desktop/`--cm`/multi-window type。
- EventToUI：记录 event type 与 session ID，不记录敏感 payload。
- First frame：RGBA 与 Texture 两种事件都必须清 waiting。
- Lifecycle：跟踪 `FFI`、`ServerModel`、timer、stream subscription 与 controller dispose。
- Multi-window：确认 window ID 复用、关闭和跨窗口 event routing。
- HTTP：用唯一 request ID，避免以 URL 作为并发结果 key。

当前需验证的 lifecycle debt：`ServerModel` 500ms periodic timer 无保存/取消，以及 StatelessWidget 中 `TextEditingController.dispose()` 不会被框架调用。

## 7. Windows 调试树

- Capture：枚举显示器、capturer backend、codec、首帧和 display change。
- Input：权限、secure desktop/UAC、键盘布局、低级 hook。
- Privacy：mode owner、RuntimeBroker helper、injection DLL、恢复路径。
- Virtual display：当前 Amyuni implementation、process-local count、plug/unplug sequence。
- Driver：version、签名、安装状态和 reboot requirement。

隐私模式或虚拟显示失败必须优先恢复真实桌面、输入和显示拓扑。不要用循环快速 plug/unplug 作为自动恢复；源码已有可能导致 server crash 的警告。

## 8. 网络/API 调试树

- 区分 rendezvous、relay、secure handshake、login 和 service permission。
- OpenWorld controller 预期始终 relay；出现 direct candidate 应记录为策略偏差。
- 抓包只能在批准的测试环境进行，并在采集前替换生产 credential。
- API 记录 method、endpoint label、status class、latency、timeout/retry；不记录 URL query/token/body。
- heartbeat/config/disconnect 必须验证 server authentication。
- ZEGO 分开检查 control invitation、token broker、room join、publish、play 和 first audio frame。

## 9. 最小回归矩阵

本节保留调试速查；商业级 case IDs、优先级、正式环境、oracle、负向/兼容/回滚和 evidence owner 以根目录 `TEST_MATRIX.md` 为准。

| 域 | 最低矩阵 |
|---|---|
| Android | Android 10、13、14、15；至少 Huawei/ColorOS 类定制 ROM 与一台接近原生设备 |
| Android display | 静态画面、旋转、分屏、锁屏、后台、低内存、小尺寸/折叠状态 |
| Windows | 支持的 Windows 10/11 build；单屏/多屏；Amyuni 有/无；UAC/锁屏 |
| Network | 正常 relay、延迟、丢包、瞬断、60s+ 断线、错误密码、key mismatch |
| Service | remote desktop、input、clipboard、file、terminal、printer、voice 各自权限开/关 |
| API | 2xx、4xx、5xx、timeout、malformed JSON、oversize、token expiry/revoke |

## 10. Bug 记录模板

```text
标题：<组件>/<阶段>/<现象>
基线：commit + version + build provenance
环境：OS/ROM/device/toolchain/server environment
前置状态：auth/permission/frame source/network
最小复现：
预期：
实际：
证据：sanitized logs/screenshots/crash dump
首次失败 checkpoint：
风险等级：
临时规避：
回归矩阵：
```

## 11. 《编译验证需求》

### GitHub Actions 独立入口（2026-10-13 T001）

在 GitHub Actions 手动运行 `build-clients.yml`，分别选 android+aarch64、android+universal、windows、both；环境由 workflow 配置，执行目录是 checkout 根目录。检查所选 jobs、三 ABI/单 ABI、apksigner、Windows EXE/ZIP、hash 和 Actions 下载；失败时不得出现最终成品上传。保留 run URL、commit、工具链和首次失败日志，排除测试 keystore/key.properties。T002 收到初版 sdkmanager 缺失 / 127 失败日志，已为两个 Android job 增加 SDK setup，修复后 V2 均 NOT_RUN。新修复必须通过 Run workflow 选择含修复的分支创建新运行；旧记录 Re-run 不会取得新 SHA。先确认 setup、sdkmanager 路径/版本和 NDK 安装，再检查编译。下列本地构建机入口继续独立保留。详见 [使用说明](../BUILD_CLIENTS_ACTIONS.md)。

本轮未执行任何下列命令。请在正式环境由项目负责人批准后执行并回传完整、已脱敏日志。

### 11.1 Rust workspace

命令：

```bash
cargo build --release --features flutter
cargo test
```

环境要求：与项目锁定依赖兼容的 Rust 1.75、C/C++ toolchain、vcpkg/system dependencies、protobuf/FRB 相关工具；按目标平台准备驱动和系统 SDK。

执行目录：OpenWorld 仓库根目录。

验证目标：workspace/feature 可编译；unit tests 通过；重点确认 `cli` feature/API drift、Android JNI symbol、generated bridge 与当前 FFI 一致。若要验证 `cli`，需另加显式 `--features cli` 的受控构建，不应混入发布构建。

### 11.2 Flutter static/test/build

命令：

```bash
cd flutter
flutter pub get
flutter analyze
flutter test
```

环境要求：项目锁定 Flutter/Dart 版本与 plugin dependencies。当前仓库只有极少 Dart test，且 test dependency 状态需先确认。

执行目录：`OpenWorld/flutter`。

验证目标：Dart analyzer、bridge API、widget/model lifecycle 和现有测试基线；不得把“无测试被发现”当作通过。

### 11.3 Android release build 与真机

命令：

```bash
./build.sh 1
./build.sh 2
```

环境要求：项目规定 Linux Android 构建机、`/opt/rustdesk-toolchain` 等价受控环境、Rust/Flutter/JDK、Android SDK/NDK 27.2、vcpkg、签名环境、ZEGO SDK；Android 10/13/14/15 真机。

执行目录：OpenWorld 仓库根目录。

验证目标：目标ABI packaging、签名、JNI linkage；MediaProjection one-shot；share loss不杀core；DirectBuffer ownership；旋转/折叠/小于350px边界；input permission；旧ADB残留为零；AND-09—13本机ADB与ADB-R01—07远程多PC共享/权限/取消/撤销/旧端兼容；ZEGO接受/拒绝和麦克风。ADB证据见 [12_LOCAL_ADB.md](12_LOCAL_ADB.md) / [13_REMOTE_ADB.md](13_REMOTE_ADB.md)，本次未运行。

### 11.4 Windows release build 与系统验证

命令：

```bat
build.cmd
```

环境要求：`PC-Build.md` 定义的 Windows Server/Windows 10-11 正式构建环境，`C:\DevEnv`、`C:\DevTool`、VS 2022 Build Tools、Rust 1.75 MSVC、Flutter 3.24.x、LLVM、vcpkg、Amyuni/driver/helper artifacts 和签名条件。

执行目录：OpenWorld 仓库根目录。

验证目标：`openworld.exe`/`openworld.dll`/portable pack 一致；capture/input/file/terminal；Amyuni 单/多显示器；privacy mode 进入、异常恢复和退出；driver/DLL signature；无 RustDesk naming break。

### 11.5 安全与协议验证

命令：由安全负责人基于隔离测试环境制定；不得直接对生产服务扫描。建议包含 sanitizer、static analysis、dependency/SBOM、protocol interop、TLS/mitm-resistance 和 secret scanning。

环境要求：脱敏测试 credential、隔离 hbbs/hbbr/API/ZEGO broker、可重置设备与日志保存策略。

执行目录：按各工具说明；源码扫描从仓库根目录开始。

验证目标：secure handshake fail-closed、nonce uniqueness、受控端权限强制、API TLS/auth、credential 不出现在产物/日志、第三方 binary provenance 可追溯。

### 11.6 验证结果回填

正式结果必须回填：

- commit/hash 与 dirty state。
- toolchain versions。
- command 和 exit code。
- artifact hashes。
- 测试矩阵与通过/失败/未执行。
- 已脱敏 failure logs。
- reviewer 和日期。

在正式结果回填前，本文所有相关项保持 `verification-required`。

## 12. Android资源合并失败与脚本二次报错（T008）

- 第一错误：app:mergeReleaseResources的Unable to locate resourceFile in source-sets；指向merged-not-compiled-resources内的AppCompat XML，不等于应用src/main/res缺少同名文件。AGP7.3.1+原目录增量构建与官方206674992同类问题相符，但未取得完整stacktrace/构建机缓存，暂为inferred。
- 第二错误：旧build.sh把Flutter打包标题/日志一起捕获为apk_in，sign_apk_manual的require_file因而把日志当文件路径。新代码将这些输出送stderr，构建失败显式return，未改变图标或依赖版本。
- 构建机验证顺序：同步修正后的build.sh；在真实仓库flutter目录执行flutter clean，回根目录运行./build.sh 1或2；仅构建机后续执行，本轮没有清缓存或编译。
- 若仍失败，保留第一处Caused by/stacktrace及实际AGP/Gradle/Flutter版本；可在flutter/android目录对:app:mergeReleaseResources加--stacktrace --info收集诊断。不要用--scan上传环境信息，也不要直接删除全局Gradle缓存或把AppCompat XML拷进业务资源。
- 证据、未执行范围和回滚见 [T008](../tasks/T-2026-10-12-008-android-resource-build.md)。

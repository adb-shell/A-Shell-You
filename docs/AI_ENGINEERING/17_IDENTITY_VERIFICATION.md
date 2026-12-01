# 会话身份验证码 / Identity Verification

2026-12-02 / [T009](../tasks/T-2026-12-02-009-identity-main-merge.md)：已按用户要求恢复f777f7e产品tree（应用验证码文案、五分钟输入期与此前UI/投屏修复），正常恢复提交8de8784；main快进合入，原子推送后main/test首轮同8de8784，本地0/0。回执纯文档补交仍同步，主工作区test；不编译/监控/设备，原构建unknown与运行待验结论保持。下方未合main等为历史观察。

2026-12-02 T008交付：PC说明精简/五分钟输入期源码已提交推送test/f777f7e6014923347ef82369288387b28d5b9d50；01:25:46 Asia/Tokyo单次Both/常规编译HTTP204。按要求不监控，最终unknown，IDV-01/02/05/16待真机，完整效果需双端更新；下方未提交/编译为源码阶段观察。[交付回执](../tasks/T-2026-12-02-008-identity-timeout-build.md)。

2026-12-02 / [T007](../tasks/T-2026-12-02-007-identity-panel-timeout.md)：PC六格下删除核对/清除长说明，仅保留“5分钟内输入”。共享Rust请求期限改300秒，覆盖PC与Android；结果展示清理改为收到有效submitted后300秒，避免近截止提交立即丢失。协议/授权与原启动短超时保持；源码/V0，完整期限需两端更新，混装旧端仍有120秒限制。下方旧构建不覆盖本批。

2026-12-02 T006交付：验证页移除三行/下移24dp已提交推送test/1d9c29fac47d92071e776687f6acef5d2752b128；01:16:51 Asia/Tokyo单次Both/常规编译HTTP204。沿用不监控、最终unknown，IDV-01/02/06/14/15待真机；下方未提交/编译为源码阶段观察。[交付回执](../tasks/T-2026-12-02-006-identity-spacing-build.md)。

2026-12-02 / [T005](../tasks/T-2026-12-02-005-identity-page-spacing.md)：按用户要求移除六格下方三行说明，副标题与六格整体下移24dp（内容顶部padding30→54dp），两者间距32dp保持；标题/X和底部数字键盘原位。无输入/回传、启动/采集变更；源码阶段，正式显示待验，下方编译受理不覆盖本批。

2026-12-02 T004交付：验证页移除FLAG_SECURE的修复已提交推送test/fdd2ebbf90ec403ac0f13a8f47b8b9634842ab85；01:04:59 Asia/Tokyo单次Both/常规编译HTTP204。按要求不监控、最终unknown，IDV-01/02/08/14仍待真机；下方未提交/编译为源码阶段观察。[交付回执](../tasks/T-2026-12-02-004-identity-capture-build.md)。

2026-12-02 / [T003](../tasks/T-2026-12-02-003-identity-capture-visible.md)：按用户请求移除验证页自身的FLAG_SECURE，允许已有投屏显示该页，避免页面主动禁止采集导致PC黑屏；三种启动方式共用该Activity。六格圆点、满位回传与关闭/清理保持；源码范围，不代表已编译或真机通过。以下交付SHA属于此前构建，不覆盖本批。

2026-12-02 T002交付：上述侧面板与三种拉起源码已提交推送test/1f1be9715e2b8f06195407bb8640243662b0c895；00:25:25 Asia/Tokyo单次Both/常规编译HTTP204。沿用不监控，未查运行/日志/产物，最终unknown；以下未提交/编译为实施时点，正式运行仍待验。[交付回执](../tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-02 / [T001](../tasks/T-2026-12-02-001-identity-launch-panel.md)：test/a6dca93工作区改为PC深色侧面板与normal/accessibility/adb三种显式拉起。源码/V0，未提交/编译/设备/监控；正式运行`verification-required`。上一批[T002](../tasks/T-2026-12-01-002-identity-verification-build.md)的51c3269仅有Both/常规编译HTTP204，结果unknown，不能覆盖本批。依据[ADR-0031](../ADR/0031-session-identity-code.md)，不等于登录认证或系统身份凭证。

## 1. 产品行为

PC普通Android远控会话菜单“验证身份”有“普通一键验证 / 无障碍身份验证 / ADB身份验证 / 关闭身份验证”。收集界面使用右侧监控相同的深色半透明背景/浅色文字，放在无障碍/ADB状态组左侧；不再使用白色模态框。窄窗口可换行、短窗口可滚动；状态组隐藏时收集面板仍可操作。无障碍栏“开共享”上方的“开验证”走accessibility；ADB栏顶部“开验证”走adb。

手机显示应用内全屏白色页面。标题“验证身份”，副标题“请输入验证码，以验证身份。”；X、六个浅灰格、底部0—9/删除键保持。六格下方不再展示应用名/双方约定提示/发送说明三行文字。副标题与六格内容区域顶部留白54dp，比原布局增加24dp；副标题到六格的32dp间距保持，标题与底部键盘位置保持。

手机输入双方提前约定的本次六位 ASCII 数字，保留前导零；六格显示圆点，满六位只发送一次并关闭清空。PC 展示六位明文供人工核对，不自动比较、不改变任何权限或发起后续动作。双方都能取消；PC 菜单和收集窗口均提供“关闭身份验证”。关闭窗口会取消尚未完成的请求并销毁本地结果。

这不是付款、银行、短信、账号密码输入页，也不读取其他 App 的验证码。既有已授权远控可输入/操控手机，因此人工比对不能证明输入者的物理身份；本功能不被用作安全权限提升门。

## 2. 调用链与所有权

`remote_toolbar.dart` / 无障碍与ADB侧栏 → `RemotePage`持有的`IdentityVerificationController`（沿用`identity_verification_dialog.dart`文件路径）→ 既有FRB `sessionGetCommon(key=identity_verification)` → `src/identity_verification.rs::pc::controller` → `Misc.identity_verification` → 已认证`server/connection.rs` dispatcher → `android::dispatch` → 独立JNI `startRemote(token, mode)` → `IdentityVerificationManager`选择启动路径 → `IdentityVerificationActivity` → JNI `report` → 原连接Sender → `client/io_loop.rs` → 发起会话controller poll/面板。

- 普通路径不调用无障碍或ADB。明确选择ADB时只使用已经激活的Binder服务启动本应用；不配对/激活/开无线调试，不改变共享Shell、MediaProjection、账号和键盘授权/生命周期。
- Rust 持有 Application manager 的进程期 `GlobalRef`，从 Java 自己的 ClassLoader 注册。工作线程 attach JNI 后仅 enqueue 主 Looper，退出 local frame 清理局部引用；不把 Activity、JNIEnv 或借用字符串保存到线程外。
- Android manager 的 token、弱 Activity 引用、watchdog 只在主线程访问。每台手机全局一个 lease；Activity 非 exported、Intent 用当前 Context+类引用，不拼安装包名。JNI namespace 仍是构建类名，不能把任意改 Java/JNI 类名工具视为自动兼容。
- `pkg2230.rs` 生效 / `ffi.rs` compatibility 均已核对：不增加 capture/service 命令；独立桥与原 ADB 桥一样位于 root native library。
- PC表按UI `SessionID`存储，回执同时匹配随机id和`Arc::ptr_eq(session.sender)`，不按peer文本广播。第二个窗口不能接管既有entry。controller生命周期归RemotePage，退出时清码/取消；start/close串行，epoch+id丢弃过期异步结果，切换方式先关闭旧请求。toolbar自动隐藏或面板重建不重启请求。

## 3. Wire v2 / v1 compatibility

新增 `Misc` oneof **43 / string identity_verification**；1—42 不变，43 永不复用。JSON 最大 UTF-8 1024 bytes，未知 version/action、无效 UUID、非六位 ASCII code 均拒绝。

| 方向 | 字段 | 语义 |
|---|---|---|
| 新PC → Android | `v=2, kind=request, id=<UUID>, action=start/cancel, launchMode=normal/accessibility/adb` | 方式必填且严格枚举；不发送预期验证码 |
| 旧PC → 新Android | `v=1, kind=request, id, action` | 仅normal；显式非normal模式拒绝 |
| Android → PC | `v=<请求版本>, kind=reply, id, state` | lease保存版本，真实进展/终态；v1不认识的新启动错误折为unavailable |
| Android → PC | `state=submitted, code=<6位数字字符串>` | 只在提交时携带结果；不转数字，保留前导零 |

状态：`waiting_app`（等待实际弹出）、`presented`（Activity onResume）、`submitted`、`cancelled`、`timeout`、`denied`、`busy`、`unavailable`、`unsupported`、`closed`、`offline`。v2增加`accessibility_unavailable`、`adb_unavailable`、`launch_failed`、`launch_blocked`、`device_locked`，PC给出启用无障碍/激活ADB/打开App/本人解锁等明确提示。PC本地初态`requesting`；不能将命令返回成功当成presented。

已认证普通会话且非 view-only、未被开发者画面策略暂停，才可 start；不依赖 Android 无障碍 keyboard availability。cancel 允许已丧失控制权的请求所有者关闭自己的匹配 id，不影响其他 PC。撤销 view-only 控制权时立即撤销 lease，连接 Drop 清理；开发者暂停通过每秒 lease 检查及提交前复核关闭/拒绝。

请求期限300秒（5分钟），由共享Rust的REQUEST_SECONDS同时约束PC与Android；后台重试/状态回执不重置请求since。PC 12秒未收到任何模块回执时提示检查连接/更新版本，不假报已弹出。手机即使无PC poll也由watchdog调用Rust isActive关闭；发送前Rust再核deadline。PC最终状态不能被迟到回执覆盖；code从Rust表只向拥有窗口transfer一次，controller继续poll以在断线/关闭/收到有效submitted后300秒清除。entry的expires_at独立于请求since，未收到结果的废弃entry在发起后600秒由后续controller调用清除，32条上限保持，不延长实际300秒请求期限。无效/重复/迟到结果不刷新deadline；码不落盘、不写日志/配置/聊天/剪贴板。关闭/断线为内存引用清理，不宣称JVM/Dart字符串物理清零。

## 4. Android 页面与后台限制

使用独立常规 Activity；本页不设置`FLAG_SECURE`，允许已有授权投屏显示，仍从最近任务列表排除；输入不进入 savedInstanceState、IME、自动填充或可编辑节点。六格只显示圆点，但页面可以截图/录屏，键盘点击位置也可能被观察，不宣称防旁观。小屏/横屏验证码内容区可滚动，X 与键盘固定。Home/切离导致 onStop 时取消，旋转 configChanges 保留当前页面而不重复提交；异常 Activity 销毁取消，进程死亡由连接断开/超时收敛。

| 方式 | 启动路径与条件 | 未显示时处理 |
|---|---|---|
| normal | 前台Activity或应用Context的startActivity；不借用其他能力 | 等待用户打开App，仅真实resume触发同方式重试，原300秒期限不延长 |
| accessibility | `nZW99cdXQ0COhB2o.launchIdentityVerification`使用已运行AccessibilityService实例startActivity | 服务不存在明确失败；10秒无真实presented终止，提示系统后台限制 |
| adb | `LocalAdbIdentityLauncher`使用已验证Binder/独立LocalAdbClient执行固定本应用am start | 未激活立即提示；独立命令8秒中止，页面10秒无presented结束；不改用其他方式 |

ADB目标由当前Context、`oFtTiPzsqzBHGigp.class`和PackageManager的ActivityInfo共同解析并校验package/完整UID/enabled/exported；使用当前UID对应user，不硬编码安装包或用户0。命令组件与本地随机lease token逐项shell quote，peer不能提供命令/组件。现有exported主Activity在onCreate/onNewIntent消费extra，只有匹配当前有效adb lease且真实resumed后才打开非exported验证Activity；验证Activity不新增exported入口。

独立ADB启动最多一个worker，取消仅abort本job的client/FD，不关闭全局服务；slot等worker真正结束再释放。旧token、取消/超时/断线后的Intent不能重开验证页。已经交给系统的am start无法撤回，极短竞态可能仅把主App带前台，但不会显示已取消的验证页。不打印或转发shell输出/token。

三种路径都拒绝锁屏，不自动解锁或开启权限、不新增跨应用overlay。无障碍/ADB提升合法后台启动可达性，但App在线/存活不是任意ROM/锁屏/企业策略必定允许弹出的证明；必须以真实页面回执为准。

官方平台依据：[后台 Activity 限制](https://developer.android.com/guide/components/activities/secure-bal)、[FLAG_SECURE](https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SECURE)。T003移除本页主动禁止采集的标志，原采集链持续工作，不重建录屏权限；不修改系统或其他应用的采集策略。源码调整不是OEM实测证据，普通/ADB投屏的进入、输入、关闭连续画面需按IDV-14核验。

## 5. 兼容、验证与回滚

- 新 PC / 新 Android：完整流程需配套正式构建验证。
- 新PC / 旧Android：不支持43的旧端忽略字段；只支持v1的端忽略v2。12秒无响应显示unsupported，不把ADB/无障碍请求静默降为普通方式。
- 旧PC / 新Android：v1仍走normal并回v1；未发送43则不显示。非Android新端显式unsupported。
- Package-only APK 改名：Intent 由当前 Context 绑定真实安装包、Activity class 来源于编译类；需要成品改包工具真机验证，重写类/JNI namespace 非保证范围。
- 无新依赖、外部服务、资源下载、数据迁移或版本修改；protobuf 在正式 `libs/hbb_common/build.rs` 生成，FRB 签名不变。
- 回滚本批源码入口/新增模块/Manifest/keep 可停用；不能把43给其他功能。没有服务器迁移或凭据操作。

V0：差异、词法配对、Manifest/XML、JNI新签名、局部import、v1/v2、owner/权限/期限、异步取消和数据去向审查。V1—V4 NOT_RUN；[TEST_MATRIX IDV-01—13](../../TEST_MATRIX.md)覆盖真实运行。正式验证需求见[当前任务](../tasks/T-2026-12-02-001-identity-launch-panel.md)。

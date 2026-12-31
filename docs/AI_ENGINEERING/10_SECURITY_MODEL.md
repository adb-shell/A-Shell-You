# OpenWorld 安全模型 / Security Model

2026-12-31 T-2026-12-31-003：无障碍通话在 API34+ 使用 alpha255 覆盖窗（无透色）+ `takeScreenshotOfWindow` 读取遮罩下应用窗口，仅将窗口内容经有界 `pushCallCleanFrame` 注入 `VIDEO_RAW`，`setCallCleanInjection(true)` 期间丢弃被遮罩 raw 帧；过滤自身覆盖窗（title）与同包窗口，不读取 overlay 内容。API<34 保留 alpha248 回退，但按 ImageReader row_stride 修正反推，尺寸不符不写坏缓存。takeScreenshotOfWindow 受 333ms 级限频与仅主应用窗口限制，不宣称完整系统栏/IME/无损；无新增权限、外部资产、落盘或日志；V3/V4 NOT_RUN，详见 [任务](../tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md)。

2026-12-31 T-2026-12-31-002：通话遮罩头像源上限 5 MB（PC 归一化 512×512 PNG/≤768 KiB），修复 shader 本地矩阵空白头像。无障碍通话新增 `acc_call_on/off`，沿用字段41 normal+control 非只读门、共享 `privacy_sequence` 与双重配置校验；覆盖位图经 `TYPE_ACCESSIBILITY_OVERLAY` 显示，缩到采集分辨率的 ARGB 遮罩经 JNI `setCallMaskOverlay` 有界传入（≤8 MP），原生仅缓存最近干净 raw 帧并按 alpha 反推底色，不透明头像/文字区回退到缓存帧；不落盘、不新增权限/外部资产；与 ADB 通话/旧黑屏/半屏互斥。近似恢复不宣称无损或防截屏；隐藏 API/OEM/多 PC 与安全性 V3/V4 NOT_RUN，详见 [任务](../tasks/T-2026-12-31-002-call-mask-followup.md)。

2026-12-31 T-2026-12-31-001 通话遮罩：ADB 主方案复用字段41 normal+control+非只读权限门与 `privacy_sequence`，`call_on` 的样式/名称/头像在 Rust 与 Android 双重有界校验（样式枚举、名称≤96字节/≤32 code point/无控制符、头像≤768 KiB且手机端再验尺寸≤2048/≤4 MP）；PC 草稿仅会话内存，不落盘。helper 仍只由 shell/root 运行 APK 内固定类，接收有界 PNG 像素并由 App 进程渲染文本；黑层和透明 UI 层均设采集排除，失败 fail-closed，不降级 `FLAG_SECURE`。`LocalAdbPrivacy` 单活动 `full/half/call` 互斥，最后订阅/断开/撤销/销毁/租约清理两层。无障碍仅保留禁用说明；不新增权限、端点、外部资产或凭据。V0 自审，双图层采集排除、OEM/旋转、内存与多 PC 负例 V3/V4 NOT_RUN，见 [ADR-0035](../ADR/0035-android-adb-call-mask.md) 与 [任务](../tasks/T-2026-12-31-001-android-call-mask.md)。

2026-12-23 T002半屏黑屏遮罩：仅已认证且非只读的普通Android远控会话可触发；无障碍侧经既有鼠标控制命令`wheelhalfmask`（mask45）由本应用AccessibilityService创建上半屏非触摸`TYPE_ACCESSIBILITY_OVERLAY`，不新增系统权限、不吞触摸、不含文字，使用alpha248近黑以便既有raw恢复在PC继续呈现底层内容；这是可见性/画质取舍，不是防截屏或对控制端隐藏。ADB侧扩展`LocalAdbPrivacy`与APK内`AdbPrivacyOverlay`模式1（无提示层），经既有已激活shell进程创建排除采集的`SurfaceControl`上半屏图层；`mask_on/off`仍受字段41 normal+control权限门、能力门、单调`privacy_sequence`和只读拒绝保护，最后订阅/断开/撤销/服务销毁清理，且与整屏黑屏互斥。旧端忽略新字段或禁用缺失能力；无新增外部资产/凭据/落盘数据。V0自审，隐藏API/OEM、旋转/过渡帧、恢复画质和多PC并发用例NOT_RUN，详见[ADR-0034](../ADR/0034-android-half-screen-mask.md)、[任务](../tasks/T-2026-12-23-002-half-screen-mask.md)。

2026-12-07 T001：修复 ADR-0028 免账号开发者模式与 ADR-0032 Windows 租约检查冲突。只对本地远程连接资格使用密码解锁后的 native 进程标志；账号心跳/设备签名/令牌清理/服务封禁保持，未登录不会获得 API 权限，远端认证与 relay-only 保持。开发者会话不受账号租约看门狗误关闭；重启复位，缺 native 符号拒绝解锁。此既有免账号例外和 SEC-016 固定客户端校验边界必须明确，不能称为服务端开发者认证或全链路账号配额。源码/V0，DEV-AUTH 负例与普通账号回归待验，[任务](../tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 T013独立清理工具：只有用户主动运行CMD并允许UAC才修改系统。固定服务名/参数及运行路径归属校验；拒绝UNC/盘根/重解析点，持有父目录句柄并使用同一文件句柄删除；不执行注册表命令、不按映像名批量终止。文件占用核对PID/创建时间/路径，拒绝自身/祖先进程、系统关键进程和非本程序服务；权限/保护/竞态残留返回非零，不扩大删除范围。原EXE/导出文件/系统日志及密钥库不清；离线用户Run未挂载扫描。C#执行与隔离VM攻击/竞态用例仍NOT_RUN，源码审查不等于安全认证。[任务](../tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T008：采用标准SCM异常终止恢复，三个Restart动作各30秒且non-crash=false；包括任务管理器结束进程，但不隐藏进程、不创建驱动/替代启动项、不提高管理员停止阻力。旧守护对所有Stopped重建行为已移除；正常SCM停止/禁用有效。应用Stop禁用两服务并关闭恢复，Exit仅用户已约定的临时退出；管理员Disabled/删除优先。卸载先Removed/RecoveryDisabled撤销再禁用和清除服务，Disabled阻止已经排队的SCM重启；失败明确报告。配置权限使用现有windows-service 0.6.0，读回核对及失败回滚，锁内检查不重启已撤销对象；并发外部SCM管理仍需V3/V4。[任务](../tasks/T-2026-12-06-008-windows-scm-recovery.md)。下方“Stop也恢复”只作历史。

2026-12-06 T006：用户明确取消重复的Run登录启动入口，保留可见SCM主服务与守护AutoStart。新版register只删除HKLM Run的OpenWorldPortableTray旧值，键/值不存在成功，权限等错误返回；不删除其他启动项、不创建替代启动机制或修改通知设置。托盘沿用既有登录会话守护，主窗口仍只显式打开；UAC/认证/ACL/卸载撤销保持。源码/V0，清理范围/重启/会话/卸载需V3/V4；[任务](../tasks/T-2026-12-06-006-windows-service-only-startup.md)。下方Run去重为历史方案。

2026-12-06 T005：主动双击恢复主窗口显示，UAC/服务目录ACL/认证/可见托盘/卸载撤销不变。Run项相同命令不重复写入，缺失/变化正常登记，读取失败向上返回；不写Windows通知策略、不隐藏系统启动项。用户描述的Windows右下角配置通知疑为系统Startup App Notification，客户端改动不保证消除首次/重建通知，需由设备用户管理系统通知偏好。源码复核/V0，正式运行待验。[任务](../tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 T003：便携Windows授权服务新增本地管理员/SCM/登录启动边界。单EXE由系统UAC提升，取消则不运行解压配置；服务使用管理员保护的Program Files目录及固定参数，不把用户可写临时目录注册为SYSTEM服务。解压检查路径、重解析点及包摘要，版本目录隔离，配置交接目录限制SYSTEM/管理员；MD5仅是嵌入包内容一致性检查，不是签名真实性保证。同名服务只复用已识别的产品路径，管理参数白名单、非管理员操作走runas并核对退出状态；不向peer新增服务管理命令。

用户最新明确“主动退出也在30秒后恢复；卸载时停用守护”，并要求菜单不附加说明。据此新增可见SCM守护服务，Stop/Exit暂时停用，守护按30秒截止恢复；卸载先发布受保护Removed标记，再停删守护/主服务/登录项，恢复须在互斥锁下检查撤销，不能卸载后重建。服务/托盘及卸载入口可见，Run/守护仅启--tray，管理员仍可变更服务/ACL/启动策略。主窗口×明确清空本进程outgoing sessions和窗口，不影响被控端认证/账号设备凭据及连接审批。V0不能代替UAC/ACL/SCM/计时/卸载竞态/重启V3；见[ADR-0033](../ADR/0033-portable-windows-service.md)、[任务](../tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T002：按用户要求Windows未设置access-mode时默认Full Access，扩大的是既有已认证会话的能力默认集合；无模式的旧配置也采用full，包括此前单项关闭但未保存显式模式的配置。原单项值不删除，选择custom后恢复逐项控制，显式view/custom与强制定制设置仍优先。Windows Custom保存非空值，canBeBlocked识别custom以保持“允许远程修改配置”限制；不修改password/approve-mode、账号设备密钥、授权标记或OS提权。安全自审仅V0，权限切换、拒绝未认证连接和系统权限用例仍待正式验证，不将Full Access等同绕过Windows权限。[任务](../tasks/T-2026-12-06-002-windows-default-full-access.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-06 T006实施：用户选择首次免激活码，账号密码和设备证明通过后在账号锁内自动绑定，已绑定指纹不覆盖；客户端及后台撤下激活码入口。原账户/绑定/密钥/心跳/限额/封禁保持；旧无密钥绑定由首次成功登录补齐，存在密码持有人抢先占空名额的已确认取舍。隔离Go service/cmd/http回归与WEB生产构建PASS，Windows/API正式构建待证；保全API/WEB既有删除，main/版本保持。[任务](../tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。软件KSP不等同硬件隔离，不承诺抵抗完整系统克隆；[任务/下载/摘要](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005：按用户无TPM兼容要求，新Windows身份改为软件KSP RSA2048且禁止正常CNG私钥导出；旧TPM身份复用，provider/指纹固定、并发创建锁、缺失/损坏拒绝。UUID/IP不成为凭证，激活/请求签名/心跳/限额保持；无法承诺防完整系统克隆或受控OS签名代理。ADR-0032/D-040更新，真实TPM和生产端到端仍待验，详见[认证合同](18_ACCOUNT_DEVICE_SECURITY.md)。

2026-12-05 T002 / CE-20261205-T002-02：complete/T8（源码、test 推送与 V2 构建发布）。client/f4ae8cd、API/61de7c3、WEB/ec3fa52 已推送；Windows run47521444464 与 API run47521449916 SUCCESS，EXE/ZIP/build-info 与 Docker Hub latest 摘要已核验，登录页无 Logo 检查通过。按用户要求等待 HTTPS 就绪后部署；当前 Windows 仍含 HTTP 配置，须更新地址重编译，TPM 实机验收 NOT_RUN。保全 API/WEB 既有删除，main/版本不变；本批仅 Markdown 回执，不二次编译。STATE/WORK-20261205-002-r2，[当前任务](../tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-02 T010：Windows CM默认不自动弹出连接提示/右上角信息，仅改变Flutter显示策略，不能视为认证、授权或隐私防护。Rust端认证/permission及既有`ServerModel.addConnection`审批分支未改，不新增自动接受/口令绕过；CM后台IPC、托盘/主窗停止服务、聊天、语音人工处理和系统权限提示保留。Windows语音邀请先恢复隐藏窗口opacity再置顶；其他平台不变。失去自动前台会话提示是本次预期可见性变化，原安全风险未由此修复。源码自审/V0，正式运行待WIN-CM-01—04，[任务](../tasks/T-2026-12-02-010-windows-cm-hidden.md)。

2026-12-02 T007：用户将验证码输入期延至300秒；共享Rust同时约束PC接收和Android租约。PC有效submitted后结果最长300秒、断线/关闭优先清除；输入since不可刷新，非法/重复/过期结果不延长期限。未被UI处理的entry在600秒后经后续调用清理且仍上限32条，手机watchdog独立结束300秒租约。PC下方长说明移除、仅保留5分钟短提示；无授权/协议/存储变化。[任务](../tasks/T-2026-12-02-007-identity-panel-timeout.md)，源码自审，IDV-16待验。

2026-12-02 T005：用户明确移除验证码框下三行，页面不再显示应用名/双方约定/发送说明，覆盖下方历史“应用标识/发送说明保持”的界面描述。仅文案/间距变化；非exported、owner/lease、掩码、原满位发送与临时数据清理保持，未新增凭据读取或授权。双方约定码仍仅人工核对，不是系统/支付认证；[任务](../tasks/T-2026-12-02-005-identity-page-spacing.md)，源码自审，IDV-15待验。

2026-12-02 T003：用户要求验证输入时PC不黑屏，移除本应用验证页FLAG_SECURE；当前页可截图/录屏，六格仍遮盖，但不保证键盘点击不可被观察。下方2026-12-01的FLAG_SECURE仅为历史实现。应用标识/发送说明、non-exported、owner/lease、无输入持久化/日志及取消清理保持；不改系统/其他App保护或授权，人工码仍非强身份认证。[任务](../tasks/T-2026-12-02-003-identity-capture-visible.md)，源码自审，IDV-14设备待验。

2026-12-02 T001：显式ADB启动仅使用已验证服务与PackageManager核验的本应用入口，固定命令逐参数quote，不接受peer组件/命令；当前owner lease随机token隔离迟到/外来Intent，验证Activity仍非exported。单worker独立FD取消不销毁共享ADB；码不进入shell/日志。PC串行start/close及epoch/id清理防串码。锁屏拒绝、真实presented；普通方式不用无障碍/ADB。V0自审，新增IDV-09—13负例/OEM仍NOT_RUN，详见[当前合同](17_IDENTITY_VERIFICATION.md)。

2026-12-01 T001：新增应用自有会话验证码，仅双方约定六位数字并人工核对，不能作为抗伪造身份认证/自动提权。手机明确标识和发送说明，非exported Activity/FLAG_SECURE，owner+请求UUID与PC sender身份匹配；不记录码，关闭/断线清除，后台尊重OS。威胁/数据期限见[会话验证码](17_IDENTITY_VERIFICATION.md)及[ADR-0031](../ADR/0031-session-identity-code.md)，V0自审；V3/V4负例待验。

## 2026-11-29：PC悬浮键盘输入边界

新增组件只发送用户主动点选的当次字符/编辑键；不读取目标字段回传PC、不保存输入历史/布局、不记录内容或使用剪贴板，不新增端点/权限/协议字段。内存待发队列上限32，关闭、失焦、只读、暂停、断线及销毁取消待发；已交给原传输的事件不能撤回，超时不自动重试或跨通道重发。原Android低版本无障碍编辑仍需临时读取当前焦点文本计算选区，临时EditText在finally清空；不作为采集结果上传/持久化。

实体按键与浮层控制区域拦截本地pointer，虚拟键帽IgnorePointer只让原触摸链处理一次。ADB已接管但未ready时暂停实体发送；无ADB才检查真实且未过期的无障碍状态。PC gate不替代端点授权，既有Android输入permission缺口不因本功能消除。独立实现，无逆向样本代码/资源；V0自审完成，FK-PC01—08运行/隐私负例NOT_RUN。见[任务](../tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

2026-11-21 T002：恢复仍须INFO/真实UID探测通过才connected；暂时查询失败拒绝本次执行但不销毁daemon，确认安装变化才退出。新增App lease仅shell/root能查询，核对generation及实际ready；lease存活不替代授权，明确拒绝停止服务。STOP只需原完整owner UID，不依赖PackageManager查询；它只减少权限。单维护线程合并事件，验证线程/队列有界、失败退避；无互相拉起进程、force-stop绕过、自动adbd激活或用户命令重放。V0自审，ADB-P13—P18负例NOT_RUN，详见[合同](16_EMBEDDED_ADB.md)。

## 2026-11-21：本应用专属 Shell 服务

远程仍由既有已认证relay、键盘/只读和developer-priority端点控制。新增信任边界为App→Binder→独立shell：每次事务核对完整UID和当前包/APK安装身份；exported Provider仅接受shell/root递送，随后校验generation/协议/身份并执行真实UID probe。generation用于撤销/迟到回调隔离，不是防已有shell/root攻击者的秘密。没有第三方授权、通用Binder转发或对外adb TCP；单例abstract socket不accept请求。

24通道上限、有限命令队列、FD关闭唤醒、owner取消及进程死亡lease保持资源边界；固定scrcpy资产sync核验路径/长度/SHA、随机独占临时文件。显式停用先内存拒绝，再持久化并停止服务；写盘失败如实报错，不能声称完成撤销。App重建只重绑定存活服务；force-stop不被自动拉起。Shell是任意命令既有高权限功能，取消不回滚系统副作用，已有远控鉴权强度风险不消失。详见[威胁与生命周期合同](16_EMBEDDED_ADB.md)、ADR-0030；UID拒绝、描述符耗尽、OEM/SELinux、重启/更新等攻击与运行验证均NOT_RUN。

## 2026-11-12：配置切换隔离

PC1/PC2为独立信任环境；共用ID公钥不共享API Bearer授权。空闲切换、旧响应revision过滤、账号/设备/保存密码分区，未知/不完整配置拒绝。端点源码属于公开客户端配置，不能放服务私钥或固定RTC Token；现有broker凭据未修改/验证，旧HTTP部署保持既有风险。详见[15_SERVER_PROFILES](15_SERVER_PROFILES.md)与[ADR-0029](../ADR/0029-central-server-profiles.md)。

2026-11-07 T004安全边界：新增客户端`developer_mode`声明用于已认证Android普通会话之间的画面协作策略，密码不入协议/日志。注册在原端点认证后、视频订阅前；未认证请求不能暂停其他连接，普通角色无法通过重复登录升级。画面在Android生产/出队及PC发布多处过滤；语音授权/忙状态保持。固定本地密码和bool角色无法防止修改版已授权客户端伪造，SEC-016继续开放，不把本功能称为服务端特权认证。可抵抗伪造的能力凭证需另立签发/撤销合同。见[ADR-0028](../ADR/0028-developer-screen-priority.md)，V0，攻击/兼容与真机测试未执行。

2026-11-07当前身份：开放世界 / OpenWorld / openworld / com.openworld.me。原功能合同保持，ADB及构建引用同步；实施起点为main/7361d39，已交付test；准确源码SHA、编译run与验收结果以本次迁移回执为准。见[本次迁移](OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。下文旧日期记录为功能沿革，产品术语/路径按当前名称映射；冻结原文以对应Task/Baseline为准。

2026-10-16 T001：当前4d3c446，ADB原认证/只读gate保持。节点helper DONT_SUPPRESS、密码遮盖、节点/文本/帧有界且仅内存；App排版与黑屏PNG不引入外部字体。白字/黑层排除自身采集、12+trusted，无输入窗口，不关闭全局触摸保护。没有已回退的无障碍权限管理菜单；任意Shell命令仍可影响系统。V0，隐藏API/OEM需真机验证。 当前详细合同：[本机ADB](12_LOCAL_ADB.md)、[远程ADB](13_REMOTE_ADB.md)、[媒体与触摸](14_ADB_MIRROR.md)。


2026-10-14 T002：新screenshot动作沿用字段41认证普通会话/控制权限gate；命令固定`screencap -p`，不接受peer路径或命令，不触碰原采集。PNG/JPEG/尺寸/超时均有上限，无截图落盘；只向声明能力的PC发送JPEG。系统保护内容仍受Android限制，不承诺绕过FLAG_SECURE。详见[当前合同](14_ADB_MIRROR.md)及ADR-0022；V0自审，V2—V4待验。

接管基线：2026-07-12  
状态：`verified` + `inferred` + `external` + `verification-required`

> 本文是源码与公开仓库资产的静态安全接管，不是渗透测试。未测试任何 credential，有关值均不复述。当前结论足以判定：在 P0 人工处置和正式验证完成前，OpenWorld 不应进入新的正式发布。

## 1. 总体判断

当前最重要的安全问题不是一般代码质量，而是多个边界可以组合：

```text
公开 credential / 共享远控凭据
  + 明文或 fail-open transport
  + 可改写配置的 Android deep link
  + 未签名/未哈希的 update 或 plugin
  + 高权限 Android/Windows runtime
  = 远程控制、数据泄露或代码执行的高影响路径
```

已确认的 incident fact：公开仓库及 Git 历史中存在真实 ZEGO/Token service credential 类型的字面值。应按已泄露处理；只删除当前文件内容不能撤销历史泄露。

静态发现但未动态复现的内容必须继续标 `verification-required`，包括握手降级、nonce reuse、deep-link 配置劫持、update/plugin 利用、DLL 劫持、JNI 悬空读等。

## 2. 保护资产

### 身份与密钥

- 产品账号 access/refresh token。
- endpoint password、permanent/default password、2FA/trusted-device state。
- rendezvous signed key/public key trust material。
- ZEGO server secret、token-service credential、room token。
- Android/Windows signing key、certificate、keystore。
- CI/CD secret 与发布权限。

### 用户数据

- 屏幕帧、录屏、摄像头、音频。
- 剪贴板、文件、terminal、tunnel 流量。
- 联系人/Dev selector 数据、地址簿、设备分组。
- peer/device ID、UUID、IP、system info、连接状态。
- 旧本地 ADB shell 与 WRITE_SECURE_SETTINGS 已移除（T009）；8662f23 新增独立手动本机 shell，API 30+ 系统配对、loopback transport、独立加密身份；历史授权/配对不自动清理。见 [12_LOCAL_ADB.md](12_LOCAL_ADB.md)。

### 完整性与可用性

- rendezvous/API/relay/key 配置。
- OpenWorld executable、SO/DLL、APK、driver、plugin、update。
- Android core service/screen-share state。
- Windows privacy/display recovery。
- hbbs/hbbr/API/ZEGO external services。

## 3. Actors 与 Trust Zones

| Zone | 默认信任 | 主要风险 |
|---|---|---|
| local user/device | 只信当前明确用户操作 | 其他本机 app、备份、恶意输入、低权限进程 |
| controller | 通过 endpoint auth 后只获授予 capability | 恶意/旧/修改版 controller |
| controlled endpoint | 强制最终 authorization | UI-only gate、兼容分支、权限漂移 |
| hbbs/hbbr | 只承担定义的 rendezvous/relay | 恶意/被劫持服务、降级、中间人 |
| product API/sync | 认证且完整的 control/data plane | plaintext、伪响应、过宽 control input |
| ZEGO/broker | 只签发短期绑定 token | 静态客户端 key、token 滥用、隐私 |
| build/CI/release | 可复现、最小权限、签名 | mutable dependency、未校验 binary、自动 push/upload |
| plugin/update | 仅接受已签名受信来源 | RCE、zip-slip、path/host 替换 |

连接通过认证不等于 controller 自动获得输入、文件、terminal、ADB、麦克风或配置权限。每个 capability 必须由受控端再次强制。

## 4. 身份与授权模型

OpenWorld 至少存在六个身份域：

1. Flutter 产品账号。
2. Rust OIDC/account。
3. hbbs/rendezvous registration。
4. endpoint password/click/2FA/trusted-device login。
5. legacy/custom UI `verify_login()` gate。
6. ZEGO room/token authorization。

`src/common.rs::verify_login()` 当前直接成功，且 Flutter 存在 developer login bypass，但二者不等于自动绕过 endpoint password authentication。准确风险是：任何把这两个 gate 当作产品授权边界的功能都不安全。

2026-10-25 T001 / r3：PC Ctrl+Shift+H改为先输入开发者密码，由 `developer_login_bypass_model.dart` 摘要比较成功后启用内存开关；r3按用户明确要求保留原密码并新增第二个摘要，两个密码任一匹配即可，错误/取消不启用。口令不写日志、配置或网络，源码仅保存摘要集合。此改动降低快捷键误操作的风险，固定客户端校验仍可由修改版绕过，不构成服务端授权，SEC-016保持开放。工具栏独立开发者选项未变；V0，两个密码须在独立未解锁进程完成FLT-08正式验证。

### 已确认的认证风险

- 构建内置共享远控密码可由公开源码获知，设置 permanent password 的实现没有真正更新该值。
- Developer/toolbar 功能密码存在于公开客户端源码，只能算 UI gate。
- trusted-device 依据客户端可提交的 tuple，保留期长，缺少强密码学设备绑定。
- product access token 保存在普通本地配置。
- Android custom commands/input 在受控端未统一执行 keyboard permission gate。

目标模型：每设备生成高熵独立凭据，支持安全轮换/撤销；敏感 token 进入平台 secure storage；所有 capability 在受控端检查；开发入口在 production build 中不可达且不承载授权。

## 5. Transport 与 Cryptography

### S-TR-01：Peer handshake fail-open — Critical / E1

`src/client.rs::secure_connection(...)` 和服务端相关路径在 signed key 缺失、无效或 mismatch 的部分情形继续 non-secure connection。`secure_tcp()` 的异常/parse/timeout 处理也需要复核，且主要 controller 调用路径存在被绕开迹象。

要求：握手和 key validation 默认 fail-closed；如必须兼容 legacy peer，使用显式、可审计、默认关闭的 compatibility policy，并在 UI 清晰警告。

### S-TR-02：Secretbox direction nonce reuse — Critical / E1

`libs/hbb_common/src/tcp.rs` 双向使用相同 secretbox key，send/receive counter 从相同初值开始。若相同 key 下方向 nonce 重复，会破坏机密性安全假设。

要求：独立 directional keys 或 direction-separated nonce domain；定义 rollover、reconnect 和 retransmission 行为；由密码学 review 和 wire test 验证。

### S-TR-03：Weak local protection — High / E1

本地敏感配置以可读取 device UUID 派生 key，并对多项数据复用固定 zero nonce。这是可恢复 obfuscation，不是可靠 at-rest encryption。

要求：使用 Android Keystore、iOS Keychain、Windows DPAPI/credential protection 等平台封装，随机 nonce，版本化迁移和安全清除。

### S-TR-04：Plaintext product control/data — Critical / E1

[当前配置](15_SERVER_PROFILES.md)的 API 基址均使用 HTTPS，ZEGO Token 仍使用 HTTP。应逐条核对 login、heartbeat/sysinfo 与可选上传路径的最终请求地址、重定向和证书校验。登录请求可含原始产品账号密码；heartbeat response 能驱动 disconnect/config changes；录屏和 voice metadata 都是高敏数据。

要求：全面 HTTPS、证书校验、服务端认证、response integrity、最小 scope、timeout/size limit、replay protection。server-driven disconnect/config 必须作为高权限控制输入验证。

## 6. Credential Incident

### 受影响资产路径

- `docs/ZEGO_TOKEN_SERVICE_DEPLOYMENT.md`
- `scripts/deploy_zego_token_service.sh`
- `src/client/helper.rs`
- 相关 Git 历史与已构建客户端

这里只列路径，不列值。

### 必须由 owner 执行的顺序

1. 确认 credential owner、环境、权限和部署依赖。
2. 轮换/撤销已暴露 credential，审计服务用量和访问日志。
3. 停用客户端共享 bearer secret，改为登录/session 绑定的短期 token broker。
4. 更新服务端和客户端配置，验证 rollback credential。
5. 将 docs/scripts 模板化并接入 secret store。
6. 评估 forks、clones、caches、artifacts 和 history rewrite。
7. 最后决定是否在协调窗口执行 history rewrite/force-push。

轮换、撤销、服务日志访问、history rewrite、force-push 和部署均未在本轮执行，必须取得明确授权。

## 7. Android Security Boundary

### Deep link — Critical / E1

Manifest 注册的 `openworld` custom scheme 缺少 host/path 限制。Flutter config URI path 可无确认导入并绕过 server validation，改写 rendezvous、relay、API 与信任 key；其他 URI 还可携带 connection password 并触发 remote/file/tunnel/terminal path，且完整 URI 可能进入日志。

要求：

- 使用 verified App Link 或严格 allowlisted host/path/action。
- 配置/信任 key 变更显示 diff、要求本机用户确认和强认证。
- 禁止 URI 携带或记录 password/token。
- 校验 source、scheme ownership、nonce/expiry 和 one-time intent。
- `password`/config actions 默认拒绝，不能依赖当前 no-op setter 偶然无害。

### Runtime permission — High / E1

Accessibility、overlay、全文件、录音、系统设置、MediaProjection 仍组合形成高权限面；T009 已移除旧 ADB 与 WRITE_SECURE_SETTINGS 声明。BootReceiver exported + debug action 允许其他 app 触发 core start，虽不等于获得 MediaProjection。

要求：permission purpose matrix、最小化、明确 user gesture、持续可见状态、撤销/恢复、审计和 store-policy review。声明 backup/data extraction policy，避免 token/config 被设备备份。

### Native memory — High/Critical / E1

- ImageReader plane DirectBuffer pointer 被 Rust 保存后，Kotlin `Image.use` 立即关闭，存在 use-after-release 路径。
- `static mut PIXEL_SIZE*` 跨 JNI/capture/video threads 读写，存在 Rust data race/UB。
- screenshot shared buffer、scale factor 和 MainService replacement GlobalRef 也有竞态/生命周期风险。

要求：JNI callback 内复制到 Rust-owned buffer、移除 unsynchronized mutable globals、建立明确 state/lock/atomic contract，并用 CheckJNI/sanitizer/real-device matrix 验证。

### ADB 与 Voice — High / E1

- 历史 Local ADB UI/shell/pm grant 路径已在 T009 删除；不代表既有设备的配对、系统设置或历史授权已撤销。
- 新 localadb 接受本机页面主动输入的任意 shell，不带命令 allowlist、二次批准或持久审计。RSA 身份以 AndroidKeyStore AES-GCM 包装后写 noBackupFilesDir，进程内仍有解密 key；disconnect 不撤权/清零身份。配对码不落盘，不记录命令/异常敏感 payload；20 秒 watchdog/64 KiB 上限降低阻塞和输出风险，但关闭 stream 不回滚系统副作用。
- T004新增专用Misc.remote_adb/独立JNI；T006将误用的手机keyboard gate改为authorized普通会话，status可读，操作另拒绝PC disable_keyboard只读模式。ADB不依赖Accessibility，原输入/terminal处理不改。回执只返回origin，断线/PC切只读取消owner请求；任务尚未使用transport时的扫描失败/取消保留已有连接。efb2599移除二维码并拒绝旧serviceName及其他未知业务参数。当前PC显式刷新与按钮主题色不改变服务端授权；状态查询失败不放弃在途命令，结果不确定时尽力取消、不重放。完整边界见 [13_REMOTE_ADB.md](13_REMOTE_ADB.md)、ADR-0019及[ADR-0020](../ADR/0020-adb-code-pairing-and-explicit-refresh.md)。既有认证问题、SPAKE2未审计、hash/NOTICE/ROM/ABI验证仍未解决。
- ZEGO token client credential 可提取；Android incoming call 自动接受，取消/返回也进入接受语义，缺少明确拒绝。

aca7446的Shell栏三键经现有ADB shell执行固定keyevent 4/3/187，点击前查询，不依赖Accessibility。2026-10-14新增[ADB投屏/触摸合同](14_ADB_MIRROR.md)：字段41仅已认证普通会话可订阅，start/stop/touch另须非view-only；普通指针ADB分流同样检查权限，切只读释放owner手势。ADB可用时互斥接管触摸，无ADB才回到原无障碍。ADB采集仅显式启动，不请求MediaProjection；UI状态不是授权。server资产固定hash、动作参数有界、无peer启动参数或文件路径；原传输策略不降级，签名和ROM注入权限仍需正式证据。

要求：voice仍须明确接受、麦克风可见。ADB的T004设计沿用已有远程控制授权与通用shell语义，未增加shell命令白名单/逐条批准/持久审计；专用方法白名单以及Shell栏的三个固定按钮都不限制命令弹窗的通用shell能力。新增权限面、取消和全局撤销见ADR-0018；不能把此前候选约束描述为已实现。

## 8. Update、Plugin 与 Supply Chain

### Update — Critical / E1

Flutter update path 接受 URL，下载后执行 EXE/MSI，未见强制 signature/hash/publisher/host allowlist。旧 Rust updater 主要以 size 判断完成并可能提权启动。

要求：固定受信 host、HTTPS、manifest signature、artifact hash、Authenticode/平台签名、最大 size、唯一临时文件、原子替换、downgrade prevention 和 rollback。任何 verification failure 都 hard fail。

### Plugin archive — High conditional / E1

Plugin ZIP 解压使用 archive-provided name 拼接 target path，未见 `enclosed_name()` 等 containment check，存在 zip-slip path。当前 plugin source/feature 可能 dormant，但一旦启用就是高风险 sink。

要求：canonical containment、禁止 absolute/parent/symlink escape、文件数/大小上限、签名 manifest、隔离执行和最小 capability。

### Dependencies/artifacts — High / E1

- 多个 Cargo Git dependency 未在 manifest 固定 `rev`；lockfile 只固定当前 snapshot。
- Gradle/Maven、vcpkg、Python 和 Actions 存在 mutable source/online download。
- 旧 libadb.so 已退役并排除打包；Windows driver/helper/DLL 仍缺统一 source revision/hash/license registry。
- 未见完整 SBOM、NOTICE、binary provenance。

目标：建立 `THIRD_PARTY_ARTIFACTS.lock`/等价清单，记录 URL label、version、source commit、SHA-256、signature/publisher、license、owner；构建使用 locked/verified dependency。

## 9. Windows Security Boundary

- Privacy topmost path 会将 `WindowInjection.dll` 注入其他进程，当前只检查文件存在。
- Virtual display dylib 按裸库名加载，存在 search-order risk。
- T005后的PC `build.cmd` 不再从cache下载/复制device installer、Amyuni/usbmmidd/print driver或注入DLL；仅压缩本次Release产物。运行时代码及其他历史发布路径的外部组件provenance/hash/signature缺口仍存在，不能据此标为已解决。
- 某些 privacy modes 在 hook/capture verification 失败时可能 fail-open。
- `build.cmd` 未见 Windows Authenticode signing stage。

要求：

- 安装目录和 DLL search 使用固定绝对路径/安全 loader flag。
- 验证 Authenticode publisher、certificate chain、timestamp 和 pinned hash。
- privacy 任一 hook/window/capture protection 失败都向 UI 返回真实失败并恢复安全状态。
- portable directory 不作为高权限进程加载任意 DLL 的信任根。
- EXE/MSI/DLL/driver 均进入签名与 provenance gate。

## 10. CI/CD 与 Release

2026-10-13 T001 已删除旧 12 个 workflow 和失效的 submodule Dependabot 编排，新增唯一手动 `build-clients.yml`：direct Actions 固定 full commit SHA、`contents: read`、checkout 不保留凭据、不接收任意命令输入、无自动 commit/push 或 Release/tag/store。Android 临时测试 key 不上传/缓存，Windows unsigned；只交付 Actions 测试构建 artifacts，14 天保留。

这关闭了旧 workflow 中的上游发布目标、广权限和自动 Git 写路径，但不等于完整供应链/发布风险关闭：hosted image、JDK/MSVC patch、未完全锁定的依赖和部分构建期下载仍需实际 provenance/SBOM；tracked Flutter lock 与 ZEGO 声明仍漂移。测试签名不能作为生产身份，临时 key 每次变化；runner 执行/安装验证 NOT_RUN。SEC-014 的旧编排部分静态整改，其余 dependency/external 控制继续待验证。

发布 gate：

- OpenWorld-only workflow，默认 `contents: read`。
- third-party Actions 固定 full commit SHA。
- untrusted PR、build、sign、publish job 隔离。
- GitHub Environment 人工审批和受保护 signing secret。
- 缺 version/name/package/SO/DLL/deep-link 一致性、SBOM、hash、signature 或正式测试时 hard fail。
- 禁止自动 commit/push；发布动作需要独立用户授权。

## 11. Risk Register

| ID | Severity | Evidence | Finding | Current disposition |
|---|---|---|---|---|
| SEC-001 | Critical | confirmed exposure | public/history credential literals | open incident；待 owner rotation |
| SEC-002 | Critical | E1 | shared fixed remote password + ineffective setter | release blocker |
| SEC-003 | Critical | E1 | peer secure handshake fail-open | protocol review/negative test |
| SEC-004 | Critical | E1 | same key/nonce sequence in both directions | crypto redesign/review |
| SEC-005 | Critical | E1 | ZEGO token over HTTP, API/sync transport review | HTTPS/auth migration |
| SEC-006 | Critical | E1 | unauthenticated heartbeat control/config | fail-closed control auth |
| SEC-007 | Critical | E1 | Android config deep-link trust rewrite | disable/harden + consent |
| SEC-008 | Critical | E1 | unverified update execution | suspend until signed manifest |
| SEC-009 | High | E1 conditional | plugin archive traversal | block enable/install |
| SEC-010 | High/Critical | E1 | Android DirectBuffer lifetime/static mut UB | ownership fix + sanitizer |
| SEC-011 | High | E1 | endpoint input permission/UI-only gates | server enforcement |
| SEC-012 | High | E1 | ZEGO static client auth/auto-accept | consent/token redesign |
| SEC-013 | High/Critical | E1 | Windows unverified DLL/driver/injection + unsigned release | signed provenance gate |
| SEC-014 | High | E1 | mutable CI/dependencies/auto push | isolate/harden workflows |
| SEC-015 | High | E1 | weak local token/password protection | platform secure storage |
| SEC-016 | High | E1 | developer/account gate bypasses | remove from production boundary |

Severity reflects static path and impact; except SEC-001, exploit success was not dynamically proven in this takeover.

## 12. Positive Controls

- OpenWorld controller does enforce relay-only and rejects explicit direct entry.
- Endpoint still retains password/click/2FA/trusted-device authentication code.
- HTTP client did not show an explicit disable-TLS-verification option.
- Android AccessibilityService is not exported; MediaProjection permission remains system-mediated.
- Legacy ADB pairing/runner remains retired (T009). The isolated local client and dedicated PC requests share the Android-owned state; aca7446 adds the Shell sidebar using existing ADB shell commands (13_REMOTE_ADB.md), with no mirroring integration. V0 only.
- Workflows are manual-triggered today and repository has no GitHub Release observed at takeover time.

These controls reduce some paths but do not close the P0/P1 findings.

## 13. Security Change Rules

- Start with trust boundary and untrusted-source → privileged-sink trace.
- Auth, crypto, config, update and permission failures default fail-closed.
- UI visibility, obfuscation, developer password and connection state are not authorization.
- Every high-privilege action needs current actor, scope, consent, audit, revoke and recovery.
- Secrets never enter client binaries, source, docs, scripts, logs or Git history.
- Unsafe memory requires explicit ownership/threading proof and dynamic diagnostics.
- Download/plugin/update/driver requires fixed provenance, signature/hash, containment and bounds.
- Release requires signed artifacts, SBOM, source provenance and rollback.
- Any production/security action needs explicit authority and isolated verification.

## 14. Security Verification Needs

Formal isolated verification must cover:

- signed-key missing/invalid/mismatch and secure handshake fail-closed。
- directional secretbox key/nonce uniqueness and counter rollover。
- HTTP→HTTPS migration, MITM resistance and authenticated heartbeat/config。
- deep-link hostile source, config/key rewrite, URI redaction and user consent。
- Android input permission off, DirectBuffer lifetime, data races and service replacement。
- T009 旧 ADB 页/通道/打包排除验证，AND-09—13 新本机配对、shell、身份与取消验证；历史设备授权不自动撤销。
- ZEGO explicit accept/reject, token scope/TTL/rate limit and microphone consent。
- update wrong host/hash/signature/publisher/downgrade and atomic rollback。
- plugin absolute/parent/symlink/oversize archive cases。
- Windows DLL search/signature/driver/privacy failure recovery。
- CI permissions, immutable actions, secret boundaries, SBOM and artifact signing。

具体项目构建命令、环境、目录和矩阵见 `09_DEBUG_SYSTEM.md`《编译验证需求》。本轮未执行上述动态验证。

## 15. 外部与合规缺口

- hbbs/hbbr production version/config/key/log 不在仓库。
- product backend、DB、tenant ACL、token revoke、audit、backup 不在仓库。
- ZEGO broker 缺独立、可审计工程。
- upstream RustDesk fork point 未记录，影响 CVE/diff/license traceability。
- AGPL-3.0 distribution、Corresponding Source、network-use 和 third-party notices 需专业法律意见；本文不是法律建议。
- OpenWorld 自有 security contact、incident SLA、disclosure policy、SBOM/NOTICE 尚未建立。

这些资产补齐前，安全接管只能覆盖本仓库端点源码，不能宣称全系统安全闭环。

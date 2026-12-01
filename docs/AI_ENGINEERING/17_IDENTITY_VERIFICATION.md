# 会话身份验证码 / Identity Verification

2026-12-01 / T-2026-12-01-001，源码已随[T002](../tasks/T-2026-12-01-002-identity-verification-build.md)提交推送test/51c3269；23:21:41 Asia/Tokyo单次Both/常规编译HTTP204，按要求不监控、结果unknown。`verified`仅指源码链路；正式编译、界面与设备行为`verification-required`。依据[ADR-0031](../ADR/0031-session-identity-code.md)，不等于登录认证或系统身份凭证。

## 1. 产品行为

PC 普通 Android 远控会话菜单“验证身份 → 一键验证身份”打开“验证码收集 · 验证身份”，并请求手机显示应用内全屏页面。标题为“验证身份”，副标题为“请输入验证码，以验证身份。”；X、六个浅灰格、底部 0—9/删除键按用户参考图实现，另有“开放世界 · 应用身份验证”和发送给协助者的说明。

手机输入双方提前约定的本次六位 ASCII 数字，保留前导零；六格显示圆点，满六位只发送一次并关闭清空。PC 展示六位明文供人工核对，不自动比较、不改变任何权限或发起后续动作。双方都能取消；PC 菜单和收集窗口均提供“关闭身份验证”。关闭窗口会取消尚未完成的请求并销毁本地结果。

这不是付款、银行、短信、账号密码输入页，也不读取其他 App 的验证码。既有已授权远控可输入/操控手机，因此人工比对不能证明输入者的物理身份；本功能不被用作安全权限提升门。

## 2. 调用链与所有权

`remote_toolbar.dart` → `identity_verification_dialog.dart` → 既有 FRB `sessionGetCommon(key=identity_verification)` → `src/identity_verification.rs::pc::controller` → `Misc.identity_verification` → `server/connection.rs` 已认证 dispatcher → `android::dispatch` → `IdentityVerificationNative` / `IdentityVerificationManager` → `IdentityVerificationActivity` → JNI `report` → 原连接 `Sender` → `client/io_loop.rs` → 对应 PC dialog poll。

- 本模块与 ADB 激活、无线调试、Shell、MediaProjection、账号和键盘实现分离；不改变它们的授权或生命周期。
- Rust 持有 Application manager 的进程期 `GlobalRef`，从 Java 自己的 ClassLoader 注册。工作线程 attach JNI 后仅 enqueue 主 Looper，退出 local frame 清理局部引用；不把 Activity、JNIEnv 或借用字符串保存到线程外。
- Android manager 的 token、弱 Activity 引用、watchdog 只在主线程访问。每台手机全局一个 lease；Activity 非 exported、Intent 用当前 Context+类引用，不拼安装包名。JNI namespace 仍是构建类名，不能把任意改 Java/JNI 类名工具视为自动兼容。
- `pkg2230.rs` 生效 / `ffi.rs` compatibility 均已核对：不增加 capture/service 命令；独立桥与原 ADB 桥一样位于 root native library。
- PC 表按 UI `SessionID` 存储，回执同时匹配随机 id 和 `Arc::ptr_eq(session.sender)`，不按 peer 文本广播。第二个窗口不能接管既有 entry。dialog 自有 timer，与工具栏自动隐藏无关。

## 3. Wire v1

新增 `Misc` oneof **43 / string identity_verification**；1—42 不变，43 永不复用。JSON 最大 UTF-8 1024 bytes，未知 version/action、无效 UUID、非六位 ASCII code 均拒绝。

| 方向 | 字段 | 语义 |
|---|---|---|
| PC → Android | `v=1, kind=request, id=<UUID>, action=start/cancel` | 显式请求或关闭；不发送预期验证码 |
| Android → PC | `v=1, kind=reply, id, state` | 真实进展或终态 |
| Android → PC | `state=submitted, code=<6位数字字符串>` | 只在提交时携带结果；不转数字，保留前导零 |

状态：`waiting_app`（等待手机前台/实际弹出）、`presented`（Activity onResume）、`submitted`、`cancelled`、`timeout`、`denied`、`busy`、`unavailable`、`unsupported`、`closed`、`offline`。PC 本地初态 `requesting`。

已认证普通会话且非 view-only、未被开发者画面策略暂停，才可 start；不依赖 Android 无障碍 keyboard availability。cancel 允许已丧失控制权的请求所有者关闭自己的匹配 id，不影响其他 PC。撤销 view-only 控制权时立即撤销 lease，连接 Drop 清理；开发者暂停通过每秒 lease 检查及提交前复核关闭/拒绝。

请求期限120秒；PC 12秒未收到任何模块回执时提示检查连接/更新版本，不假报已弹出。手机即使无 PC poll 也由 watchdog 关闭；发送前 Rust 再核 deadline。PC 最终状态不能被迟到回执覆盖；code 从 Rust 表只向拥有窗口 transfer 一次，dialog 继续 poll 以在断线/关闭/从请求起5分钟到期时清除。码不落盘、不写日志/配置/聊天/剪贴板。关闭/断线为内存引用清理，不宣称 JVM/Dart 字符串物理清零。

## 4. Android 页面与后台限制

使用独立常规 Activity；`FLAG_SECURE` 限制系统截图/录屏，最近任务不保存此页面；输入不进入 savedInstanceState、IME、自动填充或可编辑节点。小屏/横屏解释区可滚动，X 与键盘固定。Home/切离导致 onStop 时取消，旋转 configChanges 保留当前页面而不重复提交；异常 Activity 销毁取消，进程死亡由连接断开/超时收敛。

先按平台规则尝试 `startActivity`，绝不以后台 service 成功返回代替 `presented`。系统拒绝后台弹出时维持 waiting_app，并仅在本应用真正 resumed 时重试，沿用原 deadline；PC 提示“请在手机打开开放世界”。不新增 overlay、锁屏绕过或权限请求，不借用系统/支付页面。组件缺失返回 unavailable。

官方平台依据：[后台 Activity 限制](https://developer.android.com/guide/components/activities/secure-bal)、[FLAG_SECURE](https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SECURE)。这不是 OEM 实测证据。安全页期间投屏可能变黑，关闭后由原采集链继续；不重建录屏权限。

## 5. 兼容、验证与回滚

- 新 PC / 新 Android：完整流程需配套正式构建验证。
- 新 PC / 旧 Android：旧 protobuf 忽略43；12秒无响应显示 unsupported，不触发聊天/ADB/输入 fallback。
- 旧 PC / 新 Android：未发送43则完全不显示；非 Android 新端显式 unsupported。
- Package-only APK 改名：Intent 由当前 Context 绑定真实安装包、Activity class 来源于编译类；需要成品改包工具真机验证，重写类/JNI namespace 非保证范围。
- 无新依赖、外部服务、资源下载、数据迁移或版本修改；protobuf 在正式 `libs/hbb_common/build.rs` 生成，FRB 签名不变。
- 回滚本批源码入口/新增模块/Manifest/keep 可停用；不能把43给其他功能。没有服务器迁移或凭据操作。

V0：差异、词法配对、Manifest/XML、独立字段、JNI双向声明、局部import、owner/权限/期限及数据去向审查。V1—V4 NOT_RUN；[TEST_MATRIX IDV-01—08](../../TEST_MATRIX.md) 覆盖真实运行。正式验证需求见 [任务](../tasks/T-2026-12-01-001-identity-verification.md)。

# ADR-0031：应用自有的会话验证码与人工核对

2026-12-02补充 / [T007](../tasks/T-2026-12-02-007-identity-panel-timeout.md)：按用户要求PC六格下删除长说明，仅保留“5分钟内输入”；实际输入期限120→300秒，由两端共享Rust常量约束。entry清理deadline独立于请求since，有效submitted后结果最多展示300秒，避免最后时刻提交立即被原清理规则移除；关闭/断线优先清除，废弃entry后续调用时600秒清理且上限32条。协议/签名/权限不变，混装旧端仍可能120秒结束，完整期限需双端更新；覆盖下方原120秒及从请求起5分钟清码描述。运行IDV-16待验。

2026-12-02补充 / [T005](../tasks/T-2026-12-02-005-identity-page-spacing.md)：按用户明确要求移除框下应用名、双方约定提示和发送说明三行；副标题/六格下移24dp。历史“明确显示开放世界及发送说明”不再描述当前UI；其余请求隔离、人工核对、无持久化/自动提权保持，协议与生命周期未改。源码/V0，正式视觉验收待IDV-15。

2026-12-02补充 / [T003](../tasks/T-2026-12-02-003-identity-capture-visible.md)：按用户明确要求，本应用验证页不再设置FLAG_SECURE，以便已有投屏显示验证页面。圆点遮盖、非exported、请求隔离、临时内存与手动核对保持；页面可截图/录屏、点击位置可被观察，不作为抗旁观或强身份认证。仅窗口标志变更，无协议/数据迁移，设备效果需IDV-14核验。

- Date：2026-12-01 Asia/Tokyo
- Status：accepted for implementation；源码/V0，运行验证待证
- Decision：D-039
- Task：[T-2026-12-01-001](../tasks/T-2026-12-01-001-identity-verification.md)

2026-12-02补充 / [T001](../tasks/T-2026-12-02-001-identity-launch-panel.md)：用户明确三种拉起方式，ADB侧按钮已澄清使用ADB。收集UI归RemotePage、深色非模态侧面板；Misc43升级JSON v2并强制launchMode，兼容旧PC v1 normal，新PC对旧App不静默降级。normal独立；accessibility使用已有运行服务；adb使用已有激活Binder服务、当前PackageManager组件/完整UID/user与固定quoted命令，通过随机lease token回到非exported验证页。无新权限、配对、全局ADB生命周期改变或锁屏绕过。真实onResume才presented；失败/无能力/10秒未显示明确回执。以下v1/不依赖ADB为原始决定，当前显式ADB启动依赖仅限本段。

## Context

用户要求 PC 显式请求手机显示六位数字页，输入双方约定的验证码并自动回传，PC 人工决定是否继续。这个步骤需要独立请求生命周期，不能与 ADB 配对、远控登录密码、系统或支付身份混用。

## Decision

使用专用 `Misc.identity_verification = 43` / JSON v1；沿用已认证会话传输，正常可控会话才能发起。Android 非 exported Activity 明确显示开放世界及发送说明，单设备单 lease，owner+随机 UUID 关联；不引入 ADB/系统权限、第三方凭据采集或自动授权。

App 满六位即一次发送并关闭；PC 只在发起 UI session 临时显示，人工核对。取消、断线、120秒输入期限、只读撤销和策略暂停均收敛，关闭/断线清理结果；不保存码到任何历史/日志/剪贴板。后台显示服从 Android 限制，必要时由用户将 App 置前台；不绕过锁屏。

## Consequences / Alternatives

独立协议可明确处理 busy/timeout/旧版本，避免误用 Chat/ADB字段。常规 Activity 在受限后台不能保证立即弹出；保留 waiting_app 并提示真实操作。不选跨应用覆盖层或系统支付仿制界面。

短码的人工比较不提供可抗伪造的物理身份认证：已获远控权的一方仍有输入/ADB能力；本功能不被任何授权路径视为强认证成功。未来若要真正身份凭证/不可远程注入的校验，应另立签发、认证和撤销合同。

## Verification / Rollback

源码合同见 [17_IDENTITY_VERIFICATION](../AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)。IDV-01—13双端/负例/OEM待验；本轮不编译、不监控。回滚本次v2/侧栏增量可恢复v1；43永不复用，无数据迁移。沿用ADR-0028权限暂停策略与ADR-0030的ADB独立性，不替换二者。

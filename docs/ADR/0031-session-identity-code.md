# ADR-0031：应用自有的会话验证码与人工核对

- Date：2026-12-01 Asia/Tokyo
- Status：accepted for implementation；源码/V0，运行验证待证
- Decision：D-039
- Task：[T-2026-12-01-001](../tasks/T-2026-12-01-001-identity-verification.md)

## Context

用户要求 PC 显式请求手机显示六位数字页，输入双方约定的验证码并自动回传，PC 人工决定是否继续。这个步骤需要独立请求生命周期，不能与 ADB 配对、远控登录密码、系统或支付身份混用。

## Decision

使用专用 `Misc.identity_verification = 43` / JSON v1；沿用已认证会话传输，正常可控会话才能发起。Android 非 exported Activity 明确显示开放世界及发送说明，单设备单 lease，owner+随机 UUID 关联；不引入 ADB/系统权限、第三方凭据采集或自动授权。

App 满六位即一次发送并关闭；PC 只在发起 UI session 临时显示，人工核对。取消、断线、120秒输入期限、只读撤销和策略暂停均收敛，关闭/断线清理结果；不保存码到任何历史/日志/剪贴板。后台显示服从 Android 限制，必要时由用户将 App 置前台；不绕过锁屏。

## Consequences / Alternatives

独立协议可明确处理 busy/timeout/旧版本，避免误用 Chat/ADB字段。常规 Activity 在受限后台不能保证立即弹出；保留 waiting_app 并提示真实操作。不选跨应用覆盖层或系统支付仿制界面。

短码的人工比较不提供可抗伪造的物理身份认证：已获远控权的一方仍有输入/ADB能力；本功能不被任何授权路径视为强认证成功。未来若要真正身份凭证/不可远程注入的校验，应另立签发、认证和撤销合同。

## Verification / Rollback

源码合同见 [17_IDENTITY_VERIFICATION](../AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)。IDV-01—08 双端/负例/OEM待验；本轮不编译、不监控。回滚入口及实现即可停止，无数据迁移；43永不复用。沿用ADR-0028权限暂停策略与ADR-0030的ADB独立性，不替换二者。

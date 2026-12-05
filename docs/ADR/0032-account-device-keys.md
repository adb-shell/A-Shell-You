# ADR-0032：产品账号设备密钥与有限在线租约

2026-12-06 / T006当前决定：用户选择首次也免激活码、账号密码登录自动绑定。密码与设备证明通过后在账号事务锁内登记空名额；旧无指纹绑定原行补齐，已有指纹拒绝不同key替换。首个正确密码持有人可能先占名额，这是取消管理员预先指定原机的明确取舍。客户端移除指纹/激活码表单、后台移除签发入口，旧码字段忽略，旧码表不删除；数量/会话/心跳/封禁与T005软件KSP保持。本段替代下方历史的管理员激活要求。[任务](../tasks/T-2026-12-05-006-password-device-enrollment.md)。

2026-12-05 T005补充（替代下文历史的TPM必需条件）：用户明确要求无TPM电脑/服务器兼容。新身份使用Microsoft Software Key Storage Provider、RSA2048、Export Policy=0；旧平台KSP密钥存在时复用原指纹，之后固定provider与指纹，密钥丢失/损坏不静默重建或切换。按API origin分离、跨进程锁及原子pin写入；账号/数据库/协议/管理员激活与有限租约保持。新机制仍要求受支持Windows、可写用户配置/CNG存储和可信HTTPS。软件保护不能阻止完整用户环境/系统克隆或被控制OS签名代理；不将正常CNG接口禁止导出等同硬件隔离。见[T005](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。以下为T002历史决定。

2026-12-05 / accepted for implementation / D-040。用户明确批准 Windows 认证心跳、设备密钥、并发限额、封禁与 test 构建发布。

UUID/IP 都可脚本伪造，旧无认证心跳不能证明账号会话。采用管理员批准指纹的一次性激活、Windows TPM 非导出 RSA 密钥、一次性挑战签名每个设备 API 请求、数据库账号锁和会话撤销；HTTPS 保护凭据和服务器响应。保留既有账号和设备记录，首次升级需要激活。

MaxDevices 同时限制绑定与设备会话；90秒认证活动窗口用于检测异常超额，超额在事务内封禁并审计；普通拒绝不封禁。Windows 原生60秒租约与1秒看门狗关闭旧会话，所有 Client::start 入口与重连均需租约。详情见 [认证合同](../AI_ENGINEERING/18_ACCOUNT_DEVICE_SECURITY.md)。

拒绝继续依赖 UUID/IP、先到先绑定、无期限离线授权及可导出软件私钥方案。代价是需要 TPM/HTTPS、管理员迁移和网络可用性；没有硬件 attestation，不能声称阻止被控制 OS、签名代理或任意修改的 peer 实现。全链路强制产品账号需要额外 hbbs/被控端授权协议，此次未实现。

API SQLite/WEB 构建验证通过；Windows CI、两台 TPM PC 与 MySQL/PostgreSQL 并发证据按 [任务](../tasks/T-2026-12-05-002-account-device-security.md)补回执。可通过一致数据库备份和旧镜像回滚，但旧代码不识别新封禁语义。

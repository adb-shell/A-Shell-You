# 产品账号设备认证与在线限制

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。新设备无TPM实测通过；[任务/下载/摘要](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005当前源码：Windows新身份不依赖TPM，使用软件KSP；旧TPM身份保留。签名协议/激活/心跳/数据库不变；本轮Windows构建与隔离真实DLL验证待回执，见[T005](../tasks/T-2026-12-05-005-windows-key-compatibility.md)。下面旧构建结论不覆盖本次修改。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。Windows密钥/租约仅Windows启用；Android匿名heartbeat/sysinfo不占认证账号在线名额，Android账号登录未适配新签名合同。[任务/下载/摘要](../tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 / T002；实现分别位于 A-Shell-You、A-Shell-You-API、A-Shell-You-API-WEB 的 test 分支。

## 认证合同

Windows新设备使用Microsoft Software Key Storage Provider创建用户范围RSA-2048持久密钥，明确Export Policy=0；正常CNG接口不允许导出私钥。升级先查找同名Microsoft Platform Crypto Provider旧密钥，存在则保留；新设备不创建TPM密钥。每个API origin独立身份，密钥名OpenWorld.ApiDevice.v1.<origin SHA256>保持。配置目录device-keys保存provider/公钥指纹，不保存私钥；跨进程独占文件锁覆盖创建和原子pin提交。pin存在后只打开原provider，缺失/损坏/指纹改变均拒绝，不自动换钥、解绑或回退。无pin迁移时仅已知硬件不可用和不存在可进入软件路径，权限/未知错误拒绝。

管理员在用户管理输入PC登录窗口的64位SHA-256指纹，生成仅适用于该账号和指纹的10分钟一次性激活码。首次升级、解绑后重新绑定均需激活；已有账号、绑定ID、UUID和首次登录时间保留。已绑定不同密钥即使UUID/IP相同也拒绝登录。Windows用户/系统重装不能视为旧设备自动恢复；原密钥不可读须恢复原用户/硬件环境或由管理员明确重激活。既有可用TPM绑定升级无需重绑，无法恢复的旧私钥不能凭UUID迁移。

GET /api/session/challenge 返回 60 秒一次性随机挑战。设备登录、OIDC 和全部设备认证 API 请求带 X-OpenWorld-Proof，内容为 base64url(JSON{challenge,public_key,signature})。public_key 为 BCRYPT_RSAPUBLIC_BLOB；签名为 RSA PKCS#1 v1.5 / SHA-256，输入六行：OpenWorld-Device-v1、challenge、HTTP METHOD、含查询串的 request URI、原始 body SHA-256 hex、原始 bearer token SHA-256 hex。无结尾换行；摘要小写十六进制；base64url 无 padding。挑战由数据库原子消费，跨实例不重放。

设备令牌与 UUID、设备 ID、key fingerprint 绑定。每次认证先锁账号，再重读令牌、启用/封禁状态和有效设备绑定；不依赖 JWT 自包含有效期。旧的无密钥设备令牌被拒绝；后台管理令牌独立，不可调用设备 API。管理员账号同样遵守显式设置的设备上限。

## 并发、在线与封禁

登录、解绑、绑定增删和配额变更共用数据库账号锁（SQLite 先取得写锁，MySQL/PostgreSQL 取得行写锁）。同 UUID 或同密钥重登录撤销旧会话；绑定数和存续设备令牌数均不得超过 MaxDevices。减少配额需先解绑超额绑定，并撤销设备会话，避免把合法管理操作误认作滥用。

POST /api/session/heartbeat 每 20 秒一次并携带令牌和设备签名。有效认证请求刷新 LastSeenAt；90 秒内的有效设备会话作为在线数。超过 MaxDevices 时，在同一事务写入封禁记录、封禁账号并删除所有令牌/待激活码；返回失败不得回滚封禁。只统计成功认证的会话，不因错误密码、拒绝的伪造请求或已撤销令牌而封禁受害账号。

Windows 用 native Instant 维护 60 秒认证租约；1 秒看门狗关闭失效的现有远控会话，新增/重连也检查租约。收到 401 撤销本地状态并关闭子窗口。断网不会无限延长租约。服务端撤销即时生效；客户端收到拒绝或本地租约到期后停止，不能声称跨网络瞬时断线。

账号 Email 沿用 OpenWorld YYYYMMDDHHmm[@legacy-uuid] 合同，API 按服务器 TZ 检查到期和旧 UUID 限制；部署时应使 TZ 与管理员设置日期一致。后台账号管理不受该设备授权日期字段限制。

封禁列表保留原因、来源、上限、在线数量、会话 ID 和封禁/解禁时间。用户管理和封禁列表提供封禁/解禁；解禁不恢复旧令牌，不删除历史。普通用户编辑/启用操作不能消除封禁。

## 部署与安全边界

必须具备受信任证书的HTTPS API、受支持Windows及可用的用户CNG/配置存储；新设备不要求TPM。已有TPM密钥仍需原硬件可用。客户端/API/WEB需遵守同一设备认证合同。Windows拒绝明文HTTP；ANDROID/PC_1已配置HTTPS默认443，PC_2真实地址仍待配置。后台也应通过HTTPS管理激活码。T004已完成HTTPS双端构建，T005只重编译Windows；不能据源码地址推断生产已部署。

发布前备份数据库及配置，停旧 API 容器后使用原有数据/配置卷启动新镜像。迁移增加字段/表，不清空账号绑定。回滚需恢复一致数据库备份并使用旧镜像 digest；旧代码不理解新增安全状态，不保证继续执行封禁。

设备密钥保护不等于远程硬件证明：API验证管理员批准的公钥，不验证TPM attestation。软件KSP禁止正常接口导出私钥，但不抵抗完整用户环境/系统克隆、受控OS或签名代理。管理员必须从指定电脑可信取得指纹。定制客户端和直接修改hbbs/peer客户端不属于此HTTP API能单独彻底阻止的攻击；全链路强制账号还需hbbs/hbbr/被控端执行服务器签发的会话授权，本次不改变该协议。

## 验证

API service 回归包含并发最后名额、同 UUID 会话替换、解绑与登录竞态、事务回滚、克隆 UUID/IP 不同密钥、窃取 bearer、一次性激活和签名重放、1/2 上限超额封禁提交、解禁审计、后台身份边界、到期和密码重置。SQLite 执行通过；MySQL/PostgreSQL 真实并发、两台 TPM PC、代理、睡眠恢复和窗口生命周期仍需实机验证。WEB 生产构建通过；Windows/GitHub Docker 构建回执见任务。

参考：[Microsoft TPM 说明](https://learn.microsoft.com/en-us/windows/security/hardware-security/tpm/how-windows-uses-the-tpm)、[NCryptSignHash](https://learn.microsoft.com/windows/win32/api/ncrypt/nf-ncrypt-ncryptsignhash)。

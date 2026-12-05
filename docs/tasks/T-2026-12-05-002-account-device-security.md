# T-2026-12-05-002-account-device-security：账号设备认证、在线限制与封禁管理

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)。2026-12-05 Asia/Tokyo；verifying / T6。Requester/Product Owner：用户；Principal/Domain/Security/Release：Codex，同一执行者按 master、API、Rust、Flutter、Security、Release skills 实施与复核；无子 agent。Risk high；目标 V2 构建与 V3 设备验收，V3 尚待真实 TPM PC。

## T0 Authority / Baseline

用户明确允许 Windows 认证心跳与设备密钥，要求修复并发/解绑绕过、封禁菜单和按钮，提交推送并编译 Windows、API 发布 Docker Hub；最新限定全部 test。此轮授权覆盖必要的本地隔离测试、依赖工具、Git 提交推送及 CI 构建/结果检查/修复重编译。只操作 test，不合 main，不改版本、不生产部署、不操作生产数据库和设备，不更换凭据。沿用工作流测试签名，不生产签名。旧任务不监控限制不覆盖这次新发布任务。

起点 client test cebc261、API test 7ebe0a3（领先 origin/test 两提交）、WEB test 4d14e10（领先一提交）。main 分别 7f96e74、e3ee25a、4d14e10。API 已有第一步修复的未提交文件纳入本次；API/WEB 的既有已跟踪删除保全并排除提交。隔离快照从 HEAD 加本次修改构建，避免恢复或提交用户删除。Baseline29 是历史参考，实际以当前 HEAD 为准；无新产品版本。STATE/WORK-20261205-002-r1 / CE-20261205-T002-01；新决定 D-040。

## T1 Requirements / Acceptance

同一账号 MaxDevices 同时限制绑定与在线，解绑撤销旧会话；相同 UUID/IP 不能跨密钥冒用。自动封禁须提交并审计，后台可封禁/解禁；现有账号/绑定数据保留。 Windows 离线或被撤销不能继续无限使用。全部源码、构建来自 test，API 镜像目标 tunneluser/tunnel-api:latest。

## T2 Impact / Compatibility

Rust 新 TPM FFI 与租约看门狗；Flutter 登录/HTTP/用户状态/窗口关闭；API Go 数据库锁、签名挑战、账号授权、OIDC、迁移；WEB Vue 菜单与激活操作；发布工作流从 WEB test/SHA 构建。没有 Android、protobuf、FRB 签名和版本变更。新 C ABI 手动 FFI 不需要重新生成 FRB。外部资产为两个已关联 API/WEB 仓库及现有 GitHub Actions/Docker Hub。

旧无密钥 PC 令牌将拒绝；现有绑定首次升级需要管理员激活，不能自动抢先绑定。TPM 与 HTTPS 是运行条件；源码当前 HTTP 配置未得到新地址，已向用户询问，可先构建，不能宣称已可生产部署。

## T3/T4 Design / Confirmation

完整合同见 [18_ACCOUNT_DEVICE_SECURITY](../AI_ENGINEERING/18_ACCOUNT_DEVICE_SECURITY.md)。采用账号事务锁、一次性请求证明、非导出 TPM 密钥、管理员指定指纹激活、认证在线统计和本机有限租约。无 proof 或异常状态 fail closed；普通拒绝不滥用自动封禁。相比继续使用 UUID/IP，设备密钥不受修改这两个字段影响。远程硬件证明/签名代理和 hbbs 端产品账号强制授权为显式边界，不能承诺任意恶意客户端不可绕过本机校验。

C0/C1/C2 与 C3 Git/test/build/publish 已获本轮明确请求。未授权删除用户改动、强推、生产配置和 Android 构建。HTTPS 地址仍待用户提供。用户无需为既有授权重复确认。

## T5/T6 Verification / Evidence

本地隔离 Windows Go1.23.10 + Zig0.13.0 CGO：go mod tidy；go test ./service ./cmd ./http/... 通过（含并发、密码重置、授权过期、签名重放、封禁与迁移）。Node20.19.5/npm ci/npm run build WEB 通过（仅依赖既有 warning）。官方工具下载校验 SHA256。实际 GitHub 构建和 Docker digest 待补回执；Windows 实机/TPM、睡眠/多窗口、数据库多实例 V3 未执行，不能用源码和编译代替。

### 编译验证需求

Windows：GitHub Build-Clients-BT.yml，ref=test，Platform=Windows，BuildMode=常规编译；沿用 Rust1.75.0/Flutter3.24.5/windows-2022。API：openworld-image.yml，ref=test，web_ref=审核的 WEB test SHA，image_tag=latest，dockerhub_only=true；测试与 API/WEB 构建、镜像推送和最终 digest 校验。失败只在有新证据的修复或基础设施重试后重新构建。

## T7/T8 Rollout / Handoff

任务仍进行中：保留数据卷和配置备份，HTTPS 就绪后协同部署并逐台激活。旧镜像 digest 3c49b925a4bbd1734801bdebe18953ae31509e849bd6ec7ffc38f17f5b5a7f25 仅作既有回滚指针；旧代码不执行新封禁合同。验证矩阵 AUTH-DEVICE-01—06；最终 commit/run/artifact/digest、工作树和 main 不变证据在完成后补交。

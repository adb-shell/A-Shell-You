# T-2026-12-05-002-account-device-security：账号设备认证、在线限制与封禁管理

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)。2026-12-05 Asia/Tokyo；complete / T8（源码、提交与构建发布；生产部署延后）。Requester/Product Owner：用户；Principal/Domain/Security/Release：Codex，同一执行者按 master、API、Rust、Flutter、Security、Release skills 实施与复核；无子 agent。Risk high；目标 V2 构建与 V3 设备验收，V3 尚待真实 TPM PC。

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

本地隔离 Windows Go1.23.10 + Zig0.13.0 CGO：go mod tidy；go test ./service ./cmd ./http/... 通过（含并发、密码重置、授权过期、签名重放、封禁与迁移）。Node20.19.5/npm ci/npm run build WEB 通过（仅依赖既有 warning）。官方工具下载校验 SHA256。GitHub Windows/API 构建及 Docker digest 校验已通过，回执如下；Windows 实机/TPM、睡眠/多窗口、数据库多实例 V3 未执行，不能用源码和编译代替。

### 编译验证需求

Windows：GitHub Build-Clients-BT.yml，ref=test，Platform=Windows，BuildMode=常规编译；沿用 Rust1.75.0/Flutter3.24.5/windows-2022。API：openworld-image.yml，ref=test，web_ref=审核的 WEB test SHA，image_tag=latest，dockerhub_only=true；测试与 API/WEB 构建、镜像推送和最终 digest 校验。失败只在有新证据的修复或基础设施重试后重新构建。

## T7/T8 Rollout / Handoff

本轮源码与构建发布已完成；按用户决定等待 HTTPS 就绪，之后更新客户端地址并重编译、协同部署和逐台激活，保留数据卷并先备份配置/数据库。旧镜像 digest 3c49b925a4bbd1734801bdebe18953ae31509e849bd6ec7ffc38f17f5b5a7f25 仅作既有回滚指针；旧代码不执行新封禁合同。验证矩阵 AUTH-DEVICE-01—06；commit/run/artifact/digest 与 main 不变证据见下方；本批只补交 Markdown，不重复触发编译。

## 首批提交与构建回执

- 用户随后明确选择“先完成源码和构建，配置 HTTPS 后部署”；服务器部署不在本轮动作内。当前 PC 配置仍为 HTTP，提供 HTTPS 地址后须更新配置并重新编译，不能把当前测试包直接用于原 HTTP 环境。
- client test f4ae8cd0cb47f1d6d1179b4314b7dc2c8829af07；API test 61de7c3f44c8e3244d587d30708886b02129a1c9；WEB test ec3fa52929fbcf640b55b113dde1a54de67b6bab，三支均已推送并核对远端同源。
- Windows [run47521444464](https://github.com/adb-shell/A-Shell-You/actions/runs/47521444464)，仅 Windows/常规编译，源码 f4ae8cd；已 SUCCESS（2026-12-05 13:01 UTC / 22:01 Asia/Tokyo），Android 两个 job 均 skipped。
- API [run47521449916](https://github.com/adb-shell/A-Shell-You-API/actions/runs/47521449916) SUCCESS；来源 API61de7c3 + WEBec3fa52，Go 回归、Linux amd64 编译、容器 smoke、Docker Hub 发布及发布后登录页无 Logo 检查全部成功。未创建 GHCR/GitHub Release。
- Docker Hub tunneluser/tunnel-api:latest 摘要 sha256:2d67714ffedd95af137998d7f4bf9063f2c8235679b28a1032070e7d06adcc01；独立匿名 registry GET 返回摘要与内容 SHA256、工作流输出一致。OCI 索引包含 linux/amd64 和构建证明。
- WEB 已用本地隔离 mock API/浏览器验证封禁列表、解禁正确账号、指纹校验及一次性激活码弹窗，无 page error；不连接生产 API。Dart3.5.4 解析新增/改动文件、Rust1.75 rustfmt 解析改动文件通过，正式 Windows 编译成功，产物来源与摘要见下方。

## 最终构建与交付证据

- Windows job145678492757 成功；下载并校验 build-info artifact ZIP SHA256 `88b4fa404f1c9000b49de29bb9e56e82c92e75cc99f6bff8bc2150f829455987`，其中 commit/run 与源提交一致，Rust1.75.0、Flutter3.24.5。签名记录全部 Valid，使用工作流临时自签测试证书，不是生产受信任签名。
- [Windows EXE](https://github.com/adb-shell/A-Shell-You/actions/runs/47521444464/artifacts/15933548912)：SHA256 `74c7eba33b18b0257f0c9da9fbe5b4e007600ddc12af233180a8963fa542f6ed`。
- [Windows ZIP](https://github.com/adb-shell/A-Shell-You/actions/runs/47521444464/artifacts/15933503758)：SHA256 `05f86dd6857cf6b29052338566a4a57202152f61bea4d42e804ff97f86166ac1`。
- [build-info](https://github.com/adb-shell/A-Shell-You/actions/runs/47521444464/artifacts/15933624061)：含 SHA256SUMS、签名记录、lock 与工具版本；产物保留至 2026-12-19。EXE/ZIP 哈希按 CI provenance 与上传 artifact digest 交叉核验，未在真实 PC 上运行安装。
- 三仓库 HEAD/origin/test 已核对一致；client 仅本批 Markdown 回执变化，API 11 项与 WEB 9 项既有删除保持未暂存，未丢弃或提交。三个 main 的本地及远端仍分别为 `7f96e7447266beab49db4ad0e5f40dfff8ad3ee0`、`e3ee25a8b630e2146e4cc8401ea9ddcb201f64e4`、`4d14e10892511df206222f267df1bb78fc120b0c`。
- STATE/WORK-20261205-002-r2 / CE-20261205-T002-02。D-040/ADR-0032 无新决定，构建证据不替代 AUTH-DEVICE-02/05 的 TPM 双机、睡眠、窗口运行验收，也不代表生产升级已实施。

## 用户提供的宝塔部署映射

最新宝塔、软件商店安装的宿主机 Nginx；API 容器 ashell-api，宿主机 10054 → 容器 21114，SQLite 数据/配置挂载 `/www/ashell/api-data:/app/data`。HBBS/HBBR 使用 10055—10059，ID 为 216.236.63.58:10056，中继为 216.236.63.58:10057；此轮不操作服务器。

先给现有 API 建立 `https://216.236.63.58` → `http://127.0.0.1:10054` 的 Nginx 反向代理，开放 TCP80/443；反代禁用缓存、保持路径/查询和认证头，避免认证接口重定向。站点 SSL 选择 Let's Encrypt IP 证书/文件验证，确保证书自动续签和 Nginx 重载。IP 证书仅 160 小时，不按普通域名的 90 天估算。

验证 `curl -fsS https://216.236.63.58/api/version`（不得跳过证书验证），后台 `https://216.236.63.58/_admin/`；现有 443 其他站点需检查 IP 访问实际返回的证书，不覆盖其配置。HTTPS 实际就绪、Windows 地址更新重编译后再升级 API：API_SERVER 改为 `https://216.236.63.58`，API 端口改为 `127.0.0.1:10054:21114/tcp`，原数据卷/ID/中继不变。只更新 rustdesk-api 服务，不 down 整个编排。当前 latest 包含认证升级，准备完成前不要在生产 pull/up。

参考：[宝塔独立反向代理](https://docs.bt.cn/user-guide/site/reverse-proxy/)、[宝塔 SSL 申请说明](https://blog.bt.cn/baota-ssl-certificate/)、[Let's Encrypt IP 证书与 160 小时有效期](https://letsencrypt.org/2026/01/15/6day-and-ip-general-availability)、[Certbot IP 证书与自动续签](https://letsencrypt.org/2026/03/11/shorter-certs-certbot)。

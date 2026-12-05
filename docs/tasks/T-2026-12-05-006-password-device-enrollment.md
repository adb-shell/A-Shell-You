# T-2026-12-05-006：账号密码登录与自动设备绑定

依据TASK_TEMPLATE，2026-12-05 Asia/Tokyo / active T5。Requester为用户；Codex以openworld-master协调API/Flutter实现、Security/Release自审，无子agent。风险medium；最高验证V2（隔离SQLite并发与密码认证、WEB/Windows/API构建、Docker发布校验）。

## T0/T4 授权与基线

用户询问只用账号密码登录，并明确选择“首次也免激活码，自动绑定设备”；已说明首个密码正确的设备占用名额、管理员不再预先指定原机，设备密钥/心跳/限额保留。承接本会话test源码提交推送、Windows编译、API编译后推送Docker Hub的明确要求，完成必要API/WEB/客户端改动与验证后交付。不改main/版本/生产配置/数据，不构建Android，不改用户既有删除，不强推或重写历史，不降级HTTPS/签名/租约。

起点：client test/048dc544e3dde7ff8b1d3c4c9f6c2fe5b3b344cc clean；API test/61de7c3f44c8e3244d587d30708886b02129a1c9有11个既有删除；WEB test/ec3fa52929fbcf640b55b113dde1a54de67b6bab有9个既有删除，全部保全、不纳入提交。Baseline29 OW-BL-2026-11-21-956ecf4-embedded-adb-worktree仅历史来源，以当前HEAD为实际基点。无活动任务；STATE/WORK-20261205-006-r1 / CE-20261205-T006-01。ADR-0032/D-040明确替代管理员激活条件。

## T1/T3 需求、影响和实现合同

客户端只展示账号密码，设备密钥在后台自动加载/生成与签名；设备存储故障仍拒绝，清除旧TPM必需误导提示。API已验证密码/设备证明后，账号事务锁内自动绑定首次设备或填充原无密钥绑定；原绑定ID/UUID/首次时间及已固定指纹保留。不同密钥不得替换仍绑定的UUID；同key不同UUID不得重复占名额。新绑定/解绑后重绑均受绑定数和会话数限额，同设备重登撤销旧令牌，解绑撤销原会话。原有请求证明/挑战/心跳/封禁规则不变。

WEB撤下已无用途的设备激活码入口；旧激活API明确返回不再需要激活码，不再签发码。旧activation_code请求字段可兼容接收但不授予权限；DeviceActivation旧表保留，不执行删除迁移。旧已激活客户端仍可留空码登录，新客户端连接旧API明确提示升级API。

安全取舍：首次或解绑后的空名额不再由管理员预授权，知道正确密码者可抢先绑定，这是用户已选择的行为。已有指纹不被密码覆盖；并发最后名额只允许一个胜出。软件密钥/完整克隆/签名代理边界保持，不声称任意客户端无法绕过peer层。

## T6 验证与交付计划

AUTH-DEVICE-10：旧无密钥绑定自动补齐、保留ID/UUID/首次时间，旧已绑定指纹不被覆盖；11：相同UUID/IP不同key并发首次绑定只一个成功、不同UUID并发限额1/2及解绑重绑不超额；12：无证明/错误密码拒绝，旧令牌撤销与封禁不变，旧activation_code不绕过限额。

隔离git archive临时目录叠加明确修改，避免本地既有删除影响正式源码验证；Go1.23.10+Zig CGO运行go test ./service ./cmd ./http/...，WEB Node20构建；Windows沿用Rust1.75/Flutter3.24.5及T005真实CNG回归。Windows Build-Clients-BT/test/Windows/常规编译；API openworld-image/test、web_ref固定WEB test SHA、image_tag=latest、dockerhub_only=true。最终核对来源、产物哈希与Docker digest，不操作生产容器/数据库。服务端先部署新镜像，新客户端再替换；旧客户端可留空激活码过渡。

回滚：逆向本轮源码或恢复此前镜像/客户端，不清空账号设备表；自动绑定期间新建的指纹仍是标准绑定，旧版本对未绑定电脑会重新要求管理员激活。

## T7/T8 回执

2026-12-06源码完成/V1：API删除激活码消费和签发，兼容旧请求字段与旧表，旧签发端点仅返回说明；Windows删除指纹/激活码UI但保留设备密钥预检和后台签名，修正遗留TPM必需错误文案；WEB移除激活入口和请求封装。D040/ADR0032及三仓合同同步。无新外部依赖/配置/密钥或版本变更。

隔离Go1.23.10+Zig CGO执行go test ./service ./cmd ./http/... PASS：原并发/解绑/重置密码/封禁/证明重放回归保留；新增旧行自动补齐与首次时间保持、同UUID/IP不同key八路争抢（新行/旧空key行）、不同设备六路争抢上限1/2、正确/错误密码及缺失证明不占名额、旧码不绕过配额。测试没有使用生产账户/接口。WEB Node20/npm ci/npm run build PASS（仅已有依赖/体积警告）；Dart格式器output=none解析PASS，无全文件格式改写。Git精确diff与HTTP密码/证明入口静态复核通过。AUTH-DEVICE-10/11/12隔离场景PASS；MySQL/PostgreSQL、多实例和真实生产端到端NOT_RUN。

本次变更首次信任边界，仍保留HTTPS挑战、公钥证明、账号密码、账号锁、绑定key不匹配拒绝和限额/租约全部门。未知/拒绝请求不自动封禁受害账号；成功认证异常超额按原策略封禁。Windows旧版对新API可不填激活码；新Windows对旧API明确提示先升级。后续test Git、Windows/API构建与镜像回执待补；不部署生产。

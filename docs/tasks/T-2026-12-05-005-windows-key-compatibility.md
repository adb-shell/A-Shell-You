# T-2026-12-05-005：Windows 无 TPM 设备认证兼容

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-05 Asia/Tokyo，complete/T8（源码、test Git交付、Windows V2构建与隔离实机密钥验证）。用户为Requester；Codex按openworld-master协调Rust/Flutter实现、Security与Release自审，无子agent。风险medium；真实TPM迁移及生产账号端到端仍NOT_RUN。

## T0/T1 授权、基线与要求

用户确认客户端运行在无TPM Windows服务器，并明确要求兼容无TPM电脑/服务器，保留账号和绑定、设备密钥、心跳、数量限制，在test修改并重编译Windows；补充允许改用不依赖TPM的验证机制。承接本轮明确test交付与构建范围，允许必要代码/回归/CI修改、提交推送test和Windows/常规编译、产物验证。禁止main/版本变化、API/WEB/数据库/生产服务器操作、历史重写、设备既有密钥删除、自动解绑或无条件放行。沿用CI临时测试签名，不发布生产签名/Release。

起点test/64c8658c14eae2bc6c2aecd1536eaa2ecd4696b2，main/7f96e7447266beab49db4ad0e5f40dfff8ad3ee0，工作区clean，无活动任务；上轮中断前只有读取，没有执行产品修改。历史Baseline29见[索引](../BASELINE/BASELINE_INDEX.md)，实际基于上述HEAD。ADR-0032/D-040增加明确兼容决定；STATE/WORK-20261205-005-r1 / CE-20261205-T005-01。

验收：无TPM时生成并复用RSA2048软件KSP密钥，私钥不允许通过CNG导出；既有可用TPM密钥、公钥/指纹保持；跨进程并发首次初始化不产生多份身份，已固定身份失效时不静默重建。API v1请求签名、管理员激活、心跳租约和限额不改变；Windows编译成功且产物映射到本轮源提交。真实用户PC/服务器端到端验证仍需运行新包。

## T2/T3 影响、设计与回滚

Rust设备密钥选择/持久化与诊断、Dart设备错误提示、独立密钥策略回归和CI真实DLL签名检查。新设备默认Microsoft Software Key Storage Provider，兼容已有Microsoft Platform Crypto Provider密钥。密钥名仍按API origin哈希；不会导出/迁移既有私钥。provider与公钥指纹固定到用户配置，跨进程文件锁保护首次选择；后续缺失/不匹配/读写失败拒绝，不能生成新身份掩盖故障。

保持RSA2048/BCRYPT_RSAPUBLIC_BLOB/PKCS1-SHA256，后端无需迁移；管理员批准的绑定不改。首次没有旧密钥的设备仍必须取得管理员激活码，不能仅凭UUID或旧账号密码抢占旧绑定。软件KSP依赖Windows用户环境；跨系统/跨用户或完整系统克隆的安全边界不同于TPM，不能承诺任意受控OS/复制系统无法共享。客户端支持范围仍受产品Windows/Flutter要求约束，不承诺所有历史/未来Windows系统。

回滚只逆向本轮提交；TPM旧版不能使用新软件密钥，因此已激活软件设备应继续使用兼容版本，不能通过自动解绑回滚。现有账户、设备记录与原密钥不删除。无新增外部库，使用现有Windows CNG与配置存储；无生产资产变更。

## T4/T5 实施

用户已明确同意无TPM兼容，不再重复请求权限。跨Rust/Flutter/API语义与Release验证由同一Codex负责，保留原API合同，执行必要测试后精确提交。新增/调整文件与验证结果在本任务回填。

## T6 验证计划

AUTH-DEVICE-07：新软件身份持久性、私钥禁止导出、真实RSA签名与公钥验证；AUTH-DEVICE-08：既有TPM/软件身份复用、固定provider失败不得更换身份、并发启动；AUTH-DEVICE-09：错误码提示、HTTPS/请求签名与租约保留。独立策略单测、CI编译后实际DLL多进程检查；不能把模拟TPM分支当作真实TPM硬件验收。

《编译验证需求》：GitHub .github/workflows/Build-Clients-BT.yml，ref=test，Platform=Windows，BuildMode=常规编译；Rust1.75.0/Flutter3.24.5/windows-2022。检查commit/run、签名/摘要与EXE/ZIP。失败按证据修复后重编译；不触发Android或API镜像构建。

## T7/T8 状态

实施文件：src/device_auth.rs与policy.rs负责软件KSP、旧平台KSP探测、provider/指纹持久化与跨进程锁；flutter/lib/utils/device_auth_native.dart按故障类型提示，不再将所有错误归因TPM；scripts/ci/test_windows_device_key.py及Build-Clients-BT加入策略和真实DLL阻断门。无依赖/版本/生成桥/服务器配置变更，后端数据库不修改。

本机V0：Rust1.75 rustfmt解析、Dart3.5.4格式解析、Python语法、git diff --check通过。本机无TPM的旧平台KSP打开返回0x80090030；隔离随机.invalid CNG fixture证明软件RSA2048、Export Policy=0、正常私钥导出拒绝、真实SHA256/PKCS1签名验证与篡改拒绝PASS。fixture只测试底层原语与验证器，尚不等同最终DLL回归；后者由正式CI运行。

Security自审：原账户租约/激活与signed_request未改；CNG句柄由Drop释放，密钥从不覆写，pin错误路径不创建新身份，持久化失败不返回身份。测试只删除随机保留.invalid命名空间的合成密钥，不访问生产API/账户。新软件身份缺少硬件隔离，完整系统复制风险明确记录。真实旧TPM硬件迁移与API登录端到端NOT_RUN。

产品提交b1655fbe9ec6ef1cb1ecdeb70aeccc97bc7834a6已推送test；2026-12-05 23:20:18 Asia/Tokyo单次Windows/常规编译HTTP204，[run47529951629 / #36 attempt1](https://github.com/adb-shell/A-Shell-You/actions/runs/47529951629)最终SUCCESS，Windows job145704678892 SUCCESS。Android两任务均SKIPPED；main/7f96e74、版本/API/WEB保持。构建、产品验证、打包和后置缓存全部通过；本回执只改Markdown，不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02，活动任务关闭。

AUTH-DEVICE-07/08/09：4项Rust策略单测PASS；CI真实DLL的14项回归PASS，platform provider返回0x80090030仍成功生成软件身份。最终ZIP已下载核对GitHub SHA256和来源test/b1655fb；签名后的openworld.dll在本地Windows Server 2022 Standard 10.0.20348、TpmPresent/TpmReady/TpmEnabled均false环境再次执行同样14项回归PASS。包括4进程首次创建一致、进程重启复用、origin隔离、正常私钥导出拒绝、真实RSA签名与消息篡改拒绝、HTTP和无效证明拒绝、损坏pin/指纹变化/固定provider拒绝、pin提交前中断恢复、已固定密钥丢失不重建。仅合成随机.invalid身份，无生产API访问；不等同实际账号端到端、物理TPM迁移、整机重启或全Windows版本测试。

build-info/commit/run、Rust1.75.0/Flutter3.24.5、SHA256SUMS及4个Valid测试签名记录均核验。CI测试的未签名DLL摘要e2ac6e46d38ecfff1b63e18693e2a8930d98a661995a708c86d44143cd09d5ea；本地复测对象是已签名DLL，摘要33dc85ef90959a1721aee4b7886e313b24dae95b18f6cb520113db020a88d773，与signatures.json一致。新软件provider字符串和HTTPS API存在，旧HTTP:10054字符串缺失。CI临时自签名只用于测试，未安装该信任根到本机。

| 产物 | GitHub artifact / SHA256 |
|---|---|
| [Windows EXE](https://github.com/adb-shell/A-Shell-You/actions/runs/47529951629/artifacts/15937178472) | 15937178472 / 5a23022ed0477618bbcdc9c6fdf34c9ee57b4af90ae33ffac379ac0fc1841057 |
| [Windows ZIP](https://github.com/adb-shell/A-Shell-You/actions/runs/47529951629/artifacts/15938116158) | 15938116158 / bbbb20cbfa0c765a4f1b267f2f496fd67581f3e38daac4de28615a2fde83b5ac |
| [Build info](https://github.com/adb-shell/A-Shell-You/actions/runs/47529951629/artifacts/15937807148) | 15937807148 / 00a805ad8cac1dfbef6a1846f99a342055f7e1042bfdff19268aef98a7f6c584 |

EXE已保存C:\Users\Administrator\Downloads\OpenWorld-Windows-NoTPM\b1655fb\openworld.exe。其他校验材料在本机Temp/openworld-key-compat-20261205；正式可追溯证据以GitHub build-info与上述摘要为准。产物保留至2026-12-19 UTC对应到期时间，需及时保存。

使用：退出旧Windows客户端后运行新EXE；现有可用TPM身份保持，无需批量解绑。无TPM的新身份显示指纹后仍按原管理员激活流程使用；已绑定账户/设备记录不清空。软件密钥存储归Windows用户，用户/系统重装和不可恢复的旧密钥需要管理员处理，不能只复制EXE或改UUID接管绑定。API/WEB无需因T005更新，保留现有镜像和数据。

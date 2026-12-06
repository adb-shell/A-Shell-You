# T-2026-12-07-001：Windows 开发者模式连接认证修复

## 0. Task Metadata

| Field | Value |
|---|---|
| Status / T-State | complete / T8（源码修复与 V0；运行待验） |
| Requester / Owner | 用户 / Codex |
| Primary Skill / Domain Owners | openworld-master；Flutter、Rust、API、Network |
| Security Reviewer / Release Owner | Codex 静态审查 / 用户，未授权发布 |
| Created / Updated | 2026-12-07，Asia/Tokyo |
| Source Branch / HEAD | test / e52e4a9cb3a8cb04abe9e567bbf20e60417c2104 |
| Initial Dirty State | clean；index 空；没有活动任务或重叠改动 |
| Baseline ID | [Baseline28](../BASELINE/28_UNIFIED_CONFIG_MAIN_BASELINE_2026-11-12.md)：OW-BL-2026-11-12-unified-config-main；实际源码以上述 HEAD 为准 |
| Risk / Verification | medium；本轮 V0，正式验收需 V2/V3/V4 |
| Related ADR / D-ID | ADR-0028 / D-035；ADR-0032 / D-040 |
| Test Cases | FLT-08、DSP-01/04/09/10、AUTH-DEVICE-05；新增 DEV-AUTH-01—06 |
| External Assets | 既有 API、hbbs/hbbr、远端设备；本轮不访问或改变 |
| State / Work / Events | STATE/WORK-20261207-001-r2；CE-20261207-T001-01/02 |

## T0. Authority and Baseline

state-consistent：T015 已返回 test，当前源码 clean；历史授权不继承。用户明确要求解决 Windows Ctrl+Shift+H 开启开发者模式后不能远程连接，并确认症状为弹出账号认证失败。

- C0/C1/C2：读取、修复当前客户端认证门冲突及必要文档，原请求直接授权该精确范围。
- C3：Git 写入、编译/测试/设备操作、删除、版本、签名、上传、部署、生产和凭据操作均未授权，不执行。
- 非目标：更换密码、取消普通账号限制、改变 API/WEB、端点认证、relay-only、协议字段或 Windows 服务。
- 停止边界：发现需新增认证策略或外部服务变更时重新分析；保全任何并行修改。

## T1. Requirements

现有 UI 使用 developerLoginBypassEnabled 放行主窗口，但 common.dart::connect 无条件要求 Windows 账号租约；Rust Client::start、session_start/session_start_with_displays/session_reconnect 同样只看租约。设备租约看门狗和 UserModel.invalidateSession 还会关闭已解锁的开发者会话。

验收：有效开发者密码解锁后可新建、多窗口和重连；无账号/失效账号不触发开发者误断开。未解锁普通模式继续要求有效签名心跳与租约；重启复位；错误密码不启用；远端密码、权限和 relay-only 保持。

## T2. Impact Map

| Domain | Source / Call Path | Impact / Evidence |
|---|---|---|
| Flutter | common.connect → UserModel；native_model / web_model | 分开远程连接资格与真实账号租约，查询共享 native 状态；verified |
| Rust / Windows | developer_mode → device_auth → Client::start / flutter_ffi / watcher | 统一连接资格，原账号租约谓词不变；verified |
| Network / Android | LoginRequest.developer_mode → 原端点认证 → Android 优先策略 | 只审查，协议/认证/远端源码不改 |
| API | validateSessionLease / invalidateSession | 心跳签名、令牌清理继续执行，不伪造账号有效性；API 仓库不改 |
| Security | 本地解锁与服务端账号分层 | 进程状态不是服务器凭证，保留 SEC-016 边界 |
| Build | 手写 C ABI u8 / Dart Uint8 | 添加只读符号，无 FRB/protobuf codegen、无依赖变化 |

活跃源码均 tracked；generated bridges 不改；仓外服务 external/unverified。旧 DLL 缺少查询符号时拒绝启用，不采用 Dart-only 放行；Web/mobile 不启用 native 开发者模式。

## T3. Design

保留 session_authorized 的账号语义，新增 controller_session_authorized = native developer enabled 或真实账号租约，所有 Windows 连接门和租约看门狗使用该连接谓词。Dart 通过手写只读 C ABI 查询同一 Rust AtomicBool，使主窗口和子 engine 一致；只在连接资格方法使用例外，不改变 validateSessionLease、API HTTP 签名或令牌检查。401 仍清空账号和租约，但已解锁进程不关闭远程子窗口。

不采用仅删除 UI 检查（Rust 仍拒绝）、全局伪造租约成功（混淆服务端授权）或持久化开发者配置（扩大例外生命周期）。沿用 ADR-0028 的本地免账号模式，补充与 ADR-0032 的组合边界；N/A — no new decision delta。

回滚为本任务源码与文档补丁，保留后续改动；无数据库迁移、存储变更、删除或不可逆动作。Rust 原子状态仅 false→true，进程结束销毁；无新线程、定时器或外部指针所有权。

## T4. Implementation Confirmation

2026-12-06/07 用户要求直接修复 Windows 开发者连接并补充报错，授权本地源码与必要文档。当前分支 test；Git、构建、部署不在本轮范围。

## T5. Change Record

实际产品文件共8个：src/developer_mode.rs、src/device_auth.rs、src/client.rs、src/flutter_ffi.rs、flutter/lib/models/native_model.dart、web_model.dart、user_model.dart、flutter/lib/common.dart。全部 source of truth；不改 generated，不改密码摘要。新增 native 查询及连接资格谓词、Dart 连接专用校验，替换4处 native 连接门并修复看门狗/401误关。看门狗逐会话再次检查，心跳返回后也再次读取 native 状态，处理在途解锁。

## T6. Verification

V0 已完成：调用链与 diff 审查；Rust u8/Dart Uint8 对应；Windows cfg、Web/mobile false 与缺符号拒绝；4个 native 连接门、watcher 和401关窗覆盖；严格租约函数、心跳/账号 reset 函数与 HEAD 逐段相同；密码摘要源文件、API签名、登录校验、端点认证、proto、服务器配置和版本文件与 HEAD 相同；Git diff --check、文档相对引用及修改范围核对。只读静态检查不能证明编译或运行。

V1/V2/V3/V4 NOT_RUN，未授权项目执行；V5 N/A。DEV-AUTH-01—06 是本轮正式验收清单，未执行；既有 DSP/FLT/AUTH-DEVICE 运行结论不提升。账号/端点密码失败、普通租约到期、多人配额仍需隔离联调，不使用生产账号测试。

《编译验证需求》
- 命令：build.cmd。
- 环境：项目正式 Windows x64 构建机，PC-Build.md 的 C:\DevEnv / C:\DevTool；对应 Flutter/Rust 工具链。
- 执行目录：仓库根目录。
- 验证目标：EXE/DLL 配套构建；全新进程未解锁拒绝、有效密码免账号连接/重连/多窗口、超过60秒和账号401不误关开发者会话；普通账号撤销/断网租约到期仍关闭；重启复位、错误远端密码仍拒绝。

## Security / Build Review

开发者模式仍是本地受密码保护的免账号入口，不是 API 授权，不能用于账号接口或绕过被控端密码。普通账号密钥/心跳/绑定/数量/封禁无变更。已知固定客户端校验/未签名角色边界仍存在；本轮不声称解决修改版客户端。无新增依赖、存储、unsafe 指针、许可证、版本、构建发布或外部资产变化。

## T7. Documentation Delta

已同步：模块设计、账号认证合同、开发者使用说明、安全模型、ADR-0028/0032 边界说明、TEST_MATRIX、Debug、Task History、Change Event、Changelog、Project State、Current Work、Project Memory。Decision Log 只补现有 D-035/D-040 交叉说明，不新建决定；Baseline/External Registry N/A（没有依赖/版本/资产变化）；入口/规则/Skills N/A。

## T8. Handoff

源码修复完成，用户报告的认证失败对应已修复的连接门，V0核对通过；未宣称当前已安装程序修复或实机成功。test/e52e4a9 保留本任务未提交修改，index 空；main/API/WEB/版本/服务/部署没有改变，无 Git 写入、编译测试/设备或生产操作。后续需正式 Windows build.cmd 及 DEV-AUTH-01—06；EXE/DLL 配套更新后验证。回滚仅本任务补丁，不删除账号/密钥/绑定。

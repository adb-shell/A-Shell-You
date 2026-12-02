# T-2026-12-02-010：Windows 被控状态窗口默认隐藏

## 0. Task Metadata

| Field | Value |
|---|---|
| Task ID / Title | T-2026-12-02-010 / Windows被控状态窗口默认隐藏 |
| Status / T-State | complete / T8（源码/V0交付；V2/V3待验） |
| Requester / Product Owner | 当前用户 |
| Principal / Primary Skill | Codex / openworld-master |
| Domain Owners / Reviewers | Flutter实施；Rust链路审查；Security约束审查；同一Codex执行，无sub-agent |
| Release Owner | N/A — 本次不构建或发布 |
| Created / Updated | 2026-12-02 Asia/Tokyo |
| Source Branch / HEAD | test / de1fff5；main同SHA |
| Baseline ID | OW-BL-2026-11-21-956ecf4-embedded-adb-worktree（Baseline29历史锚点）；当前源码以de1fff5为准 |
| Initial Dirty State | clean，index空，无并行活动任务 |
| Risk / Required Highest Verification | medium / V3；本次仅授权源码与V0 |
| Related ADR / D-ID | N/A — 现有CM隐藏机制的Windows显示策略，不改变架构或认证；no decision delta |
| TEST_MATRIX IDs | WIN-CM-01—04、FLT-02/04、WIN-01/02 |
| External Assets | EXT-BUILD-002仅供后续正式构建；无资产变化 |
| State / Work Revision | STATE-20261202-010-r2 / WORK-20261202-010-r2 |
| Change Events | CE-20261202-T010-01/02 |

## T0. Authority and Baseline

- 新任务。恢复全局记忆；T009已关闭。state drift可解释：de1fff5为T009回执提交，两分支已对齐，产品恢复基线未变。
- 用户原请求已精确授权Windows被控提示修改，作为C2，不重复索要实现确认；历史授权不继承。
- C0允许源码/差异/文档静态检查；C1必要文档随C2同步；C3 Git、build/test/analyze/codegen、设备、删除移动、版本/签名/发布/生产/凭据操作全部未授权。
- 非目标：Android/macOS/Linux行为、协议/登录/输入/采集、系统权限提示、主动聊天/语音提示、旧Sciter构建。
- 发现重叠改动、认证变更或额外平台需求时返回T2；初始无用户改动。

## T1. Requirements

- 现象：`runConnectionManagerScreen`依据native hide_cm（还受pro/custom及认证配置限制）决定启动显示；ServerModel构造默认false，连接/定时器/加tab可能置顶。
- 目标：当前Flutter Windows被控客户端在首次连接、重连及新增连接时不自动弹出CM或右上角被控信息，不抢焦点；CM后台IPC/会话处理继续运行。
- 平台判定针对被控端操作系统；不新增控制端平台协议字段。Windows控制Windows包含在此范围内。
- 明确交互边界：聊天/语音保留原显示和人工处理；Windows UAC/系统提示保留。
- 未知：Windows 10/11实际窗口闪现、锁屏/多屏、installed/portable行为需V3，V0不能保证运行效果。

## T2. Impact Map

| Domain | Entry / Files | Impact / Evidence |
|---|---|---|
| Flutter | main.dart → runConnectionManagerScreen/hideCmWindow；ServerModel.hideCm → timer/updateClientState/addConnection/_addTab | 仅Windows隐藏策略，源码verified |
| Rust/Windows | connection.rs启动--cm → ui_cm_interface.rs事件 → Flutter；runner创建窗口不带WS_VISIBLE | 只读核对，Rust/native未改 |
| Network/API | 登录、权限、CM IPC、协议字段 | 无变化；隐藏窗口不构成授权 |
| Android/其他平台 | isWindows=false，原native hide_cm路径 | 保留既有分支 |
| Security | 连接状态窗口可见性 | 被控状态不自动前台展示；认证、既有审批处理、托盘/主窗、聊天/语音与系统提示保持 |
| Build/Assets | Flutter Windows正式构建 | 无依赖、版本、生成文件、DLL/driver变化 |
| Docs/Memory | Windows合同、安全边界、验证矩阵、任务与全局记忆 | 随实现同步 |

资产：两个Dart文件为active/tracked；FRB为generated且未改；Sciter为compatibility且非正式Flutter产品入口；驱动和helper为external且不触及。
兼容：无wire/config/schema迁移，不依赖对端升级；生效端是更新后的Windows被控程序，旧已安装程序需重新构建更新。

## T3. Design

- ServerModel构造时即hideCm=isWindows，覆盖CM UI订阅后到native配置返回前的早到事件。
- CM启动Windows直接选择隐藏，其他平台继续读取原hide_cm配置；现有500ms检查、状态重同步、连接事件、延迟置顶/最小化都已检查hideCm。
- Windows隐藏启动不调用minimize，保持runner创建的隐藏状态，避免最小化请求展示窗口；其他平台原流程保持。
- Windows CM的语音邀请先调用showCmWindow恢复opacity，再走原置顶与人工处理；聊天原有showCmWindow入口保持。
- 保留CM进程、事件订阅、连接列表、clipboard/file IPC与退出清理，不替换成--cm-no-ui。
- 备选：只改启动会漏掉早到事件；全局修改password_security会跨平台及混淆认证配置；删除CM会破坏后台职责，均不采用。
- ADR assessment：N/A — no decision delta；小范围复用既有显示策略，无新协议/架构。
- 回滚：正常逆向本任务四个Dart改动块；无数据迁移、无不可逆操作，不触及其他修改。

## T4. Implementation Confirmation

2026-12-02当前用户明确授权仅Windows客户端的被控提示调整，C2；本次在test工作区修改两个Dart文件与必要文档，保留认证和主动交互，源码/V0交付。C3动作均未授权。

## T5. Change Record

| Planned / Actual File | Source | Difference |
|---|---|---|
| flutter/lib/models/server_model.dart | source of truth | Windows初始hideCm=true，早到事件不置顶；语音邀请恢复opacity再置顶 |
| flutter/lib/main.dart | source of truth | Windows启动选择隐藏；隐藏启动跳过minimize |

无既有用户改动覆盖；无生成物/依赖/版本变化。CE-20261202-T010-01登记实施，CE-02补齐主动语音可见性与文档收尾。

## T6. Verification

- V0：PASS。git diff --check无输出；产品仅2Dart共4处局部改动；人工核对5处被动显示gate、聊天/语音交互、native无WS_VISIBLE创建及托盘停止服务。范围与新增Markdown链接检查通过；未使用项目编译/测试命令。
- 平台隔离：isWindows=false时hideCm初始false、启动继续读取原native配置、隐藏启动仍minimize、语音原路径不变；Windows主控制窗口启动分支未改。
- V1/V2/V3：NOT_RUN，未授权，当前环境不作正式编译环境；V4/V5：N/A，无协议/服务或发布变更。
- WIN-CM-01—04覆盖启动闪现/重复连接/交互保留/平台隔离，均NOT_RUN。FLT-02/04及WIN-01/02作为窗口生命周期与远控回归关联。

### 《编译验证需求》

- 命令：`build.cmd`。
- 环境要求：`PC-Build.md`定义的正式Windows构建机，C:\DevEnv / C:\DevTool、VS2022、Rust 1.75 MSVC及项目锁定Flutter/LLVM/vcpkg。
- 执行目录：仓库根目录。
- 验证目标：Windows 10/11 installed/portable被控端首次连接、断开重连、第二控制端接入均不自动显示CM、不抢焦点；持续至少10秒覆盖定时器；屏幕/输入/文件/剪贴板正常；主动聊天/语音、系统权限提示及停止服务保持可用；Android/macOS/Linux原行为不变。

## Security / Privacy / Build Review

- UI隐藏不等于授权：Rust认证/permission、既有ServerModel.addConnection的处理分支均不变，不新增自动接受或密码绕过。
- CM后台继续处理会话；本机托盘/主窗原入口未改，可通过原停止服务路径停止连接服务。
- 被控端失去自动前台状态提示是本次预期变化；仅适用于用户管理并已授权远控的设备，主动沟通和系统权限流程保持。
- 无新增日志/凭据/PII；无crypto、网络、路径、JNI/unsafe、driver/injection、license或外部资产变化。
- 正式构建、artifact hash/签名、安装运行、G2/G3均无新增证据，不声明可发布。

## T7. Documentation Delta

已同步：05_WINDOWS_PIPELINE、10_SECURITY_MODEL、TEST_MATRIX、TASK_HISTORY、PROJECT_STATE、CURRENT_WORK、CHANGELOG_AI、CHANGE_EVENT_LOG。
N/A：ADR/DECISION_LOG（no decision delta）、BASELINE（保留冻结历史）、EXTERNAL_ASSET_REGISTRY（无资产变化）、build/debug/roadmap/入口/Skills（无流程变化）。

## T8. Handoff and Closure

- 实施与V0已完成，普通连接不自动展示CM的源码策略已交付；Windows实际窗口行为仍verification-required，不声明V2/V3成功。
- 修改2Dart+9Markdown，共11文件，保留在test/de1fff5工作区；main同SHA、index空，无其他用户修改。
- 文档与Global Memory已同步，Decision为N/A — no decision delta；CURRENT_WORK最后关闭。
- 无Git写入、编译、测试、设备、删除、版本/签名/打包或发布操作。下一执行门是用户授权后在正式Windows环境构建并按WIN-CM-01—04验收；本次不申请或触发。

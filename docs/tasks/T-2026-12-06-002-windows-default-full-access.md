# T-2026-12-06-002：win分支Windows被控默认完整权限

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete / T8（源码与V0交付，正式构建/运行待验）。

## T0. Authority / Recovery / Baseline

- 用户明确在win分支修改Windows客户端“被控默认允许完整权限”，授权本任务C1/C2代码与必要文档编辑。未要求提交、推送或编译；不沿用历史Git/构建授权。
- 起点win/c1cac5bcb3f343270cf99cbef3246afa429c61ea，clean/index空；前一请求已核对本地/远端main/test同SHA。当前分支由用户指定，覆盖通用test开发约定。CURRENT_WORK最新T001已完成，无活动冲突；旧test指针属于切win之前的快照。
- 历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际产品以c1cac5b为准，保留已合入的账号设备认证与HTTPS配置。
- Primary协调采用openworld-master，Rust配置由openworld-rust-engineer、Dart设置由openworld-flutter-engineer、安全复核由openworld-security-engineer；同一Codex承担，不派生agent。Risk medium，V0本轮静态交付，Windows正式构建V2/设备V3待授权。相关ADR-0032/D-040认证合同不变，N/A — no decision delta，无新外部资产。
- STATE/WORK-20261206-002-r1 / CE-20261206-T002-01。边界：Windows客户端权限模式；不更改远端认证、账号设备密钥、会话批准、服务启停、托盘、自启动、其他平台、版本或工作流。

## T1—T4. Requirements / Impact / Design / Confirmation

当前DEFAULT_SETTINGS为空，未设置access-mode时界面显示Custom，Connection::permission按各enable-*选项计算。用户要求Windows默认Full Access，采用Windows编译条件下初始化DEFAULT_SETTINGS的access-mode=full；Config::get_option/get_options的覆盖顺序仍为强制配置 > 已保存配置 > 默认值。无模式设置的旧配置也按新默认full解释；不清除已保存单项值，切回custom后继续生效。已有view/custom模式及定制强制设置保持优先，不强制重写每次启动的配置。

调用链：hbb_common::config::DEFAULT_SETTINGS → Config::get_option/get_options → IPC Options / ui_interface / FRB mainGetOptionSync → desktop_setting_page.permissions；被控能力由Connection::permission消费同一配置，仍走原连接认证。完整权限沿用现有full模式语义，不绕过Windows UAC或系统权限，也不自动接受未经认证的会话。

Windows设置页目前以空值保存Custom，空值经ui_interface::set_option移除后会回退到新的full。必须将Windows自定义模式保存为现有可识别值custom，并让下拉框初值一致；Flutter canBeBlocked还需把Windows custom归入单项“允许远程修改配置”判断，保留该开关限制。其他平台仍使用原空值语义及原判断，无FRB签名或generated变动。

| 文件 | 变化 | 证据与兼容 |
|---|---|---|
| libs/hbb_common/src/config.rs | Windows默认access-mode=full | 使用已有keys常量与HashMap，不增加依赖；非Windows默认map仍空 |
| flutter/lib/common.dart | Windows Custom保存custom；canBeBlocked识别custom | 已有服务端非full/view回落单项权限；其他平台逻辑保持 |
| flutter/lib/desktop/pages/desktop_setting_page.dart | Windows Custom初值匹配选项key | 保留选择full/view/custom和逐项设置，不改认证控件 |

用户当前明确实现请求已通过C2确认门。备选“每次启动强制full”会覆盖用户模式而不采用；仅改Rust会破坏Custom保存而不采用。回滚为撤销本任务三处产品文件差异，无配置迁移/删除；旧代码可识别custom为自定义。无新架构或长期决策，不创建ADR。

## T5/T6. Implementation / Verification

已实施上述3份产品文件。静态核对：get_or/get_options均保持强制 > 保存 > 默认优先级；Windows显式custom/view经bulk set_options保存、full从default回读；UI两个Custom key一致，canBeBlocked保留Windows custom单项限制；非Windows条件分支逐处与HEAD对照，认证/FRB签名/依赖未改。全仓access-mode与defaultOptionAccessMode引用已检查。git diff --check通过，最终范围/新增本地链接一并复核；未执行项目build/test/analyze/codegen或设备操作，旧成功CI不覆盖本批。

测试用例WIN-PERM-01—04登记于[TEST_MATRIX](../../TEST_MATRIX.md)：默认full；显式模式和单项限制持久化；非Windows保持；未认证拒绝及平台系统权限保持。V0源码与差异检查通过，V1—V4 NOT_RUN，V5 N/A；不将静态流程核对冒充真实配置重启或连接测试。

### 编译验证需求

- 命令：正式Windows构建环境从仓库根运行`build.cmd`，或后续明确授权后选择Build-Clients-BT的Windows/常规编译。
- 环境：项目规定Rust1.75.0/Flutter3.24.5；本地正式C:/DevEnv与C:/DevTool或既有Windows CI。
- 执行目录：正式环境仓库根，来源为本任务win工作区对应提交。
- 目标：Windows Rust/Flutter编译通过；干净配置默认Full Access；三模式切换重启后保留，custom单项禁用有效；认证与系统权限行为不变。

## T7/T8. Documentation / Handoff

已更新Windows/Module/Security合同、TEST_MATRIX和任务/状态/历史/事件；STATE/WORK-20261206-002-r2 / CE-20261206-T002-01/02，活动任务关闭。DECISION_LOG、ADR、Baseline、外部资产、API/Network、版本/构建合同reviewed-no-change，N/A — no decision delta。3产品文件与11份Markdown共14文件保留win工作区，HEAD仍c1cac5b/index空，不stage/commit/push、不编译/监控/设备/部署。

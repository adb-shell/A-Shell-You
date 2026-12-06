# T-2026-12-06-005：手动启动主界面与启动项重复写入

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（客户端源码/V0及通知边界说明，不含关闭系统通知）。

## T0—T4. Authority / Baseline / Design

用户要求win便携版主动双击打开主界面，只有开机/登录自启动和退出后的守护恢复仅托盘；同时希望移除配置自启动通知。用户补充通知出现在Windows右下角，未提供完整文字。当前授权C2源码/配套文档与V0，不包含本轮提交/推送/编译/监控、宿主服务或注册表修改。T004单次构建已受理、最终结果unknown，不继承为本批验证。

恢复点win/26a169e5cad858d87645bc2878e6933d383ac178，工作区clean、index空、无活动冲突；main/test保持。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际源码以26a169e为准。Primary openworld-master，Rust/Flutter/Security由同一Codex复核，未派生agent。风险medium；V2正式构建及V3运行验证待授权。D-041/ADR-0033补充手动启动与自动启动的区别；无新依赖/外部资产、ABI或协议变化。

## T1/T2. Findings / Impact

- verified：launcher无参追加`--portable-managed`；`core_main`在prepare/ensure_tray成功后返回None，native runner因此退出，不进入Flutter。runner已有移除bootstrap参数和复用/显示已有主窗口路径，Flutter无参主窗口会show/focus，无需改Dart。
- verified：开机主服务`--service`、守护`--portable-watchdog-service`、登录和恢复`--tray`均为独立入口，不应经过手动显示路径。
- verified：`windows_portable_service.rs::register`每次都写同一Run值；该便携配置路径没有成功toast，只有失败弹窗。inferred：用户描述匹配Windows Startup App Notification，通知的确切发送者仍待实机确认。
- 方案：手动配置成功后继续主窗口启动；launcher仅无参交互启动传递现有前台激活标志。Run值先读后比较，只有不存在或命令变化时写；读取失败按实际错误返回。保留首次登记、停止/卸载清理、恢复和升级语义，不在客户端修改Windows通知策略或换用其他自启动机制。
- 不承诺消除系统首次新增、更新或删除后重建启动项的通知。Windows通知偏好由设备用户在系统设置中管理，参见[启动应用通知说明](https://www.pcworld.com/article/2383814/clever-trick-this-is-how-windows-displays-every-new-app-that-starts-automatically.html)。

## T5/T6. Implementation / Verification

已修改`src/core_main.rs`、`libs/portable/src/main.rs`、`src/platform/windows_portable_service.rs`：配置成功后不提前结束主窗口启动；仅无参手动启动传递现有前台激活标志；相同Run命令跳过写入。native runner、Flutter、守护和登录命令只读核对，保持UAC/认证/可见托盘/卸载撤销。

V0通过：git diff --check、新增Markdown相对链接及3份产品文件范围核对，branch/HEAD保持win/26a169e、index空；人工复核无参launcher→core_main→C ABI→native窗口复用→Flutter show/focus，以及service/watchdog/tray返回None的自动入口。没有修改manifest、依赖、版本、workflow或生成物。WIN-SVC-01/02/03/06/14/15、WIN-LAUNCH-01—03正式运行NOT_RUN；未执行build/test/analyze/codegen、宿主注册表/服务操作或CI监控。

通知剩余边界：没有声称移除Windows系统通知；仅消除了相同Run值的多余写入。用户若要关闭该类通知，可在自己的Windows设置→系统→通知→Startup App Notification（启动应用通知）关闭开关；显示名称/是否提供该项取决于Windows版本，确切发送者尚未通过完整文字或实机验证。

《编译验证需求》：正式Windows环境在仓库根执行`build.cmd`，或单次Build-Clients-BT Windows/常规编译。验证首次/重复双击、隐藏主窗口再双击恢复；重启/登录/守护恢复只托盘；Run值相同无重复写入，首次/升级/卸载后重建正常且系统通知偏好保持。不在开发宿主安装服务或重启。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-005-r2 / CE-20261206-T005-01。已同步Windows/Module/Security合同、ADR-0033/D-041、TEST_MATRIX、STATE/WORK/CHANGELOG/HISTORY/MEMORY/EVENT；共3份产品文件及13份Markdown，外部资产registry无变化。回滚为撤销本任务三处源码增量，不删除已有服务或文件；保持win，main/test/版本/历史构建结果不变，未暂存/提交/推送/编译。

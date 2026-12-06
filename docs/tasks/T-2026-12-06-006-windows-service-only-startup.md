# T-2026-12-06-006：移除额外登录启动项，保留服务自启动

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（源码/V0，实机待验）。

## T0—T4. Authority / Baseline / Design

用户明确“移除带系统通知的那个额外的登录自启动，保留其他创建的系统服务自启动”。本轮C2修改win客户端源码与配套文档/V0：停止登记HKLM Run的OpenWorldPortableTray，运行新版时清理该旧值，保留OpenWorld主服务与OpenWorldWatchdog的AutoStart及既有托盘恢复。无提交/推送/编译/监控、宿主服务或注册表操作授权；只编辑客户端未来运行行为，不修改Windows通知策略。

起点win/26a169e5cad858d87645bc2878e6933d383ac178，index空，已有[T005](T-2026-12-06-005-windows-launch-visibility.md)16份未提交文件（3产品/13 Markdown），全部保全；继续修改其服务注册文件，保留主动双击主界面修复。无其他活动冲突，main/test/版本保持。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，源码事实以当前工作区为准。

Primary openworld-master；Rust实现、Flutter文案及Security复核由同一Codex承担，不派生agent。风险medium，最高所需验证V3/V4，当前只V0。D-041/ADR-0033修改登录托盘来源；无新依赖/ABI/协议/外部资产。

## T1—T3. Findings / Impact / Acceptance

- verified：register当前登记Run:OpenWorldPortableTray；独立SCM守护已有Explorer登录会话检测与缺失托盘约30秒后执行--tray，因此可以删除重复Run路径。
- register改为调用既有精准删除函数，只删除HKLM Run的OpenWorldPortableTray值；值/键不存在成功，其他错误返回。禁止创建Run键或写回该值；不触及其他启动项。原停止/卸载/回滚清理入口保留。
- 两项SCM服务及AutoStart配置不变；守护只在已登录Explorer会话拉起托盘，不打开主界面；登录后托盘可能延迟约30秒，登录前后台主服务仍可启动。没有Explorer的会话只保留后台服务。
- 主动双击仍按T005打开/恢复主界面并立即确保托盘；卸载仍撤销守护并移除两项服务，不自我重建。设置页卸载文案改为准确描述后台服务与运行守护。
- 不承诺所有Windows系统通知消失；本轮删除额外注册行为，不关闭系统通知或UAC。

## T5/T6. Implementation / Verification

已修改src/platform/windows_portable_service.rs及flutter/lib/desktop/pages/desktop_setting_page.dart：register末尾调用旧值清理，无Run创建/写入；卸载文案准确描述两项服务。既有停止/卸载/回滚清理入口不变。T005手动主窗口修改保留，守护实现未改。

V0通过：git diff --check、新增Markdown相对链接和最终范围检查；人工核对源码仅delete_value(TRAY_VALUE)，不存在不报错、其他错误返回，两项ServiceStartType::AutoStart及守护--tray路径保持。合并T005现有修改后共18文件（4产品/14 Markdown），win/26a169e/index空，main/test保持c1cac5b。WIN-SVC-03/04/05/06/11/15/16/17、WIN-LAUNCH-01—03正式运行NOT_RUN；未执行build/test/analyze/codegen或宿主注册表/服务操作。

《编译验证需求》：正式Windows环境仓库根build.cmd，或获准后Build-Clients-BT Windows/常规编译。旧版升级后核对仅OpenWorldPortableTray被删除、其他Run值保持，重复启动/守护恢复不重建，两个服务仍AutoStart；重启登录后仅托盘、手动双击主窗口、停止恢复及卸载撤销均需实机。T004构建结果unknown，不覆盖本批，不自动执行编译或宿主操作。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-006-r2 / CE-20261206-T006-01。已更新Windows/Module/Security、ADR-0033/D-041、TEST_MATRIX与任务/记忆；T005的Run去重记录作为被本轮取代的历史保留。External Asset Registry无变化。回滚源码可恢复旧Run登记，但任何设备上的恢复操作需由设备管理员明确执行；不自动操作开发宿主。保留win、main/test/版本及T005窗口修复，未暂存/提交/推送/编译或监控。设备上实际清理须运行未来编译的新版本，不能把源码完成写成旧值已经从设备删除。

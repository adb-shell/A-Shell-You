# T-2026-12-06-011：提交托盘菜单修改并Windows单端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；implementing/T5。

## T0—T4. Authority / Baseline / Scope

用户明确要求提交win修改、执行Windows单端编译、不监控。提交推送[T010](T-2026-12-06-010-windows-tray-menu.md)现有12文件（唯一产品文件src/tray.rs，其余Markdown），仅移除托盘“启动后台服务”“卸载后台服务”；已取消的独立卸载脚本不纳入。之后单次Build-Clients-BT.yml dispatch，ref=win、Platform=Windows、BuildMode=常规编译；受理后不查询run/job/log/artifact，不重复编排或取消构建。必要纯Markdown回执随本任务提交推送，不再次编译。

起点win/080ed19418056e1147483088071c5dd2db9e334d，index空，git ls-remote确认远端win同SHA；main/test仍c1cac5bcb3f343270cf99cbef3246afa429c61ea。Primary Release，同一Codex沿用Rust/Security源码复核，无agent，交付风险low。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；实际输入以080ed19及T010差异为准。D-041/ADR-0033无新增决定，外部资产/版本/依赖/工作流不变；不合main/test，不部署或操作宿主服务/注册表/设备。

## T5/T6. Execution / Verification

提交前核对产品差异仅src/tray.rs、两个菜单声明/追加/事件分支删除，剩余Open/Stop/Exit/双击及设置管理保持；diff --check、相对链接及暂存范围核验。工作流仍仅workflow_dispatch且contents:read，Windows输入排除Android两job，沿用windows-2022、Rust1.75.0、Flutter3.24.5及现有临时测试签名/Actions产物，无Release发布。

连接器无dispatch接口且宿主无gh，沿用Git Credential Manager凭据在内存调用GitHub API，不输出凭据。提交推送后核对远端SHA，再单次触发；提交及受理证据待补。

《编译验证需求》：已获授权的Actions win / Windows / 常规编译；用户指定不监控，因此本任务验收止于触发受理，最终编译/产物unknown；WIN-SVC-05/14及托盘界面实机NOT_RUN，旧T009不查询且不覆盖本次。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-011-r1 / CE-20261206-T011-01。完成后同步任务记忆、Windows/Build/Debug/Actions与TEST_MATRIX；回执仅Markdown不改变产品树、不二次编排。保持win，main/test/版本/工作流不变；无新ADR/外部资产。回退需按明确范围正常恢复提交，不改写历史。

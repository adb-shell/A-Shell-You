# ADR-0033：Windows便携服务、托盘与显式授权的30秒恢复

2026-12-06 [T010](../tasks/T-2026-12-06-010-windows-tray-menu.md)：仅移除托盘“启动后台服务”“卸载后台服务”，保留其他菜单和设置页服务管理；用户取消独立卸载脚本方案，服务/解压/配置/卸载实现继续以080ed19为准。

2026-12-06 / accepted for implementation / D-041；[任务T003](../tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 [T008](../tasks/T-2026-12-06-008-windows-scm-recovery.md)最新补充：用户要求任务管理器结束一次或两个进程后仍可恢复，但手动禁用及卸载有效。两服务各自采用SCM故障恢复，首次/第二次/后续均Restart 30秒，正常Stopped不触发。应用Stop为持续停用两服务，Exit仍为此前约定的临时退出；正常SCM Stop/Disabled不由守护对抗恢复。此规则替代历史“Stop也30秒恢复、仅卸载可关闭”的描述。

用户要求单EXE经UAC配置自启动服务，停止/卸载后再次双击恢复；主窗口×关闭远程会话并收起、－只最小化、托盘双击打开。随后明确30秒守护也恢复主动退出，只有卸载停用守护；菜单不加恢复时间说明。此决定覆盖T003前阶段“主动停止后仅下次双击恢复”的草案。2026-12-06 [T005](../tasks/T-2026-12-06-005-windows-launch-visibility.md)进一步明确：主动双击必须打开主界面，只有自动启动/恢复仅托盘，替代早期“双击也只托盘”。

1. 分发仍自解压单EXE。launcher独立requireAdministrator manifest，按系统UAC策略提升；内层runner不要求每次登录提升。首次配置必须获管理员授权，不绕过UAC。
2. payload保留在管理员保护的Program Files/OpenWorldPortable/build-<timestamp>；拒绝重解析点和越界，配置交接目录仅SYSTEM/管理员可读。服务不引用下载/临时目录。保留旧版本以便回滚，不声称无文件/注册表的纯绿色运行。
3. 一个OpenWorld主服务和一个OpenWorldWatchdog守护服务，各自按固定名称复用，启用时均为AutoStart。两项服务/进程保持可见；SCM负责异常终止30秒Restart，三个动作均Restart、计数无失败一天后重置，最后动作重复；非崩溃恢复标志false，不设置重启机器/执行命令。新建与复用均设置并读回核对，失败报告并尝试恢复原策略。已识别旧产品主服务复用对象并切换payload，不覆盖原安装文件；陌生同名服务拒绝覆盖。
4. 主动双击bootstrap配置服务并确保--tray后继续进入主窗口；runner复用/显示已有主窗口，launcher传递已有前台激活标志。主服务只--service；守护只--portable-watchdog-service。2026-12-06 [T006](../tasks/T-2026-12-06-006-windows-service-only-startup.md)按用户要求取消额外Run登录启动项：register只清理旧OpenWorldPortableTray，不再创建/写入Run；两个SCM服务保留AutoStart。托盘由现有守护检测已登录Explorer会话后约30秒拉起。所有自动路径均不启动Flutter主窗口；每登录会话通过Local mutex去重托盘。没有登录桌面时只运行后台服务。客户端不修改Windows通知策略，不承诺所有系统提示消失。
5. 应用Stop写RecoveryDisabled，清除临时恢复期限，禁用两服务并关闭故障动作；保持停用直到显式Start/双击。Exit仍关闭当前会话主GUI/托盘、正常停止主服务并记录30秒期限；到期只恢复服务/托盘，手动Disabled或删除服务优先。异常服务终止由SCM恢复，守护不再根据Stopped自行启动主服务；正常SCM停止有效。守护启动后首次可用桌面立即检查托盘，日常托盘缺失约30秒恢复；主服务内部server子进程沿用30秒恢复。系统调度不保证精确实时。
6. 卸载先发布Removed/RecoveryDisabled并清除期限，再禁用两服务、关闭故障动作、停删服务和旧Run值/卸载项；Disabled用于阻止已排队SCM重启。守护在非阻塞配置锁下检查撤销，避免重建/死锁。卸载后不恢复；再次双击或Start才重新安装服务，不重建Run项。保留程序文件和配置符合用户再次双击恢复要求。
7. 主窗口×显式关闭全部outgoing sessions和native子窗口后隐藏，Windows活动窗口为空也保留主引擎；－只最小化；托盘双击或Open恢复并重新登记主窗口。CM/installer关闭逻辑、非Windows和远控/账号设备认证保持。

不采用后台绕过授权安装、用户可写目录的SYSTEM服务、隐藏托盘、卸载后仍自我重建，也不通过旧完整安装器自动更新。现有服务/守护配置失败需明确报告并尝试恢复旧状态。系统管理员仍可变更ACL、服务和启动策略；旧普通安装器的文件/快捷方式保留，迁移兼容性需实机验证。

源码与V0交付；正式Windows构建、UAC、SCM、计时、双击/任务栏、多会话、退出/卸载竞态和重启均在[WIN-SVC-01—16](../../TEST_MATRIX.md)待验。未操作开发宿主的服务/注册表。

参考：[Microsoft Run/RunOnce](https://learn.microsoft.com/en-us/windows/win32/setupapi/run-and-runonce-registry-keys)、[windows-service 0.6](https://github.com/mullvad/windows-service-rs/blob/v0.6.0/src/service.rs)、[锁定tray-icon事件](https://github.com/tauri-apps/tray-icon/blob/d4078696edba67b0ab42cef67e6a421a0332c96f/src/lib.rs)、[锁定多窗口销毁](https://github.com/rustdesk-org/rustdesk_desktop_multi_window/blob/b47e8385e5a75d38319ad706a64b0ead3108b093/windows/flutter_window.cc)。

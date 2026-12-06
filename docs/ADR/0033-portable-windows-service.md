# ADR-0033：Windows便携服务、托盘与显式授权的30秒恢复

2026-12-06 / accepted for implementation / D-041；[任务T003](../tasks/T-2026-12-06-003-portable-windows-service.md)。

用户要求单EXE经UAC配置自启动服务，停止/卸载后再次双击恢复，正常启动仅托盘；主窗口×关闭远程会话并收起、－只最小化、托盘双击打开。随后明确30秒守护也恢复主动退出，只有卸载停用守护；菜单不加恢复时间说明。此决定覆盖T003前阶段“主动停止后仅下次双击恢复”的草案。

1. 分发仍自解压单EXE。launcher独立requireAdministrator manifest，按系统UAC策略提升；内层runner不要求每次登录提升。首次配置必须获管理员授权，不绕过UAC。
2. payload保留在管理员保护的Program Files/OpenWorldPortable/build-<timestamp>；拒绝重解析点和越界，配置交接目录仅SYSTEM/管理员可读。服务不引用下载/临时目录。保留旧版本以便回滚，不声称无文件/注册表的纯绿色运行。
3. 一个OpenWorld主服务和一个OpenWorldWatchdog守护服务，各自按固定名称复用，均为AutoStart。守护在SCM可见。已识别旧产品主服务复用对象并切换payload，不覆盖原安装文件；陌生同名服务拒绝覆盖。
4. 双击bootstrap只配置服务并启--tray；主服务只--service；守护只--portable-watchdog-service；用户登录Run只--tray。所有自动路径均不启动Flutter主窗口；每登录会话通过Local mutex去重托盘。没有登录桌面时只运行后台服务。
5. 停止/主动退出暂时停用当前运行，守护约30秒后恢复。意外服务/托盘退出也延迟30秒恢复，主服务内部server子进程采用同样延迟。显式启动可立即恢复；右键停止运行并退出会关闭当前会话主GUI和托盘。系统调度和错误重试不能视为精确实时保证。
6. 卸载先发布Removed，再停删守护、主服务和登录/卸载项。守护恢复在配置锁下检查Removed，遇卸载锁竞争不等待，避免反向重建/死锁。卸载后不恢复；再次双击或Start才重新安装。保留程序文件和配置符合用户再次双击恢复要求。
7. 主窗口×显式关闭全部outgoing sessions和native子窗口后隐藏，Windows活动窗口为空也保留主引擎；－只最小化；托盘双击或Open恢复并重新登记主窗口。CM/installer关闭逻辑、非Windows和远控/账号设备认证保持。

不采用后台绕过授权安装、用户可写目录的SYSTEM服务、隐藏托盘、卸载后仍自我重建，也不通过旧完整安装器自动更新。现有服务/守护配置失败需明确报告并尝试恢复旧状态。系统管理员仍可变更ACL、服务和启动策略；旧普通安装器的文件/快捷方式保留，迁移兼容性需实机验证。

源码与V0交付；正式Windows构建、UAC、SCM、计时、双击/任务栏、多会话、退出/卸载竞态和重启均在[WIN-SVC-01—16](../../TEST_MATRIX.md)待验。未操作开发宿主的服务/注册表。

参考：[Microsoft Run/RunOnce](https://learn.microsoft.com/en-us/windows/win32/setupapi/run-and-runonce-registry-keys)、[windows-service 0.6](https://github.com/mullvad/windows-service-rs/blob/v0.6.0/src/service.rs)、[锁定tray-icon事件](https://github.com/tauri-apps/tray-icon/blob/d4078696edba67b0ab42cef67e6a421a0332c96f/src/lib.rs)、[锁定多窗口销毁](https://github.com/rustdesk-org/rustdesk_desktop_multi_window/blob/b47e8385e5a75d38319ad706a64b0ead3108b093/windows/flutter_window.cc)。

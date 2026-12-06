# 开放世界 Windows 独立清理脚本

文件：[cleanup-openworld.cmd](cleanup-openworld.cmd)。面向 Windows 10/11，使用系统 Windows PowerShell 5.1、.NET Framework 和 Win32 API，不需另下载工具。它是单独手动运行的工具，不会被客户端自动创建或执行。

将 CMD 放到桌面或下载目录，双击并允许 UAC。脚本会关闭本程序，并可能强制结束实际占用待删文件的其他普通应用；运行前保存工作。完整清理会删除本机保存的配置、账号登录状态、连接记录和日志。不要把脚本或需要保留的原始安装包放在下列清理目录里，也不要在清理过程中再次启动客户端。

只查看当前目标、不执行清理，可在命令行运行：

```bat
cleanup-openworld.cmd --preview
```

## 清理范围

- 验证可执行路径后，撤销恢复，禁用并删除 `OpenWorld`、`OpenWorldWatchdog` 两项服务，结束这些运行目录中的程序进程。
- 系统实际 Program Files 位置下的 `OpenWorldPortable`，包含全部构建版本和配置交接目录。
- 已登记 Windows 用户以及 LocalService、NetworkService、SYSTEM 配置目录中的 `AppData\Roaming\OpenWorld` 和旧便携目录 `AppData\Local\OpenWorld`。
- `ProgramData\OpenWorld`、`Windows\Temp\OpenWorld` 专属数据；已知临时目录中的 `openworld_printer_*`、限定名称的旧辅助脚本以及空的 `.openworld` 会话占位文件。共享 Temp 目录本身不会被清空。
- HKLM 和已加载 HKU 中可执行路径确属上述运行目录的 Run 值；系统/已登记用户 Startup 文件夹中指向这些目录的快捷方式；32/64 位便携服务状态和卸载登记。

普通安装版位于其他目录的服务、未知服务路径、外部目录、重解析点、系统关键进程、非本程序服务和系统目录中的其他进程不强制处理。不会挂载离线用户注册表、清除 Windows 事件日志/CNG 密钥库、删除服务器账号绑定、删除用户另行保存的下载或录像。位于桌面/下载等清理目录之外的原始自解压 EXE 保留；之后可再次双击重新部署。

## 文件占用、重试与结果

每轮先禁用服务并核对，再停止进程、删除服务和文件。普通文件无法删除时，通过 Windows Restart Manager 查询占用者，核对 PID、创建时间及程序路径后尝试强制停止，再进入下一轮删除。不会按 `openworld.exe` 等映像名批量杀进程。

最多自动处理 30 轮，每轮之间等待 2 秒，具体总时间取决于文件量和 Windows API。目录锁、系统保护、权限不足、非预期路径或持续被其他程序重建的内容可能无法解除；这时返回非零并明确列出残留，不能承诺绕过所有系统限制。解决日志中的原因后可重复运行。

只有目标目录/服务/进程/启动项及登记连续两次核验不存在，才显示 `SUCCESS` 并返回 `0`。取消 UAC 返回 `5`，未完成返回 `2`。通过预检查后，执行日志以 `OpenWorld-cleanup-日期时间-随机值.log` 保存在脚本旁，脚本和日志保留，方便重试和核查。预检查失败时查看控制台错误；提权窗口发生错误会等待按 Enter，避免错误提示立即消失。

## 当前验证

用户已回传一次执行成功日志：结束程序进程后，两轮检查均无目标残留。该样本未注明Windows版本，也没有重启后复查或完整文件占用场景记录，不代表所有环境均已验证。

已进行 Windows PowerShell 5.1 语法解析、源码与 Win32 API 静态核对。尚未在 Windows 10/11 隔离虚拟机执行实际卸载或文件占用场景；未对当前电脑执行清理，也未编译客户端。正式验收见[任务 T013](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

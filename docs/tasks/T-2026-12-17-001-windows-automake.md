# T-2026-12-17-001 Windows MSYS2 依赖修复

## T0–T4 范围和决定

用户要求更新并修复。起点为 test/a703b6a，参考 [Baseline28](../BASELINE/BASELINE_INDEX.md)。日志 1_Windows EXE.txt 第 550 行显示 pacman 无法解析 automake1.16。目标是恢复 Windows 依赖安装并保留 FFmpeg 和固定版本 vcpkg 需要的 compile 路径。仅改 Windows workflow 与工程记录，无版本、权限、签名或 Android 变更。

## T5–T8 实施与验证

使用 automake-wrapper，优先保留原有目录。缺失时在临时 runner 内将旧目录联接到包含 compile 的最高版本目录。缺少可用脚本时明确失败。回滚仅需还原 workflow 对应改动，旧包缺失时仍会失败。

《编译验证需求》用户追加授权将修复提交推送至 test，单次运行 GitHub Actions 的 Build OpenWorld Clients-BT，选择 Windows / 常规编译，核对 MSYS2 安装、compile 检查、vcpkg install 及 EXE 上传。提交前 PowerShell 语法与 git diff --check 通过。运行结果以本提交对应的 workflow_dispatch 为准。

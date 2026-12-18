# Windows Flutter SDK 解压环境

## T0–T4 检查与范围

起点 test/6669f2d，参考 [Baseline29](../BASELINE/BASELINE_INDEX.md)（OW-BL-2026-11-21-956ecf4-embedded-adb-worktree）。用户授权修复 Windows 编排、提交推送及编译。仅处理客户端 test 的 Windows 常规编译，保留未跟踪快捷方式。

[运行 #52](https://github.com/adb-shell/A-Shell-You/actions/runs/50271177072/job/155053672315) 已在 MSYS2 安装 unzip。Flutter SDK 缓存未命中，下载完成后 Git Bash 在 setup.sh 第 55 行找不到 unzip，退出 127。

## T5–T8 实现与验证

复用可用的 unzip。缺失时仅将调用 MSYS2 unzip.exe 的临时脚本目录加入 GITHUB_PATH，保持 MSVC 的工具优先级。不增加下载或变更缓存、签名、产品版本。回滚时移除 Flutter Action 前新增的两个 Windows 步骤。

《编译验证需求》从仓库根工作流 Build-Clients-BT.yml 选择 test / Windows / 常规编译。按 BCF-07 在后续 Git Bash 步骤用 Flutter 相同参数试解压并检查内容，再核对 Flutter 安装、Windows 编译和产物上传。SDK 缓存命中和完整下载分别记录。

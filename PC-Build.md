# Windows x64 本机构建

面向已有 Windows 构建机。入口是仓库根目录的 [build.cmd](build.cmd)。使用 GitHub 托管环境时直接读 [Actions 指南](docs/BUILD_CLIENTS_ACTIONS.md)，无需照搬本机目录。

## 准备工具与依赖

| 项目 | 默认布局与检查点 |
|---|---|
| 编译器 | Visual Studio 2022 Build Tools 的 C++ 工具链与 Windows SDK。检查 `C:\DevTool\Microsoft Visual Studio\2022\BuildTools\VC\Auxiliary\Build\vcvars64.bat` |
| Rust | `C:\DevEnv\cargo` 和 `C:\DevEnv\rustup`，目标 `x86_64-pc-windows-msvc`，参考 Rust 1.75.0 |
| Flutter | `C:\DevEnv\flutter`，参考 Flutter 3.24.5 和随附 Dart。依赖以 [pubspec.yaml](flutter/pubspec.yaml) 及锁文件为准 |
| LLVM | `C:\DevTool\LLVM\bin\libclang.dll`，参考 LLVM 15.0.6。`LIBCLANG_PATH` 指向包含 DLL 的目录 |
| vcpkg | `C:\DevEnv\vcpkg\installed\x64-windows-static`。核对 [vcpkg.json](vcpkg.json) 中的 baseline 与本仓 overlay，提前准备 FFmpeg、Opus 等依赖 |
| 打包 | Git、Python 和 Brotli。确认当前 Python 能导入 brotli。检查 [生成器](libs/portable/generate.py) 和 [UAC 清单](libs/portable/manifest.xml) |

`DEVENV` 和 `DEVTOOL` 可调整默认根路径。脚本初始化 MSVC 环境后会重新设置 vcpkg 和 LLVM 路径。上表中的版本用于核对环境，具体参数见[构建系统](docs/AI_ENGINEERING/08_BUILD_SYSTEM.md)。

## 运行前后

1. 检查分支、提交、工作区及根目录 `.info` 是否齐全。不要在日志或文档中复制服务配置值。
2. 确认四个桥文件随源码签出。脚本会等待它们出现，不负责重新生成。
   - `src/bridge_generated.rs` 和 `src/bridge_generated.io.rs`
   - `flutter/lib/generated_bridge.dart` 和 `flutter/lib/generated_bridge.freezed.dart`
3. 获准构建后在仓库根目录运行 `build.cmd`。确认提示 10 秒后默认继续。脚本会清理指定的 Release 输出，再调用 [build.py](build.py) 完成 Flutter 与 Rust 构建。保留需另存的旧产物。
4. 检查 `flutter\build\windows\x64\runner\Release` 中的程序、库和资源。便携包只取本次 Release 内容，最后核对 `PC-Bulid\openworld.exe`。输出目录沿用脚本中的拼写。

## 常见失败

- **找不到头文件**　核对安装根目录、静态 triplet 及 include 下的 libavcodec、libavutil、opus。不要改用上游教程中的旧 baseline。
- **桥文件等待超时**　核对 Git 跟踪状态和当前分支。不要通过降级 extended_text 或手改生成文件绕过。
- **旧清单备份或路径检查失败**　先保全恢复材料，检查目录连接和真实输出路径。不要跳过保护检查。
- **打包失败**　区分 Release 构建和便携包生成，检查 Brotli、UAC 清单及 packer 退出码。当前入口不另行附加历史教程中的外部驱动包。

早期 RustDesk 环境教程见[历史索引](docs/HISTORY.md)。其中的上游下载、签名和重新生成步骤不适用于当前日常构建。

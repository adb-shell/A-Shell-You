# 脚本用途与执行边界

路径以仓库根目录为准。查阅脚本不需要执行它。

## 构建

| 入口 | 使用环境与用途 |
|---|---|
| [Build-Clients-BT.yml](../.github/workflows/Build-Clients-BT.yml) | 唯一手动云构建入口。参数、缓存和产物见 [Actions](../docs/BUILD_CLIENTS_ACTIONS.md) |
| [env.sh](../env.sh) · [build.sh](../build.sh) | Linux 本机 Android 环境与构建。前者会更改工具环境，后者模式 1 为 arm64，模式 2 为 universal。内部使用 [依赖脚本](../flutter/build_android_deps.sh) 和相应的 ndk_*.sh |
| [build.cmd](../build.cmd) | Windows 本机 x64 构建，调用 [build.py](../build.py) 和 [便携包生成器](../libs/portable/generate.py)，交付 PC-Bulid/openworld.exe |
| [ci/install_ubuntu_dependencies.sh](ci/install_ubuntu_dependencies.sh) | 仅供 Android Native 的 Ubuntu runner 安装依赖，需要 sudo。重试预算见 [08 构建系统](../docs/AI_ENGINEERING/08_BUILD_SYSTEM.md) |

## 检查工具

| 文件 | 验证范围 |
|---|---|
| [check_product_identity.py](check_product_identity.py) | Python 3.11+，只读检查当前产品命名、清单、JNI、桥接和兼容字段。无需 Git 历史 |
| [ci/test_install_ubuntu_dependencies.py](ci/test_install_ubuntu_dependencies.py) | 使用 Bash 模拟源切换、超时与安装失败，无法证明真实网络、权限或签名可用 |
| [ci/test_windows_device_key.py](ci/test_windows_device_key.py) | Windows 工作流中的设备密钥验证，依赖已生成的 openworld.dll |
| [ci/test_https_restore.py](ci/test_https_restore.py) · [ci/test_https_site_conflicts.py](ci/test_https_site_conflicts.py) | HTTPS 恢复、站点冲突的隔离检查，不能代替真实服务器验收 |

## 独立运维

以下工具会改变系统或服务状态，不属于日常构建或仓库整理步骤。

- [cleanup-openworld.cmd](cleanup-openworld.cmd) 用于 Windows 客户端清理，操作前阅读[范围与风险](cleanup-openworld.md)。
- [openworld-api-https.sh](openworld-api-https.sh) 管理服务端 HTTPS 配置、备份与恢复。需要单独的服务器操作授权。
- [deploy_zego_token_service.sh](deploy_zego_token_service.sh) 涉及语音 Token 服务部署，前置条件见[部署说明](../docs/ZEGO_TOKEN_SERVICE_DEPLOYMENT.md)。

## 已停用，保留原命令

- [flutter/build_android.sh](../flutter/build_android.sh) 依赖旧 NDK GCC 4.9，留作 AAB 打包历史参考。当前 APK 入口为 build.sh 或 Actions。
- [res/osx-dist.sh](../res/osx-dist.sh) 仍使用 RustDesk.app 和旧 DMG 命名，留作 macOS 签名与公证历史参考。

以上两项不由当前编排调用。停用标记仅作说明，直接执行仍会运行旧命令。平台专用工具可能由外部系统或维护者调用，退役前需核实用途。

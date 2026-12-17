# GitHub Actions 客户端编译

[构建系统](AI_ENGINEERING/08_BUILD_SYSTEM.md) · [排障](AI_ENGINEERING/09_DEBUG_SYSTEM.md) · [脚本清单](../scripts/README.md)

## 入口与参数

| 入口 | 文件 | 参数 |
|---|---|---|
| Build OpenWorld Clients-BT | [Build-Clients-BT.yml](../.github/workflows/Build-Clients-BT.yml) | Platform：Both / Android / Windows，默认Both；BuildMode：常规编译 / 原始编译，默认常规编译 |

在Actions选择Build OpenWorld Clients-BT、Run workflow，再选择实际已推送的分支。双端编译选Platform=Both；仅PC选Windows；通常使用BuildMode=常规编译。参数区分大小写，旧Build-Clients/Build-Clients-New入口及platform/android_arch参数不适用。Android固定aarch64/arm64-v8a；需要universal时使用正式Linux本地入口build.sh 2，并另行授权/验证。

“常规编译”复用受key约束的依赖/native构建缓存；“原始编译”跳过构建产物缓存恢复并清理相应输出，仍可复用工具和源码下载缓存，不等于断网或绝对无缓存编译。两种模式以实际workflow条件为准，不改变产品功能开关。

## 产物

| 平台 | 文件 |
|---|---|
| Android | openworld-android-aarch64.apk（Release编译、临时测试签名） |
| Windows | openworld-windows-x64.exe自解压程序；openworld-windows-x64.zip完整Release bundle |

成品从Actions运行页Artifacts/下载链接获取，保留14天；Android内部native中间产物保留1天，过期后需重新执行完整相关job。另有build-info、SHA256SUMS、解析依赖/锁文件和签名证据，准确清单以产物为准。Android APK等待native完成；Windows独立job，分别上传ZIP与EXE。

Android每次运行生成临时测试keystore并执行apksigner verify，证书不同的包不能直接覆盖安装；卸载会清除应用数据，保留数据需另行设计稳定签名。当前Windows也使用临时自签名Authenticode测试证书，签名只在runner临时信任环境验证，不代表用户设备信任或生产发布签名。私钥不随artifact上传。ZIP应完整解压运行，不能只取其中主EXE。

## 工具链和边界

源码固定Rust 1.75.0、Flutter 3.24.5、cargo-ndk 3.1.2、NDK 27.2.12479018、Android API21/Build Tools34、JDK17、command-line tools12266719；vcpkg baseline为6f29f12e82a8293156836ad81cc9bf5af41fe836。Hosted runner为Ubuntu22.04/Windows2022，Windows LLVM15.0.6；宿主patch/下载源仍可能变化，不能由版本固定推定完全可复现。

- CI独立配置SDK/NDK/vcpkg并直接调用cargo-ndk、Flutter，Windows调用build.py和portable/generate.py，不运行本地build.sh/env.sh/build.cmd。
- Android Native 先安装系统依赖，再构建 arm64 库。Android APK 作业核对 ABI 和 libopenworld.so、libc++_shared.so、libflutter.so、libapp.so，排除 libadb.so。此步骤未单独验证 scrcpy 资产。
- Windows 使用 MSYS2 与 vcpkg，编译后以 openworld.dll 运行 test_windows_device_key.py。只打包本次 Release 及其插件和库，原有外部驱动功能的可用性仍需正式验收。
- 沿用tracked FRB桥，不以本任务自动生成或修改协议/桥文件。
- contents: read、checkout不保存凭据、直接Actions引用固定SHA；没有push/PR自动构建触发器，没有生产签名Secrets依赖。
- 本地构建机继续使用[build.sh](../build.sh) / [build.cmd](../build.cmd)，流程与CI相互独立。

## 如何判断是否成功

1. 核对分支、提交 SHA、Platform 与 BuildMode。HTTP 204 只说明手动请求被接受。
2. Android APK 依赖 Android Native。Windows EXE 独立运行。单端编排中另一平台显示 skipped 属于预期。
3. 失败时从最早失败的步骤读取错误。Android 依赖超时和 Windows Automake 路径问题见[排障指南](AI_ENGINEERING/09_DEBUG_SYSTEM.md)。
4. 交付前分别检查作业结论、上传结果、构建信息中的源码与文件摘要。将 run、签名类型、验证范围和未验证项写入[对应任务](tasks/)。没有查看结果时记录为未知。

临时签名、构建成功或产物上传都不能代替设备验收与生产发布审批。

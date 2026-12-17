# OpenWorld 项目总览

OpenWorld 是基于 RustDesk 的客户端工程。Windows、Android 是当前手动云构建目标。阅读：[架构](01_ARCHITECTURE.md) · [源码地图](02_SOURCE_MAP.md) · [专题导航](../README-ZH.md) · [当前快照](../../.codex/PROJECT_STATE.md)。

## 1. 项目身份

OpenWorld 是 RustDesk 的深度二次开发产品，Android 可见名称为 `开放世界`。当前身份锚点：

| 项目 | 当前值 | 源码锚点 |
|---|---|---|
| Rust package/library | `openworld` / `openworld` | `Cargo.toml` |
| Rust version | `2.0.26` | `Cargo.toml` |
| Flutter package/version | `flutter_hbb` / `2.0.26+59`；内部包名保留 | `flutter/pubspec.yaml` |
| Runtime app name | `OpenWorld` | `libs/hbb_common/src/config.rs::APP_NAME` |
| Product display name | `开放世界` | `src/common.rs::get_display_app_name`、Flutter `appName` |
| Android package | `com.openworld.me` | `flutter/android/app/build.gradle` |
| Android labels | application/后台/launcher `开放世界` | strings.xml + manifest activity-alias |
| Android scheme | `openworld` | `flutter/android/app/src/main/AndroidManifest.xml` |
| Android native library | `libopenworld.so` | `build.sh`, `pkg2230.kt`, `native_model.dart` |
| Windows native library | `openworld.dll` | `flutter/windows/CMakeLists.txt`, `native_model.dart` |

当前`APP_NAME = OpenWorld`、macOS `ORG = com.openworld`，来源为2026-11-07[产品身份迁移](OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。2026-10-12迁移中`ORG = me`及Baseline22均为历史状态。RustDesk内部类型名、第三方仓库URL、驱动名和外部兼容字段按用途保留；Flutter内部package保持 flutter_hbb。

## 2. 来源与追溯

仓库有 RustDesk 上游兼容路径，准确的上游分叉提交未确认。原有的 DaXianDesk、AShell 等名称出现在历史和部分外部合同中。版本演进查[基线](../BASELINE/BASELINE_INDEX.md)，设计取舍查[决策记录](../ADR/README.md)，旧接管材料查[历史索引](../HISTORY.md)。

## 3. 按职责区分

| 边界 | 当前实现 |
|---|---|
| 设备侧 | Flutter 界面、Rust 会话与媒体、Android Java/Kotlin 服务、Windows 平台层 |
| 配置与认证 | [服务器配置](15_SERVER_PROFILES.md)区分 Android 和两套 PC 配置。[产品账号设备认证](18_ACCOUNT_DEVICE_SECURITY.md)、远程连接授权与[会话内人工核对](17_IDENTITY_VERIFICATION.md)分别维护 |
| 外部依赖 | 注册、中继、产品 API、语音 Token、驱动及签名环境分别登记在[外部资产表](../../EXTERNAL_ASSET_REGISTRY.md) |

## 4. 产品能力全景

### 4.1 当前活跃能力（`active`）

- 控制端与受控端远程会话、密码/点击确认/2FA/trusted-device 认证。
- 视频采集、编码、传输、解码、纹理/RGBA 显示、多显示器和画质/QoS。
- 键鼠/触控输入、剪贴板、文件剪贴板、文件传输、端口转发、截图、录制、终端。
- Flutter 桌面多窗口、移动端 UI、旧 Sciter UI 兼容面。
- Android `MainService`、`MediaProjection`、Accessibility 输入、normal/SKL/ignore 三帧源、黑屏、防触、Dev 自动点选、状态监测和自动重连。
- Android 当前 ADB 入口见[本机](12_LOCAL_ADB.md)、[远程](13_REMOTE_ADB.md)、[媒体](14_ADB_MIRROR.md)和[内置服务](16_EMBEDDED_ADB.md)。旧 LADB 与二维码路径已退役。
- Windows DXGI/GDI capture、privacy mode、Amyuni virtual display、输入注入与 portable service。
- Flutter 产品账号、地址簿、设备组、Rust OIDC client、sync/heartbeat/downloader。
- ZEGO 1v1 语音媒体；Rust 仅承载邀请/状态控制。

### 4.2 休眠、兼容或构建条件能力

- `src/hbbs_http/record_upload.rs`：实现存在，但 `ENABLE` 没有启用路径，当前为休眠能力。
- `plugin_framework`：仅特定 desktop Flutter feature 组合编译。
- RustDesk IDD：代码存在，但当前 `virtual_display_manager::IDD_IMPL` 选择 Amyuni。
- `cli` feature：接口签名已静态漂移，需正式环境确认是否可编译。
- `src/ui/` Sciter：遗留兼容面，不应当作新功能主入口。
- `libs/scrap/src/android/ffi.rs`：未由 `android/mod.rs` 导出，是兼容参考而非运行主路由。

### 4.3 仓库外能力（`external`）

本仓库不包含：

- `hbbs` rendezvous server、`hbbr` relay server。
- 产品 API server、用户/设备/Token 数据库、schema、migration、backup/restore。
- ZEGO Token 服务端源码的独立受控仓库与生产密钥管理系统。
- 生产监控、发布平台、证书/密钥托管和灾备配置。

`src/server.rs` 是终端设备上的受控端服务，不是 `hbbs`。

所有仓外服务、database、driver、binary、signing 和 release infrastructure 的接管状态统一见根目录 `EXTERNAL_ASSET_REGISTRY.md`。

## 5. 核心技术路线

1. Rust 负责网络会话、协议、媒体/输入/文件服务、平台能力与 FFI。
2. Flutter 负责主产品 UI、session/model 状态和多平台窗口。
3. Android 由 Flutter MethodChannel + Rust FFI/JNI + Kotlin service 三层共同组成；任何运行时改动都可能跨层。
4. Windows 继续使用 RustDesk 平台底座，并叠加 Amyuni driver、隐私窗体和注入辅助进程。
5. OpenWorld 控制端会话固定请求 relay；受控端仍保留上游 direct/punch/LAN/NAT 代码，不能称为全局移除直连。
6. ZEGO 是独立 RTC 媒体旁路；旧 RustDesk `audio_service` 不承担当前语音媒体。
7. 产品账号 API 与远控会话认证是两套边界，不能混为一个“登录”。

## 6. 风险与验收

- [服务器配置源](../../libs/hbb_common/src/server_profiles.rs)中各配置的 API 使用 HTTPS，语音 Token 地址仍使用 HTTP。其他请求要沿实际调用链核对，不能据此推断所有传输都已加密。
- 对配置、凭据和授权的审查见[安全模型](10_SECURITY_MODEL.md)。诊断与文档中避免复制敏感值。
- JNI 帧缓冲区生命周期、跨线程访问、端点授权和高权限驱动仍需专项验证。检查项见[测试矩阵](../../TEST_MATRIX.md)。
- 运行结果与构建结果各自记录。[路线图](11_ROADMAP.md)用于规划。维护规则从[工程入口](../../PROJECT_START_HERE.md)读取。

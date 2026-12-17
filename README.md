# 开放世界 · OpenWorld

基于 [RustDesk](https://github.com/rustdesk/rustdesk) 深度开发的远程协作客户端。Rust 提供连接、协议和媒体服务，Flutter 提供桌面与移动界面。当前仓库的云构建覆盖 **Windows x64** 和 **Android arm64**。

[English overview](docs/README-ZH.md#english) · [工程入口](PROJECT_START_HERE.md) · [构建说明](docs/BUILD_CLIENTS_ACTIONS.md) · [历史索引](docs/HISTORY.md)

## 从哪里开始

| 目标 | 入口 |
|---|---|
| 了解客户端与服务端的分工 | [项目总览](docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md) · [架构图](docs/AI_ENGINEERING/01_ARCHITECTURE.md) |
| 按功能查找实现 | [源码地图](docs/AI_ENGINEERING/02_SOURCE_MAP.md) · [专题导航](docs/README-ZH.md) |
| 查找脚本、区分本地与云端构建 | [脚本清单](scripts/README.md) · [本地工具链](docs/AI_ENGINEERING/08_BUILD_SYSTEM.md) |
| 定位问题、核对验证范围 | [排障指南](docs/AI_ENGINEERING/09_DEBUG_SYSTEM.md) · [测试矩阵](TEST_MATRIX.md) |
| 参与维护 | [开发流程](DEVELOPMENT_WORKFLOW.md) · [决策记录](docs/ADR/README.md) · [历史基线](docs/BASELINE/BASELINE_INDEX.md) |

## 构建与使用边界

[手动工作流](.github/workflows/Build-Clients-BT.yml) 的平台选项为 `Android`、`Windows` 和 `Both`。云端产物使用临时测试签名。Android 跨运行安装可能因证书变化而失败，Windows ZIP 需完整解压。版本以 [Cargo.toml](Cargo.toml) 和 [Flutter 清单](flutter/pubspec.yaml) 为准。

`src/server` 是设备上的受控端实现。账号 API、注册与中继服务、语音服务等依赖见[外部资产登记](EXTERNAL_ASSET_REGISTRY.md)。只在获得授权的设备上使用远程功能。提交问题时请遮盖密码、令牌、设备标识和服务地址。

## 来源与许可

本仓库沿用 [GNU AGPL v3](LICENCE)。保留上游及第三方署名和许可。参见[贡献说明](docs/CONTRIBUTING-ZH.md)、[行为准则](docs/CODE_OF_CONDUCT-ZH.md)和[安全说明](docs/SECURITY.md)。

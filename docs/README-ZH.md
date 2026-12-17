# OpenWorld 文档导航

[仓库首页](../README.md) · [维护入口](../PROJECT_START_HERE.md) · [脚本职责](../scripts/README.md)

## 按问题找文档

| 问题 | 推荐阅读 |
|---|---|
| 服务、会话和 UI 如何连接 | [00 总览](AI_ENGINEERING/00_PROJECT_OVERVIEW.md) · [01 架构](AI_ENGINEERING/01_ARCHITECTURE.md) · [02 源码地图](AI_ENGINEERING/02_SOURCE_MAP.md) · [03 模块](AI_ENGINEERING/03_MODULE_DESIGN.md) |
| Android 已连接却没有画面 | [04 Android 管线](AI_ENGINEERING/04_ANDROID_PIPELINE.md) · [09 调试](AI_ENGINEERING/09_DEBUG_SYSTEM.md) |
| Windows 采集、显示、服务或托盘 | [05 Windows 管线](AI_ENGINEERING/05_WINDOWS_PIPELINE.md) · [便携服务决策](ADR/0033-portable-windows-service.md) |
| 连接、服务配置与产品 API | [06 网络协议](AI_ENGINEERING/06_NETWORK_PROTOCOL.md) · [07 账号与 API](AI_ENGINEERING/07_API_SYSTEM.md) · [15 服务配置](AI_ENGINEERING/15_SERVER_PROFILES.md) |
| 构建、签名与产物 | [08 构建系统](AI_ENGINEERING/08_BUILD_SYSTEM.md) · [Actions](BUILD_CLIENTS_ACTIONS.md) · [Windows 环境](../PC-Build.md) |
| 权限、隐私及待改进项 | [10 安全模型](AI_ENGINEERING/10_SECURITY_MODEL.md) · [11 路线图](AI_ENGINEERING/11_ROADMAP.md) · [开发者模式](DEVELOPER_MODE.md) |
| ADB 实现与边界 | [12 本机](AI_ENGINEERING/12_LOCAL_ADB.md) · [13 会话](AI_ENGINEERING/13_REMOTE_ADB.md) · [14 媒体和输入](AI_ENGINEERING/14_ADB_MIRROR.md) · [16 内置服务](AI_ENGINEERING/16_EMBEDDED_ADB.md) |
| 区分会话核对与账号认证 | [17 会话验证](AI_ENGINEERING/17_IDENTITY_VERIFICATION.md) · [18 账号设备认证](AI_ENGINEERING/18_ACCOUNT_DEVICE_SECURITY.md) |
| 语音与外部服务 | [ZEGO 架构](ZEGO_VOICE_CALL_ARCHITECTURE.md) · [集成](ZEGO_VOICE_CALL_INTEGRATION.md) · [Token 服务](ZEGO_TOKEN_SERVICE_DEPLOYMENT.md) |

## 如何归档

- 可复用的行为、约束和排障方法更新到对应专题。新增专题在本表登记。
- 每次任务的变更与构建回执放在 [tasks](tasks/)，沿用 [任务模板](../TASK_TEMPLATE.md)。入口页只维护导航，不追加逐次交付日志。
- 长期取舍写入 [ADR](ADR/README.md)，冻结快照登记到 [BASELINE](BASELINE/BASELINE_INDEX.md)。旧路径查[历史索引](HISTORY.md)，当前工作查[状态快照](../.codex/PROJECT_STATE.md)。

## English

OpenWorld is a RustDesk-derived remote collaboration client. Start with the [source map](AI_ENGINEERING/02_SOURCE_MAP.md) and [manual CI guide](BUILD_CLIENTS_ACTIONS.md) for Windows x64 and Android arm64. CI uses temporary test signatures. See [contributing](CONTRIBUTING.md), [security](SECURITY.md) and the [AGPL license](../LICENCE).

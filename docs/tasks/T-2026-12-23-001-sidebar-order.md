# T-2026-12-23-001 · Shell栏按钮顺序

## 0. Task Metadata

| Field | Value |
|---|---|
| Status / T-State | complete / T8；按钮位置已改，剩余半屏遮罩由[T002](T-2026-12-23-002-half-screen-mask.md)完成 |
| Requester / Product Owner | 当前用户 |
| Principal Engineer / Primary Skill | Codex / openworld-flutter-engineer |
| Domain Owners / Security Reviewer | Codex，参考 openworld-master、Android 和 security skills |
| Release Owner | N/A，本任务未发布 |
| Created / Updated | 2026-12-23 |
| Source Branch / HEAD | test / 7d6e1b1 |
| Baseline ID | OW-BL-2026-11-21-956ecf4-embedded-adb-worktree，历史参考，当前源码以上述 HEAD 为准 |
| Initial Dirty State | 原有未跟踪 scripts/ci/ci.lnk，保留未动 |
| Risk / Required Verification | 本次位置调整 low / V3 窗口检查待执行 |
| Related ADR / D-ID | ADR-0023 为现有遮罩背景，未新增架构决定 |
| TEST_MATRIX / External Assets | Flutter Windows 窗口检查待验，外部资产无变化 |
| State / Work / Event | STATE-20261223-001 / 本任务 / CE-20261223-T001-01 |

## T0. Authority and Baseline

用户明确授权修改按钮位置和新增两种半屏遮罩。C2 允许范围内源码和文档修改，未授权 Git 写入、编译、测试、设备操作、版本或发布。本次只落实可独立交付的按钮位置调整。旧 Project State 的 HEAD 已过时，当前 Git 观察无源文件冲突。

## T1. Requirements

Shell栏的开验证移动到导航按钮组之后、点亮屏之前，保留点亮屏及既有按钮回调。原需求还包含无障碍、ADB 两条无文字半屏遮罩，并要求 PC 继续查看被遮挡内容，该部分未实现。

## T2. Impact Map

- Flutter 当前入口为 flutter/lib/desktop/adb/remote_adb_sidebar.dart。
- 仅移动现有 widget，布局高度、按钮数量、状态和回调均未变。
- Android/Rust/protocol/generated/config/API/资产均无变化。
- 安全评估覆盖现有遮罩与远程验证联动及伪装系统升级提示的背景，未扩展无提示隐藏手机端远程操作的能力。

## T3. Design

将现有开验证 widget 移到导航组分隔线后方，紧邻点亮屏。无需依赖、迁移、协议或新 ADR。未来回滚只需反向应用该处移动，无存储副作用。

## T4. Implementation Confirmation

当前用户明确要求修改代码并确保已确认的按钮位置，覆盖本次位置调整。新增隐蔽遮罩实现因安全边界停止，未把设计预览当成已交付功能。

## T5. Change Record

源码仅 remote_adb_sidebar.dart 的开验证 widget 位置变化。同步 14_ADB_MIRROR.md、本任务和全局记忆。事件 CE-20261223-T001-01。未修改生成物、版本、依赖或外部资产。

## T6. Verification

V0 检查源码顺序与 diff，确认返回、主页、多任务、分隔线、开验证、点亮屏的排列。检查 diff 空白错误。未执行编译、分析、测试、codegen 或设备操作。

《编译验证需求》须另获授权后在项目固定的 Windows Flutter 工具链中，从 flutter 目录执行 flutter analyze lib/desktop/adb/remote_adb_sidebar.dart，并在正式 Windows 构建中打开 Android 会话检查侧栏顺序、缩放和滚动。当前结果 NOT_RUN。

## T7. Documentation and Memory

14_ADB_MIRROR、Task History、AI Changelog、Change Event、Project State 和 Current Work 同步。Decision Log reviewed-no-change，N/A — no decision delta。External Asset Registry reviewed-no-change。历史基线保持。

## T8. Delivery

按钮位置调整已完成静态检查。用户随后确认两侧栏预览并授权把剩余半屏遮罩、15行槽高及两实现写入[T002](T-2026-12-23-002-half-screen-mask.md)；本文件保留原位置调整的历史回执。未删除或改写旧正文。

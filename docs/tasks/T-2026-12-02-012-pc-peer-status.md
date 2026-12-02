# T-2026-12-02-012：Windows 控 PC 隐藏 Android 状态组

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-02 Asia/Tokyo；complete / T8（源码/V0；V2/V3待验）。

## T0. Authority / Baseline

- 新修改任务，用户明确要求PC控PC时隐藏右上角Android状态栏；沿用本会话仅Windows客户端范围，C2源码与必要文档授权。T011提交/构建授权不继承，本轮不stage/commit/push、build/test/analyze/codegen、设备、删除/版本/发布或生产操作。
- 起点test/5c4da48，clean/index空，无活动任务；main/de1fff5。T011源码b2088a3已Windows V2成功，5c4da48仅回执，与记忆一致；旧构建不覆盖本次新修改。
- Primary：openworld-flutter-engineer，同一Codex实施和复核，无sub-agent；安全审查为显示边界自审，无权限/认证变化；Release owner N/A，本轮不构建。
- Baseline：[Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，OW-BL-2026-11-21-956ecf4-embedded-adb-worktree为历史锚点，实际源码以5c4da48为准。
- Risk low；交付V0、正式最高V3。Related ADR/D-ID：N/A — no decision delta；TEST_MATRIX：WIN-STATUS-01—03、FLT-02/07；外部资产N/A（后续正式构建沿用EXT-BUILD-002或004，无本次访问）。STATE-20261202-011-r2 / WORK-20261202-012-r1 / CE-20261202-T012-01。

## T1. Requirements

- 当前`RemoteStatusMonitors`只按OpenWorldStatusModel.show展示共享/无视/黑屏/穿透/加密等Android专用状态；该model默认show=true，PC被控端没有这些Android状态也会显示未知行。
- Windows控制端连接非Android（含Windows PC）或平台尚未知时，不构建Android状态组；连接Android时继续遵守原状态显示开关。保留通用QualityMonitor与独立验证码leadingStatus，不整体隐藏右上角容器。
- 不改Android被控runtime、状态包、stale/unknown模型、ADB输入、认证、采集、CM被控提示及聊天/语音。
- 不扩展到其他本机平台或摄像头页面；共享组件新增参数默认true，既有调用保持原行为。

## T2. Impact / Evidence

| Layer / Asset | Call Path / Classification | Change |
|---|---|---|
| Desktop UI | RemotePage._buildStatusMonitors → RemoteStatusMonitors；active/tracked | isWindows与FfiModel.isPeerAndroid决定展示门 |
| Shared UI | overlay.dart RemoteStatusMonitors；active/tracked | 默认true展示参数，与model.show相与；状态组和6px间距共用有效值 |
| Session state | peer_info → _pi.platform → notifyListeners → RemotePage既有AnimatedBuilder | 只读核对，按会话更新，无新listener/timer |
| Other callers | mobile remote/view_camera、desktop view_camera | 默认参数兼容，源码未改 |
| Native / Protocol / Assets | Rust/JNI/Android/FRB/DLL/driver | N/A，无变更 |

所有状态和生命周期继续归原session/RemotePage；无持久化配置写入、协议/ABI/生成物、依赖或版本变化；更新Windows控制端即可，不要求被控端升级。

## T3/T4. Design / Confirmation

- `showOpenWorldStatus: !isWindows || _ffi.ffiModel.isPeerAndroid`，已有FfiModel监听确保peer_info更新后重建；初始未知平台按非Android隐藏。
- 共享widget的有效显示值为新展示门与原model.show相与，QualityMonitor及leadingStatus独立；间距同门避免隐藏后残留空隙。
- 不采用关闭或重置OpenWorldStatusModel的方案，避免修改用户偏好或真实状态；不隐藏整个RemoteStatusMonitors以保留通用信息。
- 用户请求精确授权这项显示修复，无新增产品决策，不重复确认。ADR assessment：N/A — no decision delta。
- 回滚为正常逆向两个Dart文件本任务改动，无数据迁移；如发现用户重叠改动、额外平台或原生/协议需求，回到T2再定范围。

## T5. Change Record

仅`flutter/lib/desktop/pages/remote_page.dart`与`flutter/lib/common/widgets/overlay.dart`产品变更；无已有用户改动需覆盖。新增参数为普通Dart widget参数，无生成桥更新。CE-20261202-T012-01记录实现，必要文档随任务同步。

## T6. Verification

- V0：PASS。复核2Dart局部diff、平台门与默认值、peer_info写platform后notifyListeners及RemotePage既有FfiModel监听、共享widget全部4个调用点（仅普通desktop remote显式传门）；间距与状态同门，QualityMonitor及leadingStatus保持独立。git diff --check、变更范围和新增本地链接通过。未运行项目测试/analyzer/formatter。
- V1/V2/V3：NOT_RUN，未授权；V4/V5：N/A，无服务/发布变化。WIN-STATUS-01—03覆盖Windows→PC、Windows→Android及平台晚到/切换与显示偏好。

### 《编译验证需求》

- 命令：仓库根目录`build.cmd`；或后续明确授权现有Build-Clients-BT的Windows/常规编译。
- 环境：PC-Build.md定义的正式Windows环境，项目锁定Rust/Flutter/VS/vcpkg；本机不执行。
- 验证目标：Windows控制Windows及其他PC平台时无Android状态组；连接Android正常显示并遵守开关；质量监控、验证码面板、初始未知/peer_info晚到、重连/多会话及其他本机平台行为保持。

## Security / Release Review

只过滤控制端不适用于PC的Android状态行，不改变远控授权、被控通知、设备真实状态或日志；无数据/凭据/驱动/注入/license delta。旧T011 V2成功不代表本批已编译，G2/G3无本批新证据。

## T7. Documentation / Memory

已同步03_MODULE_DESIGN、05_WINDOWS_PIPELINE、TEST_MATRIX、TASK_HISTORY、PROJECT_STATE、CURRENT_WORK、CHANGELOG_AI、CHANGE_EVENT_LOG；STATE/WORK-20261202-012-r2 / CE-20261202-T012-01/02。Decision/ADR/Baseline/External Registry/安全模型/构建流程/入口/Skills为N/A — 无对应变化。

## T8. Handoff

源码实现与V0交付完成，2Dart+9Markdown共11文件留test/5c4da48工作区，index空，无用户文件覆盖；CURRENT_WORK最后关闭。正式窗口显示仍verification-required，WIN-STATUS-01—03 NOT_RUN；无提交/编译/测试/设备/监控，版本和main/de1fff5保持。下一执行门是正式Windows构建及运行验证，不自动继承上轮已完成构建授权。

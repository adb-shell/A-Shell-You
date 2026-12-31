# OpenWorld Architecture Decision Records

2026-12-31 [ADR-0035 再修订](0035-android-adb-call-mask.md)（T-2026-12-31-003）：API34+ 无障碍通话改 alpha255 不透明覆盖 + `takeScreenshotOfWindow` 干净窗口截图经 `pushCallCleanFrame` 注入，PC 不再看到遮罩、手机不再透色；API<34 保留 alpha248 回退但修复 ImageReader row stride 反推。takeScreenshotOfWindow 限频约2–3fps且仅主应用窗口。

2026-12-31 [ADR-0035 增量修订](0035-android-adb-call-mask.md)（T-2026-12-31-002 / D-043 增量）：头像源上限 5 MB；修复自定义头像 shader 矩阵导致的安卓空白；实现无障碍通道——`acc_call_on/off`、字段32—34、覆盖位图原生 ARGB 遮罩、逐像素反推 + 最近干净 raw 帧补齐头像/文字区；明确为近似还原而非无损。

2026-12-31新增 [ADR-0035 Android ADB Shell 通话遮罩](0035-android-adb-call-mask.md)，D-043：PC 顶栏电话按钮打开通话遮罩面板，支持头像/名称/三套样式；字段41追加 `call_on/call_off` 与字段26—31；Android App 渲染透明底 PNG，ADB helper 在黑层上叠加同样排除采集的 UI 图层；旧全屏黑屏/半屏互斥保留，无障碍仅面板说明。源码/V0，正式双端/真机待验。

2026-12-23新增 [ADR-0034 Android 上半屏黑屏遮罩（无障碍与 ADB Shell 双入口）](0034-android-half-screen-mask.md)，D-042：两侧栏在穿透下方增加开/关遮罩，无障碍用 `TYPE_ACCESSIBILITY_OVERLAY` 上半屏近黑 + 仅上半幅 raw 恢复，ADB 用排除采集的 `SurfaceControl` 上半屏图层；两种模式互斥，PC继续见底层画面。源码/V0，正式双端/真机待验。

2026-12-06新增 [ADR-0033 便携Windows服务与托盘](0033-portable-windows-service.md)，D-041：单EXE经UAC配置服务/守护，主动退出也30秒恢复、卸载撤销；主窗口×断开远程并收托盘、－只最小化、托盘双击打开。源码/V0，运行待验。

2026-12-05新增 [ADR-0032 产品账号设备密钥](0032-account-device-keys.md)，D-040；管理员激活、TPM、HTTPS、认证会话限额，实机边界见合同。

2026-12-02：[ADR-0031补充](0031-session-identity-code.md)，D-039；PC深色侧面板、v2显式normal/accessibility/adb、v1 normal兼容；已激活ADB仅作本应用启动，不自动授权或改变服务生命周期。源码/V0，正式双端/OEM待验。

2026-12-01：[ADR-0031：会话验证码与人工核对](0031-session-identity-code.md)，D-039；PC显式发起、App内六位码自动回传，仅人工比较，无自动授权。test/fc1e930工作区源码/V0，正式双端/真机待验。

2026-11-21新增 [ADR-0030：App-private Privileged Service](0030-app-private-privileged-service.md)，accepted for implementation / D-038；替代0018/0025中常态adbd依赖和自动无线恢复部分。T001实现febf7f0已推送且双编译通过；T002在test/e137d44上继续完善保活/恢复，仅V0、未提交构建，旧run44883517881不覆盖；设备与安全验收仍待证。

当前：[ADR-0029：集中端点与PC服务器配置切换](0029-central-server-profiles.md)，D-036；实现与编译修复来自test/a8abdd4，本轮纳入main，正式运行验证待证。

同时沿用：[ADR-0028 开发者画面优先](0028-developer-screen-priority.md)，D-035 / T-2026-11-07-004；功能源码25bc2ce已推送test，现纳入[main合并基线](../BASELINE/27_MAIN_DEVELOPER_PRIORITY_BASELINE_2026-11-11.md)。本轮沿用该决定，V0，历史编排结果未知，多PC/语音验收待证。

当前产品身份：[ADR-0027 开放世界产品身份](0027-openworld-product-identity.md)，D-034 / T-2026-11-07-001。替代ADR-0014的当前命名；以下日期记录保持历史含义。

当前：[ADR-0026 ADB节点读取与App绘图分离](0026-adb-app-side-rendering.md)，D-031 / T-2026-10-16-001，补录227bbe0/a2fc3c3/e5c80ad。更新0023/0024的绘图进程职责，保持0025隔离与同步边界；V0、设备验证待证。以下为历史索引说明。

当前：[ADR-0025 ADB执行通道隔离与设备状态推送](0025-adb-lanes-and-state-sync.md)，D-030 / T005，补录80887c1—ee4c99b既有决定。替代0020中无push的描述，保留无PC周期status/无QR；补充0018及0021—0024，V0。以下为历史索引说明。

2026-10-14当前：[ADR-0024 独立ADB节点穿透与真实屏幕几何](0024-adb-layout-and-geometry.md)，D-029；补充0021—0023，不改原采集/无障碍，V0。

2026-10-14当前：[ADR-0023 ADB独立黑屏遮罩](0023-adb-private-overlay.md)，D-028；设备拥有、排除采集、多PC共享开关，V0。以下为此前快照。

2026-10-14当前：[ADR-0022 主界面ADB与连续截图](0022-inline-adb-screenshot.md)，D-027；替代0021浮动展示部分，继续其独立媒体/触摸与多PC规则，V0。

2026-10-14新增：[ADR-0021 独立scrcpy投屏与ADB优先触摸](0021-independent-scrcpy-mirror.md)，accepted for implementation，D-026；仅V0，构建/真机待验证。

最后更新：2026-07-12  
治理状态：`accepted`

> ADR 记录长期架构选择的 context、alternatives、decision、consequences、migration、verification 和 replacement。ADR 被接受不授权代码修改、Git、编译、删除、版本、签名或发布；仍须执行 `AI_TASK_EXECUTION_PROTOCOL.md` 的 C2/C3。

## 1. 何时必须创建 ADR

- 跨域长期架构、protocol/schema/identity/trust-boundary 变化。
- Android、Windows、Network、API 的长期运行不变量。
- 外部 service、database、driver、binary、RTC 或 build/release 路线选择。
- 安全模型、AI 工程真相层、任务协议或治理机制变化。
- 有实质备选方案、迁移成本、兼容窗口或长期技术债的决定。

普通 bug、遵循既有 ADR 的实现、一次性 task/build/release、纯源码事实和未批准 roadmap 不单独创建 ADR。

## 2. 编号与文件规则

- 文件名：`NNNN-short-kebab-case-title.md`；标题：`# ADR-NNNN: Title`。
- 四位编号单调递增，永不复用、重编号或删除。
- ADR ID 与 `.codex/DECISION_LOG.md` 的 `D-NNN` 独立，通过 `Related Decision Log` 关联。
- accepted/rejected/deprecated/superseded ADR 原地保留；实质改变必须创建新 ADR 并建立 supersession link。
- accepted ADR 只允许修正文法、链接和追加 evidence/amendment history。

## 3. Status Lifecycle

| Status | 含义 |
|---|---|
| `proposed` | 正在评审，不能作为实施授权 |
| `accepted` | 获得明确 decision owner 批准的当前决定 |
| `rejected` | 已评审但未采用 |
| `withdrawn` | 决定前撤回 |
| `deprecated` | 为兼容保留，但不用于新增路径 |
| `superseded` | 被明确的新 ADR 替代 |
| `retrospective` | 当前实现/历史可证实，但原批准、理由或备选不完整；不等于 accepted |

另行记录 `Record Type`（`contemporaneous`/`backfill`）、`Implementation State` 和 V0—V5。ADR status、实现状态与验证状态不得混写。

```text
proposed -> accepted | rejected | withdrawn
accepted -> deprecated | superseded
retrospective -> 只有 decision owner 重新批准才可 accepted
```

## 4. Workflow

1. 从 `ADR_TEMPLATE.md` 复制新文件并分配下一个编号。
2. 填写 context、drivers、options、security、compatibility、migration、verification 和 rollback。
3. `proposed` ADR 进入 domain/security/release review；缺失字段写 `unknown`，不得补猜。
4. 由明确 decision owner 记录 accepted/rejected；AI、sub-agent 或源码存在不能自动批准。
5. 将轻量批准流水追加到 Decision Log，将实施任务记录到 Task History。
6. 实施后更新 implementation/evidence，不把未运行的验证写成 pass。
7. 决定改变时创建 superseding ADR；旧记录不删除。

## 5. Records Index

| ADR | Title | Status | Type | Related D-ID | Implementation / Verification |
|---|---|---|---|---|---|
| 0000 | Adopt Architecture Decision Records | accepted | contemporaneous | D-013 | implemented / V0 |
| 0001 | Retain RustDesk-derived Core | retrospective | backfill | D-001 | implemented / V0；fork point unknown |
| 0002 | AShell Product Identity | superseded by 0014 | backfill | D-002 | historical / V0 |
| 0003 | Controller Sessions Use Relay Only | accepted | backfill | D-003 | implemented / V0；V4 required |
| 0004 | Separate Android Core and Screen Share | accepted | backfill | D-004 | implemented / V0；V3 required |
| 0005 | Use `pkg2230` as Active Android JNI Route | accepted | backfill | D-005 | implemented / V0 |
| 0006 | First Frame Uses Normal Refresh Only | accepted | backfill | D-006 | implemented / V0；V3 required |
| 0007 | Keep Android ADB Local | superseded by 0015 | backfill | D-007 | historical；旧组件已退役 |
| 0008 | Use ZEGO for Voice Media | accepted | backfill | D-008 | implemented / V0；V4 required |
| 0009 | Use Amyuni as Active Windows Virtual Display | accepted | backfill | D-009 | implemented / V0；V3 required |
| 0010 | Keep GitHub Workflows Manual-Only | accepted | backfill | D-010 | implemented governance debt / V0 |
| 0011 | Adopt AI Engineering Truth Layer | accepted | backfill | D-011 | implemented / V0 |
| 0012 | Adopt Task Protocol and Permission Gates | accepted | backfill | D-012 | implemented / V0 |
| 0013 | Integrate a Safe Superpowers Subset | accepted | contemporaneous | D-013 | implemented / V0 |
| 0014 | AShell Product Identity | accepted | contemporaneous | D-015 | source edits / V0；formal build pending |
| 0015 | Retire Legacy Local ADB | accepted | contemporaneous | D-019 | source removal / V0；V2/V3 pending |
| 0016 | Independent Manual Client Actions | accepted | contemporaneous | D-020 | workflow source / V0；runner V2 pending |
| 0017 | [Isolated Phone-local ADB Client](0017-isolated-local-adb.md) | accepted | backfill | D-021 | 8662f23 / V0；由0018扩展远程能力 |
| 0018 | [Device-owned Remote ADB](0018-device-owned-remote-adb.md) | accepted | current | D-022 | de8bc76固化T004；后续权限/发现/刷新见0019/0020；多PC与构建待验证 |
| 0019 | [ADB Discovery and Independent Control](0019-adb-discovery-and-independent-control.md) | partially superseded by 0020 | current | D-023 | feac956/V0；独立权限/NSD保持，QR/PC轮询/时限由0020取代 |
| 0020 | [ADB Code Pairing and Explicit Refresh](0020-adb-code-pairing-and-explicit-refresh.md) | accepted for implementation | current | D-024 / UI补录D-025 | 980f254固化；aca7446补充Shell栏事件查询与会话显示开关；无PC周期刷新；V0 |

## 6. Responsibility Boundaries

| Record | 职责 |
|---|---|
| `docs/ADR/` | 单项长期架构决定的完整理由和替代关系 |
| `.codex/DECISION_LOG.md` | 按时间追加的批准流水与 ADR 索引 |
| `.codex/TASK_HISTORY.md` | 实际授权、修改、验证和交付历史 |
| `docs/BASELINE/` | 某一 source/dependency/toolchain snapshot |
| `TEST_MATRIX.md` | 验证覆盖、证据和 release gate |
| Source | 当前实现真相 |
| Roadmap | proposed 未来方向，不是 accepted decision |

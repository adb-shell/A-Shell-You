# T-2026-11-29-001 — PC Android 投屏悬浮键盘

后续交付（2026-11-29 T002）：本任务源码已提交推送test/a1d4a645601f8ddbde4f2aaca532a60c4987c375，并启动Both/常规编译run46264714068，结果见[编译任务](T-2026-11-29-002-pc-floating-keyboard-build.md)。下文“未提交/未编译”为本任务源码交付时点，设备验收仍待执行。

## 0. Metadata / T0 Authority

- Status：complete / T8（用户指定的源码及V0范围）；2026-11-29 Asia/Tokyo，运行验收未执行。
- Requester：当前用户；Principal：Codex / openworld-master；领域 Flutter、Android，按 Security/Network 边界自审，无独立子代理。
- 授权：用户明确按上一轮方案实现 PC 两种模式、ADB优先/无障碍兜底、穿透、拖动/缩放、OpenWorld标识、无输入采集/保存；先源码和静态检查，不提交或编译。
- C0/C1/C2：精确功能范围及必要文档。C3 Git写入/build/test/analyze/codegen/device/install/version/delete/release 均不执行；静态检查仅 V0。
- 初始：test/d081cb4b781303a53d4091771228c3984a14d09f，clean，活动任务0；此前 Android 应用内键盘已完整撤销，不恢复。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree；[索引](../BASELINE/BASELINE_INDEX.md)。源实现以 observed HEAD 为准。
- Related ADR：0021/0022/0024/0025（独立ADB、双画面、几何、状态）；D-ID N/A — no decision delta，复用已有协议。
- External assets：N/A，无新依赖、样本资源、二进制、外部服务。Release owner：后续正式环境维护者，本轮不发布。
- Risk：medium；本轮最高V0，运行完整验收需V3；FLT-04/05/07、ADB-R23、FK-PC01—08。
- State/Work：STATE/WORK-20261129-001-r2；Events：CE-20261129-T001-01/02。

## T1. Requirements

PC Android 普通远控窗口增加“悬浮键盘”菜单，独立于现有受无障碍keyboard状态限制的设置菜单。实体模式通过原KeyEvent/seq发送当次字符/编辑键，由Android裁定ADB优先；虚拟模式只有提示，键帽区直接穿透到原触摸层。两者数字/字母/符号、OpenWorld标识、拖动、自由调整宽高；虚拟模式有透明度和位置锁定。每个会话独立，不持久化输入或布局，不中转剪贴板，不记录按键内容。

验收：当前输入框、ADB单独/无障碍单独/两者并存、恢复不双发、只读/断线拒绝、双画面附着/缩放/旋转、拖动不触控、穿透只触摸一次、无记录/重放。未知：OEM/输入法对注入的接受程度；无运行保证。

## T2. Impact / Assets

| Domain | Planned scope | Boundary |
|---|---|---|
| Flutter | 新键盘controller/view；RemotePage owner/provider；toolbar入口；RemoteDisplayLayout叠层；ADB图像矩形提取复用 | 单session，浮层在原指针监听层外，坐标不重算注入 |
| Android | nZW99cdXQ0COhB2o.kt 当前焦点编辑键及临时缓冲清理 | 仅文本编辑按键，不改变全局导航/音量等，不加权限 |
| Rust/JNI/Protocol | 复用 sessionInputString/sessionInputKey → KeyEvent → route_key | 不改schema/FRB/JNI签名或鉴权 |
| Security | 无PC输入串/日志/文件/Clipboard；旧Android临时编辑状态清理 | 原目标App接收输入仍是用户操作 |
| Docs | 02/03/04/10/13/14、TEST_MATRIX、task及.codex状态/历史/事件/记忆 | 本功能当前事实及未验证项 |

新Dart为active source，既有输入/媒体为active；逆向样本只作上轮只读尺寸参考，不复制实现或资源。配置/数据库/协议迁移 N/A。

## T3. Design / Rollback

RemotePage 持有会话级键盘状态，工具栏隐藏不销毁浮层。分别附着普通或ADB图像，按实际图像矩形保存内存比例位置；数字模板3列4行，初值相对画面90%宽/30%高，可自由调整。实体按钮拦截pointer，纯绘制虚拟键帽IgnorePointer；标题/尺寸控件在键帽外。原触摸负责源坐标、黑边、几何校验；不增加二次转发。

按键每次复核会话、只读、暂停及ADB优先/ready。通道恢复不重试同一事件到另一链；原服务端最后裁定。字符走seq，编辑键完整press，调用桥时显式将修饰键设为false。Android编辑键限当前输入连接/FOCUS_INPUT，临时EditText在finally清空。

回滚：仅按本任务diff撤回新增组件、入口/布局接入及Android编辑分支，保留原输入通道；无数据迁移、无产物或不可逆操作。具体删除/回滚不在本轮执行。

## T4. Confirmation

用户本轮直接批准已分析方案，C2范围明确，无需重复确认。不得扩至提交/编译、设备或自动开启无障碍/ADB。

## T5. Implementation

6份源码已完成：

| 文件 | 实际改动 |
|---|---|
| `flutter/lib/desktop/widgets/remote_keyboard.dart`（新增） | 会话controller和浮层；两模式、3页/大小写、拖动/独立宽高/锁定/复位/透明度；32项临时待发队列，串行发送、3秒本地超时、不重试 |
| `flutter/lib/desktop/widgets/remote_toolbar.dart` | 独立菜单、模式/普通或ADB附着选择、重置/关闭；仅Android普通远控窗口 |
| `flutter/lib/desktop/pages/remote_page.dart` | controller所有权/Provider、窗口失焦/最小化取消待发、布局注入和dispose |
| `flutter/lib/desktop/adb/remote_display_layout.dart` | 普通/ADB指针监听层同级上方的键盘层；保留原触摸分流 |
| `flutter/lib/desktop/adb/remote_adb_mirror_view.dart` | 原图像矩形计算提取为 `adbImageRect`，绘制/触摸和键盘共用，公式不变 |
| `flutter/android/app/src/main/kotlin/com/openworld/me/nZW99cdXQ0COhB2o.kt` | 无Ctrl/Alt/Meta的删除/回车限当前焦点；33+当前输入连接、节点DOWN只处理一次、30+支持时IME action；原模拟编辑缓冲finally清理 |

默认123模板3×4，宽90%/高30%、位置5%/65%，可调整而非某支付App固定模板。实体层受视口约束；虚拟层按图像比例随zoom/scroll，超出视口裁剪；旋转/源尺寸变化关闭虚拟层并提示重对齐。拖动以全局逻辑坐标差值计算，窗口/图像几何变更取消旧拖动基准；尺寸手柄位于键帽之外。先点击手机输入框，再使用实体键帽；虚拟模式先手工对齐手机已有键盘。生成桥、协议、版本、依赖和Android悬浮窗口不改。

## T6. Verification

V0完成：6份变动源码（含新增Dart）注释/字符串及括号词法检查、Dart相对import落点、`git diff --check`、新增文档本地链接和未预期路径/暂存检查。初次词法检查发现新组件末尾多余闭合括号，修正后6份均通过；这种文本扫描不等于编译器类型检查。

静态调用链：菜单Provider与RemotePage生命周期；普通/ADB父子命中结构；原canvas与ADB绘制矩形；`sessionInputString`/`sessionInputKey`实际桥签名、`VK_BACK`/`VK_ENTER`映射、KeyEvent→`route_key`→LocalAdbKeyboard/无障碍；Android当前焦点与临时缓冲；断线/只读/开发者暂停/失焦/目标变化/超时清队列。新组件无日志/文件/设置/剪贴板API，不添加输入回传。仅ADB菜单不受原无障碍keyboard菜单限制。以上为源码审查，不声称实际点击或注入成功。

V1/V2/V3/V4 NOT_RUN；不执行项目analyzer、unit/widget、构建、设备或CI监控。FK-PC01—08列明实机验收；ADB存在但控制恢复中暂停发送，无ADB才兜底；非标准/受限编辑器、旧Android的IME确认、OEM和DPI/视图交互仍待正式验证。API30的IME动作版本和当前焦点要求按[Android官方说明](https://developer.android.com/reference/android/view/accessibility/AccessibilityNodeInfo.AccessibilityAction#ACTION_IME_ENTER)核对；API33输入连接沿用原代码机制。

《编译验证需求》：授权后在正式Flutter3.24.5环境对改动Dart执行flutter analyze；Windows正式构建根目录build.cmd，Android正式Linux根目录./build.sh 1。具体构建/测试签名/安装另行授权。FK-PC01—08真实输入与触摸必须用对应新PC/Android版本测试；旧CI不覆盖。

## Security / Build Review

按键内容只存在当次事件与有界待发/原传输队列；不建输入历史、日志/文件/网络新端点或剪贴板中转。关闭/失焦/不可控/断线取消尚未发送项，已进入原传输的事件不能撤回；3秒超时不重试，不记录异常内容。沿用原已认证会话与ADB/developer优先策略；PC只读gate不是Android已有permission缺口的修复，发送成功不证明目标App接受。旧Android编辑会临时读取当前焦点文本用于编辑，不回传或持久化；临时缓冲用后清空。无样本代码/资源或新增license/dependency。未构建/打包，G2/G3不作通过声明。

## T7. Documentation Delta

已同步02来源图、03模块、04Android、10安全、13远程ADB、14媒体/使用说明及TEST_MATRIX FK-PC01—08。全局Project State/Current Work/Task History/AI Changelog/Project Memory/Change Events同步至本任务r2。Decision/ADR/Baseline/External Registry/Build/Debug/Entry/Rules/Skills reviewed-no-change：N/A — no decision delta，无新长期决策、冻结基线/工具链/资产/权限制度变更；验证需求在此记录。

## T8. Handoff

代码及V0按本轮授权交付；test/HEAD保持 `d081cb4b781303a53d4091771228c3984a14d09f`，变更留在工作区，未暂存/提交/推送/编译，版本不变。Android当前焦点兼容改动需与新PC配套验收；没有产物更新或设备安装。下一阶段为用户决定的正式环境analyze/构建及FK-PC实机验证，不在本轮自动执行。

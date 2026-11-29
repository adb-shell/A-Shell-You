# T-2026-11-29-003 — PC悬浮键盘外观重设计与纯数字布局

后续交付（2026-11-29 T004）：本任务已提交推送test/92d28a482b333edf31bb7e1a8b96808482afa8d8，22:50:45 Asia/Tokyo单次Both/常规编译HTTP204。按用户要求不监控，最终结果unknown，详见[交付任务](T-2026-11-29-004-pc-keyboard-redesign-build.md)。下文未提交/编译为源码阶段时点，设备仍未验证。

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；Status complete / T8（源码/V0）；Requester/Product owner：用户，执行/Flutter owner：Codex / openworld-flutter-engineer，Security按既有输入边界自审，无子代理。
- 当前用户明确要求移除键盘OpenWorld标题及状态说明、底部长宽高显示/控件，参照常见手机输入法样式重设计，并增加纯数字键盘模式。C2源码及必要文档/V0已授权；本轮不提交/编译/设备/依赖安装/版本变更，不把已完成T002交付授权扩为新一轮发布。
- 初始test/9b405dab4ad2d1de07a51464c5c13b1d2259162f，clean，index空，活动任务0。T002成功CI仅覆盖a1d4a64，不覆盖本批新外观。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；沿用ADR0021/0022/0024/0025，N/A — no decision delta。
- STATE/WORK-20261129-003-r2 / CE-20261129-T003-01/02；Risk low（PC展示与局部布局动作）；V0本轮，正式需要V2/V3、FK-PC01—09；无新外部资产、图片、SDK或依赖。

## T1 / T2 — Requirements and Impact

只修改 `flutter/lib/desktop/widgets/remote_keyboard.dart` 的键盘外观/页布局及布局内存键：浅灰底、圆角白色键帽、蓝色确认键、QWERTY错位行；紧凑图标/页签替代两行标题状态，移除底部尺寸栏，保留独立拖动和缩放手柄。四页ABC、123（数字及常用符号）、符号、纯数字（0—9及删除/确认，不含字母/标点/小数点）。不引入品牌Logo、候选词、输入法引擎或输入历史。

保留实体ADB优先/无障碍兜底、虚拟键帽IgnorePointer、只读/暂停/失焦/队列边界；Android/Rust/JNI/协议、菜单实体/虚拟模式和附着来源保持。界面重设计不改变传输API或系统权限。布局按会话/来源/实体虚拟/页保存比例，无持久化。

## T3 / T4 — Design and Confirmation

用户本轮直接指定修改范围，无需重复确认。默认ABC页，字母页Shift/删除及长空格；123页含加减/小数点；符号页覆盖原ASCII符号；纯数字3×4末行为删除/0/确认。虚拟模式所有键帽包括功能键穿透，布局/大小写提示通过键帽外工具栏调整。标题栏缩为40逻辑像素，底部仅20×20缩放手柄，不展示尺寸；控件留在键帽外，拖动使用既有全局坐标差值。

回滚按本任务diff恢复原组件布局，无迁移/资产清理。数字键数值固定，不识别或读取手机实际键盘；虚拟提示仍需用户手动对齐。

## T5 / T6 — Implementation and Verification

已完成，唯一产品源码为 `flutter/lib/desktop/widgets/remote_keyboard.dart`：

- `_KeyPage` 增加digitsOnly、默认letters；`_KeyCap` 区分字符/编辑/本地布局动作，避免把“ABC/123/符号/空格/确认”等功能标签当文字发送。
- 原OpenWorld/模式通道状态两行删除，工具栏40像素，仅拖动图标/四页签/局部控件；底部尺寸数字与±8按钮全部删除，独立20×20缩放手柄在键帽之外。
- 手机输入法式浅灰底/圆角白键/灰色功能键/蓝色确认；QWERTY三行错位及底行长空格；123数字符号页、完整ASCII符号页、纯数字3×4页。虚拟模式的全部键帽含功能键都IgnorePointer，局部切页/大小写提示在上方工具栏。
- `_placementKey` 加入布局页，四页各保留内存位置/大小；切页清旧拖动基准，沿用全局坐标差值，物理视口上方48/下方28间距与新工具栏匹配，最小视口128×156。

V0：注释/字符串/括号词法、相对import、diff和新增Markdown本地链接；首次词法发现缩放手柄多余闭合括号，修正后通过。直接比较HEAD的canSend/能力判断与send/_flush/dispose文本块，完全一致；核对虚拟IgnorePointer和VK_BACK/VK_ENTER映射保留，本地布局动作不调用send。旧标题/状态/尺寸UI不再存在，新组件无日志/输入字段控制器/剪贴板/持久化API。人工静态核对纯数字0—9与编辑键、26字母、原32ASCII符号及四页布局。只有1份Dart产品源码变化，无Android/Rust/生成桥修改。

未运行项目build/test/analyze/codegen或实际UI/设备，词法不等于编译器类型检查、源码命中设计不等于真实点击验证。正式《编译验证需求》：在Flutter3.24.5正式环境analyze并执行Windows构建，随后按FK-PC01—09检查四页/窄窗/DPI/手柄命中/纯数字输出/功能键不误发字/虚拟穿透；手机沿用已有配套Android输入版本。本轮不执行该下一阶段，T002成功CI不覆盖新外观。

## T7 — Documentation / Memory

已同步03模块、13远程输入、14使用说明、TEST_MATRIX FK-PC04/05/09及全局STATE/WORK/Event/History/Changelog/Memory，r2关闭。02来源图、04Android、10Security、Build/Debug、Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change，N/A — no decision delta，传输/平台/工具链/资产未变。

## T8 — Handoff

源码/V0交付完成，HEAD保持test/9b405dab4ad2d1de07a51464c5c13b1d2259162f，index空，修改留工作区，未提交/推送/编译/安装；版本未变。用户本轮去除OpenWorld文字覆盖T001的键盘标题要求，产品本身名称不变。下一阶段为正式构建与FK-PC设备验收，不能用旧APK/EXE判断本批外观。

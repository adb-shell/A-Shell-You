# T-2026-11-29-005 — PC悬浮键盘自由拖动与底行布局

后续交付：2026-11-30 T010将本任务与T006从备份完整恢复，提交推送test/93d53b3a3cb5341f871e51ebc1ee3f2325916505；00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，最终结果unknown。[交付任务](T-2026-11-29-010-pc-keyboard-layout-build.md)。下方未提交/编译为源码阶段记录，设备仍待验。

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；Status complete / T8（源码/V0）；用户为Product owner，Codex负责Flutter/Rust/Android及输入安全审查，沿用openworld-flutter-engineer/openworld-master与相关领域规则，无子代理。
- 用户授权虚拟模式拖出投屏、符号/123移入底行、句号右侧中英切换；后续明确中文由手机当前输入法处理。C2源码/必要文档与V0，未授权本轮Git写入、编译/测试/analyze/codegen、设备、安装依赖、版本或发布。
- 起点test/69819c09e328476caf2ed24f5b7cf3537797d31e，clean，index空，活动任务0；T004仅HTTP204且不监控，最终结果unknown，本轮不查询该运行。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR0021/0022/0024/0025沿用，N/A — no decision delta；无外部资产/依赖变化。
- Risk medium（浮层命中与远端输入）；本轮V0，正式V2/V3、FK-PC01—10；STATE/WORK-20261129-005-r2 / CE-20261129-T005-01/02。

## T1 / T2 — Requirements and Impact

悬浮层从普通/ADB子画面提升至投屏工作区顶层；来源画面矩形仍用于对齐，拖动/缩放使用整个工作区。字母底行按符号、123、逗号、空格、句号、中/英、确认；切换页提供返回入口，纯数字保留。虚拟字符/编辑/语言键继续透传原触摸，Shift/布局键仅本地操作。

Flutter remote_keyboard.dart与remote_display_layout.dart负责布局、命中及队列；Rust ui_session_interface.rs在既有sessionInputKey中补Android语言键入口，复用现有Map键码与Android ADB输入，不新增协议字段或生成桥。Android nZW99cdXQ0COhB2o.kt补充Map语言键的无障碍拒绝；KeyboardKeyEventMapper、LocalAdbKeyboard、server/connection和ADB权限链只读核对。无账号/API/采集/保存/剪贴板或资产变更。

## T3 / T4 — Design and Confirmation

用户已直接授权实现；中英行为已异步确认“切换手机当前输入法，中文由手机输入法处理”。ADB发送KEYCODE_LANGUAGE_SWITCH(204)完整press，字母发送按键供手机IME处理；不维护虚构的中/英状态。仅无障碍的commitText/sendKeyEvent接口面向编辑器，不能保证操作第三方IME，实体中英键禁用并提示在投屏点击手机语言键；虚拟语言键正常穿透。设备输入法实际支持仍需真机验证。

输入gate、会话归属、失焦取消、队列有界/不重放和无持久化保持；语言事件限定ADB并在出队重查，避免ADB掉线后误走无障碍。回滚按本任务diff恢复，无数据迁移。

## T5 / T6 — Implementation and Verification

实现完成，四份产品源码：两Dart、ui_session_interface.rs和nZW99cdXQ0COhB2o.kt。两键盘层按固定key留在工作区根Stack，surfaceBounds保留来源几何，两种模式move/resize均以工作区为界；虚拟图像对齐不随视口强行移动，手柄留在可达范围。底行页切换/Shift仅本地拦截，其他虚拟区域IgnorePointer；本地控件有独立Material，避免越层Ink/命中问题。纯数字页保留顶栏图标/返回，ABC/123/符号从底行切换。

中英API：PC专用名称VK_LANGUAGE_SWITCH仅Android peer+press映射Map/chr204；ADB完整down/up，PC不传额外修饰键。ADB字母Legacy/chr经offerCharacter，空格ControlKey.Space；不在PC做组合输入。队列adbOnly入队/出队复查，无障碍入口在解析后拒绝Map语言键，防止竞态落入编辑器。数字/符号/无障碍文字仍沿用seq，删除/确认完整press保持。

V0通过Dart/Kotlin词法括号与相对import、Rust改动函数括号扫描，现有available/inputState/canSend、环境/焦点/销毁块与HEAD逐块一致；人工逐段检查sessionInputKey→Rust→原KeyEvent/ADB优先→KeyEventConverter→LocalAdbKeyboard及无障碍拒绝。检查底行顺序、32符号覆盖、纯数字3×4、局部拦截/源图像坐标/视口边界与完整press；diff/新增本地文档链接通过，确认只有4份产品源码，无生成/协议定义/依赖变化。没有运行项目build/test/analyze/codegen/设备，词法扫描不等于编译器或点击验证。

技术依据：[Android语言键](https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_LANGUAGE_SWITCH)、[AccessibilityInputConnection](https://developer.android.com/reference/android/accessibilityservice/InputMethod.AccessibilityInputConnection#sendKeyEvent(android.view.KeyEvent))及仓内实际转换/注入实现；IME支持不从API定义推定成功。

## T7 / T8 — Documentation and Handoff

已同步03模块、04Android、13远端ADB、14使用说明和TEST_MATRIX FK-PC04/05/09/10，STATE/WORK/Event/History/Changelog/Memory r2关闭。02来源图、06协议、10Security、Build/Debug、Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change；无新字段、生成代码、外部依赖或权限。

正式《编译验证需求》：Flutter3.24.5/Rust1.75正式环境，Windows在根目录build.cmd、flutter目录flutter analyze；Android在Linux正式环境根目录./build.sh 1生成配套APK。设备执行FK-PC01—10，检查单双画面/跨边界缩放/命中、语言键完整press与ADB掉线拒绝、手机IME真实语言/拼音支持。当前源码仅V0，本轮不提交/编译或监控T004；旧APK缺少新增竞态拒绝，不应作为本批最终验收版本。

交付：HEAD仍test/69819c09e328476caf2ed24f5b7cf3537797d31e，index空，4源码及必要文档留工作区；版本保持2.0.26/2.0.26+59。实现按手机IME能力提交请求，不宣称所有第三方输入法均已验证；下一阶段正式双端构建和FK-PC01—10设备验收。

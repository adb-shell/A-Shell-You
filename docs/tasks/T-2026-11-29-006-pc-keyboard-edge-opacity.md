# T-2026-11-29-006 — 键盘默认贴边与统一透明度

后续交付：2026-11-30 T010将本任务与T005从备份完整恢复，提交推送test/93d53b3a3cb5341f871e51ebc1ee3f2325916505；00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，最终结果unknown。[交付任务](T-2026-11-29-010-pc-keyboard-layout-build.md)。下方未提交/编译为源码阶段记录，设备仍待验。

## T0 / Metadata / Authority

- 2026-11-29 Asia/Tokyo；complete / T8（源码/V0）；用户为Product owner，Codex / openworld-flutter-engineer负责实现与输入命中自审，无子代理，Release N/A（不构建）。
- 用户明确要求初始键盘左右与投屏等宽、底部贴齐、支持透明度，随后补充上方菜单同步透明度。C2源码/必要文档与V0已授权，本轮无Git写入/构建/analyze/test/codegen/设备/版本/依赖/发布。
- test/69819c09e328476caf2ed24f5b7cf3537797d31e，初始15 tracked modified+T005 untracked task，均为本会话上一任务；index空、无活动任务。保留T005全部改动，以本轮前内容快照验证增量，不重置至HEAD。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR0021/0022/0024/0025沿用，N/A — no decision delta；无资产/依赖变化。
- Risk low；本轮V0，正式V2/V3 FK-PC04/05/06/09/11；STATE/WORK-20261129-006-r2 / CE-20261129-T006-01/02；T004构建结果unknown，不监控。

## T1 / T2 — Requirements and Impact

唯一产品增量为remote_keyboard.dart。两模式、四页、普通/ADB来源的首次打开或复位：键帽矩形全宽、底部贴投屏，默认高30%；手动拖动缩放的会话内布局保留。实体/虚拟统一提供透明度入口，键盘/上方菜单/手柄同一不透明度，输入命中不随透明度改变。

现有实体8px侧距/28px底距会破坏贴边，需同步放开；初始布局直接按来源图像几何，不用实体最小尺寸/视口约束挤开边缘。自定义布局继续受工作区范围约束，虚拟提示继续按图像对齐；缩放/滚动超视口可裁剪，不许为贴边改远端画面。

## T3 / T4 — Design and Confirmation

用户直接授权实现及后续菜单透明度，无需重复确认。缺省Rect(0,0.7,1,0.3)，底边由image.bottom反算top；区分默认/自定义布局。Opacity统一包住浮层，30/55/80/100%不透明度循环，最低非零，物理阻挡与虚拟局部穿透保持。底部无空间时将独立缩放手柄移入工具栏专属位置，避免覆盖最后一排按键；有空间仍在右下外侧。复位恢复贴边，不清透明度或输入状态。

不改T005手机IME/队列/权限/生命周期，不新增输入存储。回滚仅恢复本轮UI增量，无迁移/外部资产。

## T5 / T6 — Implementation and Verification

已实现：usesDefaultPlacement保留手动布局，默认全宽贴底且初始实体布局不受最小尺寸/边距挤开；实体侧边/底边余量移除，小画面最小宽高不超初始值，避免首次拖动放大。单一Opacity包裹键盘/菜单/手柄，两模式都有4档透明度入口；无重复Opacity使虚拟键帽额外变淡。缩放柄按底部24px余量在外侧/菜单间选择，手势期间锁定挂载位置，结束后再重新选择，避免缩放跨阈值丢手势。

V0通过：Dart词法括号/相对import、diff；与本轮前T005快照对比，其他3份产品源码SHA256相同，输入gate、send/queue、环境/焦点/销毁和_press路由文本一致。人工核对默认矩形/反算bottom、普通/ADB来源、双模式Opacity同祖先、虚拟IgnorePointer/局部控件与实体opaque Listener保持、工具栏手柄不压底行；补FK-PC11。源码扫描不代表编译器类型检查或设备验证，无build/test/analyze/codegen执行。

## T7 / T8 — Documentation and Handoff

已同步03/14、TEST_MATRIX FK-PC11、STATE/WORK/Event/History/Changelog/Memory，r2关闭；04/13、Security、Build/Debug、Decision/ADR/Baseline/External Registry/入口/规则/Skills reviewed-no-change，N/A — no decision delta。无新增资产、输入通道或生命周期事实变化。

正式《编译验证需求》：Flutter3.24.5正式环境flutter目录flutter analyze、仓库根目录build.cmd；配套T005 Android版本执行FK-PC04/05/06/09/11，特别验证贴满底部时确认键穿透和缩放柄在菜单内。当前仅源码/V0，未提交/编译/设备；HEAD保持test/69819c0、index空、版本不变，原T005工作区改动完整保留，不监控T004。

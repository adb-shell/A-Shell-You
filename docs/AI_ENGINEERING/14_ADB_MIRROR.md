# OpenWorld ADB 投屏、无视、穿透、黑屏与输入

2026-12-31 T-2026-12-31-003 无障碍通话修复：API34+ 改为 alpha 255 不透明覆盖 + `AccessibilityService.takeScreenshotOfWindow` 捕获遮罩下主应用窗口，按约340ms 节奏经 `pushCallCleanFrame` 注入原生，`setCallCleanInjection(true)` 时丢弃被遮罩的 MediaProjection raw 帧；PC 看到干净窗口截图而非遮罩，手机无透色。API<34 回退保留 alpha248，但原生反推改为按 ImageReader `row_stride` 逐行处理，修复长度不匹配跳过反推导致 PC 看到遮罩的问题。仍与 ADB 通话/旧黑屏/半屏互斥；详见 [任务](../tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md)。

2026-12-31 T-2026-12-31-002 通话遮罩增量：头像源上限提高到 5 MB；修复自定义头像 `BitmapShader` 缺少本地矩阵导致的安卓空白头像。新增无障碍通话通道：字段41追加32—34与 `acc_call_on/acc_call_off`；`AccessibilityService` 显示 alpha 248 黑底+通话 UI 的覆盖位图，并通过 `pkg2230` 的 `setCallMaskOverlay/clearCallMaskOverlay/configureCallMaskRestore` 把缩到采集分辨率的 ARGB 遮罩交给原生；正常无遮罩时缓存最近干净 raw 帧，通话激活时逐像素反推底色，alpha≥250 的头像/文字区用干净帧补齐。该路径是近似恢复，与 ADB 通话、旧全屏黑屏/半屏互斥，不宣称无损。详见 [任务](../tasks/T-2026-12-31-002-call-mask-followup.md)。

2026-12-31 T-2026-12-31-001 通话遮罩：PC 顶栏新增电话按钮「通话遮罩」，打开 session-scoped 面板，可导入圆形头像、填写 1–16 字名称、选择来电式/客服式/极简式（默认客服式）。字段41追加 `call_supported/call_state/call_error/call_style/call_name/call_avatar_png`（26—31）与 `call_on/call_off`，与 black/mask 共用 `privacy_sequence`。App 进程 `AdbCallMaskRenderer` 按逻辑屏幕绘制透明底 PNG；`AdbPrivacyOverlay` 模式2在黑层上叠加同样排除采集的 UI 图层；`LocalAdbPrivacy` 单活动模式扩为 `full/half/call`。无障碍仅保留禁用说明，不提供通话入口。源码/V0，正式双端/真机待验，见 [ADR-0035](../ADR/0035-android-adb-call-mask.md) 与 [任务](../tasks/T-2026-12-31-001-android-call-mask.md)。

2026-12-23 T003热修：T002重写helper时误把`SurfaceControl.Builder#setFormat(int)`反射写成双参数`(int,int)`，编译可通过但运行时`NoSuchMethodException`导致ADB整屏黑屏与半屏遮罩均无法显示；已恢复单参数并逐项核对全部反射签名。另将`setTrustedOverlay`降为可选增强、`lockCanvas`显式bounds、ADB隐私按钮不再依赖触摸优先`adbPriority`，并在PC显示真实`privacyError/maskError`。保留`SKIP_SCREENSHOT`/Android11元数据排除采集，PC继续见底层。见[T003](../tasks/T-2026-12-23-003-adb-private-overlay-fix.md)。

2026-12-23 T002：PC 无障碍栏与 ADB `Shell栏` 在“关穿透”下方新增独立分隔线及 `开遮罩 / 关遮罩`，两栏槽高统一为 `45×15×scale`。无障碍栏经 `wheelhalfmask`（endpoint mask 45）由 `TYPE_ACCESSIBILITY_OVERLAY` 遮挡上半屏并仅对 raw/截图缓冲前一半恢复；ADB 栏经字段41 `mask_on/mask_off` 驱动内置 shell helper 的排除采集 `SurfaceControl` 上半屏图层。整屏黑屏与上半屏遮罩互斥，不新增权限/资产/持久化；源码/V0，V2/V3 待验，详见[ADR-0034](../ADR/0034-android-half-screen-mask.md)与[任务](../tasks/T-2026-12-23-002-half-screen-mask.md)。

2026-11-21传输更新：[内置权限服务](16_EMBEDDED_ADB.md)。LocalAdbMirror/Touch/Privacy/Screenshot/Layout/Paste/Keyboard使用独立AdbChannel描述符，不再为每个通道连接无线adbd；原helper、scrcpy资产、shell-v2帧、字段41与媒体几何/QoS规则保持。先激活能力再调用媒体，关闭无线调试后只要服务存活即可继续执行；Android/OEM/蜂窝实测尚未进行。下文“独立ADB连接/socket”在新后端指独立Binder授予的FD。

当前规则（源码25bc2ce，纳入2026-11-11 main合并基线）：有开发者普通远控连接时，Android仅向开发者分发H.264/JPEG/layout；普通PC保持watch/状态/ACK及语音，清待显示旧图并显示暂停。暂停连接不能触摸、键盘/粘贴、操作Shell或切换采集/黑屏；设备本机操作保持。暂停只释放对应owner触摸/待剪贴板同步，不停止ADB源或其他PC资源。最后开发者离开后普通PC等待新关键帧/独立截图恢复。此前“所有PC接收/任意PC停止”的共享规则只在没有开发者优先限制时成立；来源与边界见[ADR-0028](../ADR/0028-developer-screen-priority.md)。V0，正式编译与设备矩阵未验。

2026-11-07当前身份：开放世界 / OpenWorld / openworld / com.openworld.me。原功能合同保持，ADB及构建引用同步；实施起点为main/7361d39，已交付test；准确源码SHA、编译run与验收结果以本次迁移回执为准。见[本次迁移](OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。下文旧日期记录为功能沿革，产品术语/路径按当前名称映射；冻结原文以对应Task/Baseline为准。

当前整合基线见[Baseline27](../BASELINE/27_MAIN_DEVELOPER_PRIORITY_BASELINE_2026-11-11.md)；ADB基础沿用`0dbe2027ceb3f1a72ae2700fe8e4942cfe67cec5`及后续身份迁移，新增开发者连接策略。历史[Baseline22](../BASELINE/22_RESTORED_SOURCE_BASELINE_2026-10-19.md)只用于追溯，不覆盖当前参数。仅V0文档/源码核对，不宣称构建、流畅度或全ROM兼容通过。

## 使用与界面

Shell栏顶部依次排列标题、返回、主页、多任务、分隔线、开验证、点亮屏；2026-12-23 T001 将开验证移到点亮屏之前，T002 保持该顺序并追加遮罩按钮组。下方依次为投屏、无视、黑屏、穿透、遮罩五组开关与网址/搜索，均位于独立分隔线之间。源码/V0，运行验证待执行，见[T001 回执](../tasks/T-2026-12-23-001-sidebar-order.md)和[T002](../tasks/T-2026-12-23-002-half-screen-mask.md)。

先通过 [本机 ADB](12_LOCAL_ADB.md) 或 [PC 远程 ADB](13_REMOTE_ADB.md) 配对、连接并验证 Shell。PC 顶栏“移动端操作”左侧的 ADB 开关控制“Shell栏”；ADB 从不可用变为可用时自动显示，持续可用时保留手动收起。侧栏独立拖动、缩放，按钮执行不会主动关闭侧栏。

| Shell栏入口 | 当前行为 |
|---|---|
| 返回 / 主页 / 多任务 | 独立 Shell 命令 `input keyevent 4/3/187` |
| 点亮屏 | 独立 Shell 命令 `input keyevent 224`；只唤醒，不解锁、不关闭遮罩 |
| 开投屏 / 关投屏 | 开启或关闭 scrcpy H.264 视频 |
| 开无视 / 关无视 | 开启或关闭连续系统截图；启动提示为“正在启动无视…” |
| 开穿透 / 关穿透 | 开启或关闭 Shell UiAutomation 节点边框、文字绘制 |
| 开黑屏 / 关黑屏 | 独立手机黑色遮罩，与当前 ADB 画面模式分别控制 |
| 开遮罩 / 关遮罩 | 手机上半屏纯黑、无文字的非采集 `SurfaceControl` 图层；PC 继续接收 ADB 底层画面；与整屏黑屏互斥切换 |
| PC 顶栏「通话遮罩」 | 打开通话遮罩面板：头像、名称（1–16字）、三套样式（来电/客服/极简，默认客服）；`call_on/call_off` 驱动 ADB Shell 双非采集层，手机见纯黑+头像+名称，PC 仍见底层；与整屏黑屏/半屏互斥 |
| 网址栏 / 搜索 | 校验 HTTP/HTTPS URL，经独立 Shell 的 `am start` 打开手机浏览器；参数按单个 shell 参数引用 |
| 底部收起按钮 | 仅隐藏当前 PC 的 Shell栏，不停止设备功能 |

两栏采用统一的宽度 `70×scale`、高度 `45×15×scale`、缩放规则、背景/圆角、导航图标、按钮内距/阴影/分隔线及网址栏样式；Shell栏小窗口允许滚动。无障碍栏的 `开遮罩 / 关遮罩` 在“关穿透”下方新增一组带分隔线按钮，回调经 `InputModel.onHalfMask → wheelhalfmask → MOUSE_TYPE_HALF_MASK(13) → endpoint mask 45 → MainService("half_mask") → AccessibilityService.setHalfMaskEnabled`，与旧 `开黑屏 / 关黑屏` 保持独立；旧端忽略未知命令。Shell栏按钮无鼠标悬浮小字提示，图标语义名称保留；无障碍栏的“开防触 / 关防触”仅移除按钮，其原实现保留；ADB 栏没有这两个按钮。

无障碍上半屏使用独立的 `TYPE_ACCESSIBILITY_OVERLAY` 非触摸 `FrameLayout`，高度为当前显示完整高度的一半、自屏幕顶端覆盖，背景经 alpha248 视觉近黑且不含任何子视图/文字，不改亮度；与全屏黑屏互斥，服务销毁/配置旋转更新或移除。`openworld_status.halfMask` 和内部 `is_end="half"` 报告真实状态；`pkg2230.rs`/`ffi.rs` 只对 raw/截图缓冲区前一半执行既有恢复算法，下半屏逐字节不变。PC 可见性依赖该恢复，不是 capture-exclusion，受8-bit/alpha余量限制。ADB 上半屏由 `AdbPrivacyOverlay` 模式1创建1×1纯黑 `SurfaceControl`，以 `logicalWidth × logicalHeight/2` 矩阵铺满上半屏，不创建提示层，继续使用 Android11 `WINDOW_TYPE_DONT_SCREENSHOT` 与 Android12+ `setSkipScreenshot`，旋转后按新高度/2更新。两路径均不代替系统受保护内容策略。

ADB 画面在主界面内显示：单源居中；双源左侧普通共享/无障碍画面、右侧 ADB，中间 1 逻辑像素竖线，两图向中线靠拢。一侧关闭后另一侧恢复居中。状态浮层位于整个主界面右上方。画面底部不常驻“ADB投屏 / ADB连续截图”标签，仍显示真实错误。只有 ADB 画面时，菜单、配对弹窗和 ADB 输入仍可使用。

穿透启动进度保留画面中心提示，Shell栏底部不再重复显示“正在读取界面布局”等进度。PC右上状态浮层宽度上限144、左右内距6逻辑像素；无障碍部分依次显示共享、无视、黑屏、穿透、加密状态。桌面端移除“视频状态”“特殊状态”“防触状态”显示，底层状态字段和移动端显示保留。“加密状态”仍沿用原字段 `data.accessibility`，桌面文案为可用/不可用，不是新引入的传输加密检测。

已识别为Android的普通PC远控会话，在分界线下按顺序显示ADB状态：

| 标签 | 状态来源与显示 |
|---|---|
| 投屏状态 / 无视状态 / 穿透状态 | 分别对应 `h264 / jpeg / layout`；目标模式 streaming 为开，其他模式或已停止为关；未就绪、waiting/error、目标模式启动/停止中显示“—” |
| 黑屏状态 | 仅表示整屏 `privacyPhase`：`on` 为开；未就绪、媒体waiting或整屏启动/停止中显示“—”，其他状态为关；上半屏遮罩不改变该行 |
| 命令状态 | 会话已就绪且 `RemoteAdbSessionState.available` 为可用，否则不可用 |

实际排列为“投屏状态、无视状态、黑屏状态、穿透状态、命令状态”。这些显示使用现有状态通知，不增加PC三秒status轮询，也不以按钮点击直接宣告功能成功。

字段41追加 `mask_supported=23`、`mask_state=24`、`mask_error=25` 与动作 `mask_on/mask_off`；与整屏 `black_on/black_off` 共用 `privacy_sequence`，避免快速相反对操作乱序。`LocalAdbPrivacy` 只允许一个活动模式 `full/half`：同模式幂等，异模式停止旧租约并释放后启动新模式，按模式关闭不会关闭另一模式；`unwatch` 最后订阅、ADB断开/撤销、服务停止和`stop_all`清理整个图层。Rust JNI 状态按 mode 更新17—19或23—25，新Android端同一时间只发布一个活动模式；旧PC忽略新字段，旧Android无`maskSupported`时新PC禁用遮罩按钮。PC `RemoteAdbMirror` 用真实 `maskPhase/maskError` 管理30秒确认、启用态与整屏/半屏互斥意图，不以点击假报成功。

### PC悬浮键盘 / 2026-11-29 T001、T003、T005、T006

连接Android普通远控窗口后，在工具栏点击“悬浮键盘”选择“实体模式 · 发送按键”或“虚拟模式 · 点击穿透”；双画面可选“附着普通画面”或“附着ADB画面”。实体模式先在手机画面点选目标输入框，再点键帽。T003按用户要求移除键盘OpenWorld标题、常驻状态说明及底部尺寸栏，采用浅灰底、圆角白色键帽、灰色功能键和蓝色确认键。不是手机输入法引擎，无候选词或输入记录；使用已有授权通道，不自动申请无障碍、ADB或投屏权限。

默认字母页，错位QWERTY、Shift和删除；底行依次为“符号、123、逗号、空格、句号、中/英、确认”。123/符号已从顶部移入键盘，数字/符号页对应切换键显示ABC用于返回；数字页底行中央为0，符号页保留32个ASCII符号和删除。顶部仅保留纯数字图标入口及操作工具；纯数字3×4只有0—9与删除/确认，顶部键盘图标返回字母页。实体和虚拟的Shift/布局键均只改变本地布局，确认键在实体模式发送VK_ENTER，由手机决定确认或换行。

拖动顶部六点所在的空白手柄区移动，拖动右下角手柄独立调整宽高；底部不足24逻辑像素容纳手柄时，手柄进入顶部菜单专属位置，不覆盖最后一排按键，单次缩放手势结束前保持所在位置。锁定/复位/关闭为图标，两种模式均显示透明度按钮；不透明度按30%/55%/80%/100%循环（默认55%），键帽、顶部菜单及手柄共用同一Opacity，工具提示显示当前百分比，透明度不改变命中或输入通道。不显示标题、状态或尺寸数值。虚拟模式绘制层IgnorePointer，只有Shift/ABC/123/符号的本地操作层拦截各自格子；字符、空格、删除、确认、中英及其间隙继续将原始DOWN/MOVE/UP交给下面实际触摸层，不合成字符或额外触摸。提示需手动对齐手机键盘；画面外点击仍遵循原指针层边界判定，不因键帽标签产生手机字符。

布局只存在当前会话内存，普通/ADB、实体/虚拟和四个布局页分别保存比例位置。T006首次/复位键帽宽100%、高30%，左右贴投屏边缘、底边贴image.bottom；默认Rect(0,0.7,1,0.3)，两种模式的初始几何均不被最小宽高/工作区边距挤开。手动布局保留，实体自定义几何受工作区约束且不留左右8px/底部28px空隙；小画面的最小尺寸不大于初始键盘，避免首次拖动突然放大。两模式均可拖出手机画面、跨双画面分隔线，但不跨OpenWorld窗口。RemoteDisplayLayout根Stack浮层使用surfaceBounds保留来源尺寸/偏移，普通复用canvas几何，ADB共用adbImageRect。虚拟及尚未手动调整的键盘随来源图像缩放/滚动，超视口裁剪；工具栏/手柄保持可找回。源尺寸/旋转变化关闭虚拟层并提示重新对齐；复位恢复当前页全宽贴底，不清透明度。工作区小于128×128或来源无图像时隐藏，布局/视口几何变化清旧拖动基准。[T006任务](../tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)，仅源码/V0，FK-PC11待设备验收。

中英切换由手机IME处理，PC不提供拼音引擎或候选词。实体模式ADB发送VK_LANGUAGE_SWITCH→既有Map/chr204完整press，字母/空格走按键注入，手机决定语言和候选；不根据点击次数伪造语言状态。输入法是否支持语言键/硬件拼音须真机验证，不能承诺所有百度/讯飞/搜狗版本行为一致。仅无障碍时中英键禁用并提示点击投屏中的手机语言键，原直接文字输入保留；无障碍接口不负责手机IME组合。虚拟中英键仍穿透，需对齐手机实际语言按钮。[Android语言键定义](https://developer.android.com/reference/android/view/KeyEvent#KEYCODE_LANGUAGE_SWITCH)、[无障碍输入连接](https://developer.android.com/reference/android/accessibilityservice/InputMethod.AccessibilityInputConnection#sendKeyEvent(android.view.KeyEvent))。

PC RemotePage拥有controller及生命周期；不采集/持久化输入，有限队列在失焦/只读/暂停/关闭/断线清除，已发事件不重试。ADB专用事件在入队/出队检查通道，Android无障碍入口拒绝掉线后到达的Map语言键，不将其交给编辑器。输入基础见[T001](../tasks/T-2026-11-29-001-pc-floating-keyboard.md)，本批见[T005](../tasks/T-2026-11-29-005-pc-keyboard-layout.md)；仅源码/V0，FK-PC01—10待验，T004结果unknown且不监控，不覆盖本批。

## 采集模式与原链隔离

三种 ADB 画面模式 `h264 / jpeg / layout` 在设备上互斥；它们与普通 MediaProjection、无障碍无视/穿透分别采集和接收。切换 ADB 模式会先清理旧 Run，再启动最后一个待启动模式。有控制权限且未被开发者策略暂停的 PC 可切换或关闭共享的 ADB 模式；所有订阅 PC 同步状态，只有具备画面资格的 PC 接收画面，不能承诺帧级严格同步。

状态中的 `mirrorVersion=2` 表示支持 `stop_video / stop_screenshot / stop_layout`：关闭按钮只针对对应当前或待启动模式，迟到的“关投屏”不会关闭已切换的无视/穿透。旧端使用兼容 `stop`，需两端更新才能获得完整模式隔离。视频动作、黑屏动作、触摸分别使用序号，旧调用不覆盖新操作；这些序号不替代服务端权限校验。

`LocalAdbMirror`、`LocalAdbPrivacy`、`LocalAdbTouch` 和 `LocalAdbCommands` 各自管理连接和执行资源。关闭 ADB 画面只停止相应私有连接，不关闭共享 Shell、ADB 触摸或普通采集；关闭黑屏也不停止画面。ADB 关闭路径不调用普通 `sessionRefreshVideo`，避免普通编码器与解码器状态被连带重置。普通源与 ADB 源各自保持接收组件，ADB 帧不进入原 `VideoFrame/VIDEO_RAW`。

双栏回普通单栏时，PC在布局完成后校准视口，并以会话revision重挂普通Flutter Texture层；native纹理指针、解码器和普通采集保持。本地notify_render_type使下一张真实Texture事件再刷新一次，随后回到原通知频率。连接等帧提示保留，无障碍功能启动小字已移除。该显示恢复路径已在基线中，实际设备效果仍需验证；不能把源码存在当作所有冻结问题已解决。

单 PC 离开仅解除自己的订阅；最后订阅离开停止 ADB 画面和遮罩，共享 Shell/触摸生命周期仍由 Android manager 管理。ADB 断开、撤销或实际更换连接时释放所属视频、遮罩、触摸和命令资源。后台连接恢复不会自动重新开启已停止的画面或黑屏。

## 画质、尺寸与流畅度

`AdbCaptureProfile`采用与普通采集相同的width/350整数缩放：divisor=max(1, sourceWidth/350)，宽高均除以divisor。例如1080×2400得到360×800。没有额外1280限缩；缩放结果单边不超过4096、总像素不超过4Mi，超限报错。H.264还需遵循实际编码器的尺寸能力/对齐；显示和输入另传真实source_width/source_height，旋转时重新匹配几何，不能拿编码尺寸冒充源尺寸。

`src/remote_adb_video.rs::Java_com_openworld_me_localadb_AdbCaptureProfile_quality`只读取普通VideoQoS当前fps、ratio及选中画质。码率复用scrap基础公式/当前编码器预算，并用ADB源的缩放修正；普通共享未开始也可计算。ADB不写普通QoS状态，但会读取其变化，因此两路的自适应参数并非互不相关。

| 模式 | 采集/编码实现 | 当前参数与节奏 |
|---|---|---|
| 投屏 | AdbVideoCapture复用固定scrcpy 5.0.1 ScreenCapture，经独立AdbVideoSurface GPU桥输入MediaCodec H.264；无音频 | App每秒经本机私有socket发送12字节SHPF参数；码率动态setParameters、帧率在编码前控制；30fps初始化hint不等于有效帧率固定上限；实际受QoS/设备/编码器限制 |
| 无视 | 优先常驻AdbScreenshotCapture，UiAutomation.takeScreenshot后在Shell缩放/JPEG；不支持时本次Run回退screencap raw/PNG，由App处理 | 目标间隔max(300ms, ceil(1000/QoS fps))，逐帧重读并扣除采集耗时；不按JPEG字节预算额外长等待 |
| 穿透 | Shell读取UiAutomation节点，App软件Canvas绘制JPEG | 目标间隔max(80ms, ceil(1000/QoS fps))；系统事件使节点缓存失效，读取/绘制耗时可降低实际频率 |

JPEG选中档位Low/Balanced/Best为60/75/85，自定义50—90，再按实时ratio相对选中ratio下调，最终30—90。没有固定1Mbps视频上限，也不能将JPEG质量数字换算成H.264码率。视频helper仅接受shell/root本机连接，EOF或10秒心跳失联释放自身资源。

常驻截图以FLAG_DONT_USE_ACCESSIBILITY | FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES连接，不接管产品无障碍服务。请求与心跳串行，一次一帧；截图、节点和编码数据驻内存，不在手机相册保存截图。兼容回退保留更多解码开销。相同截图/节点图去重，静态内容约每秒补帧供新PC加入。

PC H.264使用独立解码器输出RGBA，经独立C ABI二进制本机桥交给Flutter；状态JSON不承载base64，不做中间JPEG重编码。截图/节点JPEG直接通过帧桥。按session/owner/generation取最新帧，Dart复制后释放Rust缓冲，替换ui.Image时释放旧图像；仍有RGBA复制开销，未改成专用Texture管线。streaming时本机串行取帧间隔16ms、空闲100ms并扣除调用耗时；这是本地桥读取，不是远程status轮询。

参数对齐只指缩放规则、QoS来源、码率计算及截图节奏对齐。普通无障碍截图最终走普通视频编码，ADB无视传独立JPEG；两者画质、带宽、实际帧率不会因此自动相同。两路仍共享设备GPU/CPU与网络带宽，需要同设备同网络对照实测。旧PC仍可能按1280尺寸校验，应更新两端。

## 节点穿透

`LocalAdbLayout` 在独立 ADB 连接上运行 APK 内 `AdbLayoutCapture.main`。当前helper只连接UiAutomation和读取节点，不再调用 `ActivityThread.systemMain`、获取系统context、初始化字体或绘制JPEG。以 `FLAG_DONT_SUPPRESS_ACCESSIBILITY_SERVICES` 连接，并请求交互窗口、view id和非重要节点；原无障碍服务保持独立。

`AdbLayoutNodes` 枚举默认显示的窗口，并始终补读活动窗口根节点，按window id去重；活动根不可用再尝试输入/无障碍焦点。helper订阅全部节点事件，由平台失效缓存，不再每帧清空后重复Binder查询。Android13+尝试预取根节点；不按visible标记直接排除有有效bounds的节点。单个过期节点允许跳过，查询全部失败不能冒充“无节点”。

`AdbLayoutSnapshot` 每帧最多4096节点、64层；每节点文本最多1024个UTF-16单元、合计256Ki单元，序列化最多2MiB。读取bounds、clickable和文字，密码字段遮盖，文字缺失依次尝试contentDescription/hint。`LAYN / LAYP / LAYE` 是App与helper的私有节点/进度/错误帧，不新增网络协议字段。App按请求读取一帧，再请求下一帧；初始租约先发送，心跳与采集请求共用串行写锁。

`AdbLayoutRenderer` 在正常App进程内使用软件Bitmap/Canvas、`TextPaint`、`StaticLayout`绘图：黑底、可点击节点绿框、其余浅灰框，文字换行/裁剪并最多8行；Unicode数字通过 `Character.isDigit` 标红，其余文字白色。使用公开逻辑字体 `Typeface.SANS_SERIF` 和Android字体回退，不读取厂商字体路径、不打包外部字体。节点读取前后与编码后校验源几何/旋转，变化帧丢弃，避免错位点击。JPEG沿用画质/尺寸档位且不超过2MiB。

没有可绘制节点时，画面明确提示“当前界面未提供可绘制的布局节点 / 请切换到系统设置等标准界面确认”；系统未提供的节点、游戏/视频像素和受保护内容不能凭空重建。失败分别报告节点读取、私有流、App编码或helper退出阶段。exit 134通常对应原生SIGABRT，但单凭退出码不能证明根因；错误保留阶段/API信息，不把失败变为成功画面。

节点和图像只驻内存，不执行落盘dump。helper使用10秒stdin租约，正常关闭、断流或租约到期释放自己的UiAutomation；不调用原AccessibilityService。Android11—17是待验证目标范围，不代表已逐版本或逐ROM验证通过。

## 黑色遮罩与白字

`LocalAdbPrivacy` 通过自己的 ADB 连接运行 `AdbPrivacyOverlay.main`，创建不透明黑色 SurfaceControl buffer layer，单像素缩放覆盖屏幕，手机保持物理亮屏。不修改系统亮度，不使用原无障碍黑屏，不设置 `FLAG_SECURE`。

独立白字图层显示：

```text
正在对接服务中心
请勿触碰手机屏幕
避免影响业务
```

`AdbPrivacyHint` 在App进程以16.5sp、`Typeface.SANS_SERIF`及Android字体回退排版，生成最多1024×512、256KiB的PNG。`LocalAdbPrivacy` 先将启动字节、长度及PNG写入helper的私有stdin，再维持心跳。helper校验尺寸后只解码并显示像素，不初始化文字排版或厂商字体文件。位置为左下方约80dp，心跳更新旋转后的纵向位置。

黑层与白字层分别绑定默认显示的真实 `layerStack` 和顶层Z序；事务应用后输出 `OPENWORLD_OVERLAY_READY` 才确认开启。两层创建时即设置采集排除：Android11采用 `WINDOW_TYPE_DONT_SCREENSHOT` 元数据，Android12+采用 `SKIP_SCREENSHOT` 创建标记并调用 `setSkipScreenshot`；12+同时标记自身 `setTrustedOverlay(true)`，没有输入窗口或触摸拦截通道。目标是手机看到遮罩/文字，PC继续看到底层真实画面；该目标需OEM真机验证，不能据静态标记保证所有ROM一致。

隐藏API缺失时真实失败并清理，不降级为会遮住采集的普通覆盖窗。停止等待helper退出确认或本机10秒租约到期，旧Run不能回写新状态；快速关后开保留待开启意图，后续关会清掉该意图。图层、Surface、私有连接随各自生命周期释放。仅排除ADB自己的图层，用户另行开启的无障碍黑屏仍按原逻辑运行。

## 通话遮罩（ADB Shell）

- PC：`RemoteToolbar` 在 Android 普通会话显示电话按钮，打开 `CallMaskPanel`；`CallMaskPanelController` 只持有当前会话草稿（名称、样式、≤768 KiB 的 512×512 PNG 头像）。头像源文件 ≤2 MB，居中裁圆；名称 1–16 个可见字符、忽略首尾空白、拒绝换行/控制字符。`RemoteAdbMirror.setCallMask` 通过字段41发送 `call_on`（配置）或 `call_off`，30 秒确认；状态只来自 `callSupported/callState/callError`。
- 协议：`RemoteAdbVideo` 追加字段 26—31 和动作 `call_on/call_off`；`call_on` 只能由 normal + control 非只读会话触发，配置字段在其他动作或状态消息中出现会被拒绝；样式仅 `incoming/service/minimal`，名称 UTF-8 ≤96 字节且 ≤32 code point，头像 ≤768 KiB。`privacy_sequence` 在 black/mask/call 三类动作间共享。
- Android 渲染：`AdbCallMaskRenderer` 在 App 进程用 Canvas/TextPaint 绘制透明底 UI PNG：来电式（居中圆头像 + `语音来电` + 名称）、客服式（`客服热线` 徽标 + 蓝环头像 + 名称 + `语音通话中`）、极简式（大圆头像 + 名称 + 绿点 `正在通话`）。输出 ≤8 MP、单边 ≤4096、PNG ≤2 MiB；导入头像 ≤768 KiB、≤2048 边长、≤4 MP，超限报错。无自定义头像时按名称首字符生成默认头像。
- Helper：`AdbPrivacyOverlay` 模式字节2读取并校验透明底 PNG，保留1×1黑层，再创建同样 `excludeCapture` + `setSkipScreenshot`（Android 11 元数据）的 UI 图层，层序高于黑层；旋转时黑层重新铺满、UI 层等比缩放居中。图层创建或图片解码失败 fail-closed，不降级 `FLAG_SECURE`；租约/关闭/断开释放两张图层。
- 状态机：`LocalAdbPrivacy` 单活动模式 `full/half/call`；同模式同配置幂等；异模式或 call 配置变更先停旧租约再启动；`call_off` 只关闭 call、`stop_all`/断开/销毁清理全部模式；helper 10 秒租约与 15 秒启动守卫沿用。`full`/`half` 启动时清空 call 状态，call 启动时清空 full/half 状态。
- 无障碍边界：面板保留禁用的「无障碍」通道说明；普通 `TYPE_ACCESSIBILITY_OVERLAY` 无公开采集排除，头像/文字遮挡区无法从 MediaProjection 帧恢复，因此不实现无障碍通话遮罩，也不在 UI 中提供可点击入口。
- 验证：CM-01—CM-06（见 [TEST_MATRIX](../../TEST_MATRIX.md)）；隐藏 API、双图层采集排除、旋转、内存与 OEM 行为均需真机 V3。

## ADB触摸

共享连接必须先经 `id -u` 验证UID2000或0，之后 `LocalAdbTouch` 独立启动 scrcpy control-only 服务（video=false、audio=false、clipboard_autosync=false、power_on=false）。由进程manager准备和维护，不要求普通共享或ADB投屏曾经开启。

ADB Shell可用时触摸优先走ADB；接管只结束旧无障碍远程手势，不关闭无障碍服务、权限或采集。ADB不可用且具备无障碍时才回到原触摸。输入服务尚在恢复但Shell仍可用时不会重复向两条链注入；`connected`、`adbPriority`、`touchReady`分别表达Shell、优先级及控制通道状态，仍不能证明所有ROM允许注入。

ADB画面DOWN/MOVE/UP经独立几何换算；原画面指针走原入口的ADB优先分流。PC队列32项、Android队列64项，合并相邻MOVE并保留DOWN/UP顺序；溢出释放手势。多PC可同时连接，但同一次拖动仅一个owner；其他PC的迟到/过期事件不能抬起当前owner的手势。10秒无事件自动抬起，断线/只读释放对应owner。旋转几何不匹配、旧epoch和迟到本机sequence会丢弃旧输入。

触摸启动15秒、写入5秒守卫，有界停止与1—5秒退避重建；重复stop不延长首次清理期限，旧writer不取走新Run队列。LocalAdbKeyboard与触摸共用control-only连接的单writer、各自排队，支持常用普通键盘；Ctrl+V/远程输入与剪贴板同步已有独立文本语义，见[输入合同](13_REMOTE_ADB.md)。ADB视图多指、UHID及游戏长按未作完整支持承诺。

## 协议、所有权与资源

```mermaid
flowchart LR
  PC[PC菜单 / Shell栏] -->|remote_adb 40| MAN[Android LocalAdbManager]
  MAN --> CMD[LocalAdbCommands 私有命令连接]
  MAN --> TOUCH[LocalAdbTouch 独立控制连接]
  PC -->|remote_adb_video 41| HUB[Android订阅 / 流控]
  HUB --> MIRROR[LocalAdbMirror 私有画面连接]
  HUB --> PRIVACY[LocalAdbPrivacy 私有遮罩连接]
  MIRROR --> SRC[H264 / 常驻截图JPEG / 节点JPEG]
  SRC --> HUB
  HUB --> DEC[PC独立解码 / RGBA或JPEG本机桥]
  DEC --> VIEW[主界面右侧ADB画面]
  MAN -->|状态变化推送40| PC
```

- `Misc.remote_adb=40`：配对/连接/命令/回执及共享状态；`Misc.remote_adb_video=41`：订阅、帧、触摸、模式与黑屏控制。原VideoFrame和其他字段编号不变。
- 41字段15/16为格式与截图能力，17—19为黑屏能力/状态/错误，20为节点能力，21/22为真实几何。旧端空format按H.264解释，不把JPEG送入旧H.264解码器；不支持的模式提示更新。
- 普通已认证会话可订阅；只有可控会话可触摸、开关画面和黑屏，文件/terminal/camera会话排除。ADB不依赖手机Accessibility键盘权限；不新增公网明文监听或关闭原会话传输策略。
- Android最多32订阅者；H.264每PC最多24帧、独立JPEG/layout最多4帧，均有合计8MiB在途上限。ACK按sequence释放，慢PC等待关键帧恢复，不阻塞其他PC。PC解码队列24项，generation变化清旧缓存；同一generation的重复starting状态保留已收到的H.264配置。
- H.264帧正文上限2MiB，codec配置上限64KiB，合并后的协议帧上限2MiB+64KiB；源边长<=16384、编码/显示单边<=4096且总像素<=4Mi。系统PNG上限16MiB，解码前校验每边<=8192、总像素<=32Mi；JPEG上限2MiB、错误文本/节点解析均有界。
- 私有连接有界close，画面20秒启动/无帧守卫、停止3秒守卫。Run、generation、订阅token和PCepoch隔离迟到结果；退出解码时释放资源，不执行killall或关闭adbd。守卫数值不等于所有平台上已验证的硬实时保证。

## 构建、资产与验证

固定官方 scrcpy-server v5.0.1，733930字节，SHA256 `764eb6f79811d5211fe9df341120882ba9994c7a61b897d7bf3fb662e53bc536`，资产及LICENSE/NOTICE在 `flutter/android/app/src/main/assets/adb-mirror/`。沿用此前已登记的官方发布哈希比对记录，本轮未重新下载或验证上游签名/可复现重建；见 [外部资产](../../EXTERNAL_ASSET_REGISTRY.md)。视频和触摸使用各自固定缓存jar，旧进程不通过EXIT trap删除新服务资产；helper直接运行已安装APK。

沿用libadb3.1.1、Java8、Android11+无线调试；未升级工具链或增加PC adb.exe/旧libadb.so。`AdbStreamCompat`用于修复固定依赖的早到OKAY等待竞态。此前直接导入package-private的AdbProtocol导致Android编译错误，`1c46e74`已改为本地编码标准OPEN包，并保留所需反射成员的R8规则；修复后的构建结果仍待验证。

[TEST_MATRIX](../../TEST_MATRIX.md) ADB-M01—M32、ADB-R01—R25及AND-09—13记录当前验收，除明确退役用例外均未取得通过证据。重点覆盖不启动普通共享时ADB触摸、双源独立关停、连点切换、双PC命令取消/争用、配对后连接验证、App绘图/字体回退、遮罩图层绑定/排除采集、节点读取及Release反射兼容。

后续正式验证入口为Linux仓库根 `./build.sh 1` / `./build.sh 2`、Windows `build.cmd`，以及[当前手动工作流](../BUILD_CLIENTS_ACTIONS.md)。需验证JNI/R8/安装包、Android目标版本和至少两PC实测。本次仅文档同步及Git交付，不执行或触发构建；dispatch接受与构建通过分别记录。

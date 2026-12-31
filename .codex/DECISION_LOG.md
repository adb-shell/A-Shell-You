# OpenWorld Decision Log

2026-12-31 T-2026-12-31-004（D-043 增量）：用户反馈无障碍通话开启后 PC 卡在最后一帧。根因：`wrapHardwareBuffer` 的 HARDWARE 位图被直接画到软件 Canvas，抛 `Software rendering doesn't support hardware bitmaps` 被静默吞掉，注入帧从未送达 `VIDEO_RAW`；同时注入标志丢弃了 MediaProjection raw 帧。修复：`pushCleanWindowBitmap` 先 `copy(Bitmap.Config.ARGB_8888, false)` 再绘制并回收副本，异常 5s 限频 `Log.w`；原生 `FrameRaw::take` 在注入期跳过 100ms 过期判断（约 340ms 截图节奏与低自适应帧率下会误丢）。源码 `945c4d6` 已 push test；run 52984022558 / #67 attempt1 三 job 全 success，V2 PASS；V3 真机待验；[ADR-0035](../docs/ADR/0035-android-adb-call-mask.md)、[任务](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md)。

2026-12-31 T-2026-12-31-003（D-043 增量）：用户反馈无障碍仍透色且 PC 看到遮罩，ADB 路径正常。根因：alpha248 透出约2.7%底层；ImageReader 行 stride 使反推长度校验失败。API34+ 改为 alpha255 不透明覆盖 + `takeScreenshotOfWindow` 主应用窗口截图经 `pushCallCleanFrame` 注入，注入期丢弃被遮罩 raw；API<34 保留 alpha248 回退但按 row_stride 反推；默认头像改为用户提供人形资产。明确 API34+ 约2–3fps、仅主窗口，不宣称系统栏/IME/无损。源码 `228cb97`→`de37e05`→`6a6ab09` 已 push test；run 52980414176 / #66 attempt1 三 job 全 success（#64/#65 APK 错误修复）；V3/V4 真机待验；[ADR-0035](../docs/ADR/0035-android-adb-call-mask.md)、[任务](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md)。

2026-12-31 T-2026-12-31-002（D-043 增量）：用户要求头像上限 5 MB、修复上传头像后安卓空白、适配无障碍并尽量还原 PC 画面。`BitmapShader` 补本地矩阵修复空白；新增无障碍通话通道 `acc_call_on/off`（字段32—34），覆盖位图 ARGB 传给 `pkg2230`，逐像素按 `C=U(1-A)+CovA` 反推底色，alpha≥250 区用开启前最近干净 raw 帧补齐；明确近似恢复、不宣称无损。与 ADB 通话/旧黑屏/半屏互斥。源码 `a52cc73` + 跨包可见性修复 `7328288` 已 push test；run 52972187536 / #63 attempt1 三 job 全 success（前序 #62 APK 因 package-private 失败）；V3/V4 真机待验；[ADR-0035](../docs/ADR/0035-android-adb-call-mask.md)、[任务](../docs/tasks/T-2026-12-31-002-call-mask-followup.md)。

## D-043：Android 通话遮罩采用 ADB Shell 双排除采集图层

2026-12-31 T-2026-12-31-001：用户确认预览与推荐方案。PC 顶栏电话按钮打开通话遮罩面板，头像/名称（1–16字）/三套样式（默认客服）仅驻留会话内存；字段41追加 `call_on/call_off` 与 26—31（能力/状态/错误/样式/名称/头像），与 black/mask 共用 `privacy_sequence`。Android App 进程 `AdbCallMaskRenderer` 绘制透明底 PNG，`AdbPrivacyOverlay` 模式2在 1×1 黑层上叠加同样 `excludeCapture`/`skipScreenshot` 的 UI 层，手机见纯黑+头像+名称，PC 见底层。`LocalAdbPrivacy` 单活动 `full/half/call` 互斥并沿用租约/清理。纯无障碍路径无法保留 PC 完整底层，故只保留面板禁用说明、不实现。源码 `d4f8e7b` + 编译修复 `36964a9` 已 push test；V2 由 run 52961673780 / #61 attempt1 三 job 全 success（前序 #60 因两处 Flutter 类型错误失败后修复重跑）；V3/V4 真机待验；[ADR-0035](../docs/ADR/0035-android-adb-call-mask.md)、[任务](../docs/tasks/T-2026-12-31-001-android-call-mask.md)。

2026-12-23 T003：ADB隐私热修，不改变D-042架构决定。T002的`setFormat`反射签名误写导致ADB full/half均在helper stage3失败；恢复基线单参数，保留排除采集必需步骤，仅增强可选错误容忍/反馈和去掉无关`adbPriority`门槛。V0静态，待新构建与真机；N/A — no decision delta，[任务](../docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md)。

## D-042：Android 上半屏黑屏遮罩采用无障碍与 ADB Shell 双入口及单活动模式

2026-12-23 T002：用户确认预览并授权实现。两侧栏在“关穿透”下方新增 `开遮罩/关遮罩`、槽高15行；无障碍侧以 `TYPE_ACCESSIBILITY_OVERLAY` 上半屏近黑无文字View + Rust仅前一半raw/截图恢复保障PC可见；ADB侧扩展 `AdbPrivacyOverlay` 模式1为排除采集的 `SurfaceControl` 上半屏纯黑层。整屏与上半屏互斥，字段41追加23—25与`mask_on/off`并共用`privacy_sequence`；不新增权限/外部资产/持久化。无障碍恢复是近似/非防截屏边界。源码26b5426已push test；V2由用户手动run51108909873/#57（3eda090含26b5426）三job全success，V3/V4真机待验；[ADR-0034](../docs/ADR/0034-android-half-screen-mask.md)、[任务](../docs/tasks/T-2026-12-23-002-half-screen-mask.md)。

2026-12-18 [T001](../docs/tasks/T-2026-12-18-001-windows-flutter-unzip.md) · Flutter SDK 解压复用 MSYS2 已安装的 unzip，仅在缺失时加入单命令目录，不改变整套工具优先级。

2026-12-17 [T003](../docs/tasks/T-2026-12-17-003-repository-cleanup.md) · 当前规则和行为按主题维护，交付回执归入任务，主入口不再堆叠相同的回执。旧资料按提交和路径查阅。

2026-12-17 [T002](../docs/tasks/T-2026-12-17-002-android-apt-retries.md)：Android Native 仅对探测和索引更新轮询，四组源最多两轮。每次独立校验，安装失败直接返回，避免重复执行包安装。

2026-12-17 T001：Windows CI 使用 automake-wrapper，在 runner 内兼容旧版 vcpkg 和 FFmpeg 的目录约定。保留依赖基线，见[任务](../docs/tasks/T-2026-12-17-001-windows-automake.md)。

## D-041：Windows便携单EXE经UAC配置服务并驻留托盘

2026-12-06 T010菜单更新：以080ed19为基准仅移除托盘“启动后台服务”“卸载后台服务”；设置页/系统服务管理与其他托盘操作保留。用户取消独立卸载脚本方案，未改变解压、配置、恢复或卸载实现。[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

2026-12-06 T008最新：两项可见服务配置SCM异常终止30秒Restart（包括人为结束进程），正常Stopped不触发；守护不再重启正常停止/禁用的主服务。应用Stop持续禁用两服务并关闭恢复，Exit保留30秒临时恢复，管理员Disabled/删除优先于Exit；卸载先撤销再禁用/清理两项服务及恢复。首轮守护恢复立即检查托盘，避免叠加30秒；自动无GUI、双击主界面保持。覆盖下方“Stop也恢复”的旧规则，源码/V0待实机。[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 T006补充：用户明确删除额外Run登录启动项，仅保留主服务/守护AutoStart。新版register精准清理旧OpenWorldPortableTray，不创建Run键或写回值；托盘由既有守护在Explorer登录会话缺失约30秒后拉起，主动双击仍立即确保托盘并打开主界面。此规则覆盖T005 Run去重方案；UAC/认证/可见SCM/卸载撤销保持，不修改系统通知策略。源码/V0、运行待验。[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 T005补充：主动双击便携EXE要打开/恢复主窗口，只有开机/登录和守护恢复仅托盘，覆盖下方“双击只托盘”历史描述。相同Run值不重复写入；Windows启动应用通知归系统设置，保留首次/更新/删除后重建登记和通知策略。UAC/认证/退出恢复/卸载撤销保持，源码/V0，运行待验。[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

最终追加：用户明确主窗口×关闭全部远程窗口后收托盘、－只最小化、托盘双击打开；新增独立SCM守护，主动退出也30秒后恢复，只有卸载停用守护，菜单不附加恢复时间说明。以此覆盖下段前阶段“不会自行重建”的Stop/Exit语义；卸载撤销仍必须有效。主服务/守护各固定名称复用，恢复前在配置锁下核对Removed；后台不打开主界面。STATE/WORK-r4 / CE-03，V0源码交付，V2/V3未执行。

2026-12-06 / T003：用户明确首次UAC授权配置系统自动服务，后续补充停止/卸载/退出后再次双击恢复。分发仍单EXE，受保护Program Files版本目录落地；SCM AutoStart与登录`--tray`分离，普通双击只启动托盘，主界面通过托盘打开。停止禁用、卸载移除服务/登录项；不会自行重建，用户再次双击或启动才恢复。保留可见托盘与停止/卸载入口，不绕过UAC，不进入旧完整安装器。源码/V0，正式Windows验收NOT_RUN。[ADR-0033](../docs/ADR/0033-portable-windows-service.md) / [任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

## D-040：产品账号设备密钥认证

2026-12-07 T001 兼容修复：保留 D-035 已有进程内密码解锁免账号模式，远程连接资格与真实 API 账号租约分层；普通账号签名/心跳/数量/封禁保持，开发者不会获得账号令牌或绕过远端密码。源自现有合同的回归修复，N/A — no new decision delta；[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)、[认证合同](../docs/AI_ENGINEERING/18_ACCOUNT_DEVICE_SECURITY.md)。

2026-12-06 / T006：用户明确选择“首次也免激活码，自动绑定设备”。取消管理员预先批准原机，密码与设备签名验证通过后，在账号锁内按配额自动登记；旧无密钥绑定由首次成功登录补齐，原ID/UUID/首次时间保留，已绑定指纹不能被不同key覆盖。解绑后仍按配额登记，旧令牌撤销、认证心跳、封禁保持。首次或解绑后的空名额存在密码持有人抢先占用的取舍，用户已知悉；覆盖T002激活码条件，T005密钥存储规则保持。[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。

2026-12-05 / T005补充：用户批准无TPM兼容，新身份默认Windows软件KSP RSA2048且禁止私钥导出；旧TPM密钥复用，provider/指纹固定后失败不换身份。保留现有账户/绑定、管理员激活、HTTPS签名、60秒租约及服务器限额；不承诺抵抗完整系统克隆。此决定替代T002的TPM必需条件，详见[ADR-0032](../docs/ADR/0032-account-device-keys.md)与[T005](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 / T002：TPM RSA-2048、HTTPS、一次性请求挑战和数据库会话校验；UUID/IP 仅辅助标识，不作为设备凭证。旧绑定保留并要求管理员激活，不允许抢先自动登记。90秒认证在线统计超过配额自动封禁，客户端60秒有限租约；普通拒绝不封禁。无 TPM attestation / 签名代理 / hbbs 强制授权承诺。见 [认证合同](../docs/AI_ENGINEERING/18_ACCOUNT_DEVICE_SECURITY.md) 与 [任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

## D-039：应用会话验证码仅供人工核对

2026-12-02补充 / T007：用户明确PC说明精简/2分钟改5分钟，Dart保留短提示，Rust两端共享输入期限300秒；请求since与清理expires_at分离，有效submitted后展示最多300秒，关闭/断线仍清除，无效/重复/迟到不刷新。废弃entry600秒后由后续调用清理，上限32条；协议/权限保持，完整效果需双端更新。ADR-0031同步，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

2026-12-02补充 / T005：按用户要求删除验证页输入框下的应用名/双方约定/发送提示三行，副标题与六格整体下移24dp。当前UI不再显示上述提示，其他请求/回传/临时数据语义保持；ADR-0031同步显示事实，IDV-15待验。[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

2026-12-02补充 / T003：按用户移除黑屏限制的明确请求，验证页移除FLAG_SECURE，允许已有授权投屏显示；保留圆点与原临时数据/请求生命周期，不宣称本页防截图、防点击观察或强认证。ADR-0031同步，IDV-14待设备验证；[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

2026-12-02补充 / T001：PC侧面板与三种显式启动方式；JSON v2 launchMode防止旧端静默改模式，新App兼容v1 normal。normal不用无障碍/ADB，accessibility要求活服务，adb只用已激活Binder与真实本应用组件，经当前lease token回到非exported页；单有界worker、取消不停止共享ADB，无锁屏绕过。仍只人工核对，不自动授权/保存码。ADR-0031补充，源码/V0，IDV-09—13待验；[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

2026-12-01 / T001：按用户明确要求新增独立Misc43与应用自有Activity，PC显式发起、手机六位满位回传并关闭；仅发起session临时展示，由人决定是否继续。不保存验证码、不自动认证/提权、不依赖ADB、不模仿系统/支付认证；双方取消、断线/超时清理，后台显示遵守OS限制。依据[ADR-0031](../docs/ADR/0031-session-identity-code.md)与[当前合同](../docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)，accepted for implementation，源码/V0，运行待验。

## D-038：无线调试只用于激活本应用专属 Shell 服务

2026-11-27 T001实施补充：以安装 ProviderInfo 的真实组件与 authority 路由，App/daemon双方核对完整UID/package/APK，入口用类引用；不把安装package视为Java/JNI命名空间。新激活提交ready后即归App所有，普通取消仅撤销同generation未ready的激活，显式停用保持。仅细化原决定，不新增D-ID；test/e3fd784工作区V0，改包/蜂窝/OEM仍待真机。[任务](../docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)。

2026-11-21 T002实施完善：暂时系统/验证故障不误STOP，恢复窗口/退避与boot-count辅助识别，App lease仍需generation/ready证明，明确撤销停止；维护调用不占主Looper，STOP仅允许原完整UID减少权限。原单独shell进程、真实权限门和无自动adbd激活决定保持，不新增D-ID。test/e137d44上未提交源码，仅V0；[任务](../docs/tasks/T-2026-11-21-002-embedded-adb-resilience.md)，CE-T002-02。

2026-11-21交付证据：实现已推送test/febf7f0，CI run44883517881的Android arm64及Windows x64构建全部SUCCESS。设备生命周期、切网存活与安全负例仍NOT_RUN；无新增决策、无生产发布批准。CE-20261121-T001-07；以下为实施时点。

2026-11-21 / 用户明确“只服务开放世界，不依赖另装Shizuku”并批准“完成这个方案”，accepted for implementation。日常ADB命令/媒体转为独立app_process服务的Binder/FD执行，保持已认证relay、owner/只读/developer-priority；配对身份、服务存活与远控连接分别处理。显式停用撤销本设备能力，PC断开不撤销已完成激活，服务死亡不自动重配或重放。不是永久提权或第三方App授权框架。来源Apache-2.0固定revision/NOTICE、SDK隐藏接口和OEM存活验收见[ADR-0030](../docs/ADR/0030-app-private-privileged-service.md)及[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)。工作区源码V0，正式构建/设备/独立安全审查待证；无发布批准。

## D-037：ADB只控制当前远端应用的无障碍服务

续检交付回执：0e5cc3d已推送test，2026-11-12 14:50:21 UTC Both/常规编译HTTP204；未查询结果，不监控。此前未提交状态已结束；没有新增设计变化。CE-20261112-T003-07。

交付后续检：确定未执行Shell命令的失败使用兼容默认notExecuted回调，恢复操作前的暂停记录；已执行/未知结果仍保留。查询与推送按同一revision合并设备快照，过期请求不恢复控制资格，共享监听不回写旧权限。不增加协议字段、重放或系统开关；24项V0静态检查通过，正式编译/运行待证。CE-20261112-T003-05，test工作区未提交。

2026-11-12 / T003：按用户批准方案增加PC一键开启/关闭/暂停恢复。身份和唯一服务来自Android安装元数据；PC不指定包/组件/用户。仅合并当前enabled_accessibility_services中自身项；不写全局关闭、不force-stop、不恢复他项快照。暂停仅记录原本启用的自身组件，记录归设备并持久化；真实关闭后才上报paused，开启/关闭/恢复配置生效后清记录。

同设备一次一个权限操作，重复返回busy；独立命令socket、现有owner取消与多PCrevision推送，配置及真实生命周期均核实。保留既有认证/只读/开发者优先限制，不改原投屏/远控/ZEGO链。profile父用户、多个服务候选不猜测；OEM限制和外部Settings写入窗口如实报告。沿用ADR-0018/0028；无新协议/ABI/依赖，正式编译与真机待证。STATE/WORK-20261112-003-r2 / CE-20261112-T003-02。

## D-036：集中服务器配置与空闲PC切换

- 2026-11-15 T002：用户明确选择本地main合并完整采用test/609aec9的服务器配置；Android与PC1相同、PC2独立。保持ADR-0029切换/隔离架构，无服务器连通或部署证据；CE-20261115-T002-02。

- 2026-11-12 T002：将test/a8abdd4实现合入main/5d2d2e9，保留主分支2.0.26版本；Android与PC1目前分别配置，三套地址完整采用test最新源码。ADR-0029不变，无新外部部署或验证升级；CE-20261112-T002-01。

- 续修回执：c788e8d推送test，Both/常规编译HTTP204；未监控新构建，结果未知。本次仅修CI目录/镜像回退，不改变ADR-0029或产品配置。CE-20261112-T001-06。

- T001续修仅改变CI源可用性选择及_apt可访问目录，不改变产品端点/运行时选择；用Ubuntu官方keyring验证主源和后备镜像，不修改DNS/hosts或放宽签名/TLS。CE-20261112-T001-04/05；13项离线检查不表示runner故障已复验消失。

- T001修复交付：test/f4a71c6已推送并触发Both/常规编译，HTTP204；按用户要求不监控，结果未知。CE-20261112-T001-03；ADR架构不变。

- 2026-11-12 T001修复：cd21705实际编译日志暴露宏导入/借用生命周期错误，已修实现；Android APT故障独立于产品服务配置。ADR-0029架构不变，当前PC2已有地址编辑一并保留。新编译待触发，CE-20261112-T001-01/02。

- 交付回执：源码cd21705推送test，Both/常规编译HTTP204；未监控、结果未知。CE-20261111-T002-05 / STATE、WORK-20261111-002-r5；不改变架构决策或提升运行验证等级。

- 提交前状态：三套四项地址已有工作区编辑填齐，Android=PC1、PC2独立；保留这些编辑，不改变平台选择与缓存隔离决策。用户授权test提交推送与Both/常规编译且不监控，CE-20261111-T002-04。

- accepted for implementation；2026-11-12；用户明确要求test实施，确认Android/PC1保持当前地址、PC2留空自行填写。详见[ADR-0029](../docs/ADR/0029-central-server-profiles.md)。
- 统一Rust源码配置，Android固定、PC默认1，左下角选择2；公共ID Key保持。后台确认后切换，账号/设备数据分区并重新登录，不迁移活动会话。
- 未选运行时外部配置或仅Flutter覆盖option；旧构建/本地地址覆盖失效，修改源码需重编译。V0 27/27，四项单测/双端构建/联调NOT_RUN；T-2026-11-11-002 / CE-20261111-T002-01/02。

> 名称规范化说明（2026-10-12）：按用户明确要求，本页品牌术语、字段和路径已统一为当前名称；历史日期、提交标识及验证结论不变。这不是当年文本的逐字副本，原文和真实历史源仓地址请从 Git 提交 a036f31 的对应文件恢复。

最后更新：2026-11-12

> 这里记录可由源码、Git 历史或用户明确指令证明的重大决定。历史条目属于 retrospective record，不表示原提交时存在正式 ADR。未来决定必须记录备选项、风险、批准人和验证结果。

## D-035：开发者画面优先与ZEGO连接保留

- Status：accepted for implementation；2026-11-07；用户要求在test实现。ADR：[0028](../docs/ADR/0028-developer-screen-priority.md)；Task T-2026-11-07-004。
- 在Android端认证后按连接裁定画面资格，开发者存在则暂停普通VideoFrame/截图/ADB画面，普通会话/心跳/ZEGO保持；最后开发者离开后恢复。用户续接明确选择“同时暂停操作，保留语音”，普通盲输入和采集/ADB变更同时暂停；CE-20261107-T004-03记录此确认。
- 未选择仅UI隐藏或断连/停全局采集。复用本地模式为协作角色位，不传密码，不把可伪造客户端声明当可信认证；SEC-016保持。新旧端能力显式兼容，无新增外部签发者。
- V0静态检查通过，四项纯策略单测未运行，V2/V3/V4待证。用户续接授权后源码25bc2ce推送test，Both/常规编译HTTP204；按要求不监控，无编译PASS或部署结论。CE-20261107-T004-01—05。

## D-034：开放世界产品身份及外部合同兼容

- Status：accepted；2026-11-07；依据当前用户明确产品名称/指纹迁移指令。ADR：[0027](../docs/ADR/0027-openworld-product-identity.md)。
- 当前产品统一开放世界 / OpenWorld / openworld / com.openworld.me，跨Rust/Flutter/Android/ADB/平台打包/云编排和当前文档同步；版本、认证与采集/输入语义保持。
- 外部已部署ZEGO JSON键、构建机旧签名输入和旧域名分类保留显式兼容，仓内broker接受新旧键；真实服务地址/凭据、依赖/第三方来源和历史证据不改。新包独立安装，无旧数据或配对自动迁移。
- 未选择凭据轮换、随机类名再混淆、业务重构或重写历史；产品指纹指包/库/导出/服务/资源/配置命名，不改设备UUID/硬件指纹算法。
- V0：135项静态合同及脚本语法通过；用户随后确认test提交推送与Both/常规编译，源码ad88665/run42350649478；之后要求“不监控”，最终构建结果未查询，真机NOT_RUN。Task T-2026-11-07-001 / STATE、WORK-20261107-001 / CE-20261107-T001-01/02/03。

以下历史决定保留其当时产品名称与验证结论。

## 状态定义

- `accepted`：当前源码/用户指令确认。
- `retrospective`：从历史和源码回溯确认，原始理由可能不完整。
- `proposed`：尚未批准，不可据此实施。
- `superseded`：已被后续决定替代，但保留历史。

## D-033：当前工程认知以用户指定回退源码为准

- 日期/状态：2026-10-19，accepted；由用户本次明确要求。
- 实现基线：0dbe2027ceb3f1a72ae2700fe8e4942cfe67cec5。本地/远端test和main开始时一致；后续仅文档提交不改变该业务基线。
- 选择：重整PROJECT_STATE/CURRENT_WORK/PROJECT_MEMORY及当前领域合同，按代码写最终行为。历史任务/冻结基线保留追溯含义，已撤回的后续实现、诊断或计划不能当作当前事实，也不自动恢复。
- 备选：继续堆叠“最新补充”会让过时参数和未实现描述留在正文，弃用；删除全部历史会丢失追溯，也不采用。聊天记录无法通过仓库操作删除，工程记忆与判断可按当前源码重新建立。
- 验证/影响：V0核对；只改Markdown，无运行时、协议、身份、依赖或资产变更，无新架构ADR；后续修复重新取证，不继承历史授权。
- 证据：[Baseline22](../docs/BASELINE/22_RESTORED_SOURCE_BASELINE_2026-10-19.md)、[T006](../docs/tasks/T-2026-10-19-006-restored-docs-sync.md)；CE-20261019-T006-01。

## D-032：显示名统一为一个壳子，运行身份保持

- 2026-10-18 / accepted；用户明确授权“能修改的进行修改……仅仅名称”。沿用ADR0014的显示/内部身份分离，不作新的内部身份迁移。
- 默认产品显示名改为“一个壳子”；AShell/ashell/me.ashell/flutter_hbb、文件/服务/注册表身份、翻译键、2FA issuer、作者/版权保持。旧Windows快捷方式名保留，窗口查找兼容旧默认标题；MSI文字代码页支持中文。
- 全局替换会影响持久化路径/快捷方式和身份，故不采用。自定义品牌保留原值；仅V0，跨版本窗口、安装升级和实际显示仍需V2/V3。无Git/CI授权；[T010](../docs/tasks/T-2026-10-18-010-display-name.md)。

## D-001：RustDesk 深度二开架构继续保留

- 日期：2026-04-13 或更早；2026-07-12 回溯记录。
- 状态：`retrospective`。
- 决定：以 RustDesk 多平台 remote desktop core 为基础继续二开，而非重写协议/采集/输入栈。
- 证据：仓库结构、协议和根提交 `DaXianDesk`。
- 限制：导入前 upstream commit/完整历史未知。
- 影响：保留大量 RustDesk 命名、兼容路径、平台代码和 AGPL/第三方义务。
- Related ADR：ADR-0001（`retrospective`，不自动提升为 accepted）。

## D-002：产品品牌与 Android 身份迁移为 AShell

- 日期：2026-05-05—2026-05-13；2026-07-12 回溯记录。
- 状态：`accepted`。
- 决定：runtime/crate 使用 `AShell`/`ashell`，Android 使用 `云计划` 与 `me.ashell`。
- 影响：SO/DLL/deep link/package/build artifact 必须全链一致；上游注释和依赖名称不做盲目替换。
- Related ADR：ADR-0002。

## D-003：AShell 控制端会话强制 Relay

- 日期：2026-06；2026-07-12 回溯记录。
- 状态：`accepted`。
- 决定：`LoginConfigHandler` 固定 force relay，Android reconnect 明确 `forceRelay:true`，直接 IP/domain 入口拒绝。
- 影响：控制端不尝试 direct/UDP/IPv6 candidate。
- 边界：受控端 rendezvous/direct/NAT compatibility code 仍存在；不是全局移除 direct。
- Related ADR：ADR-0003。

## D-004：Android Core 与 Screen Share 分离

- 日期：2026-06；2026-07-12 回溯记录。
- 状态：`accepted`。
- 决定：core service/JNI/relay 生命周期不依赖 MediaProjection；projection loss 只丢 screen share。
- 不变量：hidden reconnect/boot/legacy path 不得弹授权；只有明确用户操作请求新 token。
- Related ADR：ADR-0004。

## D-005：Android active JNI 使用 `pkg2230`

- 日期：当前源码；2026-07-12 记录。
- 状态：`accepted`。
- 决定：`libs/scrap/src/android/mod.rs` 只导出 `pkg2230`。
- 影响：修改以 `pkg2230.rs` 为主，同时人工检查 `ffi.rs` compatibility drift；不得假设二者同步。
- Related ADR：ADR-0005。

## D-006：Android First-Frame 不自动切换回退源

- 日期：2026-06；2026-07-12 回溯记录。
- 状态：`accepted`。
- 决定：PC waiting/reconnect 可 normal video refresh，但不得自动启用 ignore/screenshot 或重绑 projection。
- 影响：任何真实 RGBA/Texture frame 到达都清 waiting。
- Related ADR：ADR-0006。

## D-007：Android ADB 是本地独立子系统

- 日期：2026-05；2026-07-12 回溯记录。
- 状态：`accepted`。
- 决定：packaged `libadb.so` 运行于 Android 本机，提供 wireless debugging pair/connect/local shell。
- 边界：PC remote ADB protocol 尚不存在；未来远程化必须新做 auth/audit/allowlist。
- Related ADR：ADR-0007。

## D-008：语音媒体迁移到 ZEGO

- 日期：2026-05-31—2026-06；2026-07-12 回溯记录。
- 状态：`accepted`。
- 决定：RustDesk peer channel 只处理 invitation state，音频媒体走 Flutter ZEGO SDK。
- 风险：token transport、client credential、auto-accept/consent 需优先整改。
- Related ADR：ADR-0008。

## D-009：Windows 当前 Virtual Display 采用 Amyuni

- 日期：当前源码；2026-07-12 记录。
- 状态：`accepted`。
- 决定：`src/virtual_display_manager.rs::IDD_IMPL` 选择 Amyuni。
- 边界：RustDesk IDD 分支和 `ashell_virtual_displays` key 仍保留但不是 active implementation。
- Related ADR：ADR-0009。

## D-010：GitHub Workflows 仅手动触发

- 日期：2026-06-25；2026-07-12 回溯记录。
- 状态：`accepted`，但属于治理债。
- 决定：现有 workflows 只保留 `workflow_dispatch`。
- 影响：无自动 PR/push quality gate；恢复 CI 必须先 harden permissions/actions/secrets。
- Related ADR：ADR-0010。

## D-011：建立 AI Engineering 新真相层

- 日期：2026-07-12。
- 状态：`accepted`，批准者：项目用户/owner。
- 决定：创建 `docs/AI_ENGINEERING/`、`.codex/` 和 `.agents/skills/`。
- 层级：源码第一；AI engineering docs 为当前架构真相；旧 `ENGINEERING_*` 保留历史；`.codex` 只做摘要/决定/任务。
- 限制：本轮不改业务代码、不删除旧文档、不编译、不提交、不发布。
- Related ADR：ADR-0011。

## D-012：建立 AI 任务状态机、权限矩阵与外部资产登记

- 日期：2026-07-12。
- 状态：`accepted`，批准者：项目用户/owner。
- Context：接管文档已建立，但长期维护仍需要唯一入口、逐任务确认门、语义化 Skill 路由和仓外资产责任边界。
- Decision：以 `PROJECT_START_HERE.md` 为唯一第一入口；以 `.codex/AI_RULES.md` 管行为权限；以 `AI_TASK_EXECUTION_PROTOCOL.md` 管 T0—T8；以 `DEVELOPMENT_WORKFLOW.md` 管团队 SDLC；以 `EXTERNAL_ASSET_REGISTRY.md` 管仓外服务、数据、driver、binary、build/sign/release 资产。
- Consequences/Risks：未来任务必须先分析和确认；Security/Release 在普通开发中为约束 reviewer；外部资产未闭环前不能宣称可复现或发布就绪。
- Verification：八个 Skill schema/metadata 静态验证；入口、规则和 registry 交叉引用检查。正式 build/runtime evidence 未执行。
- Rollback：文档可按用户批准恢复旧版，但不得通过删除历史文档完成；权限红线不能由下游 Skill 放宽。
- Approved by：项目用户/owner。
- Related task/docs：`T-2026-07-12-002`、`docs/AI_ENGINEERING/ASHELL_AI_ENGINEERING_STRENGTHENING_REPORT.md`。
- Related ADR：ADR-0012。

## D-013：AI 工程体系最终封版与安全 Superpowers 子集

- 日期：2026-07-12。
- 状态：`accepted`，批准者：项目用户/owner。
- Context：长期商业维护需要永久 ADR、可引用 baseline、统一 task/test evidence，以及不扩大权限的结构化推理能力。
- Decision：建立 `docs/ADR/`、`docs/BASELINE/`、`TASK_TEMPLATE.md` 和 `TEST_MATRIX.md`；采用本地 `ashell-superpowers-safe` adapter，只允许 brainstorming、planning、debugging、verification、review。
- Security boundary：不安装/执行外部 Superpowers；adapter 始终只读，不允许文件编辑、build/test、Git write、external/production access；commit、push、release hard-denied。
- Consequences：未来开发必须记录 Baseline ID、相关 ADR 与 TEST_MATRIX case IDs；accepted ADR 不授权 C2/C3；未执行验证保持 NOT_RUN/verification-required。
- Verification：V0 schema、metadata、link、fence、scope、sensitive-value 和 worktree checks；未执行项目 build/test。
- Rollback：通过 superseding ADR 调整治理；现有 ADR/baseline/history 不删除。扩大能力前需 owner + security/release review。
- Approved by：项目用户/owner。
- Related ADR：ADR-0000、ADR-0013。
- Related task/docs：`T-2026-07-12-003`、`docs/AI_ENGINEERING/ASHELL_AI_ENGINEERING_FINAL_SEAL_REPORT.md`。

## D-014：建立 Repository-Owned Global Session Memory

- 日期：2026-07-12。
- 状态：`accepted`，批准者：项目用户/owner。
- Context：任意数量的新 Codex 会话需要只依赖项目文件恢复当前状态、活动任务、AI 历史、修改事件和重大决定，同时不能依赖聊天记录或继承旧会话权限。
- Decision：建立 `.codex/PROJECT_STATE.md`、`CURRENT_WORK.md`、`CHANGELOG_AI.md`、`CHANGE_EVENT_LOG.md` 和 `SESSION_START_PROTOCOL.md`；在 `PROJECT_START_HERE.md` 固化八项全局记忆恢复顺序，在 Task Protocol T0/T5/T7/T8 固化恢复、事件和关闭同步。
- Responsibility Split：Project State 是可失效快照；Current Work 是 0..N 多会话 registry；AI Changelog 是 task-level index；Change Event Log 是 logical persisted-change ledger；Task History 继续保存详细授权/验证；Decision Log 只保存真实决定。
- Authority Boundary：memory 可恢复事实和历史，不能恢复或继承 C1/C2/C3。C0 只读任务不得为满足同步 checklist 自动写文件。
- Alternatives：依赖聊天/外部 memory 被拒绝，因为新会话不可保证取得；单一巨型 memory 文件被拒绝，因为状态、历史、决定和事件会相互覆盖并快速漂移。
- Consequences/Risks：增加受控双写和并发冲突风险；通过 Task ID、State/Registry Revision、append-only log、stale/conflict gate、写前重读和 source precedence 缓解。
- Verification：V0 structure/link/reference/sensitive/scope review and read-only session-recovery simulation；未执行项目 build/test。
- Rollback：通过后续获准 patch 或 superseding governance decision 调整；append-only history/event 不删除，旧授权仍不继承。
- Related ADR：ADR-0011、ADR-0012、ADR-0013；本次扩展既有 AI truth/task governance，不新增产品架构 ADR。
- Related Task：`T-2026-07-12-004`。

## D-015：迁移AShell产品身份并保留Flutter内部包名

- 日期：2026-10-12；状态：accepted；Approved by：当前用户明确请求及后续选项回复。
- Context：原产品身份需迁为A Shell You，仓库目录名不是运行产品身份。
- Decision：内部AShell/ashell；Android me.ashell，后台A Shell You、launcher一个壳子；PC A Shell You；跨层加载/打包/状态事件同步。Flutter内部package明确保留flutter_hbb，撤回其改名及关联导入。
- Compatibility：公共服务分类机制及上游/历史证据保留；用户追加授权移除旧前缀回退并改ZEGO字段ashellSessionId，客户端/内嵌服务源码同步，构建机和实际服务未操作。Android包与本地配置身份独立，不迁旧数据/权限；后续匹配名和文档统一见D-016。
- Verification：V0静态名称/路径/锁文件/生成声明核对；V1—V5 NOT_RUN，无编译成功保证。
- Consequences：正式环境须验证新包/库/快捷方式/服务与外部资产；Apple/Google注册及签名不能由字符串替换代办。
- Related：ADR-0014 supersedes ADR-0002；T-2026-10-12-002；CE-20261012-T002-01；迁移报告和观察基线。
- Rollback：未来明确授权后按源HEAD审阅恢复；本轮未回退Git、未操作已安装产品。

## D-016：完成所有文档与分类匹配的品牌名称统一

- 日期：2026-10-12；状态：accepted；批准者：当前用户明确指出剩余两处源码并要求文档字段全部换名。
- Decision：src/common.rs::is_public与src/hbbs_http/sync.rs::heartbeat_url使用ashell.匹配；全部文档中的品牌术语/代码示例/字段/路径统一，四份旧品牌文档更名，引用同步。Flutter内部package保留flutter_hbb。
- History：用户本轮明确授权覆盖旧文档品牌措辞；历史文本加入规范化说明，原文/真实源仓地址保留在Git a036f31；不伪造ashell源仓链接，不改提交hash、日期、验证结论或Git对象。
- Verification：V0全工作区文本/文件路径大小写不敏感扫描，排除.git；本地文档链接、两处谓词、Flutter包名/import及diff检查；未build/test/analyze/codegen/部署。
- Related：ADR-0014补充；T-2026-10-12-003 / CE-20261012-T003-01。该决定不授权外部域名配置或服务操作。

## D-017：更新仓内服务器默认配置

- 日期：2026-10-12；状态：accepted；批准者：当前用户明确提供替换值。
- Decision：现有IP/公钥引用按用户输入替换，相关服务端口顺序迁移至10053—10059；源码、.info、Token脚本与原有部署说明同步。保留配置覆盖优先级、协议和认证逻辑。
- Scope：本仓默认值；不替换相邻仓、构建机/CI秘密值、线上配置或用户持久化设置。新旧公钥配套与服务监听尚未验证。
- Verification：V0精确字面值差异、旧值残留及端口派生复核；没有构建/连接/部署验证。无新架构ADR，沿用Network/API边界。
- Related：T-2026-10-12-004 / CE-20261012-T004-01；Network/API工程文档。
- Rollback：未来明确授权后只反向恢复本任务patch；不自动重置仓库或服务。

## D-018：统一PC入口并限制自解压包为编译产物

- 日期：2026-10-12；状态：accepted；批准者：当前用户明确请求。
- Decision：删除旧PC脚本实现，将原新环境入口迁为唯一build.cmd；先清理固定Release输出再编译，直接压缩Release，不下载/装配额外驱动、注入DLL或打印adapter。不自动pip安装，Brotli由构建环境预置。
- Compatibility：ashell命名、版本、Flutter内部包名和主编译feature不变；dylib_virtual_display.dll及Flutter依赖属于编译bundle，保留。运行侧依赖外部资产的能力不因打包变小而保证可用。
- Reliability：Cargo失败传播、输入范围检查、清理路径/reparse检查、manifest恢复与最终文件检查；保留旧产物不代表本次成功。
- Verification：仅V0；旧日志不代表修改后的流程通过。WIN-03/05/06/07/08正式环境未执行。
- ADR：N/A — 本次变更构建交付策略，未改变运行架构/协议；沿用ADR-0014产品身份。Baseline：AS-BL-2026-10-12-c0951b5-pc-build-worktree。
- Related：T-2026-10-12-005 / CE-20261012-T005-01；08_BUILD_SYSTEM；回滚需未来明确授权，旧入口可从c0951b5恢复。

## D-019：退役旧 Android 本地 ADB

- 日期：2026-10-12；状态：accepted；批准：当前用户明确要求剔除旧 ADB，后续再对接新组件。
- Decision：删除主页右侧 AdbPage、Dart/native 通道、四个 Kotlin 模块和无线调试自动化；移除两项专用权限/keep 规则，排除 libadb.so，去掉未使用的 host adb 检查。
- Boundaries：无替代组件；Windows/远控/terminal/JNI/MainService/DevAutoSelectorController/ZEGO 保持；设备历史 prefs/配对/系统授权不自动清理。保留剩余 native packaging 行为和 Wi-Fi 保活权限。
- Assets：旧 libadb.so/ADB-CODE/LADB retired，不再阻断当前构建；历史来源/许可记录仍保留。
- Verification：V0 完成；正式构建、APK 清单、升级和设备交互 NOT_RUN，不保证未经运行验证的无回归。
- Related：ADR-0015 supersedes ADR-0007 的现役实现决定；T-2026-10-12-009 / CE-20261012-T009-01。
- Rollback：未来授权后从 13f792d 按任务边界恢复，不整仓 reset 或覆盖后续变更。

### 下一决定模板

## D-020：独立手动客户端 Actions，产物仅供下载

- 日期：2026-10-13；状态：accepted；批准者：当前用户明确请求。
- Decision：用 build-clients.yml 替换 12 个旧 workflow，支持 android/windows/both 与 aarch64/universal。CI 自行配置工具链，不调用本地 Bash/CMD 入口；Windows 可调用 build.py/portable generate.py。
- Artifacts：Android Release 临时测试签名，Windows unsigned EXE + ZIP；最终仅 Actions artifacts 14 天，无 Release/tag/自动 Git 写入/生产 secrets。
- Security：direct Actions 固定 SHA、contents: read、checkout 不保留凭据，测试 key 不上传/缓存；临时签名每次变化，安装兼容限制明确。依赖/hosted image/实际构建 provenance 尚待 V2。
- Compatibility：本地脚本解除对已删编排的版本读取，保留本地构建入口；新 local ADB/产品版本/bridge/runtime 不改。
- Related：ADR-0016 补充 ADR-0010；T-2026-10-13-001 / CE-20261013-T001-01；AS-BL-2026-10-13-8662f23-client-actions-worktree。
- Verification：V0；runner build/安装/发布 NOT_RUN。Rollback：未来按 8662f23 对应路径和本任务 patch 审阅恢复，不整仓重置。

## D-021：独立本机 ADB，原产品链路保持隔离

- 记录日期：2026-10-13；状态：accepted / backfill；批准来源：用户原实现请求明确授权自主选型与代码集成，本次明确要求同步文档。
- Decision：采用 libadb-android 3.1.1，新 Java localadb + Flutter页面 + 独立 me.ashell/local_adb/v1；API30+ 手动配对、连接/id验证、单次 shell。三个小接入点，无旧 runner/libadb.so/自动化恢复。
- Boundaries：原产品身份、无障碍、MediaProjection、Rust/JNI、远控/terminal/ZEGO 未由 ADB 集成改变；无 PC ADB 或 ADB 投屏实现。断开不撤销系统配对；新独立身份不迁移旧 key。
- Evidence：实现提交8662f23，当前f84a78f模块未变；文档V0；没有V2/V3结果。新依赖hash/NOTICE/SBOM、Release JNI/R8与ROM测试待补。
- Related：ADR-0017 补充 ADR-0015 的后续新组件阶段，旧退役决定保持；T-2026-10-13-003 / CE-20261013-T003-01 / AS-BL-2026-10-13-f84a78f-local-adb。
- 本轮仅补记事实，不批准新远程协议/视频链路，不改变D-020/ADR-0016 CI边界；回滚须按实现提交路径审阅，不整仓reset。

```text
## D-NNN：标题
- 日期：
- 状态：proposed/accepted/superseded
- Context：
- Decision：
- Alternatives：
- Consequences/Risks：
- Compatibility/Migration：
- Verification：
- Rollback：
- Approved by：
- Related task/commit/docs：
```

## D-022：Android 拥有 ADB，PC 专用请求与共享状态

- 日期：2026-10-13；状态：accepted for implementation / V0；当前用户明确要求PC菜单、远程配对/连接/命令/撤销/刷新和多PC共享Android能力。
- Decision：Misc.remote_adb字段40承载JSON v1，沿用既有认证/加密peer stream，不额外加密、不改原transport。Android进程manager共享身份/记录/连接，有限串行队列，结果只返回origin，各PC轮询同一状态。
- Authorization：受控端authorized + keyboard/control gate；连接断开/控制关闭取消owner。通用shell沿用本机语义，无shell内容白名单/逐条审批/持久审计；详见ADR威胁模型。
- Revoke：清本App身份/记录和libadb固定版本SSL缓存，系统配对列表仍须手动忘记。无ADB投屏，不改原视频/输入/Accessibility。
- Related：ADR-0018扩展0017；T-2026-10-13-004 / CE-20261013-T004-01 / AS-BL-2026-10-13-917e661-remote-adb-worktree。
- Verification：V0静态完成，ADB-R01—07的V2/V3/V4仍NOT_RUN；不构成Git/构建/设备/发布授权。

### D-022 review — T-2026-10-13-005

2026-10-13：reviewed-no-change。Android CI日志证明PC ADB controller缺少bind直接导入；仅补platform_model.dart导入，不改ADR-0018协议/权限/生命周期或外部依赖。修复后编译待验证；CE-20261013-T005-01。

## D-023：ADB 独立权限与双端口发现、一键连接

- 2026-10-13 / accepted for implementation / T006。当前用户明确要求修复PC不可用/状态不同步、智能配对和独立UI，授权commit/push/CI dispatch不监控。
- Decision：从Android keyboard=N/Accessibility状态解耦；已认证普通会话可读state，操作另要求非PC view-only，切只读/断线取消owner；原权限处理不改。NSD双服务只接纳本机，pairConnect自动验证Shell，QR按AOSP临时serviceName/口令，无系统码读取。
- UI：同款ADB图标菜单、各功能独立可拖动弹窗、Android只填码/手动端口/扫描；3秒共享状态，结果仅origin。
- Compatibility：字段40/JSON v1/FRB/identity保持，status.apiVersion=2；旧pair/connect保留；无新依赖，研究LADB/aShellYou并独立适配，未移植其settings自动化/adb binary。
- Verification：V0；本地无工具链，正式V2/V3/V4待证；CI授权仅触发非监控。普通认证会话通用shell仍是高权限面，不修复原认证问题。
- ADR-0019更新0018权限/发现/时限；Baseline13 / STATE006 / CE-20261013-T006-01。回滚限事件路径，无存储迁移；代码回退不能撤销shell副作用。

## D-024：ADB 六位码配对与 PC 显式刷新

- 2026-10-13 / accepted for implementation，按本会话用户后续明确指令补录；本轮允许同步文档并追加提交/推送/单次CI、不监控。
- QR UI/生成/serviceName/专用等待由efb2599移除，未知参数拒绝；不移除其他页面使用的qr_flutter。
- PC工作树取消三秒status及开窗预扫描，保留开窗/手动/回执更新；Android本机三秒查询保持。多PC共享Android状态，变化需各PC主动查询。
- 两端自动模式只显示配对码并提交端口0；手动模式显示两个端口和扫描、填值优先/留空自动。切换解除焦点与稳定控件key；PC“我已配对”主题色，不改变真实启用条件与服务端gate。
- 配对成功后连接失败保留记录；状态查询失败不放弃在途结果；未接触transport的扫描失败/取消不误断已有连接。PC8/300秒、路由310秒、Android20/35秒预算；不重放命令，不保证回滚副作用。
- ADR-0020部分取代0019，其他隔离/固定依赖/协议身份合同保持。Baseline14 / STATE007 / CE-20261013-T007-01；V0，当前V2/V3/V4待证，旧QR用例N/A。

## D-025：PC Shell栏与原无障碍栏分离展示

- 2026-10-13 / accepted UI behavior，补录用户明确要求，源码已由aca7446提交；T008只同步文档。
- “移动端操作”左侧增加同款ADB图标开关，确认ADB可用时自动显示可拖动Shell栏；持续可用时保留手动关闭，也可主动重开。原侧栏增加“无障碍栏”标题，原默认设置/回调/输入链保持。
- Shell栏只提供返回/主页/多任务，通过既有ADB shell发送input keyevent 4/3/187。点击前查询，不自动配对/连接/申请投屏，也不回退Accessibility。
- RemotePage拥有显示状态；各PC开关独立，Android仍拥有身份/连接/队列。事件查询与回执更新快照，无周期status或实时push。
- ADR assessment：现有0018/0019/0020能力的UI入口，无新协议/长期选型，0020追加实施证据，不另建ADR。STATE008 / Baseline15 / CE-20261013-T008-01；V0，R16—19待验证。
- 后续ADB投屏传输为用户提出的下一阶段方向，具体组件/媒体协议未选定，未实现；不是本次文档任务中的开发或发布决定。

## D-026：独立 scrcpy 投屏与 ADB 优先触摸

- 2026-10-14 / accepted for implementation；用户明确要求scrcpy投屏、多PC接收、任意控制PC关闭，随后明确追加ADB触摸优先，适用于原共享/截图画面。
- 采用固定官方scrcpy-server v5.0.1/Apache-2.0，Android单独video-only与control-only连接，复用已有ADB身份；不引入PC adb.exe或第二条远控网络。
- 新Misc.remote_adb_video(41)承载有界H.264、订阅/ACK及固定格式触摸；PC独立解码和可拖动窗口，Shell栏增开/关投屏。Android拥有全局视频状态，每PC独立流控；最后订阅离开停止视频。
- ADB可用时拦截普通远程触摸并结束旧Accessibility手势，ADB不可用才使用原无障碍；不停止无障碍Service/截图。ADB控制准备失败保留优先级并提示，不同时注入两种触摸。关视频不关触摸；键盘/文字暂未迁移。
- 原MediaProjection、normal/SKL/ignore、采集JNI、VideoFrame/texture/waiting、字段40/FRB签名/工具链/身份保持。普通命令URL绕过新指针分流。
- ADR-0021 / Baseline16 / STATE-20261014-001 / CE-20261014-T001-01；V0静态核对，ADB-M01—M08 NOT_RUN。未编译、设备验证或Git/CI操作；运行可用性与ROM权限仍待验收。

- 同任务续接reviewed-no-architecture-change：补状态epoch及空闲解码清理。用户明确授权提交、推送main、单次both/aarch64 dispatch且不监控；CE-20261014-T001-02。接受编排不等于构建通过，既有架构边界不变。

## D-027：主界面双源与独立ADB连续截图

- 2026-10-14 / accepted for implementation；用户要求单源居中、双源普通左/ADB右、中线分隔，Shell栏仿无障碍按钮，并增加ADB强制截图传输。
- 采用独立分栏视口和系统screencap源，不将ADB帧送进原采集/VideoFrame。固定shell-v2命令、有界PNG/JPEG、最多2fps；视频/截图互斥，原触摸优先级、多PC共享/任一控制PC停止继续有效。
- 追加format15/screenshot_supported16能力，旧PC隔离JPEG；不增依赖/资产/工具链，不修改原Android无障碍/采集/输入链。强制截图不绕过Android保护内容。
- ADR0022替代0021浮动UI部分；Baseline17 / STATE003 / CE-20261014-T002-01。V0，ADB-M01—M12 NOT_RUN，未Git/CI或产品构建/设备验证。

## D-028：ADB黑色遮罩独立且排除采集

- 2026-10-14，accepted for implementation；用户明确要求遮罩而非熄屏。采用APK内独立app_process/shell UID color layer，Android11 WINDOW_TYPE_DONT_SCREENSHOT / 12+ setSkipScreenshot；不设FLAG_SECURE，不改亮度或原Accessibility。
- 协议41增加17—19字段和black_on/black_off，设备所有权、多PC状态、控制权限gate、最后订阅离开与本机10秒租约清理。不新增资产/依赖；隐藏API不支持失败退出，OEM效果待验证。
- ADR0023 / Baseline18 / STATE005 / CE-20261014-T003-01。V0；ADB-M13—M16 NOT_RUN；无Git/CI/产品执行。普通View与物理熄屏两方案均不满足本次明确要求。

## D-029 — ADB节点穿透与同源显示几何

- 2026-10-14 / T004 / 用户八项精确实现要求，C2；ADR0024 / Baseline19 / STATE007 / CE-20261014-T004-01。
- 独立shell UiAutomation以DONT_SUPPRESS读取布局，绘制有界JPEG，作为第三种ADB源；原无障碍/采集不改。默认connect、落盘dump及修改原服务均不采用。
- 普通宽度整数缩放作为ADB尺寸基准，画质档位只读，H.264/JPEG维持独立限额；真实屏幕几何与编码对齐分离。字段20—22能力兼容旧端。
- 触摸私有有界清理/自动恢复/序号拒绝迟到调用；自身遮罩可信不代表关闭全局输入保护。节点/图像仅内存、密码遮盖、租约清理。
- V0；ADB-M17—M20 NOT_RUN，无Git/CI/构建动作，不声称OEM注入/隐藏API已验证。

## D-030 — 补录ADB执行隔离、状态推送与模式化停止

- 2026-10-19 T002补注：隔离决定保持；关闭ADB后的普通显示恢复仅重绘PC Flutter Texture层并重获本地下一真实帧通知，不恢复历史的sessionRefreshVideo自动调用。用户设备冻结根因/效果仍需复测，见docs/tasks/T-2026-10-19-002-ordinary-surface-resume.md。

- 2026-10-14 / T005 / retrospective backfill；对应80887c1、f7bcb70、ee4c99b既有实现，当前7607349。本轮用户授权文档同步与提交推送，不新增业务行为。
- Android继续拥有身份；命令最多2并发/总计8项且每项私有连接，按owner/requestId取消。画面、黑屏、触摸各自资源，不用Shell命令忙状态撤销共享能力。
- instance/revision真实变化经JNI/字段40推送，沿用字段41订阅token；替代ADR0020“无push”的历史描述，保持无PC周期status/无QR。有限恢复只用于此前成功连接后的意外断链，不重放命令/配对或重开画面。
- mirrorVersion2模式化stop、独立动作序号、manager全局维护触摸；PC视频RGBA本机桥与8帧/8MiB背压保持资源边界。完整合同见ADR0025、Baseline20、12/13/14文档。
- 黑屏白字、无视启动文案和AdbProtocol编译访问修复不单列决定；既有资产/依赖/原链不变。V0，当前V2—V4待证，本次明确不执行编排。

## D-031 — 补录节点采集与App绘图进程分离

- 2026-10-16 / T-2026-10-16-001 / ADR0026；227bbe0、a2fc3c3、e5c80ad既有代码的retrospective backfill，当前4d3c446。本轮只有文档授权与Git/单次CI交付，无新增代码。
- Shell UiAutomation只读节点；App校验有界快照并用软件Canvas/StaticLayout及公开SANS_SERIF回退绘JPEG，红色数字/白色文字；不把无节点、读取失败或exit134合并为假成功。
- 黑屏文字由App生成有界PNG，helper只显示像素，黑层绑定实际layerStack并保留截图排除；不读取厂商字体文件、不新增字体资产、不调用原无障碍黑屏。
- D029的读取与几何、D030的通道/状态隔离仍有效；ADR0026取代旧helper绘制JPEG描述。Android11—17与OEM实际兼容待验，M26—M28 NOT_RUN。
- 两次回退后的功能范围按当前源码确认：无新增无障碍权限管理或开发者菜单；PC两处文字精简不另立架构决定。

# T-2026-12-02-001 — 身份验证侧栏与三种拉起方式

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（源码与V0，正式运行待验）。

后续[T002交付](T-2026-12-02-002-identity-launch-build.md)：源码已提交推送test/1f1be97，2026-12-02 00:25:25 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控、最终unknown。下方未提交/未编译为T001源码阶段观察；不代表本批编译或真机已通过。

## T0. Authority / Baseline

- 用户要求PC白色收集弹窗改为右侧监控样式、置于无障碍/ADB状态面板左侧；菜单普通一键验证/无障碍身份验证/ADB身份验证/关闭身份验证；两侧新增开验证按钮。后续明确ADB侧按钮改为ADB拉起，无障碍侧保持无障碍拉起。
- C2源码与必要文档、C0/V0；本轮未授权Git写入、build/test/analyze/codegen/设备/版本/发布，旧CI继续不监控。
- 起点test/a6dca93c9a311b9cdbef3759857b46175cb870a2 clean/index空，无活动任务；保全前期验证码、键盘、ADB成果。T002编译仅HTTP204、最终unknown。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)。沿用ADR-0031/D-039并补充明确的启动策略，ADR-0030内置ADB接口不变。
- Primary openworld-master；Android/Flutter/Network/Rust实现与Security自审；无子代理。风险medium，运行最高需V4，本轮V0。STATE/WORK-20261202-001-r1 / CE-20261202-T001-01。

## T1. Requirements / Boundaries

1. PC无模态、深色半透明收集面板在状态组左侧，按钮与工具栏可同时使用；状态归RemotePage会话，关闭/断线清码。
2. 三种显式launchMode严格分离，不静默改用其他通道。普通不调用无障碍/ADB；无障碍必须已有运行服务；ADB必须已有激活的内置权限服务。
3. 无障碍栏开共享上方开验证→accessibility；ADB栏顶部开验证→adb（用户已澄清）。
4. 改善后台/桌面/其他App时的合法拉起，真实onResume才presented。在线/存活不等于OS后台弹出权限；普通路径仍受BAL限制，锁屏/策略拒绝必须明示，不能宣称任意ROM绝对成功或自动解锁。
5. 手机白色应用自有页与六位满位自动回传保持，不收第三方密码、不自动授权、不修改采集状态。

## T2. Impact Map

PC RemotePage session controller/provider + dark panel → toolbar/两侧动作 → 既有sessionGetCommon → Misc43 JSON v2 launchMode → Android独立JNI manager → normal Activity / 已绑定AccessibilityService.startActivity / 内置ADB固定am start本应用入口 → token验证后非exported身份页 →原回执。

ADB只允许本应用当前PackageManager验证的exported入口，package/component来自当前Context/类；不能接收peer任意命令/组件。通过随机本地lease token让旧/迟到Intent不能打开验证页；独立有界命令channel取消不停止其他ADB能力。

Active/tracked：现有Dart/Rust/Java/Kotlin及新增窄ADB启动helper。Generated/外部依赖/服务器/版本N/A—无变化；正式OEM与Release验证external/unverified。核心JNI pkg2230/ffi不扩命令，权限服务IPC不改。

## T3/T4. Design / Confirmation

用户原请求及按钮澄清授权精确实现。PC collector从route归属改为RemotePage归属，轮询/异步请求串行、epoch和id防迟到；panel可独立关闭。保留旧文件路径进行重构，不删除资产。

新PC请求v2并明确launchMode，旧App不认识v2则明确无响应提示，不把ADB模式误执行为普通模式；新App接受旧PC v1为normal。proto43不改编号，FRB签名不变。系统启动成功不能代替真实页面presented；ADB/无障碍明确能力缺失与失败。

回滚本批源码到起点可恢复v1 UI；43不复用，无数据迁移。无覆盖其他应用的仿冒窗口、自动启用权限、锁屏绕过或无限重试。

## T5. Change Record

11份产品文件（10修改+1新增）：

- `src/identity_verification.rs`：v2模式白名单，lease保存请求版本、JNI双String签名；v1 normal兼容及新错误折为旧端认识的unavailable。旧端忽略v2，不会误执行普通启动。
- `IdentityVerificationManager.java` / `oFtTiPzsqzBHGigp.kt` / `nZW99cdXQ0COhB2o.kt`：普通Context/Activity、live AccessibilityService、ADB真实主入口三路径；token+模式+active复核，实际resume后打开私有验证页；真实presented、锁屏拒绝、非普通10秒未显示结束。
- 新增`localadb/LocalAdbIdentityLauncher.java`：当前ActivityInfo校验package/完整UID/enabled/exported，当前用户、固定quoted am start；单worker/独立LocalAdbClient，8秒abort与真实退出后释放slot；不配对/激活/停全局ADB。
- `identity_verification_dialog.dart`重构会话controller和深色panel；`remote_page.dart`持有/释放controller、顶层可交互面板和Provider；`remote_toolbar.dart`四项菜单；`common.dart`/`common/widgets/overlay.dart`增加无障碍按钮、13行比例、状态组左侧容器；`remote_adb_sidebar.dart`顶部开验证走adb并扩为13行。
- V0发现`common.dart`原有`../consts.dart`引用不存在，核对HEAD确认原就存在；本次修为实际`consts.dart`，未扩大到其他模块。无障碍按钮沿普通PC范围，web/camera原入口保持。
- 无改动Manifest、原手机页面、protobuf编号/生成文件、权限服务私有IPC、采集、远程键盘或版本。

## T6. Verification / Formal Request

V0：调用链、模式隔离、v1/v2互通/拒绝、owner/id、callback线程/取消、当前组件与shell参数、UI交互与布局约束、diff/词法/链接。设备矩阵扩展IDV-09—13，关联IDV-01—08/AND-01/05/08/FLT-02/04/05/07，V1—V4 NOT_RUN；V5 N/A。

执行证据：11产品文件只读词法配对通过，56处Dart相对import通过；Manifest验证页仍exported=false，双String JNI/Java签名与Kotlin静态入口逐项复核；v1/v2与状态白名单、主线程/worker取消、旧Intent和PC迟到回执均源码审查。新增本地文档链接与git diff --check复核。静态检查不等于编译、UI截图或OEM实测。

初次import检查发现上述真实旧路径问题并修正；一个带临时Git配置参数的只读复核命令被自动策略拒绝，未执行，改用无配置参数的只读检查完成，未更改Git配置。两次文档补丁因标题上下文不匹配整体拒绝，读取实际标题后正确补写；均非产品运行结果。

《编译验证需求》：正式Linux Android仓库根目录`./build.sh 1`、正式Windows仓库根目录`build.cmd`；验证JNI新签名、双端v2、三种启动、改包、多用户、后台/切网/取消与侧栏。仅记录，不执行/不监控。

## Security / Release / Documentation / Handoff

已认证可控会话gate保持，码不落盘/日志/剪贴板；新Intent只接受当前pending adb token，命令无peer输入。ADB具体进程、timeout与回调所有权必须静态复核；不把人工码当物理身份认证。无新依赖/权限/资产/生产发布。

17合同、02/03/04/06/10/16导航、ADR-0031/D-039补充、矩阵与全局记忆同步；Baseline冻结。无新增外部服务/依赖/二进制/授权，External Asset Registry与构建系统reviewed-no-change；本批不读取旧CI状态，51c3269仍unknown。

## T7/T8. Handoff / Readiness

源码留在test/a6dca93工作区，index空；main/d081cb4、Rust/portable2.0.26和Flutter2.0.26+59不变。STATE/WORK-20261202-001-r2 / CE-20261202-T001-02 / ADR-0031、D-039一致；complete仅源码/V0，正式构建/IDV-01—13 NOT_RUN，不宣称后台必成功。

使用：两端更新到本批构建后，已连接可控Android会话从菜单选方式，或无障碍/ADB栏点开验证；手机输入双方约定6位数字自动回传关闭，PC侧面板人工核对并可X/菜单关闭。无障碍需手机已启用服务；ADB需已激活且仍存活的内置服务；普通受OS后台启动限制。锁屏/被强停/系统策略阻止仍需手机使用者处理。已交给系统的ADB启动无法撤回，取消竞态可能仅将主App带前台，但验证token失效后不再开验证页。

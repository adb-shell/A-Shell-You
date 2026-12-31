# OpenWorld Commercial Test Matrix

## 2026-12-31 无障碍遮罩 PC 卡帧 / T-2026-12-31-004

[任务](docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · [ADR-0035](docs/ADR/0035-android-adb-call-mask.md)。

| Case | 覆盖 | Level | Status |
|---|---|---|---|
| CM-12 干净窗口帧刷新 | API34+ 无障碍通话开启后：`wrapHardwareBuffer` 硬件位图经 `copy(ARGB_8888,false)` 软件化，`Canvas.drawBitmap` 不再抛异常，`pushCallCleanFrame` 约 340ms 持续更新 `VIDEO_RAW`；手机画面变化时 PC 同步刷新（约 2–3fps），不再冻结在最后一帧；低自适应帧率（轮询 >100ms）下注入帧不被 100ms 过期判断丢弃；绘制失败限频日志；关闭/旋转/切 ADB 不残留。V0 静态 + V2 run 52984022558 通过；真机 V3 未执行 | V2+V3+V4 | NOT_RUN |

## 2026-12-31 无障碍通话不透明与 PC 原始画面 / T-2026-12-31-003

[任务](docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · [ADR-0035](docs/ADR/0035-android-adb-call-mask.md)。源码/V0；构建与真机结果见任务回执。

| Case | 覆盖 | Level | Status |
|---|---|---|---|
| CM-10 API34+ 不透明覆盖 + 干净窗口 | Android 14+ 开启无障碍通话：覆盖位图黑底 alpha255，手机看不到底层透色；`takeScreenshotOfWindow` 取遮罩下主应用窗口（过滤自身 title/同包），约340ms 注入 `VIDEO_RAW`，`setCallCleanInjection(true)` 期间 MediaProjection 遮罩帧被丢弃，PC 显示应用原始内容而非遮罩；旋转/关闭/切 ADB/旧黑屏清理截屏回调与注入标志；窗口切换、无窗口、回调失败不崩溃不残留 | V2+V3+V4 | NOT_RUN |
| CM-11 API<34 回退与 stride | Android 11–13 fallback：覆盖保持 alpha248 近似、PC 反推正确识别 ImageReader 行 stride（row_stride=buffer.len/height），不再因 len!=w*h*4 跳过而显示遮罩；尺寸不匹配不写坏 clean 缓存并继续出帧；关闭/断流清理；旧黑屏/半屏/ADB 通话不回归 | V2+V3+V4 | NOT_RUN |

## 2026-12-31 通话遮罩增量 / T-2026-12-31-002

[任务](docs/tasks/T-2026-12-31-002-call-mask-followup.md) · [ADR-0035](docs/ADR/0035-android-adb-call-mask.md)。源码/V0；双端构建与真机结果见任务回执。

| Case | 覆盖 | Level | Status |
|---|---|---|---|
| CM-07 5 MB 头像与空白修复 | PC 选择 2–5 MB PNG/JPG/WebP 通过上限并归一化；>5 MB 被拒绝；自定义头像在 Android 端三套样式均显示正确圆形位置（BitmapShader 本地矩阵缩放+平移），不再空白/取边缘；默认头像仍正常；512×512 PNG ≤768 KiB 边界保持 | V2+V3 | NOT_RUN |
| CM-08 无障碍通话与近似还原 | PC 选择「无障碍」开启/关闭/重新应用；字段41 `acc_call_on/off` + 32—34；`TYPE_ACCESSIBILITY_OVERLAY` 显示 alpha248 黑底+头像/名称；`pkg2230` 遮罩 ARGB 传入并逐像素反推底色，头像/文字不透明区用开启前干净帧补齐；H.264 画面可见近似底层；关闭/断开/服务销毁清理覆盖层与 native 缓存；旋转后重渲染且不丢帧 | V2+V3+V4 | NOT_RUN |
| CM-09 跨通道互斥与安全 | ADB 通话/旧黑屏/半屏 ↔ 无障碍通话互相替换并清理；`privacy_sequence` 顺序；未认证/只读/无控制拒绝；配置仅 call_on/acc_call_on；ARGB 遮罩像素数/尺寸有界；旧端安全禁用；不新增权限/资产/落盘；日志无敏感内容 | V0+V2+V4 | NOT_RUN |

## 2026-12-31 ADB 通话遮罩 / T-2026-12-31-001

[任务](docs/tasks/T-2026-12-31-001-android-call-mask.md) · [ADR-0035](docs/ADR/0035-android-adb-call-mask.md)。源码/V0；正式构建与真机结果见任务回执。旧 black/mask 回归与 CM 全项真机验证仍按本表执行。

| Case | 覆盖 | Level | Status |
|---|---|---|---|
| CM-01 PC 面板与草稿 | 顶部电话按钮仅 Android 普通会话显示，打开/关闭浮动面板；会话销毁清理；头像 ≤2 MB、居中裁圆 512×512 PNG（超限降 384）、默认头像首字符；名称 1–16 字、单行、拒控制字符；三套样式默认客服式；只读/非 Android/旧 Android 的禁用与提示 | V2+V3 | NOT_RUN |
| CM-02 字段41与状态 | `call_on/call_off` + 字段26—31；normal+control+非只读权限门；`privacy_sequence` 与 black/mask 共用；样式/名称/头像双重边界；旧 PC 忽略字段，旧 Android `callSupported=false` 时 PC 禁用；30 秒确认、错误 toast、真实回执；轮询/实例重置不残留旧状态 | V0+V2+V4 | NOT_RUN |
| CM-03 三套渲染 | Android 11/12+/OEM：来电式（居中头像/语音来电）、客服式（蓝环/客服热线/语音通话中）、极简式（大圆/绿点/正在通话）；中英文与 16 字名称、超长自动缩放/省略；横图/透明 PNG/深色图/默认头像；≤8 MP、PNG≤2 MiB、头像预算与解码失败错误；不出现假按钮 | V2+V3 | NOT_RUN |
| CM-04 双图层采集排除 | helper 模式2：1×1 黑层 + 透明 UI 层均 `excludeCapture`/`skipScreenshot`（Android 11 元数据），层序正确；PC H.264 / 截图 / 穿透均能看到底层（不被黑层或 UI 覆盖）；`setTrustedOverlay` 失败不阻断；拒绝降级 `FLAG_SECURE` | V2+V3+V4 | NOT_RUN |
| CM-05 生命周期与互斥 | `full/half/call` 单活动；同模式同配置幂等、配置变更或异模式先停旧租约；`call_off` 仅关 call；关闭、最后订阅离开、ADB 断开/撤销、服务停止、helper 退出、10 秒租约均清理两层；旋转时黑层铺满/UI 等比居中；锁屏解锁与页面切回不残留 | V2+V3+V4 | NOT_RUN |
| CM-06 安全与回归 | 未认证/只读/无控制权限拒绝 call 动作；无新权限/端点/落盘/日志内容；helper 仅接受固定模式+有界 PNG，不解释命令/字体路径；旧整屏黑屏（白字）与半屏遮罩开关/状态/采集恢复不回归；多 PC 状态同步与并发序列；R8 保留 `controlCallMask` 签名 | V0+V2+V4 | NOT_RUN |

## 2026-12-23 半屏黑屏遮罩 / T002

[任务](docs/tasks/T-2026-12-23-002-half-screen-mask.md) · [ADR-0034](docs/ADR/0034-android-half-screen-mask.md)。本任务源码提交`26b5426`已push test；用户手动最新编排[run51108909873](https://github.com/adb-shell/A-Shell-You/actions/runs/51108909873)（#57，SHA`3eda090`含本任务）attempt1的Android Native/Android APK/Windows EXE三job全部success，**V2 PASS**（编译与工作流产物，不是真机V3/V4）。本任务此前run51103454137/#55 Android双job success、Windows因并发新编排被外部取消。下列设备/安全运行项仍NOT_RUN。

| Case | 覆盖 | Level | Status |
|---|---|---|---|
| HM-01 无障碍上半屏 | Android侧栏开/关遮罩发送`wheelhalfmask`；`TYPE_ACCESSIBILITY_OVERLAY`顶端精确覆盖50%高度、无文字、不吞触摸、不改亮度；下半屏正常；与整屏黑屏互斥；旋转/服务销毁/断线清理；PC普通共享/无视/穿透画面经半幅恢复仍见底层；亮暗内容/过渡帧/画质限制记录 | V2+V3 | V2 PASS / V3 NOT_RUN |
| HM-02 ADB Shell上半屏 | `mask_on/off`能力门与`privacy_sequence`；helper模式1不加载提示PNG/无提示层，纯黑图层仅覆盖上半屏且被ADB镜像/采集排除，PC仍见完整底层；整屏与半屏互斥切换；同模式幂等/按模式关闭；最后订阅、ADB断开/撤销/服务停止清理；Android11/12+/OEM/旋转 | V2+V3+V4 | V2 PASS / V3+V4 NOT_RUN |
| HM-03 PC侧栏与状态 | 双端新版本：无障碍栏与Shell栏在关穿透下出现独立分隔线+蓝开遮罩/红关遮罩，15行槽高、拖动/缩放/窄窗滚动；状态只来自真实回执，30秒确认/失败提示；旧PC忽略字段23—25，旧Android无maskSupported时按钮禁用；普通投屏/无视/穿透/黑屏/ADB/键盘不回归 | V2+V3 | V2 PASS / V3 NOT_RUN |
| HM-04 安全与兼容 | 未认证/只读/无控制权限拒绝mask动作；不新增权限/外部资产/落盘；原生helper只见固定模式字节且不接受peer任意类/字体路径；无障碍alpha248恢复不宣称防截屏；旧端无障碍忽略mask45；日志无敏感内容 | V0+V2+V4 | V0静态通过；V2 PASS / V4 NOT_RUN |
| HM-05 ADB隐私热修 | [T003](docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md)：恢复`SurfaceControl.Builder#setFormat(int)`单参数反射；helper整屏黑屏/关黑屏、上半屏遮罩/关遮罩均能显示且排除采集，PC仍见底层；`setTrustedOverlay`失败不阻断遮罩；ADB开黑屏/开遮罩不再因`adbPriority`禁用；真实错误显示到PC | V0+V2+V3 | V0静态通过；V2/V3待验 |

2026-12-08 T006：服务器IP替换源码57b4178仅地址变化，API HTTPS/端口/PC_2/公钥保持，V0 PASS。main单次Both常规编译run47848533706三job全SUCCESS，V2 PASS；两端build-info与APK/EXE/ZIP来源/摘要核验、Android库清单、Windows14项设备密钥检查和4项测试签名Valid通过。新服务器TLS/ID/中继/API/语音/双端实机V3/V4仍NOT_RUN；仅Markdown回执继续main/test同步，不二次编译。[任务/证据](docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

## 2026-12-07 HTTPS 清除恢复 / T004

[任务](docs/tasks/T-2026-12-07-004-https-remove-restore.md)。Windows Python3.15/Git Bash、合成临时目录及模拟服务命令；Bash语法及58项隔离检查PASS，不执行真实Nginx/Docker/systemd/ACME或服务器清除。

| Case | 覆盖 | Status |
|---|---|---|
| HTTPS-RESTORE-01 | 菜单3、IP/域名、空值重问、停止/EOF/非交互、无公网查询 | PASS |
| HTTPS-RESTORE-02 | 原站点/嵌套vhost、旧v4/v6、重复部署/类型切换、再次清除 | PASS |
| HTTPS-RESTORE-03 | 缺失/损坏备份、外部编辑/确认后漂移、未知资源/其他证书、路径/链接/挂载保护 | PASS |
| HTTPS-RESTORE-04 | 部分apply/purge失败、owner被删、保险副本损坏、证书相对链接回滚 | PASS |
| HTTPS-RESTORE-05 | 实际shell恢复函数接线、Nginx失败退出/回滚日志、残留证书引用拦截 | PASS |
| HTTPS-RESTORE-06 | 宝塔/Linux、真实续签unit/stamp、POSIX uid/gid/ACL/xattr、断电后人工恢复 | NOT_RUN |

既有HTTPS-SITE-01—06的29项离线测试本轮重新PASS；脚本两份同源，摘要见任务。

2026-12-07 T002最终：test/d70d085的Windows run47664980922 SUCCESS，V2 PASS，Android skipped；14项真实DLL密钥检查PASS，build-info来源/归档哈希和EXE/ZIP artifact摘要一致。网络故障已恢复，下方unknown为历史；DEV-AUTH-01—06保持NOT_RUN，不将密钥检查/构建等同远控实机验证。[任务/证据](docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002：T001源码test/d70d085已推送，Windows常规编译run47664980922已启动，Android跳过；结果查询网络/TLS故障，V2最终unknown，DEV-AUTH-01—06仍NOT_RUN，不用旧CI替代本批结果。[编译回执](docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

## 2026-12-07 Windows 开发者连接认证 / T001

[任务](docs/tasks/T-2026-12-07-001-developer-session-auth.md)。仅 V0 源码核对；以下运行用例全部 NOT_RUN，不沿用旧 CI 作为本批成功证据。正式 Windows 配套 EXE/DLL，隔离 API 与授权测试端点；既有 FLT-08、DSP-04/06/09/10、AUTH-DEVICE-05 同时回归。

| Case | 操作及预期 | Level | Status |
|---|---|---|---|
| DEV-AUTH-01 | 全新 Windows 进程无账号，错误密码/取消仍拒绝；两个正确密码分别解锁后新建、子窗口发起、重连、多显示器均可通过本地连接门 | V2/V3 | NOT_RUN |
| DEV-AUTH-02 | 开发者无账号或已注销/过期账号，等待超过60秒、触发原看门狗仍保持远控；不生成 token/租约 | V3/V4 | NOT_RUN |
| DEV-AUTH-03 | 普通账号发起心跳后解锁，再返回401；账号/令牌/租约真实清理，开发者窗口不关闭且可重连；账号 API 仍拒绝无效令牌 | V3/V4 | NOT_RUN |
| DEV-AUTH-04 | 未解锁普通模式：合法心跳可连接；解绑/撤销/封禁后的401关窗；断网60秒租约到期关闭且拒绝新增/重连，设备上限保持 | V3/V4 | NOT_RUN |
| DEV-AUTH-05 | 完全退出/重启后 native 状态复位；配套符号可查询，旧/缺查询符号 DLL 不出现 UI-only 解锁；Android/Web 不启用该模式 | V2/V3 | NOT_RUN |
| DEV-AUTH-06 | 解锁后错误远端密码/拒绝权限仍失败，显式直连仍拒绝；Android 原认证后才登记开发者画面角色，多PC优先与语音保持 | V3/V4 | NOT_RUN |

## 2026-12-06 独立Windows清理CMD / T013

交付后用户回传一次两轮无残留SUCCESS日志（user-reported）；未提供OS版本和30秒/重启/锁场景证据，以下正式矩阵状态保持。[提交同步任务T014](docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

仅源码/Windows PowerShell 5.1 AST语法V0；以下隔离Win10/11 VM用例全部NOT_RUN，禁止据此宣称实际卸载成功。客户端CI不覆盖独立CMD。[任务](docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

| ID | 覆盖与期望 | 结果 |
|---|---|---|
| CLEAN-WIN-01 | Win10/11 Windows PowerShell 5.1内嵌C#编译、含空格/中文/单引号/&的脚本路径；UAC同意/取消及错误可见 | NOT_RUN |
| CLEAN-WIN-02 | --preview不改变服务/进程/注册表/应用文件；空系统和重复执行幂等 | NOT_RUN |
| CLEAN-WIN-03 | 两服务运行/停止/Disabled/标记删除、SCM已排队恢复；先Disabled，再停止删除，30秒后/重启不重建 | NOT_RUN |
| CLEAN-WIN-04 | 多构建目录、多用户/LocalService/SYSTEM配置、限定临时文件与Run/Startup清理；原下载EXE和无关内容保留 | NOT_RUN |
| CLEAN-WIN-05 | 普通应用锁文件/长路径/只读文件；Restart Manager精确身份终止后重删，PID复用不误杀 | NOT_RUN |
| CLEAN-WIN-06 | 关键/系统/非本程序服务进程锁、权限不足、目录锁、持续重建；保留系统并非零报告残留 | NOT_RUN |
| CLEAN-WIN-07 | 路径前缀碰撞、UNC/盘根/重解析点及替换竞态、异常服务路径/参数/登记；拒绝越界，外部哨兵文件不变 | NOT_RUN |
| CLEAN-WIN-08 | 文件/服务/进程/启动登记两轮无残留才成功；报告/退出码准确；原EXE再次运行正常部署 | NOT_RUN |

## 2026-12-06 HTTPS 站点接管与日志 / T012

以下为 scripts/ci/test_https_site_conflicts.py 的 29 项离线合成配置/临时目录回归，全部 PASS；无真实 Nginx、Docker、ACME 或生产调用。源码留 win/API test 工作区，[任务](docs/tasks/T-2026-12-06-012-https-site-override.md)。

| ID | 覆盖 | 结果 |
|---|---|---|
| HTTPS-SITE-01 | IP/域名精确冲突、共享别名/配置块、无关域名/通配符/其他端口保留 | PASS |
| HTTPS-SITE-02 | IP 默认 443 接管、既有脚本站点/目标路径、主配置/共享 include/网卡/链接保护 | PASS |
| HTTPS-SITE-03 | 显式确认、停止/空输入/EOF、非法选项、非交互拒绝 | PASS |
| HTTPS-SITE-04 | 备份摘要/metadata、确认后漂移、部分写入失败、损坏备份及并行修改保护 | PASS |
| HTTPS-SITE-05 | 实际 cleanup 恢复顺序、恢复不完整不 reload、TERM 回滚日志 | PASS |
| HTTPS-SITE-06 | 脚本目录与 cwd 分离、空格路径、日志唯一性/stdout+stderr/结束码 | PASS |

Linux 文件 owner/mode、实际 Nginx 模块/共享监听兼容、ACME/续签、现场服务可用性仍 NOT_RUN；Windows 隔离测试不代替部署验证。

2026-12-06 T011交付：win/a36cb37仅移除两个托盘菜单已推送，15:07:10 Asia/Tokyo单次Windows/常规编译HTTP204；不监控，V2最终unknown。WIN-SVC-05/14及菜单界面NOT_RUN，不以受理或旧CI替代；回执仅Markdown不二次编排。[任务](docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T009交付：win/7d85fa9已推送，14:48:14 Asia/Tokyo单次Windows/常规编译HTTP204；不监控，V2最终unknown。WIN-LAUNCH-01—03、WIN-SVC-01—21均未实机执行，不能用受理或旧CI替代；回执纯Markdown不二次编排。[任务](docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

## 2026-12-06 手动启动与取消额外Run项 / T005/T006

以下V2/V3待正式环境，源码/V0不证明窗口或系统通知实测。[T005任务](docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)、[T006移除Run](docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。T004旧构建结果仍unknown，不覆盖本批。

| ID | Action | Expected Oracle | Level / Status |
|---|---|---|---|
| WIN-LAUNCH-01 | 首次双击、再次双击；主窗口×隐藏后再次双击；服务已停止后双击 | UAC允许后配置服务并打开/恢复主窗口；同会话已有主窗口复用，单托盘；配置失败明确报告，无假成功 | V2+V3 / NOT_RUN |
| WIN-LAUNCH-02 | 重启/登录、停止并退出后等待守护；自动驻留托盘后分别双击托盘、双击EXE、托盘Open；主窗口×隐藏后重复 | 自动路径只有后台服务/托盘，无主界面或新UAC；两种双击和Open都打开/恢复同一主窗口，不因自动驻留而拒绝显示，不重复主窗口（T007明确双入口） | V3 / NOT_RUN |
| WIN-LAUNCH-03 | 旧版升级、首次/重复双击；原Run键/值不存在；注册表拒绝访问 | 只清理旧OpenWorldPortableTray，不创建Run键/值、不改其他启动项；不存在成功，其他错误报告；两服务AutoStart及系统通知设置保持 | V3+V4 / NOT_RUN |

2026-12-06 T004证据：win/b5afeb5已提交推送，13:33:41 Asia/Tokyo单次Windows/常规编译HTTP204；用户指定不监控，正式构建结果unknown。WIN-PERM-01—04、WIN-SVC-01—16仍NOT_RUN，V0和编排受理不得标为V2/V3/V4运行通过。回执仅Markdown、不二次编排。[任务](docs/tasks/T-2026-12-06-004-windows-build.md)。

## 2026-12-06 Windows便携服务与托盘 / T003

以下V2/V3/V4均NOT_RUN；仅源码/配置/差异V0，不继承旧CI。最新T008：异常服务终止由SCM恢复，正常Stop/Disabled有效；应用Stop禁用两服务，Exit仍30秒恢复，卸载撤销。主窗口×断开远程收托盘、－只最小化，托盘/EXE双击主窗口。[T003](docs/tasks/T-2026-12-06-003-portable-windows-service.md)、[T008](docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

| ID | Action | Expected Oracle | Level / Status |
|---|---|---|---|
| WIN-SVC-01 | 构建单EXE，普通账户双击并取消/同意UAC；管理员已提升启动 | 仅launcher要求提升；取消无配置；允许后运行目录受保护、托盘及主窗口可见，无额外解压提示窗（T005修正手动启动） | V2+V3 / NOT_RUN |
| WIN-SVC-02 | 首次、连续及并发双击 | 主服务OpenWorld与守护OpenWorldWatchdog各一个AutoStart服务；后续复用，当前会话一个托盘，已有主窗口恢复；不递归删除旧运行目录 | V3 / NOT_RUN |
| WIN-SVC-03 | 移动原下载EXE后关机开机/重启，在登录前后观察 | SCM从固定版本目录启动；登录后仅托盘，不出现主窗口/新UAC；检查被控实际可用，不能只看SCM Running | V3 / NOT_RUN |
| WIN-SVC-04 | 设置或托盘Stop，等待并重启；再双击；分别从SCM停止/禁用/删除主服务 | 应用Stop持续禁用两服务及恢复动作，不自动重新启用；正常SCM Stop/Disabled/删除不由守护重建；显式双击/Start才能恢复，不登记Run | V3 / NOT_RUN |
| WIN-SVC-05 | 设置/应用列表卸载，等待超过30秒并重启；再双击（T010已移除托盘启动/卸载入口） | 守护和主服务、本任务Run/卸载项删除，不自动重建；文件/配置保留；再次双击创建缺失服务，身份/认证不重置 | V3 / NOT_RUN |
| WIN-SVC-06 | 中文/自定义显示名主窗口可见或隐藏时，托盘停止运行并退出，观察30秒；恢复前后再次双击 | 按显示名找到主窗口，当前会话主GUI/远程窗口/托盘退出，主服务停止，守护继续；约30秒仅恢复服务/托盘，不弹主界面；主动双击提前恢复或复用并打开主窗口（T007修复内部名不匹配） | V3 / NOT_RUN |
| WIN-SVC-07 | 已有普通安装服务、同名异产品服务、SCM查询拒绝/删除pending | 已知服务复用；陌生路径/查询失败拒绝覆盖且显示错误；不把查询失败当成不存在 | V3+V4 / NOT_RUN |
| WIN-SVC-08 | 新版本EXE升级已有运行服务；故意让新服务启动失败 | 新版本独立目录；成功切换且不重复建服务；失败恢复旧路径/运行状态，双重失败明确报告；旧窗口Start不降级 | V3 / NOT_RUN |
| WIN-SVC-09 | 路径含空格、非系统盘Program Files、目录/文件重解析、包损坏、磁盘写失败 | 正确引用带空格路径；拒绝重解析/越界/摘要错误并报告，不启动残缺payload、不注册用户可写位置 | V3+V4 / NOT_RUN |
| WIN-SVC-10 | 首次迁移已有用户配置；SYSTEM已有身份；配置落盘错误 | 保留既有SYSTEM身份/配置，首次交接只管理员可读；失败不假成功，交接后临时配置清除 | V3+V4 / NOT_RUN |
| WIN-SVC-11 | 重启后普通用户操作托盘管理；拒绝UAC；多用户会话、Explorer重启 | 管理操作请求UAC且拒绝有效；首次守护启动有桌面时立即补托盘，日常缺失约30秒，每会话单托盘；无Explorer只后台，系统策略限制如实记录 | V3 / NOT_RUN |
| WIN-SVC-12 | Android/Linux/macOS配置与启动；Windows远控认证、窗口/升级入口 | 非Windows行为、认证/账号设备限制、版本保持；便携不调用旧完整安装更新，主窗口只显式打开 | V0静态 / V2+V3 NOT_RUN |
| WIN-SVC-13 | 同时打开远控/文件/摄像头/终端/端口窗口，含最小化/隐藏/多屏与正在创建；主窗口点×或Alt+F4 | 全部outgoing sessions断开、native子窗口消失，主窗口从任务栏消失但主引擎/托盘保留；晚到创建取消；失败明确报告 | V3 / NOT_RUN |
| WIN-SVC-14 | 托盘单击/双击/右键Open，恢复后主窗口－，再点×、再打开并关闭远程窗口 | 单击不打开；双击或Open恢复主界面及活动登记；－在任务栏且远控不断开；×再次按收托盘规则，CM/installer不受影响 | V3 / NOT_RUN |
| WIN-SVC-15 | 强制结束tray/主服务/server子进程，保持守护；多用户登录和注销 | 主服务由SCM约30秒恢复；托盘/server沿用30秒恢复；只有已登录Explorer会话启动托盘，不出现主界面/自动UAC/重复实例，错误有日志不伪造Running | V3 / NOT_RUN |
| WIN-SVC-16 | 守护恢复临界点同时卸载；升级主服务/守护并制造启动失败；停止守护 | 撤销标记在锁内阻止重建，无互锁；升级失败恢复旧配置或明确报错；守护可被OS管理停止，卸载后无服务/启动项自动恢复 | V3+V4 / NOT_RUN |
| WIN-SVC-17 | 旧版有Run值升级新版；首次安装；服务/托盘恢复；注销登录及重启 | 仅旧OpenWorldPortableTray被清理且不重建，其他Run值不变；启用时主服务/守护AutoStart，登录前只后台，登录后守护首次可用桌面启托盘，无主窗口；手动双击正常开主界面 | V3+V4 / NOT_RUN |
| WIN-SVC-18 | 新建/升级已存在两服务，查询failure actions/flag；分别及同时结束进程，多次重复 | 两服务首/次/后续Restart且延迟30000ms，non-crash=false；SCM独立恢复，最后动作持续重复，不依赖任一应用进程存活 | V2+V3 / NOT_RUN |
| WIN-SVC-19 | 同时结束两服务及托盘，30秒后观察；首轮遇到配置锁忙或托盘启动失败；双击托盘/EXE；无用户登录时重启 | 服务SCM恢复后仅后台/托盘，不再额外叠加30秒首轮托盘等待；首轮锁忙/失败下轮重试，不消耗立即检查机会；无桌面不启GUI；两种双击恢复同一主界面 | V3 / NOT_RUN |
| WIN-SVC-20 | 故障重启已排队时Stop/Disabled/卸载；Exit待恢复时禁用或删除主服务；正常SCM Stop | 应用停用/卸载先撤销并Disabled阻止排队启动；正常Stopped不触发故障恢复，守护不重建Disabled/删除对象；卸载删除两服务及恢复策略 | V3+V4 / NOT_RUN |
| WIN-SVC-21 | 恢复配置写入/读回失败，已有服务升级或新服务启动失败，再次显式启动 | 不假成功；故障策略及原服务配置尝试恢复，失败明确报告；新服务失败清理且Disabled阻止排队重启；明确Start后重新配置AutoStart及恢复 | V3+V4 / NOT_RUN |

## 2026-12-06 Windows默认完整权限 / T002

win工作区源码/V0；以下正式运行均NOT_RUN，旧成功CI不覆盖本批。[任务与编译验证需求](docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。

| ID | Action | Expected Oracle | Level / Status |
|---|---|---|---|
| WIN-PERM-01 | Windows干净配置或缺失access-mode启动，读取设置并建立合法连接 | UI为Full Access，既有full能力语义生效；单项原值不删除，无额外认证绕过 | V2+V3 / NOT_RUN |
| WIN-PERM-02 | full→custom，关闭键鼠/剪贴板及远程修改配置；重启；切view再切full；另加载显式view/custom和强制配置 | custom持久化为非空custom、回显正确、对应单项限制有效；view限制有效；切回full有效；强制/已保存配置优先 | V3 / NOT_RUN |
| WIN-PERM-03 | Android/macOS/Linux缺省及原Custom/Full/View设置；Windows已保存单项关闭但无模式 | 非Windows与原行为一致；Windows无模式按新full解释，切custom后原单项关闭恢复 | V0静态通过 / V3 NOT_RUN |
| WIN-PERM-04 | 错误远控凭据/原审批拒绝、账号设备认证失败、需Windows系统权限的操作 | 不因默认Full Access跳过原认证/审批/账号设备限制或OS权限；确认仅沿用现有full模式 | V3+V4 / NOT_RUN |

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-06 T006实施：用户选择首次免激活码，账号密码和设备证明通过后在账号锁内自动绑定，已绑定指纹不覆盖；客户端及后台撤下激活码入口。原账户/绑定/密钥/心跳/限额/封禁保持；旧无密钥绑定由首次成功登录补齐，存在密码持有人抢先占空名额的已确认取舍。隔离Go service/cmd/http回归与WEB生产构建PASS，Windows/API正式构建待证；保全API/WEB既有删除，main/版本保持。[任务](docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。AUTH-DEVICE-07/08密钥场景PASS，09覆盖HTTPS负例及原合同静态不变；心跳/真实账号端到端不追加PASS；[任务/下载/摘要](docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005：新增AUTH-DEVICE-07（真实DLL软件KSP、签名、私钥导出拒绝）、08（4进程并发/重启稳定、provider固定、缺失与损坏不换钥）、09（HTTPS和无效证明拒绝、原心跳/配额不变）；CI测试待本轮Windows回执。真实TPM迁移与服务器端到端NOT_RUN，不能以策略单测替代硬件验收。[任务](docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。AUTH-DEVICE-05仍仅覆盖构建与地址前置条件，TPM/睡眠/多窗口/Android被控/生产TLS实测NOT_RUN；独立脚本v4 Bash语法及10项模拟就绪/失败场景PASS，不代替宝塔实测。[任务/下载/摘要](docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

## 2026-12-05 T002 设备认证

| ID | 场景 | 证据 |
|---|---|---|
| AUTH-DEVICE-01 | 并发最后名额、解绑/重绑、旧令牌撤销 | SQLite service tests PASS |
| AUTH-DEVICE-02 | 相同UUID/IP不同密钥、窃取令牌 | service tests PASS；两台TPM PC待验 |
| AUTH-DEVICE-03 | 签名body/token/URI绑定、挑战重放 | crypto tests PASS |
| AUTH-DEVICE-04 | 超额自动封禁、手动解禁及历史 | service tests PASS；后台生产构建PASS |
| AUTH-DEVICE-05 | native60秒租约、401关窗口、睡眠恢复 | Windows CI PASS（run47521444464）；实机NOT_RUN |
| AUTH-DEVICE-06 | 旧数据库、激活迁移、密码变更和授权到期 | SQLite tests PASS；MySQL/PostgreSQL实测NOT_RUN |


2026-12-05 T001：用户ZIP证实旧6caa1d3的Windows Rust编译E0433失败；当前959cd1e产品已移除错误代码，934条非Markdown一致性与类型/日志来源V0通过。test/9c31c03单次Windows/常规编译HTTP204，不监控、新V2unknown；WIN-CM-01—04和WIN-STATUS-01—03仍NOT_RUN，不能用旧失败、V0或受理状态代替新构建/设备结论。[任务](docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。

2026-12-02 T017：959cd1e回退基线快进合main并同步test，本轮仅Git/Markdown V0，无新编译或设备验证。WIN-CM-01—04、WIN-STATUS-01—03仍NOT_RUN；T013旧run46889421395最终unknown、不监控，T015已回退源码构建不计当前通过证据。权限/托盘/自启动修改不在当前源码。[任务](docs/tasks/T-2026-12-02-017-windows-main-merge.md)。

## 2026-12-02 Windows控PC的Android状态组 / T012

源码/V0；WIN-STATUS-01—03运行均NOT_RUN，关联FLT-02/07。T011旧Windows构建不覆盖本批。[任务与编译验证需求](docs/tasks/T-2026-12-02-012-pc-peer-status.md)。

| ID | Action | Expected Oracle | Level / Status |
|---|---|---|---|
| WIN-STATUS-01 | Windows控制Windows/macOS/Linux，初连与重连；画质显示开/关 | 右上角无Android状态组，无多余6px间距；通用QualityMonitor遵守原开关 | V3 / NOT_RUN |
| WIN-STATUS-02 | Windows控制Android，状态显示开/关；启动验证码面板 | Android状态及ADB状态正常更新；画质、验证码面板独立；隐藏状态开关不改变真实数据 | V3 / NOT_RUN |
| WIN-STATUS-03 | 初始未知后收到peer_info；切换PC/Android会话、重连、多窗口；其他本机平台及camera入口对照 | 平台变化触发正确重建，会话不串状态；其他平台/入口沿原行为，无新timer/listener | V3 / NOT_RUN |

2026-12-02 T011：Windows提示修改源码test/b2088a3的Windows/常规编译run46882286211最终SUCCESS，Android两job均skipped；V2 PASS，产物/source/哈希与测试签名核验。WIN-CM-01—04及FLT-02/04、WIN-01/02实际运行仍NOT_RUN；编译不替代设备验收。[回执](docs/tasks/T-2026-12-02-011-windows-cm-build.md)。

## 2026-12-02 Windows被控连接提示 / T010

当前仅源码/V0；以下运行用例均`NOT_RUN`，关联FLT-02/04、WIN-01/02。只更新Windows被控客户端即可生效，其他平台原行为保持。[任务与编译验证需求](docs/tasks/T-2026-12-02-010-windows-cm-hidden.md)。

| ID | Preconditions / Action | Expected Oracle | Level / Status |
|---|---|---|---|
| WIN-CM-01 | Windows 10/11；installed/portable；CM尚未运行；Windows控制Windows首次连接，观察至少10秒 | 无连接提示/右上角CM闪现、无抢焦点；控制端正常首帧和键鼠 | V3 / NOT_RUN |
| WIN-CM-02 | 已连接；断线重连、第二控制端加入、快速接入/离开、最后连接断开 | 定时同步/新tab/早到事件不自动置顶；CM后台与清理正常；剪贴板/文件正常 | V3 / NOT_RUN |
| WIN-CM-03 | 隐藏CM期间主动发送聊天、发起语音；拒绝/接听/挂断；本地停止服务；触发UAC | 聊天/语音窗口可见，原人工处理保持；系统提示不被隐藏；停止服务仍有效 | V3 / NOT_RUN |
| WIN-CM-04 | 对照旧/新Windows控制端；Android/macOS/Linux被控端；原hide_cm配置开/关 | Windows隐藏策略由被控端决定，无协议依赖；其他平台行为保持 | V3 / NOT_RUN |

2026-12-02 T008交付：PC说明/五分钟期限test/f777f7e已推送；01:25:46 Asia/Tokyo单次Both/常规编译HTTP204，不监控、V2unknown。IDV-01/02/05/16仍NOT_RUN，受理不等于编译或真机通过。[回执](docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。

## 2026-12-02 PC验证码说明与五分钟期限 / T007

源码/V0，完整期限需Android/PC都更新；关联IDV-01/02/05，旧构建不覆盖本批。[任务](docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。

| ID | 场景 | 验收 | 层级 / 结果 |
|---|---|---|---|
| IDV-16 | PC六格下文案；新双端超过120秒、299秒提交、300秒到期；重复/迟到、断线、关闭；旧端混装；无人poll | 仅5分钟短提示；120秒仍有效，300秒请求到期并取消/手机关闭；近截止有效提交可展示，收到后最多300秒清码；重复/迟到不续期，断线/关闭立即清；废弃entry600秒后续调用清理/32上限保持；旧端120秒限制如实保留 | V2+V3+V4 / NOT_RUN |

2026-12-02 T006交付：验证页布局test/1d9c29f已推送；01:16:51 Asia/Tokyo单次Both/常规编译HTTP204，不监控、V2unknown。IDV-01/02/06/14/15仍NOT_RUN；受理不等于编译或真机通过。[回执](docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。

## 2026-12-02 验证页文字与间距 / T005

仅文案/布局源码调整，关联IDV-01/02/06/14；旧构建受理不覆盖本批。[任务](docs/tasks/T-2026-12-02-005-identity-page-spacing.md)。

| ID | 场景 | 验收 | 层级 / 结果 |
|---|---|---|---|
| IDV-15 | 手机普通/窄屏/横屏/大字；三种启动打开验证页，输入与关闭 | 六格下无原三行说明；副标题/六格整体下移24dp、内间距32dp保持；标题/X/底部键盘位置保持，内容可滚动、不截断；六位遮盖/自动回传关闭与投屏保持 | V2+V3 / NOT_RUN |

2026-12-02 T004交付：验证页黑屏修复test/fdd2ebb已提交推送；01:04:59 Asia/Tokyo单次Both/常规编译HTTP204。按要求不监控、V2最终unknown；IDV-01/02/08/14仍NOT_RUN，受理不等于编译或真机通过。[回执](docs/tasks/T-2026-12-02-004-identity-capture-build.md)。

## 2026-12-02 验证页投屏可见 / T003

移除本页FLAG_SECURE，关联IDV-01/02/08。源码检查不替代构建或真机，旧编译受理不覆盖本批；[任务](docs/tasks/T-2026-12-02-003-identity-capture-visible.md)。

| ID | 场景 | 验收 | 层级 / 结果 |
|---|---|---|---|
| IDV-14 | 安装本批Android；已有普通/ADB投屏分别由普通/无障碍/ADB模式打开验证，输入、取消、满6位提交；重点小米反馈设备 | PC显示验证页及圆点，不因本页主动禁止采集变黑；满位一次回传并关闭；取消/关闭后继续原画面，不重启共享、不重新申请录屏权限；三种启动条件保持 | V2+V3 / NOT_RUN |

2026-12-02 T002交付：侧面板/三方式源码test/1f1be97已推送；00:25:25 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控，V2最终unknown。IDV-01—13仍NOT_RUN，不以受理代替通过；[交付回执](docs/tasks/T-2026-12-02-002-identity-launch-build.md)。

2026-12-01 T002交付：验证码源码test/51c3269已提交推送，23:21:41 Asia/Tokyo单次Both/常规编译HTTP204；按要求不监控，V2结果unknown，IDV-01—08仍NOT_RUN。受理不等于编译/设备通过；[交付回执](docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

## 2026-12-02 三种启动方式与侧面板 / T001

源码/V0；下列运行用例全部NOT_RUN，不以旧51c3269的编译受理代替本批证据。继续关联IDV-01—08、AND-01/05/08、FLT-02/04/05/07；[任务](docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。

| ID | 场景 | 验收 | 层级 / 结果 |
|---|---|---|---|
| IDV-09 | PC四项菜单、无障碍/ADB侧栏按钮、监控开关、窄/短窗口、多窗口 | 深色面板位于状态组左侧；隐藏监控仍可操作；按钮通道正确；关闭清码、原远控/键盘命中保持 | V2+V3 / NOT_RUN |
| IDV-10 | 三种模式分别在App前台/后台/桌面/其他App；无无障碍/ADB/锁屏/OEM后台禁止 | 不跨模式回退；无能力明确报错；真实onResume才presented；非普通10秒无显示终止；不解锁/不自动授权 | V3+V4 / NOT_RUN |
| IDV-11 | 新PC/旧v1 App，旧PC/新App，v2缺失/未知launchMode、v1携非normal | 新PC无响应提示更新；旧PCnormal完整及错误终态兼容；坏模式拒绝，43/其他协议保持 | V2+V4 / NOT_RUN |
| IDV-12 | 连续切换方式、close紧邻start/第6位、ADB命令迟到、断网/撤权/多PC抢占 | 串行close/start及epoch/id防串码；取消后迟到Intent不再显示验证页；单worker不累积；当前请求隔离 | V3+V4 / NOT_RUN |
| IDV-13 | APK仅改包、工作资料/多用户、ADB激活后关无线调试/Wi-Fi切蜂窝、命令超时 | 实际package/component/完整UID与user；Binder启动不重新配对；仅取消自有FD，不停止其他Shell/投屏；真实失败可见 | V2+V3+V4 / NOT_RUN |

## 2026-12-01 会话身份验证码 / T001

源码/V0检查，不等于编译或设备通过；以下全为NOT_RUN。正式需求见[任务](docs/tasks/T-2026-12-01-001-identity-verification.md)，当前合同见[17_IDENTITY_VERIFICATION](docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)。关联AND-01/05/08、FLT-02/04/05/07及原NET兼容/安全矩阵。

| ID | 场景 | 预期 | Level / Status |
|---|---|---|---|
| IDV-01 | 新PC/Android，显式发起；六位含前导零、删除、快速连点 | 全屏标题/副标题准确；6格遮盖；满6位一次回传原字符串并自动关闭；PC明文人工核对，不自动执行 | V2+V3 / NOT_RUN |
| IDV-02 | 手机X/系统Back/Home，PC按钮/菜单关闭；关闭紧邻第6位提交 | 所属请求收敛一次；双方清理；迟到回执不恢复已关闭结果；新请求不被旧dispose取消 | V3+V4 / NOT_RUN |
| IDV-03 | 两PC同时请求、同peer多窗口、伪造/过期id、错误owner取消 | 单手机单lease；busy明确；仅发起UI session可收结果，外来取消不能关闭他人请求 | V3+V4 / NOT_RUN |
| IDV-04 | 未认证、文件/terminal/camera会话、view-only/开发者策略暂停与过程中撤权 | endpoint拒绝；暂停提交拒绝码回传；原连接/ZEGO/ADB/采集权限保持 | V4 / NOT_RUN |
| IDV-05 | 输入中切网/断线重连，300秒请求超时，结果收到后300秒内断线/到期 | 手机watchdog结束请求；PC结果清除；重连不复活旧验证；不依赖无线调试或ADB；混装旧端仍可在120秒结束 | V3+V4 / NOT_RUN |
| IDV-06 | Android后台/锁屏、重开App、横竖屏/小屏/大字/TalkBack、进程销毁 | 不绕过OS限制；waiting_app真实；前台恢复原deadline；X/键盘可用；无输入保存/IME/日志；验证页排除于最近任务列表，不宣称阻止截图 | V3 / NOT_RUN |
| IDV-07 | 新PC旧Android、旧PC新Android、非Android端、畸形JSON/超限/版本/非ASCII数字 | 旧端不误执行；PC无响应提示；非Androidunsupported；未知/坏字段拒绝；无聊天/ADB回退 | V2+V4 / NOT_RUN |
| IDV-08 | Release shrink、三ABI JNI、成品仅改applicationId后测试；关闭验证页恢复普通投屏 | native符号/回调与Activity可用，按当前Context启动；验证页可投屏且六格保持圆点；原共享不重启/不重授权；PC键盘改动保持 | V2+V3 / NOT_RUN |

2026-11-30 T010交付：T005/T006最新键盘源码从备份完整恢复、提交推送test/93d53b3；00:01:34 Asia/Tokyo单次Both/常规编译HTTP204。沿用不监控，V2结果unknown，FK-PC01—11仍NOT_RUN；恢复/静态检查不替代编译器或真机结果。[交付记录](docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 T006：默认两模式键盘全宽贴投屏底部、双模式透明度与上方菜单/手柄同步；底部无空间时缩放柄移入菜单，保留T005输入行为。V0通过、设备FK-PC11待验，未提交/编译。[贴边与透明度任务](docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 T005：键盘浮层提升至整个投屏工作区，虚拟可跨画面拖动/缩放；符号/123移入底行、中英键交给手机IME（实体仅ADB，虚拟穿透）。新增FK-PC10，更新04/05/09；源码/V0，未提交/编译/设备，不监控T004。[布局任务](docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。

2026-11-29 T004交付：T003源码已提交推送test/92d28a4，22:50:45 Asia/Tokyo单次Both/常规编译HTTP204。按用户要求不监控，V2结果unknown，FK-PC01—09仍NOT_RUN；T002旧成功不覆盖本批新外观，下方未提交/编译为原观察时点。[交付记录](docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 T003：悬浮键盘去标题/状态/尺寸栏，手机输入法式四页含纯数字，图标拖动/缩放及页独立几何；仅源码/V0，新外观未提交/编译。T002成功run不覆盖本批；补FK-PC09并按现界面更新04/05，全部设备NOT_RUN。[外观任务](docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。

2026-11-29 T002交付：T001源码已提交推送test/a1d4a64，Both/常规编译run46264714068精确匹配源SHA，Android Native/APK与Windows EXE全部SUCCESS，V2 PASS；产物/源码/哈希/测试签名已核实。FK-PC01—08仍NOT_RUN，下方“未提交/编译”为源码阶段时点，不以构建通过冒充运行验收。[交付记录](docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

## 2026-11-29 PC悬浮键盘 / T001

本批仅源码/V0（词法、局部依赖、调用链、生命周期、差异/文档链接），无analyze、测试、构建或设备操作；下表必须在配套新PC/Android正式产物执行，旧CI不覆盖。[任务](docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

| ID | 验收场景与通过条件 | 等级 | 结果 |
|---|---|---|---|
| FK-PC01 | 仅ADB（无无障碍）、仅无障碍、两者同时可用；实体模式向已选输入框输入数字/字母/大小写/全部ASCII符号/空格，ADB存在时优先；无通道禁用 | V3 | NOT_RUN |
| FK-PC02 | Android10—12与13+、两个可编辑框/不同App切焦点；选区替换、删除一次、回车/IME确认或多行换行只作用当前焦点；不跳到其他候选节点，记录不支持的编辑器 | V3 | NOT_RUN |
| FK-PC03 | ADB连接/控制恢复中点击、断开ADB后无障碍兜底、两者来回切换；事件不重复投递/重放；仅视觉按键不发送字符 | V3 | NOT_RUN |
| FK-PC04 | 虚拟数字/字母/符号/纯数字对齐手机，普通/ADB触摸各验证；字符/空格/删除/确认/中英及间隙DOWN/MOVE/UP穿透一次；Shift/ABC/123/符号格子和顶部/缩放工具仅本地操作，不发远端触摸；空白区域无手机输入 | V3 | NOT_RUN |
| FK-PC05 | 两模式可拖出手机画面、跨双源分隔线并在工作区缩放；锁定/复位/透明度正常；缩放到超视口时手柄可找回；窄窗/高DPI/大字体无溢出，切页/单变双/窗口缩放清拖动基准，无clamp异常 | V3 | NOT_RUN |
| FK-PC06 | 单普通/单ADB/双画面分别附着；adaptive/original/zoom/scrollbar黑边及双源向中线对齐；虚拟层随图像同比变化，源尺寸/旋转变化关闭并提示重新对齐 | V3 | NOT_RUN |
| FK-PC07 | 多会话、只读、developer暂停/恢复、失焦/最小化、断线/重连、关页；状态/布局不串会话，待发清空不重放，已交给传输的事件不承诺撤回 | V3/V4 | NOT_RUN |
| FK-PC08 | 输入内容不出现在新增日志、文件/配置、剪贴板或历史；虚拟模式无字符消息，Android临时编辑缓冲finally清空；原权限/通道不自动开启，停止功能后原远控正常 | V3/V4 | NOT_RUN |
| FK-PC09 | 默认字母QWERTY，底行符号/123/逗号/空格/句号/中英/确认顺序正确；数字/符号在键盘内切换并可返回ABC，顶部无123/符号页签；纯数字图标进入3×4、只有0—9与删除/回车、可返回；两模式本地Shift/布局键不发标签，无标题/状态/尺寸栏，四页内存布局独立 | V2/V3 | NOT_RUN |
| FK-PC10 | 实体ADB中英发送单次Map/chr204完整press，字母/空格送按键，手机IME处理拼音/候选，记录百度/讯飞/搜狗及系统版本的真实支持；不按点击次数假报语言。仅无障碍中英禁用/提示手机点选，普通文本保持；虚拟中英只穿透。ADB掉线/失焦/只读/暂停后待发取消，竞态语言键不落入Android编辑器，无双发/重放/保存 | V2/V3 | NOT_RUN |
| FK-PC11 | 普通/ADB、单双画面、两模式/四页首次和复位：左右与来源投屏等宽、底边贴齐、高30%，黑边不算投屏；手动布局不被默认覆盖，小画面首次拖动不突然放大；30/55/80/100%不透明度同步作用键盘/顶部菜单/手柄，无持久化且命中不变；底部无空间时手柄在菜单内不挡删除/确认/虚拟穿透，缩放中跨24px阈值不中断手势，超视口菜单可找回 | V2/V3 | NOT_RUN |

2026-11-27 T002交付更新：下述改包/切网修复已推送test/e1526fa，并于23:21:49 Asia/Tokyo单次触发Both/常规编译HTTP204。按要求不监控，V2结果unknown；ADB-P19—P22及旧设备/视觉用例NOT_RUN，旧成功CI不能覆盖本批。[交付回执](docs/tasks/T-2026-11-27-002-adb-package-build.md)。下方未触发/未提交为原检查时点。

## 2026-11-27 改包与切网取消修复 / T001

test/e3fd784 工作区修复，仅 V0 源码、Java 词法与 diff 检查；正式构建/设备 NOT_RUN。旧 CI 不覆盖，未查询其结果。[任务](docs/tasks/T-2026-11-27-001-adb-package-reconnect.md)。回归 ADB-P01—P18、ADB-R/M/A 与 NET-04/DSP-09，新增：

| ID | 验收场景与通过条件 | 等级 | 结果 |
|---|---|---|---|
| ADB-P19 | 原包、仅改安装package但保留authority、同时改authority、多authority、合法组件类改写；根据安装信息激活。缺失/禁用/外包/其他UID/进程/错误APK组件拒绝；已有配对不能绕过；Release保留运行时类查询 | V2/V3/V4 | NOT_RUN |
| ADB-P20 | verifier提交ready之前与之后分别取消/超时/断开PC/关闭页面；前者停止未完成激活，后者保留同一daemon。worker迟到清理不撤销新generation；显式disconnect/revoke始终停用 | V3/V4 | NOT_RUN |
| ADB-P21 | 错码、错端口、原生组件损坏、Provider缺失、启动失败/无回传、验证超时、记录失败、服务死亡、重启：阶段提示准确；配对已成功不得误报配对失败；未验证不能ready；取消后不显示仍在恢复 | V3 | NOT_RUN |
| ADB-P22 | 改包与原包均先显示ready并执行id -u，再关闭无线调试/Wi-Fi→蜂窝→PC重连→App退出重开；重复Shell及媒体/输入验收。记录daemon是否同一进程；不自动配对/激活、不重放命令，单纯远控网络未连通不得当服务死亡 | V3/V4 | NOT_RUN |

ADB-P17 中“真正新激活的取消仍撤销”自本批细化为：仅尚未提交 ready 的新激活才撤销，详见 ADB-P20。

## 2026-11-21 内置 ADB 保活续修 / T002

输入test/e137d44，本批与T003文案已固化为test/b12cbdb并推送。V0源码与词法结构检查完成；T004已启动Both/常规编译run44890553076，用户随后要求不监控，V2最终结果unknown，设备与FLT-07视觉验收NOT_RUN。前轮run44883517881不覆盖本批；见[交付回执](docs/tasks/T-2026-11-21-004-adb-resilience-build.md)。除回归ADB-P01—P12、ADB-R/M/A、NET-04/DSP-09外，新增：

| ID | 验收场景与通过条件 | 等级 | 结果 |
|---|---|---|---|
| ADB-P13 | 已激活后PackageManager暂时异常：daemon PID保持，无法确认安装时INFO/OPEN拒绝；查询恢复后可继续使用；确认安装变化退出；owner STOP不依赖该查询，其他UID拒绝 | V3/V4 | NOT_RUN |
| ADB-P14 | 重绑定探测超时、失败/忙与恢复：单次8s、1s/3s/30s退避，不误STOP存活服务；真实错UID/身份拒绝；队列和线程有界，取消排队探测不再发起Binder | V3/V4 | NOT_RUN |
| ADB-P15 | 无无线调试/仅蜂窝时App重开：20s恢复状态，不自动发现端口；同一daemon恢复后才ready；迟到服务可再验证恢复；boot-count缺失/不可读不误判重启，确认计数改变要求激活 | V3 | NOT_RUN |
| ADB-P16 | 恢复/退避时停用立即失效；迟到验证/observer不能重新启用；直接STOP失败后lease/Provider拒绝停止服务；Provider阻塞不占主Looper；force-stop期间不拉起App | V3/V4 | NOT_RUN |
| ADB-P17 | connect发现端口期间原服务恢复，最终begin原子复用；取消该请求不停止原服务；真正新激活的取消仍撤销；不同PC请求和代际不串扰 | V3/V4 | NOT_RUN |
| ADB-P18 | 电池豁免首次失败后仅本包5s/30s重试、每次可用周期最多3次且并发1；成功停止重试；断开/取消/旧回调无重复命令；用户Shell从不自动重放 | V3 | NOT_RUN |

## 2026-11-21 内置 ADB 权限服务 / T001

源码test/febf7f0已提交推送，[run44883517881](https://github.com/adb-shell/A-Shell-You/actions/runs/44883517881)于2026-11-21 08:46:24 UTC以SUCCESS结束，Android Native/APK、Windows EXE全部SUCCESS。V0核对和V2编译不替代以下设备/安全验收；合同见[16_EMBEDDED_ADB](docs/AI_ENGINEERING/16_EMBEDDED_ADB.md)。

| Case | 验证目标 / 判据 | Level | Result |
|---|---|---|---|
| ADB-P01 | 正式Android各ABI/Release/R8与PC构建；app_process/provider入口及NOTICE/LICENSE在APK中，真实id -u后才ready | V2/V3 | Android arm64与Windows x64 V2 PASS（run44883517881）；其他ABI、新增入口/许可的独立产物审查及真实激活V3 NOT_RUN |
| ADB-P02 | 首次配对激活、已有密钥免配对激活、错误端口/码/超时、取消与迟到Binder、重复激活旧服务退出；失败无假ready | V3 | NOT_RUN |
| ADB-P03 | ready后关闭无线调试，再关闭Wi-Fi改蜂窝；Shell、投屏/无视/节点/黑屏、触摸/键盘/中文粘贴/剪贴板、本应用无障碍与电池豁免可调用；无adbd扫描或命令重放 | V3/V4 | NOT_RUN |
| ADB-P04 | Wi-Fi↔蜂窝断网后恢复、同PC/另一PC远控重连；服务仍活时无需重新配对激活，原relay认证和密码流程保持 | V3/V4 | NOT_RUN |
| ADB-P05 | App进程被回收后用户重新打开，绑定存活服务；force-stop期间不被服务拉起；媒体helper/触点/遮罩无孤留 | V3 | NOT_RUN |
| ADB-P06 | 服务被系统杀/设备重启/USB调试或开发者选项关闭：真实失效，不能用paired伪造ready；再开启无线调试用旧身份显式激活 | V3 | NOT_RUN |
| ADB-P07 | 两PC命令/媒体并发，单owner取消和普通断开仅释放自身通道；明确disconnect/revoke使全局能力停止，落盘失败如实报错 | V3/V4 | NOT_RUN |
| ADB-P08 | 普通第三方UID向provider/泄漏Binder事务、错generation/安装路径/owner、无认证/只读/被开发者暂停PC全部拒绝；合法请求仍可用 | V4 | NOT_RUN |
| ADB-P09 | 超长/畸形shell-v2、异常FD/EOF/输出超限、24通道耗尽、阻塞子进程/连续取消；资源有界、无自动命令重放 | V3/V4 | NOT_RUN |
| ADB-P10 | 错scrcpy路径/长度/hash、目标符号链接/并行上传、更新/卸载重装后旧服务；无任意文件覆盖、无旧安装授权沿用 | V3/V4 | NOT_RUN |
| ADB-P11 | 新PC↔旧Android、旧PC↔新Android、双端新版本；状态revision/instance乱序、旧disconnect语义、旧APK回退及R8 | V3/V4 | NOT_RUN |
| ADB-P12 | Android11—16及主要OEM、工作资料/次用户、锁屏/息屏/电池限制；记录关闭无线调试后服务存活时间及SELinux异常 | V3/V4 | NOT_RUN |

同时回归ADB-R20—R25、ADB-M21—M32、ADB-A01—A06、NET-04、DSP-09、原普通采集和ZEGO。V0差异/调用点/Manifest/许可检查与以上运行用例分开记录；无本轮编排或产物结果。

2026-11-15 / T002 / AMG-02（V0）：UDID页面和服务器配置完整采用test/609aec9，其余917个非Markdown文件保持main/d75a950；文档冲突、历史保留、链接及diff检查通过。按用户选择采用test配置，保留main版本；仅本地合并，不推送/构建。见[任务](docs/tasks/T-2026-11-15-002-accessibility-main-merge.md)。

2026-11-15 / T001：FLT-07的PC底栏标识显示移除完成V0：标签、UUID渲染/复制及专用请求无残留，状态/服务器切换保持；FLT-06账号UUID调用未改。V1/V3未运行，V2已于09:27:19 UTC触发test/696a87b的Both/常规编译并获HTTP204；不监控、结果未知，窄/宽窗口视觉验收待证。见[任务](docs/tasks/T-2026-11-15-001-hide-desktop-udid.md)。

## 2026-11-13 ADB无障碍合并main / T-2026-11-13-001

AMG-01（V0）：核对七个ADB源码路径与test/d9d30eb一致、其余产品源码与main/990a4aa一致、无冲突标记和diff问题、原test未提交配置未改动。正式多PC/设备验证仍为ADB-A01—A06 NOT_RUN；本轮只触发main双端编译，不监控。记录见[合并任务](docs/tasks/T-2026-11-13-001-adb-accessibility-main-merge.md)。

## 2026-11-12 统一配置合并 / T002

新增UCM-01（V0）：核对main版本文件、test非文档实现与最新配置、无冲突标记、文档链接和Git来源；结果见[合并任务](docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)。不重跑或提升下列历史测试/构建结论。Android与PC1相同的描述属于此前快照，当前三套地址以a8abdd4为准。

## 2026-11-12 本应用无障碍控制 / T-2026-11-12-003

V0调用链、权限和修改范围复核；13项离线Shell命令桩检查通过（未操作Android）。正式Java/Dart编译、设备与双端联调未执行，以下不得视为PASS。

| ID | 场景与判据 | 验证 | 状态 |
|---|---|---|---|
| ADB-A01 | Android11—17/OEM：仅本应用服务开启/关闭；真实enabled与ctx绑定/解绑一致，拒绝/超时不报成功；相邻/长短组件及其他服务列表保持 | V2/V3 | NOT_RUN |
| ADB-A02 | 暂停→按钮恢复，多PC/重连/应用重启/撤ADB记录保持；原本关闭不产生恢复资格；显式开启/关闭清暂停，仅恢复自身不回放其他列表 | V3/V4 | NOT_RUN |
| ADB-A03 | 改applicationId且服务类保留命名空间、非0用户、无/多候选、工作资料；动态实际组件，拒绝不明确父用户目标；损坏JNI重包不承诺 | V2/V3 | NOT_RUN |
| ADB-A04 | 两PC快速相反点击、命令队列满、断线/只读取消、绑定等待取消；无积压/迟到权限请求重放、无虚假暂停，Shell和状态可继续使用 | V3/V4 | NOT_RUN |
| ADB-A05 | toolbar自动隐藏期间命令继续；只读/开发者优先拒绝控制；旧Android端标明不支持，多PC无需3秒轮询即可收到暂停变化 | V3/V4 | NOT_RUN |
| ADB-A06 | 普通共享与ADB各画面/触摸及ZEGO同时运行，操作不主动启停这些链路；本无障碍依赖功能随服务关闭停止，本模块恢复不额外下发模式开关 | V3/V4 | NOT_RUN |

T003续检追加：ADB-A04需覆盖队列满/排队取消/连接失败后，手机手动关闭不能误显示本次暂停；已有暂停记录须保留。ADB-A05需覆盖仅查询回执先到、进度推送先到而完成回执更高revision、旧回执晚到、多个窗口监听共享快照不回写旧权限。24项源码静态检查与diff通过；这些时序的产品运行验证仍NOT_RUN。ADB-A06的恢复判据指新增模块不额外发送模式启停命令，原服务生命周期行为保持。

并行回归ADB-R21/R22、ADB-M21/M32、DSP-09及NET-04；CI仅按用户要求触发，不监控结果。

## 2026-11-12 编译修复 / T-2026-11-12-001

| Case | 验证目标 | Result |
|---|---|---|
| BCF-01 | 宏导入、future所有权、保留原ID结果、公共配置/协议边界 | 源码核对通过；Rust实际编译待重跑 |
| BCF-02 | APT官方源/独立索引、失败传播与超时、空参数保护 | 上一版7/7未覆盖真实权限；续修Bash语法与13/13离线回归通过，CI须实际验证_apt读写与DNS |
| BCF-05 | [当前 APT](docs/AI_ENGINEERING/08_BUILD_SYSTEM.md) 四组源、最多两轮、独立索引、全失败不安装、成功只安装一次、步骤 70 分钟 | a20a3f1 双端常规编译已受理，未监控。旧版离线通过数不可沿用 |
| BCF-06 | Windows automake-wrapper、compile 路径、vcpkg、EXE 打包和上传 | ba4712a 的 [Windows 作业](https://github.com/adb-shell/A-Shell-You/actions/runs/50008052095) 成功 |
| BCF-07 | Windows Git Bash 可解析 unzip，以 Flutter 参数解压并核对内容，随后安装 SDK | [验证步骤](docs/tasks/T-2026-12-18-001-windows-flutter-unzip.md)，按本次 Windows 作业核对 |
| BCF-04 | 历史三候选镜像、独立索引、失败不安装、24分钟上限 | 13项离线回归通过；c788e8d / Both / 常规编译于2026-11-11 16:33:34 UTC HTTP204受理，不监控，新结果未知 |
| BCF-03 | test修复提交Both/常规编译 | f4a71c6 / run 43057903776：Android Native失败（主源DNS+_apt权限），APK跳过；一次性观察Windows仍运行，未追踪最终结果 |

[任务与证据](docs/tasks/T-2026-11-12-001-build-fixes.md)。

## 2026-11-12 服务器配置 / T-2026-11-11-002

输入test/51292c2 / Baseline26；[维护、实现合同和正式命令](docs/AI_ENGINEERING/15_SERVER_PROFILES.md)。提交前现有三套地址均已填齐，Android=PC1、PC2独立；地址语法、公共Key与集中来源已静态核对，服务可用性未验证。

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| SCP-01 | 原地址/公钥保留、三配置字段/平台分支、独立缓存、revision/IPC/FRB合同、无版本/依赖/协议/generated更改、diff | V0 | PASS（当时快照）：首轮27/27、续接31/31；提交前现有地址编辑另做语法/唯一来源检查，原地址与空PC2条件不再适用 |
| SCP-02 | server_profiles四项单测与websocket两项转换测试（14情形），不写真实配置 | V1 | NOT_RUN |
| SCP-03 | Windows/Android完整构建与native加载；无需FRB/protobuf签名生成变更 | V2 | cd21705 / run 43051900247：Windows三处Rust错误，FAIL；Android APT DNS故障后取消，未到源码编译；修复重跑见BCF-03 |
| SCP-04 | 首启PC1；空PC2禁用；补齐B后A→B→A四项消费一致，重启记忆；Android不受PC选择影响 | V3/V4 | NOT_RUN |
| SCP-05 | 远控/文件/终端/语音窗口及OIDC/账号/设备同步期间拒绝；无会话时完成切换 | V3/V4 | NOT_RUN |
| SCP-06 | 相同peer ID的A/B密码/收藏/最近记录隔离；Ab/Group/搜索/输入栏/账号不串用；重新登录与重复切换 | V3/V4 | NOT_RUN |
| SCP-07 | IPC断开/超时/迟到确认、旧后台、B离线、配置落盘失败；不假就绪、不自动回A、不重复提交 | V3/V4 | NOT_RUN |
| SCP-08 | 延迟HTTP/heartbeat/OIDC/设备列表结果、后台/GUI重启与同步、缓存落盘交错；旧结果不覆盖当前环境；文件名/显式server入口无绕行、relay匹配、IPv6/WS、移动HTTP与缓存调度、空闲窗口关闭失败 | V3/V4 | NOT_RUN |
| SCP-09 | A/B各自远控/文件/终端/ADB/剪贴板/双向ZEGO；strict relay-only、开发者画面优先、Android采集权限回归 | V3/V4 | NOT_RUN |

同时沿用NET-01/02/04/05/07、API-01/02/03/04/08、FLT-02/04/05/06/08及AND-01/04/07。未连接生产或填写虚构B，不能把静态PASS扩展为功能验收。

## 2026-11-11 文档与main合并 / T001

[Baseline27](docs/BASELINE/27_MAIN_DEVELOPER_PRIORITY_BASELINE_2026-11-11.md)整合main的2.0.26版本与test/25bc2ce功能。仅执行V0来源、版本、文档链接及静态身份检查，准确结果见[任务回执](docs/tasks/T-2026-11-11-001-docs-main-merge.md)。本轮无编译或监控；下方DSP-01为原功能V0证据，DSP-03为旧test编排受理回执，均不证明当前main编译/运行通过。DSP-02及04—10状态保持。

## 2026-11-07 开发者画面优先 / T004

实现快照：[Baseline26](docs/BASELINE/26_DEVELOPER_SCREEN_PRIORITY_BASELINE_2026-11-07.md)；[任务与命令](docs/tasks/T-2026-11-07-004-developer-screen-priority.md)。V0不能代替双端编译或通话验收。

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| DSP-01 | 既有协议字段保持、新字段唯一、C ABI两侧对应、口令摘要及生成文件/依赖不变；既有身份合同122项 | V0 | PASS |
| DSP-02 | screen_policy四项单测：A先/B先及普通重连、多开发者最后退出、重复注册不能升级、重复清理幂等及revision前进 | V1 | NOT_RUN；本机无rustc |
| DSP-03 | Windows x64 + Android aarch64正式构建；Rust1.75/Flutter3.24.5；protobuf生成、原生符号加载、Release/R8 | V2 | test/25bc2ce Both/常规编译HTTP204；用户要求不监控，最终结果未知，未计PASS |
| DSP-04 | A普通先连接并双向通话，B开发者加入；A画面停止且显示暂停，B正常画面/控制；双方声音连续，无自动挂断/重邀 | V3/V4 | NOT_RUN |
| DSP-05 | B先连接，A新建/重连无首帧也可发起/接听语音；已有通话忙规则保持；错误密码/2FA未通过不暂停A | V3/V4 | NOT_RUN |
| DSP-06 | 两个开发者/同进程多窗口，关一个不恢复、全退出恢复；崩溃/断网按存活检测释放；快切与旧revision不回显旧图 | V3/V4 | NOT_RUN |
| DSP-07 | 普通共享/无视/穿透与ADB H.264/JPEG/layout、截图请求逐项验证；暂停无帧/无盲输入，B可操作；不重启采集/重弹权限 | V3/V4 | NOT_RUN |
| DSP-08 | 静态画面恢复关键帧、Texture/RGBA、移窗、ADB独立/双源；旧队列/迟到解码不回显；手动录屏选择保持；持续暂停不触发无操作断连 | V3/V4 | NOT_RUN |
| DSP-09 | 无开发者时原多PC接收/输入/采集、普通远控/ADB/剪贴板/文件/语音回归；慢普通PC暂停后不拖慢B ACK/QoS | V3/V4 | NOT_RUN |
| DSP-10 | 新PC/旧Android明确不支持；旧PC/新Android缺省普通并受过滤；篡改角色仅验证已说明协作信任边界，不视为抗伪造授权 | V3/V4 | NOT_RUN |

同时回归FLT-08两种密码/取消/错误/重启，NET-01/04/05/07、E2E-05及ADB-M21—M32。语音验证须记录持续双向音频和呼叫接听/拒绝/取消，不能仅以UI显示“通话中”判PASS。

## 2026-11-07 产品身份迁移

| Case | 范围 | 级别 | 结果 |
|---|---|---|---|
| ID-01 | scripts/check_product_identity.py：产品清单、组件/JNI/R8/Shell/C ABI、protobuf39/40/41、portable、macOS、CI及依赖/认证输入不变 | V0 | PASS：135项静态合同 |
| ID-02 | 四份Shell语法、云编排14段Bash/14段PowerShell、嵌入Python AST、TOML/XML/plist及diff | V0 | PASS；iOS导出模板基线既有XML缺陷单列 |
| ID-03 | Android两ABI模式/Windows正式构建、包和产物名、native加载及Release R8 | V2 | CI/test/ad88665：Both/常规编译run42350649478已触发（Android aarch64/Windows x64）；用户要求不监控，最终结果未查询；universal及实际产物检查未执行 |
| ID-04 | 新包独立安装、权限、普通远控与ADB Shell/媒体/触摸/剪贴板、ZEGO、新旧peer、安装卸载 | V3/V4 | NOT_RUN |

本次映射和兼容边界见[身份迁移](docs/AI_ENGINEERING/OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。旧运行记录不能替代ID-03/04。

2026-10-19：按0dbe202 / [Baseline22](docs/BASELINE/22_RESTORED_SOURCE_BASELINE_2026-10-19.md)同步当前ADB验收参数。以下均为待执行用例；本轮仅V0文档核对，不执行编排或产品测试，历史dispatch不等于PASS。下方注明日期的段落记录用例来源，不覆盖当前基线。

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| ADB-M26 | 目标Android11—17及OEM逐项实测：从未开普通共享直接开穿透、双源并存、连续开关/旋转；helper只采集节点，App绘制，原无障碍服务不中断；无节点、自动化占用、隐藏API失败、exit134分阶段报告 | V2/V3/V4 | NOT_RUN |
| ADB-M27 | 系统设置及实际目标App：活动根补读、缓存刷新、焦点回退、过期节点；中文/长文本/Unicode数字红色、其余白色、密码遮盖、边框/换行/裁剪；4096节点/64层/文本和2MiB上限，几何改变不发送错位帧 | V3/V4 | NOT_RUN |
| ADB-M28 | 黑屏白字在App生成有界PNG，helper只显示像素；默认显示layerStack、Android11/12+截图排除、触摸穿过、旋转、租约/断流/快速重开回收；修改系统字体的ROM分别验证，不宣称全ROM保证 | V2/V3/V4 | NOT_RUN |
| ADB-M29 | PC状态区顺序/分界/144宽度与6内距；普通共享/无视保留，仅桌面隐藏视频/特殊/防触；加密字段可用/不可用；ADB模式/黑屏/命令状态及过渡“—”符合源phase，多PC不增加三秒轮询 | V3/V4 | NOT_RUN |
| ADB-M30 | Shell栏鼠标悬浮无说明，语义名称/回调/启用条件保持；穿透仅中心进度、无底部重复；ADB菜单仅现有五项，无已回退的开发者/无障碍权限控制；移动端状态显示保持 | V3 | NOT_RUN |

## 当前基线补充验收（0dbe202）

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| ADB-R23 | 远程输入回车/Shift+Enter/输入法组合、Ctrl+V；ADB优先、无ADB走无障碍；只读/剪贴板禁用/断线取消；文本不串PC、不重放 | V3/V4 | NOT_RUN |
| ADB-R24 | ADB普通键盘映射、各PC修饰键与owner释放；自动clipboard paste=false、显式paste=true；保留原模拟输入/同步，不强制焦点粘贴 | V3/V4 | NOT_RUN |
| ADB-R25 | UID验证后仅本应用电池豁免，已有豁免跳过、失败不撤Shell；点亮屏仅唤醒；默认core服务常亮、无新增入口，后台需现有悬浮权限 | V3 | NOT_RUN |
| ADB-M31 | width/350缩放、4096/4Mi界限、真实source几何与硬件对齐；普通QoS变化后ADB视频动态码率/编码前帧率、截图/节点逐帧更新；同设备记录清晰度/时延/带宽 | V2/V3 | NOT_RUN |
| ADB-M32 | 普通共享与ADB各模式按两种启动顺序组合，关ADB后普通单栏Texture重挂/下一真实帧恢复；原native指针与采集不重启；常驻截图失败回退、旋转、停止资源回收 | V3/V4 | NOT_RUN |

以下ADB-R20—R22、M21—M25为T005建立的持续回归用例，保持待验状态：

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| ADB-R20 | 本机和PC：立即返回OKAY、延迟/关闭OPEN、TLS成功但UID失败、错误端口、配对后连接失败；OPEN兼容层与R8、两次有界连接尝试、paired保留且无假connected | V2/V3/V4 | NOT_RUN |
| ADB-R21 | A本地/PC配对，B/C已开窗口实时收到instance/revision；乱序查询不覆盖新快照；进程重启、意外断链最多3次恢复、显式断开不重连，无PC三秒status | V3/V4 | NOT_RUN |
| ADB-R22 | 两PC同时Shell、总计8项满队列、超时/取消requestId/关弹窗；只取消对应请求，其他命令/媒体/触摸保持；输出不串PC，断开/撤销全局清理，不自动重放 | V3/V4 | NOT_RUN |
| ADB-M21 | 连续开关投屏/无视/穿透/黑屏；模式化stop只影响目标，迟到序号与旧Run不覆盖新意图，关后再开/最后订阅退出释放；普通normal/ignore/SKL不被刷新、卡住或改状态 | V3/V4 | NOT_RUN |
| ADB-M22 | 从未开启普通共享，仅配对连接后开ADB画面即可触摸；之后双源/关任一源、撤销/重连、只读切换；Shell可用与touchReady区分，两PC过期事件不松开另一PC手势 | V3/V4 | NOT_RUN |
| ADB-M23 | 同generation重复starting与早到codec配置、反复切换/断线/页面移窗；保留有效配置、丢弃旧帧；每PC H.264在途≤24帧、JPEG/layout≤4帧、总量≤8MiB，慢端不拖停其他PC | V3/V4 | NOT_RUN |
| ADB-M24 | H.264二进制本机RGBA桥颜色/透明度/尺寸及缓冲释放正确；16/100ms轮询不堆叠；截图间隔≥300ms、节点间隔≥80ms且随实时QoS更新、静态去重；记录CPU/内存/带宽/实际帧率，不把上限当实测性能 | V3 | NOT_RUN |
| ADB-M25 | Android11/12+/目标OEM：黑屏三行白字16.5sp与左下位置、旋转、手机触摸穿过；PC普通/ADB源不出现遮罩或文字，关后资源释放；“正在启动无视…”正确；Release/R8及Java OPEN编译修复 | V2/V3/V4 | NOT_RUN |

2026-10-14 T004新增（仅V0，均待正式环境）：

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| ADB-M17 | 双栏样式宽距/缩放/小窗口；普通/ADB源相同可见比例、自适应/原比例/缩放、旋转后的四角/中点精确点击；底部模式水印消失，仅ADB时普通画面无禁用光标 | V3 | NOT_RUN |
| ADB-M18 | 无无障碍及双权限，黑屏下普通/ADB视频/截图/节点图点击拖动；私有open/write/close及尺寸读取超时后恢复、密集stop不延长期限、旧Run不取新队列事件、UP丢失/迟到拒绝、多PC争用/断连/模式切换，无重复注入 | V3/V4 | NOT_RUN |
| ADB-M19 | 开穿透/关穿透、A开B关/新PC加入/切模式；节点文字边框、密码遮盖、无节点说明、节点数量/深度上限、自动化占用失败；原无障碍服务不中断，helper租约清理 | V3/V4 | NOT_RUN |
| ADB-M20 | Android/Windows正式编译与R8，新增20—22协议/quality JNI；新旧PC/安卓组合、只读拒绝；普通尺寸/画质档位与ADB预算、静态帧去重及慢PC背压 | V2/V3/V4 | NOT_RUN |

2026-10-14 T003新增（V0；下列尚未执行）：

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| ADB-M13 | 单/双源、窗口缩放、原比例/滚动条：状态浮层全窗口右上；中间窄分界；普通/ADB各自点击、拖动、旋转坐标准确 | V3 | NOT_RUN |
| ADB-M14 | 启动中关闭、反复关闭、跨PC切模式；私有close/read/open卡住和本机桥超时后不必重连整个会话；旧Run不回写/误删新视频jar；新generation额度清空 | V3/V4 | NOT_RUN |
| ADB-M15 | Android11/12+/OEM黑色遮罩，普通normal/ignore/SKL与ADB视频/截图仍收到真实画面；旋转/折叠；A开B关、单PC离开保持/最后订阅离开关闭；断ADB/杀应用/撤销后租约清理 | V3/V4 | NOT_RUN |
| ADB-M16 | Android/Windows正式编译生成17—19字段；R8保留APK内main/JNI；新旧端能力隔离、只读拒绝、缺少隐藏API失败且无黑层残留；不改电源/亮度/FLAG_SECURE与原黑屏逻辑 | V2/V3/V4 | NOT_RUN |

2026-10-14 T002新增ADB-M09—M12，主界面双源/独立连续截图；本轮仅V0，以下产品用例均NOT_RUN。

| Case | 验证目标 | Level | Result |
|---|---|---|---|
| ADB-M09 | 普通normal/ignore/SKL、ADB视频/截图的单源/双源/关闭组合：单源正中，双源等宽居中分界；旋转/窗口缩放/原比例视图和左右点击拖动坐标；一侧不覆盖另一侧 | V3 | NOT_RUN |
| ADB-M10 | 无普通首帧仅ADB时：等待提示退出，配对/命令/顶栏弹窗仍可开关，ADB触摸可用；停止与重连不伪造原waitForFirstImage，不自动开任何采集模式 | V3 | NOT_RUN |
| ADB-M11 | 两PC截图接收、A开截图/B切视频/B关模式；切换中显式停止取消待启动，慢PC独立背压、最后订阅退出清理；Shell/原视频/无障碍/触摸优先级不受影响 | V3/V4 | NOT_RUN |
| ADB-M12 | 新PC/旧Android与旧PC/新Android：旧端不误解码JPEG；截图停后空闲恢复；shell-v2退出失败/超限PNG/畸形JPEG/超时/OOM/撤销/只读；两端构建自动生成新字段和JNI签名 | V2/V3/V4 | NOT_RUN |

2026-10-14 T001追加ADB投屏/优先触摸用例ADB-M01—M08，见下表；均NOT_RUN，V0不计产品验证通过。

| ID | Target / Pass Oracle | Level | Status |
|---|---|---|---|
| ADB-M01 | Android aarch64/universal + Windows正式构建；APK含固定server/hash/LICENSE，新JNI经R8保留；Windows H.264独立解码可用 | V2 | NOT_RUN |
| ADB-M02 | A/B两PC订阅同一Android；A开投屏B自动接收，任一关投屏两者关闭；只退出A时B继续；最后退出释放视频 | V3/V4 | NOT_RUN |
| ADB-M03 | 慢PC、解码慢、帧窗口耗尽：H.264在途<=24、JPEG/layout<=4且总字节<=8MiB、等待关键帧后恢复，另一PC继续；新PC在静止画面加入也收到首帧 | V3/V4 | NOT_RUN |
| ADB-M04 | 旋转/缩放/黑边/横竖屏、关闭重开、页面移窗/断线重连；旧帧不复活，图像释放、旧owner不能取消新订阅 | V3 | NOT_RUN |
| ADB-M05 | 原共享+无无障碍+ADB：可点击拖动；原共享+无障碍+ADB：只注入ADB；无ADB+无障碍：恢复原触摸；无ADB无无障碍不可触摸 | V3 | NOT_RUN |
| ADB-M06 | 拖动期间切ADB/撤销/断线/只读/旋转/队列溢出；正确抬指；两PC争用不能互相抬起手势；关投屏仍可在原共享上ADB触摸 | V3/V4 | NOT_RUN |
| ADB-M07 | 原normal/SKL/ignore截图、无障碍Service、首帧waiting、共享开关、Shell三键/命令和多PC重连回归；新源不篡改旧状态 | V3 | NOT_RUN |
| ADB-M08 | 未认证/只读/file/terminal/camera请求、未知字段、旧端、超大帧/畸形触摸、错误资产hash/编码器失败；拒绝或可恢复错误，无原链回退副作用 | V2/V4 | NOT_RUN |

2026-10-13 T008：[Baseline15](docs/BASELINE/15_ADB_SIDEBAR_BASELINE_2026-10-13.md) 固定main/aca7446的PC Shell栏；新增ADB-R16—19。文档/V0复核不构成编译/真机结果，新增用例全部NOT_RUN；该历史时点投屏尚未实现；当前合同见14_ADB_MIRROR，仍不列已通过用例。

2026-10-13 ADB 增量：8662f23 / [Baseline 11](docs/BASELINE/11_LOCAL_ADB_BASELINE_2026-10-13.md) 已接入独立本机模块。AND-06 继续验证旧组件退役；新增 AND-09—13 验证新实现。T003 仅文档/V0，所有新增 V2/V3 用例 `NOT_RUN`，没有从文档同步请求推定编译或真机 PASS。

最后更新：2026-07-12  
Baseline：`CS-BL-2026-07-12-77062b4`  
当前执行状态：本次封版只完成 V0 文档/源码静态盘点；下列 V1—V5 cases 均未执行

> 本矩阵定义覆盖和证据，不授权 build、test、analyze、codegen、device、network、production 或 release。V1—V4 需要独立 C3 + G2；V5 另需 G3、staging/production 和 rollout 授权。

## 1. Result and Evidence Rules

| Result | 含义 |
|---|---|
| `PASS` | 在指定 Baseline、环境和步骤上满足 oracle，并有完整 evidence |
| `FAIL` | 结果不满足 oracle；不得降级验收 |
| `BLOCKED` | 缺环境、owner、asset、contract 或 authority |
| `NOT_RUN` | 尚未执行 |
| `N/A` | 确认不适用，并记录理由/批准者 |
| `WAIVED` | 风险被明确接受；不计 PASS |

每个 PASS 必须绑定：Task/ADR/Baseline ID、commit + dirty state、toolchain/service/device、steps/command + exit/result、expected/actual、sanitized evidence、executor、independent reviewer、evidence owner、日期和 retention location。

## 2. Verification Levels

| Level | Evidence | Authority |
|---|---|---|
| V0 | diff/path/reference/schema/docs/Skill/static secret pattern | C0/C1 task scope |
| V1 | format/lint/unit/static analyzer | explicit C3 + suitable toolchain |
| V2 | formal product build/package | G2 + explicit C3 |
| V3 | Android/Windows device/OS/runtime regression | G2 + explicit device C3 |
| V4 | isolated hbbs/hbbr/API/ZEGO/security integration | G2 + isolated environment authority |
| V5 | staging rollout、monitoring and rollback observation | G3 + production/release authority |

Static review, an empty test suite, a build without runtime cases or “no error observed” never upgrades evidence automatically.

## 3. Formal Environment IDs

| ID | Required Environment | Evidence Owner |
|---|---|---|
| `E-A` | Controlled Linux Android build host；Android 10/13/14/15；AOSP/Huawei/ColorOS；arm64-v8a/armeabi-v7a/x86_64；isolated test account/relay | Android QA owner |
| `E-W` | Formal Windows host；supported Win10/11；installed/portable；single/multi display；Amyuni present/absent；recoverable snapshot | Windows QA owner |
| `E-F` | Baseline-pinned Flutter/Dart；desktop + Android；multi-window capable | Flutter QA owner |
| `E-R` | Baseline-pinned Rust/MSVC/native dependencies；workspace features/platform targets | Rust QA owner |
| `E-N` | Isolated versioned hbbs/hbbr；old/new controller/endpoint；latency/loss injection；disposable credentials | Network/infra evidence owner |
| `E-P` | Mock/contract + isolated backend/DB/token broker；synthetic data；clock/TTL control；DB snapshot | Backend/data evidence owner |

## 4. Current Test Asset Baseline

- Rust source contains 55 `#[test]` / `#[tokio::test]` marker lines across 26 files；none were executed in this seal.
- `flutter/test/cm_test.dart` is a manual `flutter run` harness；`flutter_test` remains commented in `pubspec.yaml`, so it is not an automated suite.
- No tracked Kotlin `src/test` or `src/androidTest` files were found.
- No repository evidence proves a complete Windows、Network or API E2E harness or current formal results.

These are coverage facts, not pass results.

## 5. Android Suite

| ID | P | Target | Positive + Negative / Compatibility / Recovery | Pass Oracle | Level / Env | Owners |
|---|---|---|---|---|---|---|
| AND-01 | P0 | Core/share lifecycle + permission | explicit start/stop；hidden boot/reconnect/legacy paths；Android 14+ one-shot token；projection stop/service death | hidden paths never prompt；projection loss only loses share；core/JNI/relay remain；guarded recovery has no loop | V3 / E-A | Android / Android QA |
| AND-02 | P0 | First frame and frame source | normal/SKL/ignore/one-shot；RGBA + Texture；static Huawei screen；no frame/failure | real frame clears waiting；normal refresh never auto-fallback/rebind/prompt/forge state | V3 / E-A | Android+Flutter / Android QA |
| AND-03 | P1 | Display metrics | rotate、split、fold、narrow/small、density change；rapid changes | no divide-by-zero、token restart or rebind storm；orientation/topology recover | V3 / E-A | Android / Android QA |
| AND-04 | P0 | Reconnect | 10s/70s loss、latency、jitter、relay failure、process background | one 2.5s timer；60s behavior and last frame hold；strict relay；no timer pileup | V3+V4 / E-A+E-N | Android+Network / QA+infra |
| AND-05 | P0 | Input authorization | permission on/off；mouse/key/touch；command masks 37–44；modified controller | controlled endpoint rejects unauthorized actions；UI hiding is not oracle | V3+V4 / E-A+E-N | Android+Network+Security / QA |
| AND-06 | P0 | Legacy ADB retirement (T009) | fresh install/upgrade；home swipe/back；three ABI APK inventory | no old page/channel/automation/libadb.so；ServerPage and other native libraries remain | V2+V3 / E-A | Android+Security+Release / QA |
| AND-07 | P0 | ZEGO voice consent | incoming/accept/reject/cancel/background/busy/reconnect/mic denial | no auto mic；reject is distinct；busy state clears；token/room scoped | V3+V4 / E-A+E-P | Android+Flutter+API+Security / QA+backend |
| AND-08 | P0 | Packaging/permissions | clean approved native assets；ABI/JNI；manifest/boot/exported components；permission revoke | hashes/license/provenance match；all ABIs link；no hidden privilege grant | V2+V3 / E-A | Android+Release+Security / Release evidence owner |
| AND-09 | P0 | Local ADB pairing/connect | API 30+ 正确/错误/过期六位码与配对端口；改用连接端口；API < 30；撤销系统配对 | 连接并通过id -u/exit=0且UID为2000或0才ready；失败不假报；旧系统提示不支持；无自动调试；仅成功连接后的意外断链有限恢复 | V3 / E-A | Android+Security / QA |
| AND-10 | P0 | Shell-v2 result | id、Unicode stdout/stderr、非零退出码、空/NUL/超长输入；连续单次命令 | 输出/exitCode 真实；坏输入拒绝；无 PTY/会话持久化假象；原产品状态不受查询影响 | V3 / E-A | Android+Flutter / QA |
| AND-11 | P0 | Timeout/cancel/output bound | 错误端口、阻塞命令、重复点击、取消、20 秒 watchdog；输出超过 64 KiB | UI 不阻塞/不重复回调；取消后实际清理完成才可重试；超限 truncated、exitCode 可空；不自动重试有副作用命令 | V3 / E-A | Android+Flutter / QA |
| AND-12 | P0 | Identity/lifecycle | 同进程重复断开连接、进程重启、前后台/切页/engine 销毁；测试环境损坏身份/忘记配对 | 身份不静默替换；无配对码/命令内容日志；断开不伪称撤权；无 timer/worker 泄漏；恢复需明确操作 | V3 / E-A | Android+Security / QA |
| AND-13 | P0 | New ADB Release dependencies | 本地模式1/2或独立CI；目标三ABI；Release shrink；全新依赖解析 | 四项版本/来源可追溯；SPAKE2/Conscrypt JNI 可加载；旧libadb.so缺席；原libopenworld/ZEGO完整；无新增敏感权限 | V2+V3 / E-A | Android+Release+Security / Release evidence owner |

ADB 详细步骤、限制和取证项见 [本机 ADB](docs/AI_ENGINEERING/12_LOCAL_ADB.md)。至少覆盖 Android 10 的拒绝路径、Android 11/13/14/15 与目标 ROM；pair 和 connect 两种端口必须分开测。以无副作用查询验证原 AND-01/02/04/05/07/08、FLT-04/05/06；不要把用户主动修改系统的 shell 副作用当成实现自动改动。取消只是关闭传输，不以后台子进程一定被终止作为当前实现保证。

### PC 远程 ADB 增量（T004—T007 / 当前用例 NOT_RUN，旧QR用例N/A）

源码与步骤：[13_REMOTE_ADB.md](docs/AI_ENGINEERING/13_REMOTE_ADB.md)。本机AND-09—13继续验证；engine销毁仅取消本机owner，共享manager/worker归进程，不能以仍存在的共享worker判泄漏。以下V2/V3/V4须正式环境取证。

| ID | P | 场景 | Pass oracle | Level / Owner | Result |
|---|---|---|---|---|---|
| ADB-R01 | P0 | PC菜单打开先取状态；A正确/错误/过期码配对但不connect；B打开同一Android | 输入提交前状态确认；B看到Android记录，可我已配对直接连接，id成功才connected；顶栏自动隐藏不销毁弹窗请求 | V3 / Flutter+Android | NOT_RUN |
| ADB-R02 | P0 | A/B/C同时shell/手动刷新；队列达到8项；每端不同可辨识无副作用输出 | 最多2命令并发/总计8项、超额busy、不交叉回执；查询同一Android状态、无PC周期status；非零exit/Unicode/64KiB结果真实 | V3+V4 / Network+Android | NOT_RUN |
| ADB-R03 | P0 | 断线、弹窗关闭/ESC、PC切只读；排队/执行中取消；手机keyboard开关切换 | 仅owner未完成任务取消；空闲连接/取消扫描保留共享ADB；手机keyboard不影响独立ADB；不重放命令 | V3+V4 / Flutter+Network | NOT_RUN |
| ADB-R04 | P0 | 有排队请求时revoke；再刷新/进程重启/重新配对；模拟清理失败 | 旧任务取消、App身份/记录失效；R8后SSLContext不复用旧key；失败不虚报；系统列表手动忘记提示正确；原会话保留 | V3+V4 / Android+Security | NOT_RUN |
| ADB-R05 | P1 | NSD先收到其他设备广告；发现被限制、端口变化、多本机广告、服务丢失 | 仅选本机唯一端口，普通发现6.5秒；清旧值，可手工回退；paired不冒充有效shell | V3 / Android | NOT_RUN |
| ADB-R06 | P0 | 新旧PC/Android组合；非Android；未认证/关闭控制/文件/terminal/camera；坏JSON/超大/未知方法 | 旧端status超时清本地等待；非Androidunsupported；受控端拒绝越权，reply仅发起者；原字段行为不变 | V2+V4 / Network+Security | NOT_RUN |
| ADB-R07 | P0 | Android Release各目标ABI与PC build.cmd；JNI/protobuf；本机回归及原链并行查询 | 两端字段40可用，FRB未变；JNI/R8加载和撤销重配通过；AND-01/02/04/05/07/08、FLT-04/05/06保持 | V2+V3 / Release+domains | NOT_RUN |
| ADB-R08 | P0 | 手机本地配对连接；A/B两PC打开ADB弹窗或手动刷新；手机keyboard=N/无Accessibility | 新端变化推送手机记录/真实连接，旧端查询回退；view-only能看状态但操作被server拒绝；原输入逻辑保持 | V3+V4 / Android+Network | NOT_RUN |
| ADB-R09 | P0 | 两端只填码、手填配对端口且连接留空；错码/关闭系统窗/配对后关闭调试 | 自动发现两类端口并pair-connect-id一步完成；部分成功保留paired/显示连接失败；无假connected | V3 / Android+Flutter | NOT_RUN |
| ADB-R10 | P1 | 历史PC二维码正例（T006） | efb2599已移除该功能，本用例退役；不以移除视为测试通过，拒绝旧参数转ADB-R14 | V3+V4 / Android+Security | N/A |
| ADB-R11 | P1 | PC各菜单、标题栏拖动/缩小窗口、toolbar自动隐藏、断线重连、旧Android | 图标样式一致，配对无shell页签；窗口可见、输入可填写、状态失败明确；旧API提示更新，不重放shell | V3 / Flutter | NOT_RUN |
| ADB-R12 | P1 | 两端默认自动模式；输入手动端口后切回自动再切回手动；扫描期间尝试切换 | 自动仅配对码框，无端口框/扫描按钮，提交端口0；手动显示全部并使用填写值、留空自动；焦点不串框、配对码不被端口覆盖，执行中不可切换 | V3 / Flutter+Android | NOT_RUN |
| ADB-R13 | P1 | PC开窗后闲置30秒、手动刷新、执行命令；其他PC改状态；本机前后台；Shell栏会话就绪与导航点击 | PC无周期status/进度条闪动；开窗/手动/回执及侧栏事件查询更新；新端接收Android变化推送，旧端需查询；保留本地回执等待，本机前台3秒查询不变 | V3+V4 / Flutter+Network | NOT_RUN |
| ADB-R14 | P0 | 两端UI检查；旧PC发送serviceName（含null）、其他未知参数及正常六位码；本机MethodChannel同类请求 | 无二维码入口/生成/专用等待；退役或未知参数返回invalid、无配对副作用；正常手动/自动配对仍可用 | V3+V4 / Android+Security | NOT_RUN |
| ADB-R15 | P0 | 已配对可控会话/只读/状态失败/忙；有在途shell时手动状态查询失败；已有ADB下取消配对扫描；配对成功后连接失败 | PC连接按钮可操作时主题色、不依赖配对码；真实禁用条件保持；状态失败不丢命令结果，不重放；未使用transport的扫描取消保留连接，部分成功保留记录并说明 | V3+V4 / Flutter+Android+Network | NOT_RUN |
| ADB-R16 | P1 | Android会话启动时ADB已连接/仅paired/未确认/unsupported；配对连接成功；手动关闭后刷新、重开弹窗和顶栏自动隐藏；断开后重新连接 | 开关位于“移动端操作”左侧；支持且connected/controlAllowed/非只读才自动显示Shell栏；普通回执保留手动关闭，可再次打开；无障碍栏标题/原默认设置和功能保持 | V3 / Flutter+Android | NOT_RUN |
| ADB-R17 | P0 | Shell栏依次返回/主页/多任务；关闭Accessibility；视频尚无首帧；PC只读；状态失败与连续点击 | 仅经ADB发送一次input keyevent 4/3/187，状态陈旧时查询；只读/失效/处理中不发送，不自动配对或连接；无原输入回调/MediaProjection授权/命令重放 | V3+V4 / Flutter+Android+Security | NOT_RUN |
| ADB-R18 | P1 | 查询与配对/连接/撤销回执乱序；断网/超时/非零退出码；命令进行中关闭弹窗或远控页；解除只读 | 旧查询不覆盖后续操作状态；未知结果使侧栏不可用，真实失败回执保持其state语义；mounted/epoch/dispose无异常和泄漏，不假报执行未发生；解除只读可重新查询 | V3+V4 / Flutter+Network | NOT_RUN |
| ADB-R19 | P1 | 拖动到四边、窗口缩小/放大、DPI/字体缩放、顶栏显示隐藏；两个远控页及两PC连接同一Android | 栏不越可见区域，完整按钮/标题/网址栏与小窗口滚动；显示开关/位置归各页，不互相串改；新端共享Android状态按推送/查询更新，关闭一侧空闲窗口不撤销手机身份；原侧栏/视频/输入可用 | V3+V4 / Flutter+Android | NOT_RUN |

## 6. Windows Suite

| ID | P | Target | Positive + Negative / Compatibility / Recovery | Pass Oracle | Level / Env | Owners |
|---|---|---|---|---|---|---|
| WIN-01 | P1 | Capture/fallback | DXGI/GDI/magnifier；single/multi screen；display change/lock | correct first frame/display；fallback truthful；resource cleanup | V3 / E-W | Rust/Windows / Windows QA |
| WIN-02 | P0 | Portable/input/SAS/UAC | installed/portable；keyboard layouts；UAC/secure desktop；permission off | authorized remote input only；failure visible；service/helper cleanup | V3 / E-W | Rust/Windows+Security / QA |
| WIN-03 | P0 | Privacy modes | topmost/exclude/magnifier/virtual；entry/exit；unsupported OS/driver missing | protection success is real or fail-closed；desktop/input always recover | V3 / E-W | Windows+Security / QA |
| WIN-04 | P0 | Virtual display recovery | add/remove/multi；kill/crash/reboot；Windows 10/11/24H2；third-party VD | original topology restored；no fast-loop crash、orphan display or input loss | V3 / E-W | Windows+Release / QA |
| WIN-05 | P0 | Driver/native artifacts | clean install/update/uninstall/rollback；bad hash/signature/publisher/ABI | untrusted artifact hard-fails；rollback succeeds；reboot state known | V2+V3 / E-W | Release+Security / Release evidence owner |
| WIN-06 | P0 | Privacy hooks/injection | local input blocked/remote allowed；DLL missing/tampered；escape/recovery | no unsafe loader fallback；hook/window failure restores safe state | V3 / E-W | Windows+Security / QA |
| WIN-07 | P1 | Remote printer | install/update/uninstall；consent；default/selected printer；large/concurrent/invalid XPS | no partial state、OOM or handle leak；cancel/cleanup and OS compatibility proven | V3 / E-W | Windows+Security / QA |
| WIN-08 | P1 | Artifact smoke | installed/portable launch、upgrade、uninstall、repair、wrong architecture | name/version/hash/signature correct；clean removal and rollback | V2+V3 / E-W | Release / Release evidence owner |

## 7. Flutter Suite

| ID | P | Target | Positive + Negative / Compatibility / Recovery | Pass Oracle | Level / Env | Owners |
|---|---|---|---|---|---|---|
| FLT-01 | P1 | Analyzer/unit/widget baseline | analyzer + actual test discovery；failure/empty suite | configured tests run；zero discovered is not PASS | V1 / E-F | Flutter / Flutter QA |
| FLT-02 | P1 | Startup/multi-window/session | mobile/desktop/CM；open/reuse/hide/close；wrong/late window ID | events stay in correct engine/session；teardown complete | V1+V3 / E-F | Flutter / QA |
| FLT-03 | P0 | EventToUI/first frame | session ID；RGBA/Texture；duplicate/late/malformed event | correct model receives event；both frame types clear waiting | V1+V3 / E-F+E-A | Flutter+Rust / QA |
| FLT-04 | P0 | Lifecycle/reconnect | timers/subscriptions/controllers；logout/nav/background/close；race/late callback | no leak、double reconnect、post-dispose update or stale client | V1+V3 / E-F | Flutter / QA |
| FLT-05 | P0 | Bridge contract | FRB/handwritten FFI/MethodChannel；generated drift；bad ABI/error | signatures match all sides；generated diff reviewed；errors bounded | V1+V2 / E-F+E-R | Flutter+Rust+Android / QA |
| FLT-06 | P1 | Product flows | account/file/terminal/ZEGO success、deny、timeout、back navigation | state/error/consent remains domain-correct；no sensitive logging | V1+V3+V4 / E-F+E-A+E-P | Flutter+API+Security / QA |
| FLT-07 | P2 | UX/accessibility | narrow/wide、localization、keyboard/focus、window close/restore | no inaccessible controls、layout loss or stale dialog overlay | V1+V3 / E-F | Flutter / QA |
| FLT-08 | P1 | PC developer login password | Ctrl+Shift+H长按/重复；两个正确口令分别在独立未解锁进程验证；空/错/大小写/标点/前后空格；按钮/Enter/小键盘Enter；取消/Esc/页面销毁/关闭重开；解锁连接/重启 | 只弹一个隐藏输入框；任一正确口令精确匹配才启用进程内免登录；错误/取消不启用；输入不保留；重启复位；非main无入口 | V1+V3 / E-F | Flutter+Security / QA |

2026-10-25 T001 / r3：FLT-08仅完成V0源码路径检查，V1/V3为NOT_RUN；r3增加第二个密码的独立进程验证，避免原进程已解锁掩盖校验错误。Windows Actions编排授权与实际回执见[任务](docs/tasks/T-2026-10-25-001-developer-login-password.md)，dispatch不计编译或交互PASS。

## 8. Rust Suite

| ID | P | Target | Positive + Negative / Compatibility / Recovery | Pass Oracle | Level / Env | Owners |
|---|---|---|---|---|---|---|
| RST-01 | P1 | Workspace/features/cfg | all workspace crates；flutter/cli/platform features；missing optional deps | intended matrix compiles；dormant feature failures reported, not hidden | V1+V2 / E-R | Rust+Release / Rust QA |
| RST-02 | P1 | Existing inline tests | all discovered test targets；zero/skipped/panic | 55 marker baseline reconciled with executed inventory；all required pass | V1 / E-R | Rust / QA |
| RST-03 | P0 | FFI/JNI/generated bridge | symbols、types、ownership、pkg2230/ffi drift、bad inputs | ABI matches consumers；foreign memory lifetime proven | V1+V2+V3 / E-R+E-A | Rust+Android+Flutter / QA |
| RST-04 | P0 | Unsafe/concurrency | raw frame、GlobalRef、static state、shutdown/replacement、panic/error | no race/UAF/alias violation；resources released；failure bounded | V1+V3 / E-R+E-A | Rust+Security / QA |
| RST-05 | P0 | File/clipboard/terminal/path | traversal/symlink/oversize/cancel/partial/concurrent/untrusted command | containment、permission、size and cleanup hold | V1+V4 / E-R+E-N | Rust+Network+Security / QA |
| RST-06 | P1 | Config/process/artifact identity | corrupt/old config；role args；SO/DLL names；migration rollback | correct defaults/migration；no role or artifact ambiguity | V1+V2 / E-R | Rust+Release / QA |
| RST-07 | P1 | Fuzz/property | protocol/path/parser corpus；malformed/large/random input | no panic/hang/OOM/escape；repro corpus retained sanitized | V4 / isolated | Rust+Security / Security evidence owner |

## 9. Network Suite

| ID | P | Target | Positive + Negative / Compatibility / Recovery | Pass Oracle | Level / Env | Owners |
|---|---|---|---|---|---|---|
| NET-01 | P0 | Controller strict relay | normal connect；explicit IP/domain；UDP/IPv6/direct candidates | controller uses relay and rejects direct entry/candidates | V4 / E-N | Network / infra evidence owner |
| NET-02 | P0 | Rendezvous/relay recovery | resolve/register/relay loss；latency/loss/60s+ disconnect | bounded retry、no resource leak、truthful state and recovery | V4 / E-N | Network / infra |
| NET-03 | P0 | Handshake/crypto | missing/invalid/mismatched key、tamper、downgrade、directional nonce | failures are fail-closed；keys/nonces direction-separated | V4 / E-N | Network+Security / Security evidence owner |
| NET-04 | P0 | Authentication/capability | password/click/2FA/trusted device；permission on/off；replay | endpoint enforces auth and each capability；revocation works | V4 / E-N | Network+Security / QA |
| NET-05 | P0 | Protocol compatibility | old/new controller/endpoint；unknown fields/commands；duplicate/out-of-order | published numbers unchanged；unknown behavior safe；matrix documented | V4 / E-N | Network+Rust / Network QA |
| NET-06 | P0 | Service transport | video/input/file/terminal/tunnel interruption、malicious path、oversize | permission/bounds/cleanup hold across reconnect/cancel | V4 / E-N | Network+Rust / QA |
| NET-07 | P1 | Voice control | invite/accept/reject/cancel/busy/reconnect/platform unknown | control state consistent；no stale busy or implicit media consent | V4 / E-N+E-P | Network+API+Flutter / QA |
| NET-08 | P1 | Endpoint direct compatibility boundary | compatible endpoint requests with/without force relay | retained endpoint behavior matches policy；not mislabeled global relay-only | V4 / E-N | Network / infra |

## 10. API and Data Suite

| ID | P | Target | Positive + Negative / Compatibility / Recovery | Pass Oracle | Level / Env | Owners |
|---|---|---|---|---|---|---|
| API-01 | P0 | Product login/token | login/logout、expiry、revoke、clock skew、bad token | server authorization and local cleanup; no token log | V4 / E-P | API+Security / backend evidence owner |
| API-02 | P1 | Identity separation | Flutter product account、Rust OIDC、endpoint auth cross-state | no domain token/state substitutes another | V1+V4 / E-F+E-P | API+Flutter+Network / QA |
| API-03 | P1 | AB/device/group contracts | CRUD、old/new schema、pagination、idempotency、conflict/concurrency | versioned contract and deterministic conflict behavior | V4 / E-P | API / backend QA |
| API-04 | P0 | Heartbeat/config/disconnect | TLS、server auth、replay/tamper/timeout/stale response | unauthenticated control rejected；safe retry/rollback | V4 / E-P | API+Security / backend QA |
| API-05 | P0 | HTTP policy | 2xx/4xx/5xx、timeout、malformed/oversize、concurrent same URL | unique request IDs、size/time bounds、redaction and correct errors | V1+V4 / E-P | API / QA |
| API-06 | P0 | Downloader | redirect/host、path/symlink、partial/cancel、hash/size | approved host/integrity/containment；partial cleanup | V4 / E-P | API+Security / QA |
| API-07 | P0 | Record upload dormant | all normal builds/configs；attempted enable path | remains unreachable/disabled until new ADR + consent/security | V0+V2 / E-R | API+Release+Security / QA |
| API-08 | P0 | ZEGO broker | user/peer/room scope、TTL、replay、rate limit、TLS、revoke | short scoped token；no client signing secret；fail-closed | V4 / E-P | API+Security / backend evidence owner |
| API-09 | P0 | External DB migration/recovery | expand/contract、tenant isolation、backup/restore、RPO/RTO | migration and rollback preserve isolation/data；owner evidence | V4 / E-P | Backend/Data / data evidence owner |

## 11. Cross-domain Release Journeys

| ID | P | Journey | Required Result |
|---|---|---|---|
| E2E-01 | P0 | Android relay → auth → share → first frame → input → loss/reconnect | AND/FLT/RST/NET cases remain consistent；no permission or fallback drift |
| E2E-02 | P0 | Windows capture → input → privacy → forced failure → topology restore | real desktop/input/topology fully restored |
| E2E-03 | P0 | Product account/device → remote connect → logout/revoke | identity domains stay isolated；revocation clears capability |
| E2E-04 | P0 | Permission on/off file/terminal/clipboard with interruption | endpoint denies unauthorized action and cleans partial state |
| E2E-05 | P0 | ZEGO invite → consent/reject → busy clear/reconnect | no auto accept/mic；token and state expire correctly |

Every release-affecting task selects all impacted domain cases and at least the matching E2E journey. Omission needs explicit rationale and owner approval.

## 12. Negative, Compatibility and Rollback Gate

- P0/P1 applicable cases must PASS before release；P2 non-PASS needs explicit risk acceptance.
- `BLOCKED`、`NOT_RUN` and `WAIVED` never count as PASS.
- Auth、permission、crypto、signature、hash、path containment and update failures must fail closed.
- Protocol/schema/config/driver changes require old/new compatibility and downgrade/rollback cases.
- State、driver、display、database or installer changes require recovery/rollback PASS, not only happy-path PASS.
- External backend/hbbs/hbbr/database claims cannot PASS from client-only repository evidence.

## 13. Evidence Package Template

```text
Task / ADR / Baseline ID:
Commit + dirty state:
Artifact/source hash:
Toolchain/service/device/OS/ROM/ABI:
TEST_MATRIX case ID:
Steps or command + exit/result:
Expected / actual:
Sanitized log/screenshot/dump/metrics:
Negative / compatibility / rollback result:
Executor / independent reviewer / evidence owner:
UTC + local timestamp:
Retention location:
```

Never include token、password、credential、production URL/IP、peer/device ID、contacts、file/clipboard/terminal content or PII.

## 14. Formal Verification Request

### Client Actions（T-2026-10-13-001）

| ID | Target / Action | Pass Oracle | Level / Environment | Status |
|---|---|---|---|---|
| CI-01 | dispatch android + aarch64 | 仅 ARM64 native + APK jobs；APK arm64-v8a 核心 SO 完整、apksigner 成功；Windows skipped | V2 / GitHub ubuntu-22.04 | NOT_RUN |
| CI-02 | dispatch android + universal | 三 native jobs 成功后生成三 ABI APK；无 libadb.so；新 local ADB 的依赖保留 | V2 / GitHub ubuntu-22.04 | NOT_RUN |
| CI-03 | dispatch windows | Android jobs skipped；EXE + 完整 ZIP、当前 Release 所有必需文件与 SHA256；无外部 driver 拼装 | V2 / GitHub windows-2022 | NOT_RUN |
| CI-04 | dispatch both / failure / rerun | 两平台独立成功上传；一边失败不取消另一边、不上传失败成品；同 run 未过期 native artifacts 可复用；无 Release/tag/Git 写入 | V2 / 两种 hosted runner | NOT_RUN |

本轮 V0 YAML/矩阵/语法/权限静态检查不升级上述状态。安装/启动与功能回归继续使用 AND-08、WIN-08、FLT-05、RST-03 等现有 cases。签名与下载说明见 [Actions 使用说明](docs/BUILD_CLIENTS_ACTIONS.md)。

T002 / 2026-10-13：用户反馈初版 Android NDK step 因 sdkmanager 缺失而失败（127）；未提供 run URL/SHA/ABI，不能映射为任一完整 case 的结果。两个 Android job 已补 SDK setup；上表 NOT_RUN 指修复后的运行。CI-01/02/04 额外检查 JDK → setup-android → sdkmanager 顺序、CLI 16.0、统一 SDK root 与 NDK 安装；通过 Run workflow 选择修复分支重新发起，保留新 run URL 和 SHA。

T005 / 2026-10-12 PC入口补充（全部NOT_RUN）：正式Windows环境从仓库根运行 `build.cmd`；确认仅一个入口、最终 `PC-Bulid/openworld.exe` 的解压清单与本次Release一致。缺外部DLL/驱动时仍能完成产物打包；缺Brotli在编译前失败；源目录越界链接被拒绝；portable Cargo失败时CMD非零、不交付旧packer；manifest成功/失败路径可恢复。WIN-03/05/06/07/08分别验证未附带组件时的功能边界、资产策略和启动行为；这些源码规则不等于测试通过。

When execution is needed but not authorized, output and stop:

```text
《编译验证需求》
- 命令：<exact approved command set>
- 环境要求：<E-A/E-W/E-F/E-R/E-N/E-P and prerequisites>
- 执行目录：<absolute/declared project directory>
- 验证目标：<case IDs and observable pass/fail oracle>
```

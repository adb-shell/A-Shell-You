# T-2026-12-01-001 — 会话身份验证码

后续交付：2026-12-01 [T002](T-2026-12-01-002-identity-verification-build.md)已提交推送test/51c3269110d2e757357d4d504af965c0c04c6da3；23:21:41 Asia/Tokyo单次Both/常规编译HTTP204。按用户要求不监控，最终结果unknown，设备仍NOT_RUN；以下为源码交付时点记录。

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；状态 complete / T8（源码与V0交付），2026-12-01 Asia/Tokyo。编译与设备验收未完成，不是运行已验证。

## T0. Authority and Baseline

- 用户明确要求 PC 菜单一键发起、手机全屏输入双方约定的六位数字，满六位自动回传并关闭；PC 人工核对并可取消。
- C2 源码与必要文档；C0/V0 只读检查。未授权 Git 写入、编译/test/analyze/codegen、设备操作、版本/签名/发布；不监控历史 CI。
- Session recovery：test/fc1e930090095856c6354f4018f39053d213f963 clean，index 空、无并行任务；保留最新悬浮键盘。main 不变。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际起点以上述 HEAD 为准。
- Primary：openworld-master；领域 Android/Flutter/Network/Rust；Security 约束审查；Release 本轮无执行。
- 风险 medium；最高运行验收 V4，本轮授权最高 V0。STATE/WORK-20261201-001-r1；CE-20261201-T001-01。

## T1. Requirements

1. PC 普通 Android 远控会话新增“验证身份”菜单与“一键验证身份”“关闭身份验证”。
2. 手机应用内白色全屏页面：X、标题“验证身份”、副标题“请输入验证码，以验证身份。”、六格、底部数字键盘；应用标识及发送说明明确。
3. 只收双方约定的本次六位数字，保留前导零；自动发送、自动关闭；不校验支付/登录凭证、不自动授权/执行后续操作。
4. 一次只允许一个手机请求；owner+随机 id 隔离；双方可取消；超时/断线/权限撤销清理；结果只在发起 PC 内存暂留。
5. 手机后台启动遵守 Android 限制；无法弹出时 PC 提示打开手机 App；不绕过锁屏、不新增覆盖其他应用的窗口权限。

## T2. Impact Map

Dart toolbar/dialog → 既有 sessionGetCommon → 新 Rust identity_verification → Misc 新字段43 → 已认证 server dispatcher → 独立 JNI manager → Android Activity → 同一 owner 回执。独立于 ADB、账号、MediaProjection 与键盘输入。

Active/tracked：新增 Rust/Java/Dart 源码、Manifest、proto、入口及混淆配置；generated：protobuf 仅正式构建生成，不手改 FRB；external：正式 Android/PC 构建机及 OEM 行为未验证，无新依赖/服务器契约/存储。

## T3/T4. Design and Confirmation

- 原请求已精确授权上述功能，直接实施；不新增自动操作或权限升级。
- 专用 version=1、最大1KiB消息，随机 request ID，单请求120秒；未知字段由旧端忽略，PC 明确超时，不误报成功。
- Android 非 exported Activity，当前 Context+类引用定位；JNI GlobalRef 归进程，UI 状态归主线程；PC dialog 自有 timer，关闭即销毁验证码。
- 拒绝复用聊天/ADB字段、系统/支付密码 UI；手动核对不是可信物理身份认证。
- 新长期决定拟记 ADR-0031 / D-039。代码回滚可恢复本批文件；协议43不得复用，无数据迁移。

## T5. Change Record

15份产品源文件：新增 `src/identity_verification.rs`、3份 `identity/*.java`、PC `identity_verification_dialog.dart`；接入 `src/lib.rs`、`flutter_ffi.rs`、client/server dispatcher与断线/撤权、proto43、Android Manifest/proguard与MainService/FlutterActivity注册、PC toolbar。

完成专用有界协议、单设备lease/单UI消费、真实presented状态、当前Context组件定位、满六位/前导零/自动关闭、双方取消、120秒期限、只读/策略暂停拒绝和PC断线清码。无新依赖、FRB签名/生成文件、ADB或键盘算法改动；原最新悬浮键盘文件保持。CE-20261201-T001-02。

静态审查修正：后台尝试后1秒内用户打开App时，延迟到launching释放再重试，防止丢失resume；组件缺失明确unavailable；第二窗口不获取既有entry/id；JNI初始化失败只撤销匹配token，避免误伤后来的请求。

## T6. Verification Plan

V0 PASS：新Rust/Java/Dart词法括号配对；Manifest/XML与非exported声明；Misc全部字段编号唯一且43存在；JNI声明与注册/回调/keep、Dart相对import；已认证dispatcher/owner/id/同sender/大小/超时/终态与清理路径人工复查；git diff --check与新增文档本地链接。字段检查器最初以子串message切块，误截chat_message导致false negative；改为Misc真实边界后通过，非产品缺陷。V1—V4 NOT_RUN（本轮无执行授权）；V5 N/A。最高实际验证V0。

计划 IDV-01—08（见 TEST_MATRIX 待新增）、AND-01/05/08、FLT-02/04/05/07、NET 协议兼容与安全用例。

《编译验证需求》：正式 Linux Android 仓库根目录 `./build.sh 1`，正式 Windows PC 仓库根目录 `build.cmd`；确认正式环境依赖与工具链后执行，验证 proto43、JNI Release keep、Android Activity、PC dialog 及双端运行。仅记录需求，未执行。

## Security / Build Review

仅已认证普通可控会话可开始；收集页明确发送给协助者，不记录日志/配置/剪贴板；owner/id 防串会话与迟到回执，不当作系统认证。已有可信控制端仍可控制手机，人工比较不证明物理输入者。无依赖/版本/发布变动；运行、后台限制、改包和 OEM 待验证。

## T7/T8. Documentation and Handoff

已同步独立[领域合同](../AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)、03/04/06/10/02索引、[ADR-0031](../ADR/0031-session-identity-code.md)/D-039、TEST_MATRIX IDV-01—08、task/history/state/work/changelog/events；Baseline冻结、External Registry无新资产；入口/记忆补薄指针，规则/Skills无需变化。

本轮仅源码/V0交付：HEAD仍test/fc1e930、index空，改动留工作区；main/版本保持。未执行Git写入、build/test/analyze/codegen、设备操作、CI/发布/签名。后台弹出、横竖屏/大字、Release/JNI、真实改包、双PC和切网由正式配套PC/Android产物执行上述IDV矩阵后判定；旧构建不覆盖本批。STATE/WORK-20261201-001-r2，CE-01/02。恢复点为原HEAD与本任务文件清单，无持久化数据迁移。

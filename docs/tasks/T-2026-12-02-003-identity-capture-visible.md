# T-2026-12-02-003 — 验证页允许已有投屏显示

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（源码/V0，正式构建与设备待验）。

后续[T004交付](T-2026-12-02-004-identity-capture-build.md)：修复已提交推送test/fdd2ebb，2026-12-02 01:04:59 Asia/Tokyo单次Both/常规编译HTTP204；按要求不监控，最终unknown。下方未提交/编译为T003实施时点，不能代替设备验证。

## T0. Authority / Baseline

- 用户报告打开验证码页导致PC黑屏，明确要求移除该黑屏限制；C2仅本应用验证页窗口标志及必要C1文档，C0/V0检查。未授权本轮Git写入、编译/测试/analyze/codegen、设备、版本或发布；继续不监控旧CI。
- 起点test/0a92a66468721cb1758f0b67330128aacff59485，clean/index空、无活动任务；main/d081cb4保持。历史任务/构建不作为本批授权或验证证据。
- Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)。ADR-0031 / D-039；IDV-01/02/08/14；外部资产N/A—无新增。
- Primary：openworld-android-engineer；Security自审，无子代理。风险low；交付本轮源码/V0，真实显示需V2+V3。
- STATE/WORK-20261202-003-r1；CE-20261202-T003-01。无用户未提交改动或并行冲突；如出现范围外差异先保全并核对。

## T1. Requirements / Evidence

`IdentityVerificationActivity.onCreate`显式添加`FLAG_SECURE`，是本应用验证页阻止截图/非安全显示的源码证据；与用户反馈的打开即黑屏相符，尚无本批真机复现。依据[Android窗口标志文档](https://developer.android.com/reference/android/view/WindowManager.LayoutParams#FLAG_SECURE)。

验收：验证页不再主动禁止采集，普通/无障碍/ADB三种拉起共用该页；已有投屏可显示页面。六格仍为圆点，满6位只回传一次并关闭；取消、超时、owner/session与无落盘约束保持。不修改原采集状态、不重建MediaProjection或重新请求共享授权。OEM/现有投屏是否正常须设备核验。

## T2. Impact / Assets / Compatibility

Android active/tracked Activity窗口初始化为唯一产品变更；Rust/JNI、Flutter/Windows、网络字段43、API、Manifest、ADB服务与外部资产全部无变化。三种启动方式落到同一页；无需新PC协议或数据迁移，不改包名/组件定位。Security变化为本页可被截图/录屏，圆点遮盖不能阻止观察键盘点击位置；仍仅双方约定的应用验证码，非第三方凭据或强身份认证。

## T3/T4. Design / Confirmation / Rollback

按用户本轮明确请求移除本页`FLAG_SECURE`设置及唯一使用它的`WindowManager`导入。无需全局清标志、采集兜底或PC改动；旧逻辑会保留黑屏，故不选。保留non-exported、应用标识/发送说明、输入掩码与原请求生命周期。ADR-0031/D-039补充显示策略，无新ADR编号。

回滚仅恢复该导入及标志；无持久数据/迁移/不可逆操作。Git、构建、设备、依赖、签名、产物与生产操作均不在当前授权内。

## T5. Change Record

实际：1份Java只删除标志/导入两行；17/04/10领域合同、ADR/D-039、矩阵及全局记忆同步。生成文件、依赖、版本无变化；既有键盘、ADB、身份页输入/回传逻辑保全。无范围外产品发现；CE-01记录授权，CE-02记录完成证据。

## T6. Verification / Formal Request

V0 PASS：只读比较HEAD，Java全文严格等于原文减去两行，原掩码/满位提交/清理与其他方法逐字保持；identity Java范围无FLAG_SECURE；git diff --check、新增本地文档链接与最终路径范围复核通过。Git仅提示既有LF/CRLF转换警告，不是代码错误。V1 N/A—不为两行删除新增镜像测试；V2/V3 NOT_RUN—本轮无构建/设备授权；V4/V5 N/A—无协议/环境新增。

IDV-01/02/08回归输入与关闭；新增IDV-14验证三种启动方式下普通与ADB投屏可见、无新增黑屏、原共享不重启、不重授权。真机运行与源码检查分别记录。

《编译验证需求》：正式Linux构建机仓库根目录`./build.sh 1`；安装新Android包后用现有配套PC验证IDV-14及01/02/08，重点用户反馈的小米设备。PC源码无变化，本批不要求PC专属重编。仅记录需求，不执行、不监控；G2/G3未建立。

## Security / Release / Documentation

只调整应用自有窗口采集策略，不修改其他应用、锁屏、系统保护或远控授权。设备使用者可取消；六位输入仍临时内存、无日志/剪贴板/存储；会话隔离/短期请求与非exported边界保持。采集可见后不宣称本页防截图或验证码防旁观；人工核对不自动提权。

已同步17/04/10、ADR/D-039、TEST_MATRIX、State/Work/Changelog/Event/Task History/Project Memory。Baseline冻结；External Asset Registry、Build/Debug、入口/规则/Skills与其他领域reviewed-no-change—无资产/工具链/权限/命令链变更。旧T002编译仍仅HTTP204、最终unknown，不查询。

## T7/T8. Handoff

完成源码/V0与文档同步，STATE/WORK-20261202-003-r2 / CE-01/02 / D-039、ADR-0031一致；14文件（1Java+13Markdown）留在test/0a92a66工作区，index空。main/d081cb4与Rust/portable2.0.26、Flutter2.0.26+59保持，未提交/推送/编译/真机/监控。用户需安装包含本批修改的Android包后复核；已有配套PC无需本次源码改动。仅去掉本页主动禁止采集，不宣称已实测解决全部黑屏原因。

# T-2026-12-02-005 — 验证页精简说明与留白

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（源码/V0，正式显示待验）。

后续[T006交付](T-2026-12-02-006-identity-spacing-build.md)：布局调整已提交推送test/1d9c29f，2026-12-02 01:16:51 Asia/Tokyo单次Both/常规编译HTTP204；沿用不监控，最终unknown。下方未提交/编译为T005源码阶段观察，设备验收仍待执行。

## T0. Authority / Baseline

- 用户明确要求移除App验证页密码框下方三行文字，将副标题和密码框稍向下移动、保持美观。授权C2该页文案/布局及C1必要文档，C0/V0检查；未授权本轮Git、编译/测试/analyze/codegen、设备、版本或发布。旧CI继续不监控。
- 起点test/c93a098748131e33ddb6db2de58194349194af89，clean/index空，无活动任务；main/d081cb4保持。保全T003黑屏修复、三种拉起和输入/回传逻辑。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR-0031/D-039；IDV-01/02/06/14/15。Primary openworld-android-engineer，Security自审，无子代理；风险low，源码V0，正式显示需V2/V3。
- STATE/WORK-20261202-005-r1 / CE-20261202-T005-01；如发现范围外变更先保全核对。

## T1—T4. Requirements / Impact / Design / Confirmation

移除`IdentityVerificationActivity.buildPage`中密码框下方的整块`disclosure`（应用名、双方约定提示、发送说明三行），内容容器顶部padding从30dp改为54dp，副标题与六格整体下移24dp；两者之间32dp间距不变。标题/X、六格样式和底部数字键盘保持，中央内容仍在ScrollView中适配小屏/横屏/大字。

唯一产品文件为现有Java Activity；Flutter/PC、Rust/JNI、协议、Manifest、ADB服务和采集无变化。无新资产/依赖/生成文件/配置/数据迁移。用户本轮原请求已授权，无需重复确认；回滚仅恢复该文案块与padding/注释，Git回滚需单独授权。

页面不再显示应用名及发送说明，相关历史合同由本任务覆盖；验证码仍仅用于双方约定的应用内人工核对，原会话授权、非exported、取消/超时、无落盘与满6位回传保持，未增加第三方凭据读取或自动提权。D-039/ADR-0031补充当前显示事实。

## T5. Change Record

实际：Java移除三行说明TextView及其布局，顶部padding增加24dp，滚动区注释同步；17/04/10合同、ADR/D-039、矩阵和全局记忆同步。产品差异2增/8删，无范围外产品变化或版本变化。

## T6. Verification / Formal Request

V0 PASS：逐字对比HEAD，全文严格等于原文移除目标说明块并修改padding/注释；副标题到六格32dp、输入掩码/满位回传/取消清理及无FLAG_SECURE保持，git diff --check/新增本地文档链接和14文件范围复核通过。V1 N/A—不为纯文案/间距写镜像测试；V2/V3 NOT_RUN—本轮无编译/设备授权；V4/V5 N/A。无截图或真机视觉验证，不以旧HTTP204受理作为本批编译证据。

IDV-15覆盖三行移除、整体下移24dp、32dp内间距、窄屏/横屏/字体缩放下可滚动且X/键盘可用；关联IDV-01/02/06/14验证输入、关闭与投屏。

《编译验证需求》：正式Linux构建机仓库根目录`./build.sh 1`；安装新Android包后按IDV-15目测，现有PC可复核回传/投屏。本轮不执行、不监控；G2/G3未建立。

## T7. Documentation / Release

已同步17/04/10、ADR/D-039、TEST_MATRIX、State/Work/Changelog/Event/Task History/Project Memory。Baseline冻结；External Asset Registry、Build/Debug、入口/规则/Skills reviewed-no-change—无新增资产/工具链/权限/命令链；无签名/部署/发布。

## T8. Handoff

源码/V0完成，STATE/WORK-20261202-005-r2 / CE-01/02 / D-039、ADR-0031一致。14文件（1Java+13Markdown）保留test/c93a098工作区，index空；main/d081cb4、Rust/portable2.0.26、Flutter2.0.26+59保持。未提交/编译/设备/监控；旧fdd2ebb构建仍unknown且不含本批布局，安装后需IDV-15实际确认。

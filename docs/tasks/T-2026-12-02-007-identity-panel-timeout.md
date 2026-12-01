# T-2026-12-02-007 — PC验证说明精简与五分钟输入期限

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（源码/V0，正式计时运行待验）。

后续[T008交付](T-2026-12-02-008-identity-timeout-build.md)：PC说明/五分钟期限已提交推送test/f777f7e，2026-12-02 01:25:46 Asia/Tokyo单次Both/常规编译HTTP204；按要求不监控，最终unknown。下方未提交/编译为T007源码阶段观察，正式计时与真机仍待验。

## T0. Authority / Baseline

- 用户要求移除PC验证码数字框下方文字说明，将2分钟改为5分钟。C2授权PC UI及实现实际期限的共享Rust逻辑，C1必要文档，C0/V0；本轮未授权Git、编译/测试/analyze/codegen、设备、版本或发布。继续不监控旧CI。
- 起点test/16cf917ef0d23ea7d7be95719774a6178ab1f100，clean/index空，无活动任务；main/d081cb4保持。保全前期Android布局与无FLAG_SECURE、三种启动/隔离/回传。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；ADR-0031/D-039，IDV-01/02/05/16，外部资产N/A。Primary openworld-master，Flutter/Network/Rust/Android与Security自审，无子代理；风险medium（跨端时限），运行最高V4，本轮V0。
- STATE/WORK-20261202-007-r1 / CE-20261202-T007-01；出现范围外改动先保全核对。

## T1—T4. Requirements / Impact / Design / Confirmation

PC删除六格下的人工核对说明与结果清除说明，仅保留简短“5分钟内输入”；既有深色布局、状态提示、关闭入口和结果回传不变。共享`REQUEST_SECONDS`从120改300，同步约束PC等待/回复接收和Android lease/isActive/report；Java watchdog调用Rust同一期限，无第二份120秒定时器。

检查发现PC entry原从请求开始满300秒清除；直接把输入期改300会先清entry而无法报timeout，且临近期限提交的有效码几乎立即消失。将entry清理的`expires_at`与请求`since`分离：请求仍300秒，到期poll取消/timeout；未被UI处理的entry最多保留请求期+300秒供清理，32条上限保持；有效submitted到达时设置结果展示期限为收到后300秒。重复/迟到结果仍由pending/deadline/id/sender拒绝，不延长输入期限。

仅Dart panel和Rust实现两产品文件；Misc43/JSON v1/v2、FRB/JNI、Java/Kotlin、权限/网络策略及采集无改动。PC12秒无响应、Android10秒未显示和ADB8秒命令限时保持。新旧混装仍可通信，但旧端120秒限制有效；完整5分钟需Android/PC都更新。无需数据迁移、依赖或生成文件；回滚恢复两产品文件，Git回滚另授权。

用户原请求授权实际期限及说明调整，不重复确认。D-039/ADR-0031补充输入/结果计时合同；五分钟不用于自动授权或强身份认证。

## T5. Change Record

实际：Dart去长说明并改5分钟短提示；Rust请求300秒、Entry新增expires_at、请求since不变、submitted设置独立结果300秒；17/03/04/06/10、ADR/D-039、矩阵与全局记忆同步。产品仅这两文件，未改Java/JNI/protobuf/FRB/生成文件或版本。

## T6. Verification / Formal Request

V0 PASS：Dart与HEAD对比仅删除两段长说明/改短提示；Rust共享REQUEST_SECONDS=300、PC RESULT_SECONDS=300，Android dispatch/JNI模块全文与HEAD一致、使用同一新常量。未重置since，只有通过id/sender/pending/deadline/六位合法性检查的首次submitted更新expires_at；12秒无响应和32条上限保持。两产品词法配对、Dart相对import、git diff --check、新增本地链接和17文件范围核对通过。V1/V2/V3/V4 NOT_RUN，本轮无正式运行授权；V5 N/A。

边界源码推导：120<300仍接受；299秒有效submitted将expires_at设为接收时+300秒（约599秒），第300秒不会清掉该结果。无提交时第300秒entry未被600秒清理上限抢先移除，可进入timeout/cancel；>=300秒回执被请求deadline拒绝。重复submitted被非pending拒绝，不能续期；关闭/断线逻辑逐字保持。以上是静态推导，新增IDV-16及01/02/05须正式计时实测。

《编译验证需求》：正式Linux根目录`./build.sh 1`、Windows根目录`build.cmd`；双端更新后验证超过2分钟仍可输入、5分钟前有效回传、到期取消/手机关闭、收到结果后5分钟清除、混装短期限和断线清理。本轮不执行、不监控。

## Security / Release / Documentation

请求300秒有界，结果仍临时内存、仅发起session可读；首次有效submitted后最长保留300秒，关闭/断线优先清除；不落盘/日志，不引入可由peer指定的期限。abandoned entry最多600秒后由后续controller调用清除且有32条上限，手机watchdog不依赖PC poll。未授权/迟到回执不刷新任何期限。

已同步上述领域/ADR/Matrix与全局记忆；Baseline冻结，External Asset Registry/Build/Debug/入口/规则/Skills reviewed-no-change，无工具链/权限/资产/版本变化。旧1d9c29f编译最终unknown且不覆盖本批；G2/G3未建立，无发布。

## T7/T8. Handoff

完成源码/V0与文档同步，STATE/WORK-20261202-007-r2 / CE-01/02 / ADR-0031、D-039一致。17文件（2产品+15Markdown）保留test/16cf917工作区、index空；main/d081cb4与Rust/portable2.0.26、Flutter2.0.26+59保持。未提交/编译/设备/监控；完整5分钟需双端新构建，旧端混装仍可能2分钟结束。

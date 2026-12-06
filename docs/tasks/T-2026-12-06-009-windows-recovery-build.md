# T-2026-12-06-009：提交Windows启动及恢复修改并单端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（提交/编排受理，不含编译结果）。

## T0—T4. Authority / Baseline / Scope

用户明确要求“提交win分支的修改，并执行Windows单端编译，不监控”。本轮提交并推送T005—T008现有全部21文件，单次触发Build-Clients-BT.yml，ref=win、Platform=Windows、BuildMode=常规编译；受理后不查询runs/jobs/logs/artifacts，不重复编排，不取消构建。必要纯Markdown回执随本任务提交推送，不再次触发编译。main/test、版本及工作流保持，不部署/发布，不操作宿主SCM/注册表/进程或设备。

起点win/26a169e5cad858d87645bc2878e6933d383ac178，index空；21份已有修改（5产品/16 Markdown）来自[T005](T-2026-12-06-005-windows-launch-visibility.md)、[T006](T-2026-12-06-006-windows-service-only-startup.md)、[T007](T-2026-12-06-007-windows-startup-exit-review.md)、[T008](T-2026-12-06-008-windows-scm-recovery.md)。git ls-remote确认origin/win等于该HEAD，main/test仍c1cac5bcb3f343270cf99cbef3246afa429c61ea。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；实际输入以当前工作区为准。

Primary/Release为openworld-release-engineer；沿用前任务同一Codex的Rust/Flutter/Security源码复核，无agent。本批只做Git交付/编排，风险medium；产品运行风险及WIN-LAUNCH-01—03、WIN-SVC-01—21正式验收仍待验证。D-041/ADR-0033不新增决定，N/A — no decision delta；版本、依赖、生成桥及外部资产无新增。

## T5/T6. Execution / Verification

现有workflow仅workflow_dispatch、contents:read；Platform=Windows排除两个Android job，Windows使用windows-2022、Rust1.75.0和Flutter3.24.5，沿用临时测试签名与Actions测试产物，不发布Release。GET workflow元数据确认id394791509、path匹配且active。连接器无dispatch接口、宿主无gh；使用现有Git Credential Manager凭据在内存请求GitHub API，不输出或落盘凭据。

提交前V0核对已有差异、文件范围、相对链接及diff --check。产品内容：主动EXE启动主界面；清除重复Run登录项；退出窗口按显示名定位；两项可见服务标准SCM异常恢复30秒，正常停用/Disabled/卸载有效；自动恢复仅后台/托盘。未修改认证或隐藏进程。

22文件（5产品/17 Markdown，含本任务）经git diff --cached --check通过后，git commit退出码0，源码提交为[7d85fa9a3cc1156be43c326dedd52a652e09169d](https://github.com/adb-shell/A-Shell-You/commit/7d85fa9a3cc1156be43c326dedd52a652e09169d)。git push origin win退出码0；dispatch前git ls-remote核对远端win精确等于该提交，工作区clean。

2026-12-06 14:48:14 Asia/Tokyo，单次POST /repos/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml/dispatches，ref=win、Platform=Windows、BuildMode=常规编译，HTTP204受理，命令退出码0。[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml?query=branch%3Awin)。按用户要求不监控，未查询run/job/log/artifact，不重试/取消或二次触发。run ID、最终编译结果及产物/哈希/签名均unknown；受理不等于编译成功。

《编译验证需求》：GitHub Actions Build-Clients-BT.yml，win / Windows / 常规编译；本次已获编排授权，但用户明确不监控，因此只记录受理，V2最终结果及产物unknown，Windows运行矩阵NOT_RUN。旧T004构建不查询，不覆盖本批。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-009-r2 / CE-20261206-T009-02。已同步Task、STATE/WORK/CHANGELOG/HISTORY/MEMORY/EVENT、Windows/Build/Debug/Actions和TEST_MATRIX；后续回执提交只改Markdown，不改变产品树、不二次编排。保持win，main/test仍c1cac5b，版本与工作流保持；D-041/ADR/External Asset Registry无新增决定或资产。未操作宿主服务/注册表/进程或设备，Windows运行验收仍NOT_RUN。回退需另按明确范围执行正常恢复提交，不改写历史。

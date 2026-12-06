# T-2026-12-06-009：提交Windows启动及恢复修改并单端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；implementing/T5。

## T0—T4. Authority / Baseline / Scope

用户明确要求“提交win分支的修改，并执行Windows单端编译，不监控”。本轮提交并推送T005—T008现有全部21文件，单次触发Build-Clients-BT.yml，ref=win、Platform=Windows、BuildMode=常规编译；受理后不查询runs/jobs/logs/artifacts，不重复编排，不取消构建。必要纯Markdown回执随本任务提交推送，不再次触发编译。main/test、版本及工作流保持，不部署/发布，不操作宿主SCM/注册表/进程或设备。

起点win/26a169e5cad858d87645bc2878e6933d383ac178，index空；21份已有修改（5产品/16 Markdown）来自[T005](T-2026-12-06-005-windows-launch-visibility.md)、[T006](T-2026-12-06-006-windows-service-only-startup.md)、[T007](T-2026-12-06-007-windows-startup-exit-review.md)、[T008](T-2026-12-06-008-windows-scm-recovery.md)。git ls-remote确认origin/win等于该HEAD，main/test仍c1cac5bcb3f343270cf99cbef3246afa429c61ea。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；实际输入以当前工作区为准。

Primary/Release为openworld-release-engineer；沿用前任务同一Codex的Rust/Flutter/Security源码复核，无agent。本批只做Git交付/编排，风险medium；产品运行风险及WIN-LAUNCH-01—03、WIN-SVC-01—21正式验收仍待验证。D-041/ADR-0033不新增决定，N/A — no decision delta；版本、依赖、生成桥及外部资产无新增。

## T5/T6. Execution / Verification

现有workflow仅workflow_dispatch、contents:read；Platform=Windows排除两个Android job，Windows使用windows-2022、Rust1.75.0和Flutter3.24.5，沿用临时测试签名与Actions测试产物，不发布Release。GET workflow元数据确认id394791509、path匹配且active。连接器无dispatch接口、宿主无gh；使用现有Git Credential Manager凭据在内存请求GitHub API，不输出或落盘凭据。

提交前V0核对已有差异、文件范围、相对链接及diff --check。产品内容：主动EXE启动主界面；清除重复Run登录项；退出窗口按显示名定位；两项可见服务标准SCM异常恢复30秒，正常停用/Disabled/卸载有效；自动恢复仅后台/托盘。未修改认证或隐藏进程。先提交推送并核对远端SHA，再单次dispatch；具体提交与受理证据待补。

《编译验证需求》：GitHub Actions Build-Clients-BT.yml，win / Windows / 常规编译；本次已获编排授权，但用户明确不监控，因此只记录受理，V2最终结果及产物unknown，Windows运行矩阵NOT_RUN。旧T004构建不查询，不覆盖本批。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-009-r1 / CE-20261206-T009-01。完成后同步Task、STATE/WORK/CHANGELOG/HISTORY/MEMORY/EVENT、Windows/Build/Debug/Actions和TEST_MATRIX；回执只改Markdown，不二次编排。不更改D-041/ADR/External Asset Registry；失败保留已提交源码，如需回退另行按明确范围执行正常恢复提交，不改写历史。

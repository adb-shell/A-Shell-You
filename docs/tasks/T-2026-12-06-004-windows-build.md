# T-2026-12-06-004：提交win分支并触发Windows单端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；active/T5。

## T0—T4. Authority / Baseline / Scope

用户明确要求“提交win分支的修改，并执行Windows单端编译，不监控”。本轮提交T002/T003已有全部41文件，推送origin/win以使Actions获取源码，单次触发Build-Clients-BT.yml，ref=win、Platform=Windows、BuildMode=常规编译；受理后不查询runs/jobs/logs/artifacts、不重复编排、不取消构建。允许提交必要的纯Markdown回执，回执不再次触发编译。不合main/test，不改版本，不部署/发布或操作宿主服务/注册表/设备。

用户补充用于自己管理的服务器挂机与批量控制测试，并再次明确提交和编译。继续本任务时已核对win/c1cac5b及42个已暂存文件（含本任务），无额外未暂存修改。Security源码复核确认首次UAC、Windows可见托盘及SCM服务、卸载先发布Removed撤销再停止删除服务的路径仍在；本批未修改连接认证。上述为源码证据，服务生命周期和卸载效果仍待Windows运行验证。

起点win/c1cac5bcb3f343270cf99cbef3246afa429c61ea；本地main/test与远端main/test同SHA，远端win尚不存在。41文件来自[T002默认权限](T-2026-12-06-002-windows-default-full-access.md)及[T003便携服务/托盘/守护](T-2026-12-06-003-portable-windows-service.md)，index空，无额外用户改动。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；实际源码基点以c1cac5b为准。

Primary/Release：openworld-release-engineer，沿用前任务Rust/Flutter/Security同一Codex复核，不派生agent。提交/编排风险medium，产品运行风险沿用T003 high；本轮V0及V2编排受理，WIN-PERM-01—04、WIN-SVC-01—16的运行结果仍NOT_RUN。D-041/ADR-0033保持，N/A — no decision delta；无新增外部资产。

## T5/T6. Execution / Verification

已核对当前workflow仅workflow_dispatch入口，contents:read、无release/仓库写入；Windows选择排除两个Android job。Windows EXE使用windows-2022、Rust1.75.0、Flutter3.24.5，沿用已存在的临时测试签名和Actions测试产物，不使用生产签名。GitHub连接工具无workflow dispatch接口，本机gh不存在；使用现有Git Credential Manager凭据在内存中请求GitHub API，不输出凭据。

提交前git diff --check通过，原工作区41文件范围确认；先提交推送并核对远端win精确SHA，再单次POST工作流dispatch。只有HTTP受理回执可记为触发完成，不能记为编译成功。最终源码SHA/请求时间/响应待执行后填写。

《编译验证需求》：GitHub Actions的Build-Clients-BT.yml Windows/常规编译，源码ref=win。用户指定不监控，因此本任务停止于受理证据，正式构建结果与Windows运行验收均unknown/NOT_RUN；不查询结果或产物。

## T7/T8. Documentation / Handoff

STATE/WORK-20261206-004-r1 / CE-20261206-T004-01。执行后同步Task、STATE/WORK/CHANGELOG/HISTORY/MEMORY/EVENT、Windows/Build/Debug/Actions和TEST_MATRIX证据边界；纯Markdown回执不二次编排。工作区保持win；main/test/版本不变。

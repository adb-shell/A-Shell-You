# T-2026-12-01-002 — 身份验证码提交与双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-01 Asia/Tokyo；Status implementing / T5。

## T0. Authority / Baseline

- 用户当前要求“提交并编译，不监控”。结合本会话双端交付范围，执行T001精确stage/commit、push origin/test以及一次GitHub Actions Both/常规编译；推送为远端编译本批源码所需步骤。原工作流临时测试签名及Actions产物保持，不发布、不修改生产签名/版本，不合main。
- 起点test/fc1e930090095856c6354f4018f39053d213f963，本地与ls-remote一致；main/d081cb4b781303a53d4091771228c3984a14d09f保持。35份工作区文件均属本会话T001（15产品、20文档），index空，无并行任务。
- Primary openworld-release-engineer；原Android/Flutter/Network/Rust/Security源码V0沿用[T001](T-2026-12-01-001-identity-verification.md)，无子代理。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；沿用ADR-0031/D-039，无新决定/资产/依赖。
- 本次C3仅Git交付与一次编译编排，受理后不查run/jobs/logs/artifacts，不重试/取消。V2最终结果将保持unknown，IDV-01—08设备NOT_RUN。
- STATE/WORK-20261201-002-r1；CE-20261201-T002-01。

## T1/T2. Scope / Acceptance

提交T001的PC菜单/收集窗口、Android全屏六位码/独立JNI、Misc43与权限/会话隔离及清理；保留已有键盘/ADB，版本2.0.26 / 2.0.26+59不变。回执仅必要Markdown，不二次编排。

验收：精确范围commit → push并核对完整SHA → 单次Both/常规编译获受理 → 停止查询，不以受理冒充成功。

## T3/T4. Plan / Confirmation

用户原请求已授权本批交付，不再增加确认。工作流 `.github/workflows/Build-Clients-BT.yml` / id394791509，API只读核对path/state=active；输入Platform=Both、BuildMode=常规编译、ref=test。GitHub连接器无dispatch方法，使用现有Git凭据在内存调用GitHub REST，不输出/落盘凭据。

沿用Ubuntu22.04 Android arm64、Windows2022 x64、Rust1.75/Flutter3.24.5/NDK27等现有流程；仓库contents:read，无自动release或写回。workflow与构建配置不改，无本机构建或设备操作。恢复点为上述HEAD；不强推、不改历史，回滚另依用户指令。

## T5/T6. Execution / Evidence

待精确stage与提交；T001源码静态链路、字段/JNI/Manifest、词法和隐私检查已完成，本次再核对diff、范围和新文档链接。正式编译通过与产物不可在无监控要求下判定；只记录dispatch HTTP回执。V1/V3/V4 NOT_RUN、V5 N/A。

## T7/T8. Documentation / Handoff

触发后更新源码SHA、请求时间与HTTP状态，补T001/Build/Debug/Actions/TEST_MATRIX与STATE/WORK/History/Changelog/Event/Memory薄回执，纯Markdown提交推送，不重复构建。ADR/Baseline/External Registry reviewed-no-change。无生产发布/安装/版本变化。

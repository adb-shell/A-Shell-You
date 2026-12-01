# T-2026-12-01-002 — 身份验证码提交与双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-01 Asia/Tokyo；Status complete / T8（Git交付与编排请求受理）。

## T0. Authority / Baseline

- 用户当前要求“提交并编译，不监控”。结合本会话双端交付范围，执行T001精确stage/commit、push origin/test以及一次GitHub Actions Both/常规编译；推送为远端编译本批源码所需步骤。原工作流临时测试签名及Actions产物保持，不发布、不修改生产签名/版本，不合main。
- 起点test/fc1e930090095856c6354f4018f39053d213f963，本地与ls-remote一致；main/d081cb4b781303a53d4091771228c3984a14d09f保持。35份工作区文件均属本会话T001（15产品、20文档），index空，无并行任务。
- Primary openworld-release-engineer；原Android/Flutter/Network/Rust/Security源码V0沿用[T001](T-2026-12-01-001-identity-verification.md)，无子代理。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；沿用ADR-0031/D-039，无新决定/资产/依赖。
- 本次C3仅Git交付与一次编译编排，受理后不查run/jobs/logs/artifacts，不重试/取消。V2最终结果将保持unknown，IDV-01—08设备NOT_RUN。
- STATE/WORK-20261201-002-r2；CE-20261201-T002-01/02。

## T1/T2. Scope / Acceptance

提交T001的PC菜单/收集窗口、Android全屏六位码/独立JNI、Misc43与权限/会话隔离及清理；保留已有键盘/ADB，版本2.0.26 / 2.0.26+59不变。回执仅必要Markdown，不二次编排。

验收：精确范围commit → push并核对完整SHA → 单次Both/常规编译获受理 → 停止查询，不以受理冒充成功。

## T3/T4. Plan / Confirmation

用户原请求已授权本批交付，不再增加确认。工作流 `.github/workflows/Build-Clients-BT.yml` / id394791509，API只读核对path/state=active；输入Platform=Both、BuildMode=常规编译、ref=test。GitHub连接器无dispatch方法，使用现有Git凭据在内存调用GitHub REST，不输出/落盘凭据。

沿用Ubuntu22.04 Android arm64、Windows2022 x64、Rust1.75/Flutter3.24.5/NDK27等现有流程；仓库contents:read，无自动release或写回。workflow与构建配置不改，无本机构建或设备操作。恢复点为上述HEAD；不强推、不改历史，回滚另依用户指令。

## T5/T6. Execution / Evidence

36文件精确stage（35份T001文件+本任务），暂存集合逐项核对、git diff --check及37处新增本地链接通过；无额外产品修改。提交 **51c3269110d2e757357d4d504af965c0c04c6da3**，说明“增加应用身份验证码验证功能”，1085增/4删；push origin/test成功，ls-remote和触发前GitHub ref API完整SHA一致，工作区clean。

**2026-12-01 14:21:41 UTC / 23:21:41 Asia/Tokyo**，workflow394791509单次POST，ref=test、Platform=Both、BuildMode=常规编译，返回 **HTTP204 accepted**。无敏感信息的请求回执位于本地`.git/codex-builds/T-2026-12-01-002-dispatch.json`。

遵守不监控：受理后未查询run/jobs/logs/artifacts，未自动重试或取消。最终V2结果 **unknown**，没有已核实本次run ID/产物链接；[工作流入口](https://github.com/adb-shell/A-Shell-You/actions/workflows/Build-Clients-BT.yml)。HTTP204仅证明请求受理，旧构建不覆盖本批；V1/V3/V4 NOT_RUN、V5 N/A。

## T7/T8. Documentation / Handoff

已补T001/17合同/入口/Build/Debug/Actions/TEST_MATRIX及STATE/WORK/History/Changelog/Event/Memory至r2；纯Markdown回执提交推送，不重复构建，编译目标源码仍为51c3269。ADR决定/Baseline/External Registry/规则/Skills reviewed-no-change。主工作区保持test，main/d081cb4、版本/工作流保持；无生产发布、安装或本机编译。只关闭本轮Git交付与编排受理范围，最终编译和设备结果未知。

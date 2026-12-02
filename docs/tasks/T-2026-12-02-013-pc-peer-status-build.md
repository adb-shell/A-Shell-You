# T-2026-12-02-013：状态栏平台过滤提交与双端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；implementing / T5。

## T0. Authority / Baseline

- 当前用户明确“提交并编译，双端编译”，授权精确stage/commit、推送origin/test及单次既有Both/常规编译；本轮核对运行结果。main、版本、设备和生产发布均不在范围；历史授权不继承。
- 起点test/5c4da48d30c06ba348d0fe6fb44fae8ac1d5c597与远端test同SHA，main/de1fff5；11份T012成果（2Dart+9Markdown）、index空，无活动任务。原改动完整保全，无产品扩展。
- Primary openworld-release-engineer；Flutter实施/Security边界证据见[T012](T-2026-12-02-012-pc-peer-status.md)，同一Codex执行，无子代理。风险medium，目标V2；WIN-STATUS-01—03及关联FLT-02/07仍需V3。
- Baseline：[Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，OW-BL-2026-11-21-956ecf4-embedded-adb-worktree为历史锚点，当前源码以5c4da48为准。STATE/WORK-20261202-013-r1 / CE-20261202-T013-01；ADR/Decision：N/A — no decision delta。

## T1—T4. Scope / Impact / Plan / Confirmation

提交T012成果和必要交付记录，说明“按被控平台显示Android状态栏”；核对精确暂存范围、diff和新增链接后commit/push test。触发前核对完整HEAD与远端ref一致、工作区clean、workflow394791509 active/path正确，然后单次POST `.github/workflows/Build-Clients-BT.yml`，ref=test、Platform=Both、BuildMode=常规编译；响应不明不自动重复发送。

沿用现有workflow_dispatch与contents:read，Android Native/APK（arm64）及Windows EXE（x64）双端构建、现有缓存/临时测试签名/Actions产物。不改workflow、依赖、版本、协议、桥或main；不在本机product build，不安装运行设备、不发布。GitHub连接器无dispatch接口，本机gh不可用，使用既有Git认证在内存向GitHub REST请求，不输出/落盘凭据；运行与证据读取优先连接器。

恢复点5c4da48，回滚应正常新提交，不强推或重写历史。EXT-BUILD-004/EXT-CI-001沿用现有CI，无资产变化。源码UI平台过滤只影响Windows控制端，双端编译验证共享Dart兼容，不宣称Android功能变化。

## T5/T6. Execution / Verification

- V0：产品差异与git diff --check已复核；精确暂存、提交、链接结果待回填。
- V2：待单次Both编排及精确source SHA对应的最终结果。
- V1/V3/V4：NOT_RUN；V5：N/A。构建成功不替代设备显示、重连和多窗口验收。

## Security / Release / Documentation

仅既有GitHub origin/test与工作流，不涉及生产凭据/签名或部署；沿用临时测试产物，不声明生产发布。构建结果和产物来源核对后同步Task/State/Work/Changelog/History/Event及Build/Debug/Actions/模块合同/矩阵，纯Markdown回执补交，不再次编排。

## T7/T8. Handoff

待回填source commit、run、双端结果及下载证据。保留test、main/de1fff5和版本不变；ADR/Baseline/External Registry/规则/Skills无本轮变化，N/A — no decision delta。

# T-2026-12-07-006：服务器 IP 更新合 main 与双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-07 Asia/Tokyo；implementing/T5。

## T0—T4. Authority / Baseline / Plan

用户手动更新服务器IP，明确要求提交、合并推送main、同步test并回test工作，然后使用main提交一次双端编译。授权精确stage/commit/fetch/正常merge/push及现有Build-Clients-BT.yml单次workflow_dispatch；ref=main，Platform=Both，BuildMode=常规编译，沿用现有测试签名及Actions artifact。不发布Release、不部署生产、不改版本/工作流、不强推或删除文件。

Primary/Release openworld-release-engineer，同一Codex复核，无子agent。会话入口/规则/协议/Workflow/构建合同已核对；Baseline28 / OW-BL-2026-11-12-unified-config-main仅历史参考，实际起点client test/main/origin两支均34462eb。用户已有6文件修改：server_profiles.rs及5份说明，全部仅替换IP；API仓test/8d2d240干净，无本次改动。main既有工作树clean。保留原未跟踪清理日志，不读取内容/提交/删除，SHA256仍66904a6798240c574b063c28fc27eb96383923d36dfe94e965259ffe07b09f49。

方案：保留用户改动原文，精确提交6文件及必要回执；main工作树ff-only合入，test显式对齐main，atomic push两支，核对远端；从main单次触发Both/常规编译，按精确源码定位运行及结果。后续纯Markdown回执继续同步main/test，不二次dispatch。新服务器网络/TLS/API/ID/语音可用性不通过本次构建证明。

## T5. Change Record

用户手动更新ANDROID和PC_1四项地址，二者仍一致。ID/中继保持10056/10057，API保持HTTPS默认443，语音Token保持原HTTP/10053；PC_2、公钥和全部非IP源码字节保持。5份用户文档更新原样保留，包括历史任务中的地址替换；本任务记录其为用户当前操作，不反推历史部署事实。

用户源码SHA256：216315e4387a73a4c84c9566bcc403057760e6786fe09923216fcd8ce5f41d58。新增本任务及集中配置说明/记忆。API/API-WEB、HTTPS脚本、产品版本、锁文件、桥接和工作流不修改。

## T6. Verification / Build Request

V0：对比HEAD确认6文件仅IP替换，ANDROID/PC_1各四字段完整且一致，端口与HTTPS保持；main工作树clean，fetch后远端未前进。源码结构、字段解析和修改范围通过，不做服务器探测或客户端实机操作。

《编译验证需求》（用户已授权）
- 命令/入口：GitHub Actions Build-Clients-BT.yml，ref=main，Platform=Both，BuildMode=常规编译，单次dispatch。
- 环境：现有Ubuntu22.04 Android Native/APK与Windows2022 Windows EXE jobs；Rust1.75.0、Flutter3.24.5等以工作流为准。
- 执行目录：托管runner检出的本次main提交；本机不编译产品。
- 验证目标：Android arm64 APK、Windows EXE/ZIP及build-info对应新地址源码；核对run、job结果与可用产物证据。

连接器无dispatch能力、本机无gh；沿用Git Credential Manager既有授权在内存发起GitHub API请求，凭据不写文件或输出。单次受理结果先落无敏感值回执，避免重复触发。V2/产物结果待记录，Linux服务器/双端连接与账号/语音联调NOT_RUN。

## T7—T8. Handoff / Memory

STATE/WORK-20261207-006-r1 / CE-20261207-T006-01；本任务、State/Work/Event及配置说明先同步，结果回执补History/Changelog/Memory/构建说明。Decision/ADR/External Registry reviewed-no-change；只改变既有服务器值，无新产品决定/外部资产。最终保持test，main/test对齐，保全用户日志。

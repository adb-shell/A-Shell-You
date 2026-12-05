# T-2026-12-05-004：提交 HTTPS 配置并双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)。2026-12-05 Asia/Tokyo；active/T5。Requester/Product Owner 为用户，Codex 使用 openworld-release-engineer 实施与自审，无子 agent。Risk low；要求 V2 构建及 artifact/source 核验，生产 HTTPS、TPM 和设备 V3/V4 不在本轮验证范围。

## T0/T1 授权、基线与验收

用户明确要求“把这次 HTTPS 配置和修复提交推送到 test 分支，然后重新编译 Windows 和 Android，确保两个客户端都使用新的 API 地址”。本次授权精确暂存、提交、推送 test，执行现有 GitHub Actions Both/常规编译及结果、日志、产物核验；沿用工作流测试签名/测试下载产物，不发布生产版本。不改 main、版本、API/WEB 仓库、Docker Hub 或生产服务器，不操作实际设备及生产凭据。历史不监控任务不约束这次新构建。

起点 test/78b544581cc4f98a077e8115d3586eaa5b6364f1 与 origin/test 一致；main/origin/main 为 7f96e7447266beab49db4ad0e5f40dfff8ad3ee0。输入为 T003 的一个产品文件、八个已跟踪 Markdown 与一个新任务文件；index 空，无其他活动任务。完整保留用户三套 HTTPS 配置与 PC_2 占位地址。

历史 Baseline29：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree，见 [Baseline Index](../BASELINE/BASELINE_INDEX.md)；实际构建基于本轮提交。关联 ADR-0032/D-040，N/A — no decision delta。验证关联 AUTH-DEVICE-05 和服务器配置；现有 GitHub Actions 属已登记外部资产，无新资产。STATE/WORK-20261205-004-r1，CE-20261205-T004-01。

验收：远端 test 与源码提交一致；Android Native、Android APK、Windows job 成功且 head_sha 一致；核验 build-info 的 commit/run、产物摘要及编入客户端的 HTTPS 地址。Android 使用 ANDROID，Windows 默认 PC_1，PC_2 保留用户配置；不能把占位地址声明为可用服务。

## T2/T3 影响、设计与回滚

唯一产品增量为 libs/hbb_common/src/server_profiles.rs 三项 API 地址从 HTTP 内部端口改为 HTTPS 默认443。Config::get_option/get_options 优先读取所选集中配置，旧磁盘 api-server 不能覆盖新地址；Android selected_profile 固定 ANDROID，桌面默认 PC_1。ID/中继、语音地址、公钥、产品账号协议与版本保持。

Android 设备状态上报继续使用匿名 /api/heartbeat 和 /api/sysinfo；Windows 账号租约/设备密钥以 cfg(windows)/Platform.isWindows 限定。被控 Android 不因此占用账号在线会话名额。此次仅重新编译已有实现，不修改 Android 登录认证。

编译入口 .github/workflows/Build-Clients-BT.yml，ref=test，Platform=Both，BuildMode=常规编译；checkout 使用本次 run 的提交。Rust1.75.0、Flutter3.24.5，Windows windows-2022；Android ubuntu-22.04/NDK27.2.12479018/arm64。工作流仅上传测试产物，无 GitHub Release、仓库写入或生产签名。

回滚采用正常逆向提交；不回退用户其他工作、不 force-push。服务器证书有效性和上线部署由用户后续完成；本轮成功构建不等于已验证生产服务。

## T4/T5 执行

原请求已明确授权 Git 与双端构建，无新增产品决定。fetch 后本地/远端 test 为 0/0，main 保持；git diff --check 通过。T003 修复已完成，此次不额外修改产品逻辑。

## T6 验证与构建回执

待提交并执行 Both/常规编译。记录源码 SHA、run、jobs、build-info、下载与摘要；发生失败时按证据修复/重试，不能以受理代替构建成功。

## T7/T8 文档与交付

当前 active；完成后补交仅 Markdown 的构建回执，不因此二次编译。最终提供双端下载及 API 地址核验结果；实际设备、生产 HTTPS 与 PC_2 真实地址仍待验。

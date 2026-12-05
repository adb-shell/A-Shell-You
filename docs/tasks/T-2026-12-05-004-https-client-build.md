# T-2026-12-05-004：提交 HTTPS 配置并双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)。2026-12-05 Asia/Tokyo；complete/T8（test 提交与 V2 双端构建）。Requester/Product Owner 为用户，Codex 使用 openworld-release-engineer 实施与自审，无子 agent。Risk low；要求 V2 构建及 artifact/source 核验，生产 HTTPS、TPM 和设备 V3/V4 不在本轮验证范围。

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

源码与必要记录共11文件提交推送 test/214e91b08f8113901321f99863229f15dccd2d63，提交前后 diff --check 通过，提交后工作区 clean，live test SHA 一致；main 保持 7f96e74。2026-12-05 22:37:54 Asia/Tokyo 单次 Both/常规编译 HTTP204；[run47526048067](https://github.com/adb-shell/A-Shell-You/actions/runs/47526048067)，run_number35，最终 SUCCESS。

Android Native job145692719715、Windows job145692719969、Android APK job145695173720 全部 SUCCESS；全部 artifacts 的 head_branch=test、head_sha=214e91b08f8113901321f99863229f15dccd2d63。Windows/Android build-info 中 commit/run 与之匹配，Rust1.75.0、Flutter3.24.5；Android arm64/NDK27.2.12479018。

已下载并独立核验 Android native artifact15935397072，ZIP SHA256 `4643e1c18ece6bdb02aa7c452ca7bd83eb7c5bcd1314f1d7e94ac7eaffe0415c` 与 GitHub digest 一致。最终 APK 内 arm64-v8a/libopenworld.so 的 SHA256 为 `1eff16e2ae8b05d53cd73c4c125dd5eedf93546d90fb673be9fa901df69eb81b`，与 native job 输出一致；存在 ANDROID 的新 HTTPS 地址，旧 HTTP 内部端口地址不存在。

Windows ZIP 内 openworld.dll SHA256 `e9374edb5e97febb8c42595935e889270d35e5ba138b2af17498e607bbd85394` 与 CI signatures.json 一致，包含 PC_1 新 HTTPS 地址及保留的 PC_2 用户配置，旧 PC_1 HTTP 内部端口地址不存在。4项 Windows 签名记录均 Valid；Android apksigner 校验成功。沿用临时测试签名，不能作为生产受信任签名，也不证明可覆盖不同签名的既有 APK。

| 产物 | 下载 | SHA256 |
|---|---|---|
| Android arm64 APK | [artifact15935792088](https://github.com/adb-shell/A-Shell-You/actions/runs/47526048067/artifacts/15935792088) | b198a2c7ce34e09b2eb6086f97371457b608e552dbc2811f595bae13a3766c9b |
| Windows x64 EXE | [artifact15935533097](https://github.com/adb-shell/A-Shell-You/actions/runs/47526048067/artifacts/15935533097) | 1f68bde3d396282c4958d5df6d090cfb7cd001c6775f45e17fe918bcbe8abf44 |
| Windows x64 ZIP | [artifact15935727491](https://github.com/adb-shell/A-Shell-You/actions/runs/47526048067/artifacts/15935727491) | ea078bf43876d9026bcc5d55645ff29ab2daed87f65d77a409bfec72b10893db |

APK/Windows ZIP 已实际下载、计算摘要并检查库内容；EXE 摘要由 GitHub artifact digest 与 CI SHA256SUMS 交叉核验，未运行安装包。Android build-info artifact15935976186 的 ZIP 摘要 `238db00808ffc6daa9c2a6577dfd1235762a2c56afe9a6c7cd23c127241e9ad7`；Windows build-info artifact15935976536 的 ZIP 摘要 `ba46220dc5da3629611bf896b03fbf07a66189b0eccf26e01c2e2e3c361f142c`，均实际下载核验。最终安装包保留至2026-12-19。

### 同轮部署脚本问题

用户另提供服务器日志：正式 certbot 调用之前，本机 HTTP challenge 文件预检查返回404，触发恢复；恢复后的 nginx -t 成功不能证明 HTTPS 部署成功。原脚本 nginx -s reload 后立即 curl，缺少就绪等待；实际404也可能涉及站点匹配/目录权限，未经服务器实测不能认定唯一根因。

独立交付的 Downloads/OpenWorld-HTTPS/openworld-api-https.sh 升为 v4：HTTP challenge/HTTPS API 最多10次就绪检查，单次连接2秒/总4秒、间隔1秒；必须200，challenge 必须内容匹配，保留证书验证。持续失败保存阶段/状态/退出码/目录权限和脚本站点副本后回滚。Bash语法和10项隔离模拟（重载延迟、连接失败、错站点、持续404、错误内容、重定向、TLS错误、上游恢复等）通过；UTF-8/LF。脚本 SHA256 `3853a8f8e262bd95fd607907da0cd24a1c1c5e91faf46b72bc901d942b7735b4`，使用说明/摘要同步。脚本独立于仓库，未替用户连接或部署服务器；版本全覆盖/生产运行未验证。

## T7/T8 文档与交付

已完成源码提交推送、Both 构建和产物/API 地址核验，补交仅 Markdown 回执，不再次编译。同步配置/账号边界、Build/Debug/Actions、TEST_MATRIX 和全局记忆，STATE/WORK-20261205-004-r2 / CE-20261205-T004-02；Decision/ADR/正式资产基线无新增变化。main/版本、API/WEB 仓库与 Docker Hub 不操作。实际设备、生产 HTTPS 与 PC_2 真实地址仍待验；用户服务器后续诊断独立于已完成的客户端构建。

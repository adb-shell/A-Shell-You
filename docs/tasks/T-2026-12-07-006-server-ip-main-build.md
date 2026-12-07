# T-2026-12-07-006：服务器 IP 更新合 main 与双端编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；创建2026-12-07，完成2026-12-08 Asia/Tokyo；complete/T8。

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

连接器无dispatch能力、本机无gh；既有执行通过Git Credential Manager在内存请求GitHub API，凭据不写文件或输出。续接时先核对持久回执和远端运行，未再次dispatch。

源码提交[57b4178f5e482ec783033c234ee36db816b25f8d](https://github.com/adb-shell/A-Shell-You/commit/57b4178f5e482ec783033c234ee36db816b25f8d)已在main/test本地远端对齐；主工作区test、main工作树clean，仅保留原未跟踪清理日志。源码SHA256仍为上文值，比较前版本仅IP不同。2026-12-07 23:59:45 Asia/Tokyo单次ref=main、Platform=Both、BuildMode=常规编译获HTTP204，回执保存于.git/codex-builds/T-2026-12-07-006-dispatch.json。

2026-12-08通过连接器按精确源码/event定位[run47848533706](https://github.com/adb-shell/A-Shell-You/actions/runs/47848533706)，workflow394791509/run_number45。Android Native job146730778112和Windows EXE job146730778594已运行；继续跟进这一次构建，不重新触发。V2/产物最终待记录；Linux服务器、双端连接及账号/语音联调NOT_RUN。续接观察API-WEB有既有9文件删除，本任务不操作或提交该仓。

### 最终结果（2026-12-08）

run47848533706最终completed/success；Android Native 146730778112、Android APK 146734422853、Windows EXE 146730778594全部success。编译、测试签名、产物校验及上传成功，无二次dispatch/retry。所有产物metadata的head_branch=main、head_sha=57b4178，与单次构建回执相符。

两份build-info归档已下载到.git/codex-builds并验证SHA256；内部JSON源码/run/常规编译匹配，APK/EXE/ZIP清单摘要与GitHub artifact digest一致。Android APK内容清单含arm64-v8a下四项预期库，退役libadb.so未打包；Windows真实DLL设备密钥检查14项PASS，4项Authenticode签名状态Valid。未下载/运行最终APK/EXE/ZIP，不将构建信息核验描述为本机安装或二进制地址扫描。签名为现有临时测试签名，不是生产发布证书。

| Artifact | 下载 | SHA256 |
|---|---|---|
| Android arm64 APK | [openworld-android-aarch64.apk](https://github.com/adb-shell/A-Shell-You/actions/runs/47848533706/artifacts/16073461703) | 937ffca7847a1770a6a5cb9124c50e049298a33ec33497c331cbbf76d68d9095 |
| Windows便携EXE | [openworld-windows-x64.exe](https://github.com/adb-shell/A-Shell-You/actions/runs/47848533706/artifacts/16074635453) | 75a2c0eab13eefdc31fc78d5f8955b08a3b031faffb686a8ba46ecbad7845e82 |
| Windows完整ZIP | [openworld-windows-x64.zip](https://github.com/adb-shell/A-Shell-You/actions/runs/47848533706/artifacts/16072388986) | da21b5fcf9d835ee4998344ce3cfbea0c5e91d9852268f556ad22ef3e3993cc4 |
| Android构建信息 | [openworld-android-build-info-45-1](https://github.com/adb-shell/A-Shell-You/actions/runs/47848533706/artifacts/16074220679) | d81191c9e50ffcaab840863e8d7ccc17aae70cd13da2298963fbf6aa090fe4b9 |
| Windows构建信息 | [openworld-windows-build-info-45-1](https://github.com/adb-shell/A-Shell-You/actions/runs/47848533706/artifacts/16073394151) | 97ec5b940a6e1236c1e1eaef21106fb86850b539e8ed910cb11c8a0c36163515 |

正式产物保留14天。V0与V2/构建信息核验PASS；新服务器TLS/ID/中继/API/语音连通性、账号及双端实机仍NOT_RUN。服务器源码/数据库/部署不操作。

## T7—T8. Handoff / Memory

STATE/WORK-20261207-006-r3 / CE-20261207-T006-01/02/03；本任务、State/Work/Event/History/Changelog/Memory/入口、配置/构建/调试文档和TEST_MATRIX同步。最终仅Markdown回执提交到test，main快进合入后test显式对齐main，atomic推送两支；无二次构建。Decision/ADR/External Registry reviewed-no-change，无新产品决定/外部资产。主工作区保持test且main/test同步，保护用户日志和API-WEB既有删除；产品内容与成功构建57b4178完全一致，版本不变。

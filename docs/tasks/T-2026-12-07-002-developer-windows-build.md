# T-2026-12-07-002：开发者连接修复提交与 Windows 编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-07 Asia/Tokyo；complete/T8（test 提交与 Windows V2 构建通过，实机待验）。

## T0—T4. Authority / Baseline / Scope

用户要求提交并编译紧邻 T001 的 Windows 开发者连接认证修复。授权将当前24个源码/文档文件及本次必要回执提交推送 test，使用现有 Build-Clients-BT.yml 单次 Platform=Windows / BuildMode=常规编译并核对结果与源码；不合 main，不构建 Android/API，不改版本/工作流，不部署或使用生产凭据。沿用工作流现有临时测试签名及 Actions 下载产物，不发布 GitHub Release。

起点 test/e52e4a9cb3a8cb04abe9e567bbf20e60417c2104，与 origin/test 一致，index 空；全部24个修改归 T001，无其他活动任务。main 起点同 e52e4a9。Primary openworld-release-engineer，沿用 master/Rust/Flutter/API/Security 静态复核；无 agent。Baseline28 / OW-BL-2026-11-12-unified-config-main 只作历史参考，实际输入以 HEAD+T001 差异为准。D-035/D-040 无新决定；外部资产/依赖不变。

## T5—T6. Execution / Verification

已复核 T001 的8个产品文件：开发者进程查询与连接资格分层，普通账号严格租约/心跳/签名、密码摘要、远端认证和 relay-only 保留。V0 调用链、ABI、平台分支、文档引用、范围和 diff --check 通过，DEV-AUTH-01—06 实机未执行。

工作流仅 workflow_dispatch、contents:read；Windows 输入跳过 Android 两 job。windows-2022、Rust1.75.0、Flutter3.24.5；执行现有 provider 单测、Windows 编译、真实 DLL 设备密钥检查、打包及临时测试签名，上传 EXE/ZIP/build-info；不写仓库或创建 Release。连接器无 dispatch、宿主无 gh，Git Credential Manager 凭据仅在内存用于 GitHub API，不输出或保存。

源码已提交并推送 test：[d70d085f04613007e3912086bd8045e69e554911](https://github.com/adb-shell/A-Shell-You/commit/d70d085f04613007e3912086bd8045e69e554911)，25文件（8产品/17文档），git commit/push 退出码0；dispatch前本地/远端test一致且工作区clean。main仍e52e4a9。

2026-12-07 00:07:36 Asia/Tokyo，单次POST Build-Clients-BT.yml/dispatches，ref=test、Platform=Windows、BuildMode=常规编译，HTTP204。已定位 [run47664980922](https://github.com/adb-shell/A-Shell-You/actions/runs/47664980922)，workflow394791509 / run_number44；Windows EXE job146130788476 已in_progress（checkout），Android Native/APK均skipped。

查询期间GitHub连接器/API出现Transport、SSL EOF及TLS错误；通过github.com公开运行页面恢复查询，随后连接器也恢复。未关闭证书校验、未重复dispatch或取消构建。早期blocked回执50b3861只记当时查询故障；此处最终结果取代unknown，不改写历史。

最终run47664980922 completed/success，Windows EXE job146130788476 success，Android两job skipped。Windows客户端编译于00:18:36 Asia/Tokyo完成；provider选择检查、真实DLL密钥检查、Release测试签名、ZIP/便携EXE打包、临时证书清理及三个产物上传全部成功。

下载并核对build-info归档（SHA256 5ca33fee9278997f1ee1b1c6672ef5b5e527bca486361166d8b9f83d1c77ed45）；build-info.json与device-key-tests.json源码均为d70d085，run47664980922/attempt1，Rust1.75.0、Flutter3.24.5、LLVM15.0.6、常规编译。device-key-tests为PASS/14项，包含4进程并发创建、重启稳定、来源隔离、软件KSP、私钥导出拒绝、签名/篡改负例、HTTP与无效证明拒绝、pin损坏/更换/缺失不换钥。归档内文件哈希核对通过，EXE/ZIP清单哈希与GitHub artifact digest一致；签名沿用临时自签名Authenticode，仅测试用途。未在本机运行EXE或设备。

| Artifact | Download | SHA256 |
|---|---|---|
| Windows便携EXE | [openworld-windows-x64.exe](https://github.com/adb-shell/A-Shell-You/actions/runs/47664980922/artifacts/15995180288) | 7151c6b8323e8aa15fb38fdd0aa60e73420dd43b777d0b436281f291a631485f |
| Release ZIP | [openworld-windows-x64.zip](https://github.com/adb-shell/A-Shell-You/actions/runs/47664980922/artifacts/15994941231) | 3ef891593105e4d833d5943debfed67169c1b80da8174a474331fe2702eca232 |
| 构建信息 | [openworld-windows-build-info-44-1](https://github.com/adb-shell/A-Shell-You/actions/runs/47664980922/artifacts/15995010959) | 5ca33fee9278997f1ee1b1c6672ef5b5e527bca486361166d8b9f83d1c77ed45 |

V0范围/ABI/引用/diff通过，V2正式CI通过；构建信息与产物元数据来源/摘要已核对，未另行下载EXE/ZIP重算摘要。DEV-AUTH-01—06仍NOT_RUN，CI设备密钥检查不等于开发者连接/账号/多窗口实机通过，物理TPM迁移与生产账号API未测。产物保留14天。

## T7—T8. Documentation / Handoff

STATE/WORK-20261207-002-r3 / CE-20261207-T002-01/02/03。最终回执仅Markdown，随test提交推送，不再次编译；产品树与d70d085相同。保持test、main/e52e4a9及版本/API/WEB/生产不变。下一步为更新测试Windows并执行DEV-AUTH-01—06；不自动安装/运行或正式发布。回滚仅用户批准后的正常恢复提交，不重写历史或删数据。

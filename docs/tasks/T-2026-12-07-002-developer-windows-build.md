# T-2026-12-07-002：开发者连接修复提交与 Windows 编译

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-07 Asia/Tokyo；implementing/T5。

## T0—T4. Authority / Baseline / Scope

用户要求提交并编译紧邻 T001 的 Windows 开发者连接认证修复。授权将当前24个源码/文档文件及本次必要回执提交推送 test，使用现有 Build-Clients-BT.yml 单次 Platform=Windows / BuildMode=常规编译并核对结果与源码；不合 main，不构建 Android/API，不改版本/工作流，不部署或使用生产凭据。沿用工作流现有临时测试签名及 Actions 下载产物，不发布 GitHub Release。

起点 test/e52e4a9cb3a8cb04abe9e567bbf20e60417c2104，与 origin/test 一致，index 空；全部24个修改归 T001，无其他活动任务。main 起点同 e52e4a9。Primary openworld-release-engineer，沿用 master/Rust/Flutter/API/Security 静态复核；无 agent。Baseline28 / OW-BL-2026-11-12-unified-config-main 只作历史参考，实际输入以 HEAD+T001 差异为准。D-035/D-040 无新决定；外部资产/依赖不变。

## T5—T6. Execution / Verification

已复核 T001 的8个产品文件：开发者进程查询与连接资格分层，普通账号严格租约/心跳/签名、密码摘要、远端认证和 relay-only 保留。V0 调用链、ABI、平台分支、文档引用、范围和 diff --check 通过，DEV-AUTH-01—06 实机未执行。

工作流仅 workflow_dispatch、contents:read；Windows 输入跳过 Android 两 job。windows-2022、Rust1.75.0、Flutter3.24.5；执行现有 provider 单测、Windows 编译、真实 DLL 设备密钥检查、打包及临时测试签名，上传 EXE/ZIP/build-info；不写仓库或创建 Release。连接器无 dispatch、宿主无 gh，Git Credential Manager 凭据仅在内存用于 GitHub API，不输出或保存。

源码提交、dispatch、run、构建和产物结果待填；构建成功不证明远控/账号/多窗口实机通过。

## T7—T8. Documentation / Handoff

STATE/WORK-20261207-002-r1 / CE-20261207-T002-01。完成后补本任务、Build/Debug/矩阵及任务记忆回执，若补交 Markdown 则不再次触发构建。保持 test、main/版本/API/WEB/生产不变。DEV-AUTH运行与生产签名/发布不在当前编译验收范围。回滚仅用户批准后的正常恢复提交，不重写历史或删数据。

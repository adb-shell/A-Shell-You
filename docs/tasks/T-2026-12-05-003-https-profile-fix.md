# T-2026-12-05-003：修复服务器配置语法与 HTTPS 端口

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)。2026-12-05 Asia/Tokyo；complete/T8（源码/V0）；用户为 Requester/Product Owner，Codex 按 API 领域实施及自审，无子 agent。Risk low；要求 V0，不以静态检查替代构建或服务器验证。

## T0/T1 授权、基线与需求

用户明确要求修复刚审查出的两类错误：PC_2 的 name 字段后多余字符，以及 ANDROID/PC_1 的 HTTPS API 错带内部 HTTP 端口。C2 精确修改这三行及必要记录；不提交、推送、编译、部署或访问生产服务器，不修改版本/main。起点 test/78b544581cc4f98a077e8115d3586eaa5b6364f1，只有 server_profiles.rs 含用户四行改动，保留其 PC_2 API scheme 修改。CURRENT_WORK 无活动任务；源状态与记录一致，用户改动为本轮输入。

历史 Baseline29：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree，见 [Baseline Index](../BASELINE/BASELINE_INDEX.md)；实际实现基于上述 HEAD，不重写冻结基线。关联 ADR-0032/D-040；N/A — no decision delta。STATE/WORK-20261205-003-r1；事件 CE-20261205-T003-01。

## T2/T3 影响、设计与回滚

唯一产品文件 libs/hbb_common/src/server_profiles.rs；ANDROID/PC_1 改为 HTTPS 默认443，PC_2 删除多余 s 恢复 Rust 结构体语法。集中配置仍由 Config::server_profile()/get_option() 提供，ID/中继、语音、公钥、认证协议、存储和 FFI 保持原样。外部 API 及 Nginx 属现有资产；本轮只有地址常量调整，不证明外部已部署。

保留用户选择的 HTTPS scheme，不改回 HTTP；不猜测 PC_2 的真实服务器。既有 PC_2 占位地址及端口需另行配置，不能把本次修复声明为服务器2上线就绪。回滚只逆向本轮三行补丁，禁止回退用户其他编辑。正式发布仍需先验证对应证书/HTTPS，再重新编译客户端。

## T4/T5 实施记录

原请求“帮我修复这两处错误”已授权准确范围，无新产品决定，不重复确认。已删除 PC_2/name 尾部 s；去掉 ANDROID/PC_1/api_server 的内部端口。其他平台运行逻辑与部署脚本不变。

收尾复查发现 PC_2/api_server 也已被进一步编辑为 HTTPS 默认端口；该变化不在本轮三行补丁中，按现状保留。已重新检查最新文件的 Rust 语法与完整差异，确认解析通过且验证不写文件；PC_2 的真实服务器地址仍未配置。本轮新增本地文档链接检查通过。

## T6 验证与编译需求

Rust1.75 rustfmt --emit stdout --config skip_children=true 仅解析、不写文件，通过；git diff --check 与相对 HEAD 的精确内容断言通过，确认只包含用户保留的三项 HTTPS scheme 变化和本次修正的两个默认端口，语法字符错误已消除。关联 AUTH-DEVICE-05 的前置地址配置；真实认证/TPM/HTTPS端点 NOT_RUN。V2 Windows 正式编译入口 Build-Clients-BT.yml / test / Windows / 常规编译，本次不触发；旧 f4ae8cd 的成功构建不覆盖本轮改动。

## T7/T8 文档与交付

已同步当前服务器配置/认证部署边界、STATE/WORK、Change Event、AI Changelog、Task History、Project Memory；Decision/External Asset Registry 评估为无新增决定/资产，无需修改历史条目。源码与文档留在 test 工作区；未提交/推送/编译/部署，main、版本和用户 PC_2 编辑保持。实际 HTTPS 连通性、PC_2 真实地址与重新编译仍是后续上线条件。

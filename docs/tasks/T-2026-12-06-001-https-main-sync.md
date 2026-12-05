# T-2026-12-06-001：HTTPS 脚本入库、客户端与 API 合入 main 并同步 test

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete / T8（Git 合并同步；无新构建部署）。

## T0. Authority / Baseline

- 用户明确“将这两个仓库都提交到main，test同步，然后提交”。范围为 A-Shell-You 与 A-Shell-You-API：精确暂存脚本及必要回执、正常合并、同步并推送 main/test。API-WEB 不在本次范围。
- 客户端起点 test/b7aafb9ca3ea15d01bac18490f7fb82bd6e8b149、main/7f96e7447266beab49db4ad0e5f40dfff8ad3ee0；各自与远端一致，test 领先 10 个提交。唯一未跟踪项 scripts/openworld-api-https.sh；main 已有工作区 clean。
- API 起点 test/4a6abac856b3e21a1b6c526d72111979d6ac8cfe、main/e3ee25a8b630e2146e4cc8401ea9ddcb201f64e4；各自与远端一致，main/test 分叉 1/2。scripts/OpenWorld-HTTPS/ 有脚本、使用说明与 SHA256SUMS.txt；此前 11 个未暂存删除保留，不纳入提交。
- Session recovery：T006 complete/T8，无当前活动任务；新增脚本与用户移动路径是可解释 drift。STATE/WORK-20261206-001-r1 / CE-20261206-T001-01。
- Primary / reviewer：openworld-release-engineer，由同一 Codex 执行及复核，无 sub-agent。Risk medium；最高验证 V0（Git、源码树、路径、摘要）。历史 Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree，见 [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；实际输入以上述 SHA 为准。
- 关联 ADR-0032 / D-040、TEST_MATRIX UCM-01（Git/树一致性方法）；本次没有新的产品决定或设备验证。

## T1—T4. Requirements / Impact / Design / Confirmation

验收：两个仓库本地及远端 main/test 各自同 SHA，主工作区保留 test；脚本保持用户指定布局；所有原有提交历史和 API 未提交删除保全。产品代码以已构建的当前 test 为整合目标，保留免激活码自动绑定、无 TPM 兼容、设备证明、认证心跳和配额。

客户端使用已有 main 工作区快进；API 使用独立 main 工作区普通合并，逐项处理旧并发修复与新版设备认证的重叠。禁止 reset、强推、丢弃历史；若远端移动，重新核对。每个仓库原子推送 main/test；GitHub 不支持跨仓库单一原子事务，分仓记录结果。

仅 Git 交付；不运行部署脚本、不编译、不改版本、不发布镜像、不操作服务器、数据库、凭据或设备。已核对客户端 workflow 仅手动；API workflow 为手动或 tag 触发，分支推送不会启动这些构建。

恢复点为上述四个起点提交；必要回滚应另行普通 revert，不能重写历史。API 主工作区的 11 个删除用初始路径集合复核，隔离 main 合并避免触碰。

## T5. Change Record

- 客户端新增 scripts/openworld-api-https.sh；API 新增 scripts/OpenWorld-HTTPS/ 三个文件。
- 两份脚本字节相同，SHA256：9056cca0890824108ec014c109091edb974042672986a5babc5c96f7426dc4d9；API 校验清单相符。脚本仍为 v5，未修改部署行为。
- API merge-tree 预检报告 7 个重叠文件：cmd/apimain.go、http/controller/api/ouath.go、http/middleware/rustauth.go、model/userToken.go、service/user.go、service/user_device.go、service/user_device_test.go。逐项对比后采用已验证 test 实现：原 schema/session_kind 迁移、事务账号锁、解绑撤销、配额和测试均保留，新增设备证明与心跳规则替代旧认证入口；cmd/session_migration_test.go、lib/jwt/jwt.go、service/peer.go 与旧 main 完全相同。
- API 脚本提交 5cfd381；普通合并 adabaac 的双亲是 e3ee25a 与 5cfd381，合并树与 test 逐文件相同。随后 413e3b3 仅补 .gitattributes 中 scripts/OpenWorld-HTTPS/* text eol=lf，防止 Windows 检出改坏脚本换行。产品树与已验证 API4a6abac 完全一致；API main/test 已原子推送，远端同 413e3b309a0f1da41f31838f6b21d0e68fd236fb，11 个既有删除仍在原 test 工作区。
- 必要文档记录本次 Git 交付和脚本新位置；无依赖、版本、生成物变化。

## T6. Verification

| 检查 | 级别 | 状态 / 证据 |
|---|---|---|
| 起点 SHA、远端一致、dirty scope、workflow 触发条件 | V0 | PASS |
| 脚本两份 SHA256 与现有清单一致 | V0 | PASS |
| 合并历史、源码树、脚本内容、diff、冲突标记 | V0 | PASS；脚本 Bash -n / LF / SHA256 PASS；客户端除脚本及回执外与 b7aafb9 相同，API 除脚本及属性外与 4a6abac 相同 |
| 两仓四分支远端 SHA、ahead/behind 与未提交删除保全 | V0 | PASS；首轮客户端 main/test=98ff421，API main/test=413e3b3，各自远端一致；11 个既有删除保全 |
| build/test/device/deploy | V1—V5 | NOT_RUN：本次仅 Git 同步；原 T006 构建证据不升级为本次新构建 |

## T7. Documentation / Security / Release

- 同步 Task、Project State、Current Work、AI Changelog、Change Events、Task History、Project Memory；认证合同登记脚本路径。
- Decision Log / ADR：reviewed-no-change，N/A — no decision delta。
- Baseline / TEST_MATRIX / External Asset Registry：reviewed-no-change；不新增环境/资产，不改变冻结历史；使用既有 UCM-01 检查方法。
- 不将未提交删除纳入 main；不执行脚本中的生产动作。原脚本现有公网探测/ACME 行为不变，不能据此宣称所有 Nginx 版本实测通过。

## T8. Handoff

客户端脚本及初始回执提交 98ff421a86e9a7886399c19f31b62b6a66bf755b，main 从 7f96e74 快进到该提交；main/test 已原子推送且 live remote 两支同 SHA。API 普通合并及 LF 属性提交后，两支已原子推送至 413e3b309a0f1da41f31838f6b21d0e68fd236fb；两个起点均为最终 main 的祖先。

本批仅 Markdown 补交完成回执，客户端 main/test 继续快进对齐并原子推送；最终 SHA、远端与 dirty state 核验保存在主工作区 .git/codex-merges/T-2026-12-06-001-receipt.json。STATE/WORK-20261206-001-r2 / CE-20261206-T001-01/02；活动任务 0，主工作区均在 test。客户端和两处 main 工作区 clean，API test 仅保留原 11 个删除；WEB 未操作。

无新 build/test/analyze/codegen、生产部署、镜像发布、版本或签名变更；T006 已有构建证据仍对应原构建 SHA，不能称为本次重新构建。ADR/Decision/External Registry 无新增决定或资产。后续新构建/部署按用户新请求执行。

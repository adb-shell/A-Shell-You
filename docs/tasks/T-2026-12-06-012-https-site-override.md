# T-2026-12-06-012：API HTTPS 站点冲突确认与覆盖

2026-12-06交付续记：用户在[T014](T-2026-12-06-014-win-main-test-sync.md)明确当前客户端仓库HTTPS修改一并提交，已随44462cc同步main/test/win。API仓库本次未操作；以下未提交描述为T012结束时点，不代表客户端当前Git状态。

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete / T8（源码及离线回归；未部署）。

## T0—T4. Authority / Requirements / Impact / Design

- 用户要求 IP 和域名模式遇到站点占用时显示具体原因及菜单：1 清理并覆盖继续，2 停止。后续明确客户端保留 win、API 在 test 修改；不提交、不推送、不编译客户端/API、不操作生产服务器。
- 用户追加“运行日志在脚本所在目录”：每次 root 部署创建独立 600 权限日志，时间戳加随机后缀；tee 同步终端 stdout/stderr，记录确认结果、阶段、退出状态和回滚，正常退出/TERM 都等待日志写完。
- 起点 client win/e2e1590440a6f9ec561b22888785e9ccef363eb4、API test/413e3b309a0f1da41f31838f6b21d0e68fd236fb，均 clean。main/test 及现有 Windows 产品改动保持；T011 已完成、不查询旧构建。
- Primary openworld-release-engineer，security reviewer openworld-security-engineer，同一 Codex 执行，无 sub-agent。Risk medium/high：管理员脚本会改现有 Nginx 站点，需显式选择、完整备份、最小修改、失败恢复。
- Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree，仅作历史关联；实际脚本起点 v5 SHA256 9056cca0890824108ec014c109091edb974042672986a5babc5c96f7426dc4d9。STATE/WORK-20261206-012-r1 / CE-20261206-T012-01。
- 方案：解析有效 Nginx 配置，定位当前 IP/域名的精确 server_name；多域名共用 server 块时仅移除目标名字，独占时停用该 server 块。不同域名的 HTTPS 保留；IP 模式如需接管 443 默认入口，明确列出并取消旧 default_server 标志，保留其命名站点。特殊路径/共享片段/无法安全识别的结构不盲改。
- 选择 1 前不修改既有站点；备份配置和恢复清单后才写入。失败恢复冲突配置及原脚本站点，再 nginx -t/reload。保留网站文件、证书、宝塔站点记录、Docker、数据库、ID/中继及语音服务；非 Nginx 进程占端口不自动终止。
- 同步客户端脚本、API 副本/说明/摘要；增加离线解析/备份/覆盖/恢复/菜单回归。只用临时目录与合成配置，不请求证书、不启动服务、不执行部署。
- ADR/Decision：N/A — 无账号、协议或长期产品决定变更；External Asset EXT-OPS-001 的生产验证状态保持。

## T5. Change Record

已完成 v6。单文件脚本仍可独立上传运行；客户端 scripts/openworld-api-https.sh 与 API scripts/OpenWorld-HTTPS/openworld-api-https.sh 逐字节一致，SHA256：c5ead6f75a6d81114009d7c666854e5842804eb156335aec4b32152f120e4de5。API 说明及 SHA256SUMS.txt 已同步，两仓 .gitignore 仅新增运行日志规则。

冲突检测不再把所有 443 站点视为冲突；保留无关域名、通配/正则名称与其他端口。覆盖仅限明确确认的普通 vhost .conf：备份所有待改文件并写 manifest 后再修改，保存原权限/owner 和摘要；中途失败可逐文件恢复。回滚发现外部并行改动时不覆盖现场、不 reload，保留备份并明确提示。脚本保留原网站文件、证书及宝塔站点记录，不杀占端口的非 Nginx 进程。

日志格式 openworld-api-https-YYYYMMDD-HHMMSS-XXXXXX.log，位置由脚本路径决定，与执行时 cwd 无关。启动前 root/Linux 检查及 --help 不生成日志；脚本目录不可写则停止。tee 不随 INT/TERM 提前退出，保证回滚日志可写；断电/kill -9 无法保证退出回调。

## T6. Verification

V0 Bash 主脚本/生成续签体/嵌入 Python 语法、diff/链接/哈希通过；python scripts/ci/test_https_site_conflicts.py 的 29 项隔离用例全部 PASS。覆盖 IP/域名同名、多 server/多别名、其他 443 共存、默认入口、停止/空输入/EOF、备份完整性、修改漂移、部分写失败及真实 cleanup 顺序、TERM 回滚、路径边界、配置片段、日志唯一性/路径/stdout+stderr/结束状态。只使用已验证临时目录和合成配置；systemctl/nginx 外部动作均替换为桩，没有连接生产或申请证书。

TEST_MATRIX：HTTPS-SITE-01—06。实际 Linux 宝塔/Nginx/ACME 验证 NOT_RUN，不承诺所有版本及模块配置；已有具体网卡共享监听、混合其他端口、主配置或共享 include 等情形明确要求人工适配，不提供跳过保护选项。官方语义核对：[默认服务器](https://nginx.org/en/docs/http/request_processing.html)、[精确名称优先](https://nginx.org/en/docs/http/server_names.html)。

## T7—T8. Documentation / Handoff

已同步任务、全局状态/工作/事件/历史/记忆、认证部署合同、Debug、TEST_MATRIX 与 API 包说明/校验。STATE/WORK-20261206-012-r2 / CE-20261206-T012-01/02，活动任务 0。Decision Log / ADR / External Asset Registry：reviewed-no-change，无新增产品决定，实际服务器仍 external/unverified。

源码留 client win/e2e1590 与 API test/413e3b3 工作区，index 均空；main/test 的提交指针、Windows 源码、版本、构建配置、语音脚本保持。未提交/推送、未编译产品、未监控旧 CI、未部署；没有现场服务器可用性声明。

# T-2026-12-07-004：HTTPS 清除并恢复菜单

依据 [TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-07 Asia/Tokyo；complete/T8（源码/隔离验证，真实部署待验）。

## T0—T4. Authority / Requirements / Design

用户要求 HTTPS 主菜单增加3清除并恢复，随后选择IP版/域名版，将脚本部署恢复到部署前。授权修改两仓同源脚本和必要说明/校验/隔离验证；不执行服务器部署/清除，不改API/客户端业务、不提交推送或编译产品。

起点client test/e88f26c、API test/5bcd407，tracked/index均干净；client有既有未跟踪清理日志，原样保护。脚本v6两份SHA256为c5ead6f75a6d81114009d7c666854e5842804eb156335aec4b32152f120e4de5。Baseline28 / OW-BL-2026-11-12-unified-config-main仅历史参考，实际基点以上述源码为准。Primary Release，Security静态审查，同一Codex，无agent。无活动任务，无新增账号/协议/长期产品决定。

现有全局SITE/renew/service/timer仅维护一个当前入口；重复部署会累积证书及备份。清除需恢复最早完整基线及历次冲突文件，不能只退回上一版脚本站点。方案：菜单3无需DNS/API/Docker/ACME可用，选择当前IP/域名类型，读取本机记录，预览并二次确认；锁住部署/续签后备份完整现场至脚本目录的受限恢复目录。恢复旧站点、停止移除专属续签、验证Nginx及无残留引用后，移除专属BASE/WEBROOT。失败恢复清除前状态，外部并发修改/缺失备份/危险路径则拒绝覆盖。

v7部署记录每次before/after摘要及结果；旧v4—v6依据备份链及owner标记识别，无完整起点不宣称完整恢复。覆盖过的外部站点只在当前摘要匹配部署后/原始状态时恢复；同一全局部署的历史IP/域名证书一并清除。保留脚本本体、运行日志、恢复保险副本、共享Docker镜像及系统journal；API数据库、ID/中继、语音、Nginx/Docker软件和其他站点不清理。

## T5. Change Record

已实现 scripts/openworld-api-https.sh v7；API scripts/OpenWorld-HTTPS 同源副本、使用说明和 SHA256SUMS 同步。新 test_https_restore.py，原冲突测试追加 STAMP 临时路径隔离；两仓 gitignore 只新增本脚本保险目录排除，防止私钥误提交，不忽略用户原有清理日志。单文件独立运行，Python仍是原有依赖。

菜单3 → IP/域名子菜单 → 核对原站点/专用目录清单 → 输入1确认。清除分支先于DNS/API/Docker/ACME检查；类型必须匹配本机当前入口。部署记录为每次备份下 deployment.json（before/after/状态），原flat/conflicts备份保持兼容。恢复最早完整基线和历次冲突链；文件SHA/权限/所有权和可用平台xattr校验，路径限定宝塔vhost及固定续签文件。拒绝未知证书、外部链接/挂载/硬链接、自定义unit来源/drop-in、缺失/损坏备份或并行编辑。v7未完成且未回滚的记录不允许冒充成功基线；旧版无完整after摘要时明确提示。

确认后将全现场复制至脚本目录 openworld-api-https-restore-时间-随机值/（700），随后停止/禁用专属续签，恢复原站点、移除脚本service/timer及其持久时间戳。Nginx -t/-T 与专用路径引用检查通过并reload后，移除BASE/WEBROOT；失败从保险副本恢复配置/目录/定时器状态，遇到外部编辑拒绝覆盖并提示人工恢复。保留运行日志/保险副本/共享镜像/journal/运行锁；断电/kill -9无法自动回滚。脚本HTTPS入口清除后客户端需使用另一有效HTTPS入口；API数据及ID/中继/语音不改。

两份脚本LF字节一致，SHA256：`4a41e675398428556e0abe20eacfc90601aa741dfee000f4aff53277548d3117`。脚本与说明仍未提交，main/test HEAD 未改变。

## T6. Verification

验证环境：Windows，本机Python3.15和Git Bash；仅系统临时目录合成文件、模拟systemctl/nginx/flock，无真实部署/清除、容器/网络/证书操作。

- `bash -n scripts/openworld-api-https.sh`：PASS。
- `python scripts/ci/test_https_site_conflicts.py`：29/29 PASS，原覆盖/回滚/日志行为保持。
- `python scripts/ci/test_https_restore.py`：29/29 PASS。覆盖IP/域名与类型切换、旧v4/v6备份、嵌套vhost、重复清除、缺失/损坏备份、原站点/管理文件/确认后漂移、未知资源/其他证书/越界/链接/挂载保护、证书引用阻止清除、部分apply/purge失败、丢失owner后的回滚、保险副本损坏、Certbot相对链接恢复、真实shell函数接线及Nginx失败退出回滚日志、菜单空值/停止/EOF/非交互。
- 初轮相对链接读回失败源于Windows测试夹具使用POSIX分隔符创建的链接本身无效；夹具改用平台分隔符后原内容/恢复内容一致，不改变Linux脚本算法。
- `git diff --check`、副本/校验清单/LF、修改范围、分支及用户日志SHA：PASS。用户日志仍为 `66904a6798240c574b063c28fc27eb96383923d36dfe94e965259ffe07b09f49`。
- Linux宝塔/Nginx实机、真实systemd/ACME、POSIX uid/gid/ACL/xattr实机恢复与断电恢复：NOT_RUN；离线模拟不等于生产验收，也不承诺覆盖所有历史脚本/手动改过的备份。

## T7—T8. Documentation / Handoff

STATE/WORK-20261207-004-r2 / CE-20261207-T004-01/02；任务历史、Changelog、Event、State、Current Work、Memory、API/Debug文档与TEST_MATRIX同步。Decision/ADR/External Registry reviewed-no-change，无新产品决定或外部资产。两仓保持test且未提交；用户日志原样，main及版本保持；未操作API/WEB业务、服务器、Git提交推送或产品编译。源码完成不等于已在服务器卸载或恢复成功。

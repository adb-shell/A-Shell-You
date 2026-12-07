# OpenWorld Project Memory

2026-12-08 T006：服务器IP更新已提交57b4178、合main并同步test推送，main单次双端run47848533706 SUCCESS；APK/EXE/ZIP及构建信息来源/摘要通过，Windows密钥14项PASS。仅Markdown回执继续同步，主工作区保留test；API及生产未动，WEB既有删除和用户日志保持。测试签名/服务器实机待验边界见[任务](../docs/tasks/T-2026-12-07-006-server-ip-main-build.md)。

2026-12-07 T005：HTTPS v7两份脚本已提交并合main推送，源码client/d83cf51、API/8d2d240；main/test各自对齐，最终client仅补Markdown回执继续同步。两个主工作区停在test，API工作区clean，client只保留原未跟踪清理日志；58项隔离检查不代表Linux实机验收，无部署/编译/监控。[交付回执](../docs/tasks/T-2026-12-07-005-https-main-sync.md)。

2026-12-07 T004：两仓test工作区的HTTPS脚本已到v7，菜单3清除并恢复→IP/域名→清单确认。清除需完整原始备份；恢复最初站点、撤销专属续签/证书/验证目录并保留脚本旁保险副本和日志。58项隔离检查PASS，不替代Linux实机；未提交/部署/编译，client用户清理日志继续保护。[任务与边界](../docs/tasks/T-2026-12-07-004-https-remove-restore.md)。

2026-12-07 T003：本次Windows开发者连接修复和构建回执已完整合main并同步推送test，两支保持一致；产品对应Windows成功构建d70d085/run47664980922，未二次编译/监控。主工作区保持test且显式对齐main，用户新增清理日志保留未跟踪，不提交删除；等待下一任务。[合并回执](../docs/tasks/T-2026-12-07-003-developer-main-sync.md)。

2026-12-07 T002最终：开发者连接认证修复源码test/d70d085，Windows run47664980922 SUCCESS；14项真实DLL密钥检查PASS，EXE/ZIP/build-info上传与来源/摘要核对完成。早期查询网络故障已恢复，不能继续沿用unknown；临时测试签名，DEV-AUTH实机仍待验。回执仅Markdown，不二次编译，保持test/main与版本/部署边界。[任务/产物](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T002：T001开发者连接修复源码d70d085已推送test，Windows常规编译run47664980922已启动。监控通道TLS/网络失败，最终结果/产物unknown，不能引用旧CI为本批成功；网络恢复后续查该run，不重复编排。保持test/main原值与版本，API/WEB未操作。[任务](../docs/tasks/T-2026-12-07-002-developer-windows-build.md)。

2026-12-07 T001：开发者连接资格与API账号认证分开。Windows密码解锁后，Dart通过openworld_developer_mode_enabled查询同一Rust进程状态；controller_session_authorized供所有native连接门及租约看门狗使用。401仍清账号/租约，已解锁开发者保留远控；普通账号数量/心跳/封禁、原端点密码和relay-only保持。test/e52e4a9源码/V0未提交，配套Windows构建及实机待验；[任务](../docs/tasks/T-2026-12-07-001-developer-session-auth.md)。

2026-12-06 T015：用户指定删除本地/远端win并在test继续工作，已完成；删除前验证win与origin-win所有提交及9个reflog历史tip均在main/test本地远端历史中。原tip721120a保留，后续文档回执同步main/test；不是撤销Windows功能或清理脚本，不改产品/版本，不编译监控。[任务](../docs/tasks/T-2026-12-06-015-remove-win-branch.md)。

2026-12-06 T014：用户明确将当前仓库HTTPS修改一并提交；Windows独立清理工具和HTTPS v6已提交44462cc，连同win已有改动快进合main，main/test/win首轮本地远端同SHA且0/0。回执文档随三支同步，主工作区保留win；不编译/监控/部署，其他仓库未操作。用户清理日志仅单次SUCCESS回报，完整Win10/11矩阵未验。[任务](../docs/tasks/T-2026-12-06-014-win-main-test-sync.md)。

2026-12-06 T013：用户另行要求独立Windows清理CMD，已生成scripts/cleanup-openworld.cmd及同名md说明；与T010取消的“客户端自动创建卸载脚本”分开。手动运行才UAC清理固定服务、专属目录、已归属启动项，有限重试/两轮核验/明确残留。Windows PowerShell 5.1仅语法通过，C#编译/运行与实机清理未验证；不宣称已完成宿主卸载。原下载EXE在清理范围外时保留，客户端再启动仍可部署服务。[任务](../docs/tasks/T-2026-12-06-013-windows-cleanup-script.md)。

2026-12-06 T012：HTTPS 脚本当前工作区版 v6，两份相同；IP/域名冲突等待覆盖或停止，确认后备份并最小调整/失败恢复，不同域名及独立端口保留。运行日志写脚本目录，自动续签仍用 journal；29 项离线测试通过、实际服务器未测。client win/API test 未提交，既有 Windows/语音/账号功能保持；[任务](../docs/tasks/T-2026-12-06-012-https-site-override.md)。

2026-12-06 T011：T010两个托盘菜单移除已提交推送win/a36cb37，15:07:10 Asia/Tokyo单次Windows/常规编译HTTP204。用户指定不监控，run/结果/产物unknown；独立卸载方案仍取消，其他产品代码保持080ed19基准。回执仅Markdown，不重复编排，运行待验。[任务](../docs/tasks/T-2026-12-06-011-windows-tray-build.md)。

2026-12-06 T010最新范围：用户取消独立卸载脚本/全部清理，要求恢复080ed19后仅移除托盘“启动后台服务”“卸载后台服务”。已按此完成源码；其他菜单、设置页服务管理及解压/服务恢复/卸载保持基准。不得继续被取消的第2项。未提交编译，运行待验。[任务](../docs/tasks/T-2026-12-06-010-windows-tray-menu.md)。

2026-12-06 T009交付：T005—T008已提交推送win/7d85fa9，14:48:14 Asia/Tokyo单次Windows/常规编译HTTP204。用户明确不监控，未查run/job/log/artifact，最终unknown；旧CI不覆盖本批。后续仅Markdown回执，不重复编排；设备需运行新构建才能更新服务恢复配置，尚无本次产物或运行验证结论。main/test/版本不变，保持win。[任务](../docs/tasks/T-2026-12-06-009-windows-recovery-build.md)。

2026-12-06 T008最新规则：两项可见服务依靠Windows SCM处理异常/人为结束进程，首次/第二次/后续Restart均30秒；不隐藏或禁止结束进程。正常SCM Stop/Disabled必须有效，守护不把Stopped一律重启；应用Stop持续禁用两服务及动作，Exit仍是用户约定的30秒临时退出，Disabled/删除优先。卸载撤销并禁用/移除两服务。恢复仅后台/托盘，首轮不叠加30秒，两种双击打开主窗口。取代旧“Stop也恢复、只有卸载停用”规则；源码/V0未提交编译，设备需新版授权配置，实机待验。[任务](../docs/tasks/T-2026-12-06-008-windows-scm-recovery.md)。

2026-12-06 T007确认规则：无论托盘来自开机还是退出后恢复，双击托盘和双击EXE均打开/恢复同一主界面；自动路径本身不显示主界面。主窗口标题必须用get_display_app_name，不能以内部get_app_name查中文窗口；本次已修正退出遗漏。源码/V0未提交编译，重启/计时/双入口实机待验。[任务](../docs/tasks/T-2026-12-06-007-windows-startup-exit-review.md)。

2026-12-06 T006最新：用户明确取消额外Run登录启动项，保留主服务/守护AutoStart；新版配置只清理旧OpenWorldPortableTray，不能重新登记。登录托盘由现有守护检测Explorer后约30秒拉起，手动双击仍打开/恢复主界面。此规则取代T005仅去重Run的方案；源码/V0未提交编译，设备迁移及重启待验。[任务](../docs/tasks/T-2026-12-06-006-windows-service-only-startup.md)。

2026-12-06 T005最新Windows启动要求：主动双击必须打开/恢复主界面；开机、登录和退出后守护恢复才仅托盘，覆盖T003“双击也只托盘”。相同Run项不重复写入；Windows右下角启动应用通知由系统通知偏好控制，本批未屏蔽，首次/升级/重建仍可能提示。源码/V0、未提交编译，正式运行待验。[任务](../docs/tasks/T-2026-12-06-005-windows-launch-visibility.md)。

2026-12-06 T004：用户明确本轮用于自有服务器挂机/批量管理测试；win/b5afeb5已提交推送，13:33:41 Asia/Tokyo单次Windows/常规编译HTTP204。要求不监控，结果unknown；不得以旧CI成功覆盖本批。回执仅Markdown、不二次触发，main/test仍c1cac5b，保持win。[任务](../docs/tasks/T-2026-12-06-004-windows-build.md)。

2026-12-06 T003最终规则：用户明确主PC窗口×关闭全部远程会话/子窗口、主界面移出任务栏收托盘，－只最小化，双击托盘打开；右键停止运行并退出。用户选择主动退出也30秒后恢复，仅卸载停用守护，且菜单不添加说明。源码新增OpenWorldWatchdog与主服务各固定名AutoStart，恢复仅后台/托盘；卸载必须先撤销并删除守护与主服务，不能只停止主服务。单EXE/UAC/受保护落地文件保持；当前源码/V0未提交编译，Windows重启、计时和窗口行为待实机。[最终合同](../docs/ADR/0033-portable-windows-service.md) / [任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。下方“不后台恢复”属于被用户追加指令替代的草案。

2026-12-06 T003最新Windows便携合同：单EXE仍自解压，但经UAC将运行文件留在受保护Program Files/OpenWorldPortable/build-<timestamp>并注册SCM AutoStart。用户明确停止/卸载/退出后再次双击恢复；禁止把早期“下次双击不重建”草案当作需求。普通双击只配置服务并启托盘；SCM --service与登录Run --tray分离，不自动打开主界面；保留可见托盘和停止/卸载。停止/卸载即时有效，直到用户再次双击或启动，不后台循环重建。源码/V0、未提交编译，重启/登录实机待验，见[ADR-0033](../docs/ADR/0033-portable-windows-service.md)与[任务](../docs/tasks/T-2026-12-06-003-portable-windows-service.md)。

2026-12-06 T002当前win工作区：Windows默认Full Access，仅缺省access-mode使用；已有view/custom/强制配置优先。Custom必须存非空custom并回显，canBeBlocked同步识别Windows custom以保留远程配置修改限制；空值仍会回落默认full。旧无模式配置采用新默认，单项值保留且切custom后生效。3源码/V0，未提交编译，认证/其他平台/托盘/自启动保持，main/test仍c1cac5b；[任务](../docs/tasks/T-2026-12-06-002-windows-default-full-access.md)。以下为历史。

2026-12-06 T001：客户端与 API 已合入 main 并同步推送 test；首轮 client98ff421 / API413e3b3，后续仅客户端 Markdown 回执并保持两支同步。HTTPS v5 脚本在客户端 scripts/openworld-api-https.sh，API scripts/OpenWorld-HTTPS/ 保留说明/校验，源内容一致；API 产品树仍等于已构建的 4a6abac，原 11 个本地删除不提交。无新构建部署，WEB 不变；主工作区继续 test。STATE/WORK-20261206-001-r2，[任务](../docs/tasks/T-2026-12-06-001-https-main-sync.md)。

2026-12-06 T006交付：首次免激活码自动绑定已推送三仓test（client af73f91、API4a6abac、WEB59440f0）。Windows run47533918817与API run47533925151最终SUCCESS；Go认证并发回归、WEB构建、CI 14项真实密钥检查及EXE/ZIP/build-info来源/摘要通过。最终AOT已移除激活表单文本；Docker latest摘要00bd1dfc831564e256e6e01f66c0193316b03aba5d314a440007b2108adbceb3与实际镜像检查一致。先升级API再换Windows，生产未部署；main/版本/既有删除保持。STATE/WORK-20261205-006-r2 / CE-20261205-T006-02，complete/T8；仅Markdown回执，不二次构建。[任务/下载/摘要](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-06 T006实施：用户选择首次免激活码，账号密码和设备证明通过后在账号锁内自动绑定，已绑定指纹不覆盖；客户端及后台撤下激活码入口。原账户/绑定/密钥/心跳/限额/封禁保持；旧无密钥绑定由首次成功登录补齐，存在密码持有人抢先占空名额的已确认取舍。隔离Go service/cmd/http回归与WEB生产构建PASS，Windows/API正式构建待证；保全API/WEB既有删除，main/版本保持。[任务](../docs/tasks/T-2026-12-05-006-password-device-enrollment.md)。下方为历史时点。

2026-12-05 T005交付：无TPM Windows设备认证已推送test/b1655fb，Windows/常规编译run47529951629最终SUCCESS。CI及本机无TPM Windows Server2022真实DLL各14项密钥检查PASS；4项策略单测、EXE/ZIP/build-info来源/摘要与测试签名记录已核验。旧可用TPM身份与账号/绑定/签名/心跳/限额保持；物理TPM迁移及生产账号端到端仍NOT_RUN。main/版本/API/WEB保持，回执仅Markdown、不二次编译。STATE/WORK-20261205-005-r2 / CE-20261205-T005-02。新设备不要求TPM，仍需管理员激活；[任务/下载/摘要](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。下方为历史时点。

2026-12-05 T005当前实施：用户批准无TPM兼容，新Windows设备使用不可经正常CNG导出的软件RSA2048密钥，旧TPM身份继续复用；保留账户/绑定、HTTPS证明/心跳/限额。provider/指纹固定后错误不重建，完整系统克隆仍属安全边界。test Windows构建待回执，main/版本/后端保持；ADR-0032/D-040已同步。[任务](../docs/tasks/T-2026-12-05-005-windows-key-compatibility.md)。

2026-12-05 T004：HTTPS 配置已推送 test/214e91b，Both/常规编译 run47526048067 全部 SUCCESS。最终 APK/Windows DLL 的新 HTTPS 地址及旧 HTTP 地址缺失、来源和摘要已核验；临时测试签名，生产 HTTPS 与设备仍待验。main/版本保持，回执仅 Markdown，不二次编译。STATE/WORK-20261205-004-r2 / CE-20261205-T004-02。Android被控不要求账号登录，PC_2用户占位地址保留；独立脚本v4不保证所有宝塔版本已实测。[任务/下载/摘要](../docs/tasks/T-2026-12-05-004-https-client-build.md)。下方为历史时点。

2026-12-05 T003：用户已将 API scheme 改为 HTTPS；本次修正 ANDROID/PC_1 的端口为默认443并消除 PC_2/name 语法错误。PC_2 真实地址仍待配置，既有 Windows 构建不包含本轮工作区地址，需重新编译后才生效；无生产访问或部署。[任务](../docs/tasks/T-2026-12-05-003-https-profile-fix.md)。

2026-12-05 T002：账号设备密钥升级已在三个 test 仓库提交推送；Windows run47521444464、API run47521449916 均 SUCCESS，Docker Hub latest 已发布。用户选择 HTTPS 配置后部署；当前 Windows 内置 HTTP 地址需更新后重编译，TPM 实机仍待验。完整合同见 [18_ACCOUNT_DEVICE_SECURITY](../docs/AI_ENGINEERING/18_ACCOUNT_DEVICE_SECURITY.md) 与 [任务](../docs/tasks/T-2026-12-05-002-account-device-security.md)。

2026-12-05 T001：用户提供的Windows失败日志对应回退前6caa1d3，tray.rs:52误用message_proto::PrivacyModeState；正确调用类型应为crate::privacy_mode::PrivacyModeState，protobuf同名枚举不能替代。当前产品959cd1e已移除错误代码；仅提交诊断test/9c31c03，21:10:15 Asia/Tokyo单次Windows/常规编译HTTP204。不监控、新结果unknown，回执纯Markdown补交、不二次编排，main/版本保持；不恢复已撤回的权限/托盘/自启动功能。[任务](../docs/tasks/T-2026-12-05-001-windows-build-log-fix.md)。以下为历史时点。

2026-12-02 T017：T016已按用户要求精确回退本地/远端test至959cd1e；本次将其快进合入main并原子推送，首次两支同959cd1e/0-0。纯Markdown回执补交后两支继续同步，主工作区保留最新test等待；产品与959cd1e一致，权限/托盘/自启动改动已撤回，27486d1由本地备份分支保全。T013实际已交付且不监控、最终unknown，旧active指针已修正。无本次编译/监控/设备/版本变化；[任务](../docs/tasks/T-2026-12-02-017-windows-main-merge.md)。以下为历史时点。

2026-12-02 T009：用户要求恢复f777f7e产品基线后合main/push对齐，已正常逆向7729b6c并提交8de8784；934条非Markdown索引与目标一致，保全回执和历史。main快进、两支原子推送后同8de8784、0/0，两工作区clean，主工作区test。回执仅文档补交并继续两支对齐；版本保持，不编译/监控/设备，f777f7e旧编译最终unknown。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-009-identity-main-merge.md)。以下为历史观察。

2026-12-02 T008：PC说明精简/五分钟输入期已提交推送test/f777f7e；01:25:46 Asia/Tokyo单次Both/常规编译HTTP204。按要求不监控、最终unknown，IDV-01/02/05/16待验；完整期限需两端更新。回执纯Markdown补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-008-identity-timeout-build.md)。以下未提交为历史观察。

2026-12-02 T007：PC六格下只保留“5分钟内输入”，共享Rust输入期300秒，结果从有效submitted接收时起最多300秒；关闭/断线优先清，非法/重复/迟到不续期。请求since与清理expires_at分开，未收到结果的entry600秒后续调用清理且32条上限；完整期限需两端更新，旧端仍可能120秒。源码/V0，test/16cf917工作区未提交/编译/设备/监控，main/版本保持。STATE/WORK-r2 / CE-01/02 / D-039、ADR-0031，[任务](../docs/tasks/T-2026-12-02-007-identity-panel-timeout.md)。以下为历史。

2026-12-02 T006：验证页移除框下三行/下移24dp已提交推送test/1d9c29f；01:16:51 Asia/Tokyo单次Both/常规编译HTTP204。沿用不监控，最终unknown，IDV-01/02/06/14/15待验；回执纯Markdown补交不二次编排，main/版本保持。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-02-006-identity-spacing-build.md)。以下未提交为历史观察。

2026-12-02 T005：验证页六格下三行说明已按用户要求移除；副标题/六格整体下移24dp（顶部padding54dp），原32dp间距与标题/X/键盘保持。输入/回传和无FLAG_SECURE保持；源码/V0完成，test/c93a098工作区未提交/编译/设备/监控，main/版本保持。当前合同[17_IDENTITY_VERIFICATION](../docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)、[任务](../docs/tasks/T-2026-12-02-005-identity-page-spacing.md)；IDV-15待验，STATE/WORK-r2 / CE-01/02 / D-039、ADR-0031。以下为历史。

2026-12-02 T004：验证页黑屏修复已提交推送test/fdd2ebb；01:04:59 Asia/Tokyo单次Both/常规编译HTTP204。用户明确不监控，未查运行/日志/产物，最终unknown；旧构建不可覆盖本批。回执仅Markdown补交不二次编排，main/版本保持，设备IDV-01/02/08/14待验。STATE/WORK-r2 / CE-01/02，[交付任务](../docs/tasks/T-2026-12-02-004-identity-capture-build.md)。以下未提交为历史观察。

2026-12-02 T003：用户要求验证页显示期间PC不黑屏，已从IdentityVerificationActivity移除FLAG_SECURE及唯一导入；允许本页参与已有投屏，不再宣称防截图/录屏。六格圆点与满位回传/清理原逻辑保持；产品仅两行删除，V0通过，正式构建/设备NOT_RUN。test/0a92a66工作区未提交，main/版本保持，不监控旧构建。当前合同[17_IDENTITY_VERIFICATION](../docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)、[任务](../docs/tasks/T-2026-12-02-003-identity-capture-visible.md)；STATE/WORK-r2 / CE-01/02 / D-039、ADR-0031。以下为历史。

2026-12-02 T002：PC深色验证码侧面板、普通/无障碍/ADB菜单与两侧按钮已提交推送test/1f1be97；00:25:25 Asia/Tokyo单次Both/常规编译HTTP204，沿用不监控、最终unknown。设备IDV-01—13待验，需双端配套；main/版本保持，回执仅Markdown补交不二次编排。[交付任务](../docs/tasks/T-2026-12-02-002-identity-launch-build.md)。下方未提交为历史。

2026-12-02 T001：验证码PC端现在为状态组左侧深色非模态面板，菜单normal/accessibility/adb/关闭；无障碍栏开共享上方开验证走无障碍，ADB栏顶部走ADB。两端需本批配套版本，v2不静默改模式；旧PC v1仍normal。后台真实onResume才显示成功、无能力或锁屏明确失败，在线不等于OS允许弹窗。test/a6dca93工作区11产品文件/V0，未提交/编译/监控，main/版本保持；[当前合同](../docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)、[任务](../docs/tasks/T-2026-12-02-001-identity-launch-panel.md)。以下为历史。

2026-12-01 T002：会话验证码功能已提交推送test/51c3269；23:21:41 Asia/Tokyo单次Both/常规编译获HTTP204。用户明确不监控，未查运行、日志、产物，最终结果unknown；旧构建不能证明本批功能。回执仅Markdown补交、不二次编排；main/版本保持、设备待验。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-12-01-002-identity-verification-build.md)。

2026-12-01 T001：新增应用会话验证码，PC菜单发起→手机全屏六位输入→满位自动回传关闭→PC人工核对；并非登录/支付认证，不自动提权，不依赖ADB。独立Misc43/JNI/Activity与会话隔离/取消/断线清码，源码/V0交付在test/fc1e930工作区；未提交/编译/监控/设备，配套双端待验。见[合同](../docs/AI_ENGINEERING/17_IDENTITY_VERIFICATION.md)与[任务](../docs/tasks/T-2026-12-01-001-identity-verification.md)，D-039 / STATE/WORK-r2。

2026-11-30 T010：回退/撤销后本地d081cb4、云端test69819c0、最新改动在stash；用户明确选择“恢复备份中的最新键盘改动，提交并编译”。已快进本地test并apply b726084，17文件完整恢复，源码提交推送93d53b3。00:01:34 Asia/Tokyo单次Both/常规编译HTTP204，继续不监控，最终结果unknown。纯文档回执补交、不二次编排；main/d081cb4、版本保持，FK-PC01—11设备待验，备份仍保留。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-010-pc-keyboard-layout-build.md)。

2026-11-29 T006：用户要求默认键盘左右贴投屏边缘、底部贴齐，随后明确上方菜单同步透明度。实现两模式首次/复位全宽贴底（高30%），手动布局保留；30/55/80/100%不透明度同作用键帽/菜单/手柄，默认55%。底部不足24px时缩放柄在菜单内，不遮确认/虚拟穿透，手势中不切挂载。仅1Dart增量，T005输入/其他产品保持，V0通过，未提交/编译/设备；test/69819c0/版本保持，不监控T004。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-006-pc-keyboard-edge-opacity.md)。

2026-11-29 T005：用户要求虚拟也可拖出手机画面，符号/123进底行，中英置句号右侧；确认切换手机当前IME，PC不做拼音引擎。已完成工作区顶层浮层/跨源拖动缩放、底行与纯数字入口；虚拟Shift/布局本地，其余含中英穿透。实体ADB专用Map/chr204语言键、字母/空格按键；仅无障碍无法通用切手机IME，禁用中英并提示投屏点选，原文本保持。ADB专用队列复查、Android无障碍拒绝竞态语言键，无采集/保存/新增权限。4源码V0通过，源码留test/69819c0工作区，未提交/编译/设备、不监控T004。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-005-pc-keyboard-layout.md)。

2026-11-29 T004：键盘新外观与纯数字页已提交推送test/92d28a4，22:50:45 Asia/Tokyo单次Both/常规编译HTTP204。用户明确不监控，未查本次运行/日志/产物，最终结果unknown；不能用T002旧成功CI代表本批。纯文档回执补交、不二次编排，main/版本不变，设备FK-PC01—09仍待验。STATE/WORK-r2 / CE-01/02，[交付任务](../docs/tasks/T-2026-11-29-004-pc-keyboard-redesign-build.md)。

2026-11-29 T003：按用户新要求移除键盘OpenWorld标题/状态和底部尺寸栏，产品名称不变。PC组件改为浅灰圆角手机输入法式键帽/蓝色确认，ABC错位QWERTY与长空格、123、符号及纯数字页（0—9+删除确认）；顶部图标拖动/锁定/透明度/复位/关闭，右下独立缩放，各页内存布局。原实体ADB优先/无障碍与虚拟全键帽穿透、输入不保存保持。唯一产品源码remote_keyboard.dart，V0通过，未提交/编译，test/9b405da/版本不变；T002产物只含旧外观。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-003-pc-keyboard-redesign.md)。

2026-11-29 T002：PC悬浮键盘已提交推送test/a1d4a64，单次Both/常规编译run46264714068于22:21:12 Asia/Tokyo全部SUCCESS，Android与Windows成品已上传，源码/哈希/临时测试签名已核实。回执纯文档补交，不再次编排；main/d081cb4与2.0.26版本保持。FK-PC01—08实际输入/穿透/缩放和隐私仍待设备验收，不能仅凭编译通过保证OEM行为。STATE/WORK-r3 / CE-01—03，[任务/下载](../docs/tasks/T-2026-11-29-002-pc-floating-keyboard-build.md)。

2026-11-29 T001：PC投屏悬浮键盘在工作区完成；新remote_keyboard.dart由RemotePage所有，工具栏选实体/虚拟及普通/ADB附着，数字/字母/符号、OpenWorld、拖动/独立宽高、锁定/复位。实体原KeyEvent/seq由AndroidADB优先，虚拟IgnorePointer不发字；仅会话内几何和有限临时待发，退出/失焦等取消不重放，无采集/持久化。Android编辑键当前焦点及缓冲finally清理；不恢复此前撤销的Android悬浮键盘。6源码V0通过，未提交/编译/真机，test/d081cb4与版本保持。STATE/WORK-r2 / CE-01/02，[任务](../docs/tasks/T-2026-11-29-001-pc-floating-keyboard.md)。

2026-11-28 T001：ADB包名兼容、断线取消与提示修复已合入main并推送，合并提交3c520c7、说明“修复ADB的包名问题”。main/test本地远端同步，首轮同SHA/0-0；回执纯文档补交两支保持对齐，主工作区test等待工作。版本不变，不编译/监控。[合并任务](../docs/tasks/T-2026-11-28-001-adb-package-main-merge.md)。

2026-11-27 T002：改包与切网取消修复已推送test/e1526fa；23:21:49 Asia/Tokyo触发Both/常规编译HTTP204。不监控，最终编译结果unknown；回执纯文档补交、不再次dispatch，main/版本保持。[交付任务](../docs/tasks/T-2026-11-27-002-adb-package-build.md)。下方未提交说明为源码阶段。

2026-11-27 T001：test/e3fd784工作区完成内置ADB改包组件解析、ready后PC取消免误停与阶段错误修复；私有Binder v2，状态apiVersion7，实际安装package/ProviderInfo为准，不批量替换Java/JNI名称。源码/V0 complete，未提交/构建/设备/监控，main/版本保持；现场切蜂窝与任意APK工具兼容仍待验。[任务](../docs/tasks/T-2026-11-27-001-adb-package-reconnect.md) / STATE/WORK-20261127-001-r2 / CE-01/02。

2026-11-21 T005：内置ADB、保活与双端文案已随test完整快进合入main并推送。首轮核对main/test本地远端同为e82f8df、0/0，回执纯文档补交两支保持相同SHA，主工作区保留test供继续修改。版本2.0.26 / 2.0.26+59保持；不触发或监控CI，b12cbdb结果unknown。STATE/WORK-T005-r2 / CE-01/02 / [任务](../docs/tasks/T-2026-11-21-005-embedded-adb-main-merge.md)。下方“main未合入”仅为旧快照。

2026-11-21 T004：保活T002与文案T003已一起提交推送test/b12cbdb；18:38:40 Asia/Tokyo单次Both/常规编译获HTTP204，run44890553076精确匹配。用户随后要求不监控，已停止后续查询，不取消构建，最终结果未知；不能沿用旧成功run。回执文档补交、不再次编排，设备验收NOT_RUN，main/版本保持。STATE/WORK-T004-r3 / CE-01—03 / [任务](../docs/tasks/T-2026-11-21-004-adb-resilience-build.md)；以下未提交描述为历史时点。

2026-11-21 T002：test/e137d44上已完成未提交的内置ADB保活/重绑定完善：暂时异常不误停，App重开先恢复原服务，真实重启/死亡如实失效；lease必须仍有授权，停用不因维护查询阻塞；有限验证与电池豁免重试，不重放用户命令。V0，正式构建/设备待证，旧CI不覆盖。四份Dart后续文案与布局属于并行T003，当前活动任务看CURRENT_WORK；T002源码交付关闭，STATE/WORK-r2 / CE-T002-02。保持main基线对齐开发流程及版本2.0.26。

2026-11-21源码与编译交付：test/febf7f0f20460a0bfffbc0ee0a2581828a30d7c0已推送内置ADB改造；main仍956ecf4，test新增提交属于对齐后的正常开发。Both/常规编译run44883517881精确head_sha匹配，17:46:24 Asia/Tokyo以SUCCESS结束，Android Native/APK、Windows EXE全部通过。使用说明包含首次激活、已有配对复用、切网络/重连、重启再激活及临时签名安装边界。回执仅文档补交，不再次编译；正式设备验收仍待证。STATE/WORK-r5 / CE-07；下方0/0与未提交是前阶段快照。

2026-11-21最新回执：按用户后续明确要求，test已快进到main/956ecf4并推送；远端main/test同SHA、0/0差距。当前test在main最新2.0.26基线上恢复完整ADB改造，29份源码/清单/许可内容保全，16份文档冲突已解决，新实现仍未提交/编译。长期流程：每次test合main后，返回test开发前先对齐最新main并保护未提交工作，见DEVELOPMENT_WORKFLOW.md。Baseline29 / CE-20261121-T001-04 / STATE、WORK-20261121-001-r2；下方为同步前及更早时点记录。

2026-11-21 / T-2026-11-21-001：在test/609aec9完成本应用专属内置ADB服务源码；无线调试只用于显式激活，日常Shell/媒体/输入通过Binder/FD，服务死亡必须重新激活。只服务开放世界，无独立Shizuku依赖；来源Apache-2.0固定revision。配对/激活/停用UI、权限/取消/重绑定及12项正式用例已登记，只有V0，无构建/设备结果，新源码未提交。test02已删除，已有main合并956ecf4已推送；test仍在原基点，main多14个历史提交但基点功能源码相同，主要版本/文档差异未反合入。当前状态/授权以STATE、WORK-20261121-001-r1及[任务](../docs/tasks/T-2026-11-21-001-embedded-adb.md)为准，D-038/ADR-0030；下方旧授权不延续。

2026-11-15 / T-2026-11-15-002：main/d75a950合入test/609aec9，提交说明“增加无障碍”。按用户明确选择采用test完整服务器配置，Android/PC1当前相同、PC2独立；UDID显示移除来自test，既有ADB无障碍功能及其余917个非Markdown文件保持main，版本2.0.26 / 2.0.26+59。AMG-02来源与文档冲突检查通过；complete/T8仅本地合并提交交付，具体SHA以Git为准。本轮未推送、未编译或监控，test工作区与分支保持。 [任务](../docs/tasks/T-2026-11-15-002-accessibility-main-merge.md) / STATE、WORK-20261115-002-r2 / CE-20261115-T002-01/02；Baseline28，沿用既有ADR。

以下记录按原观察时点保留：

2026-11-15 / T001交付回执：源码696a87bb294088a57f59d89fce3f3d266ca3dab5已提交并推送origin/test，提交说明“移除PC右下角UDID显示”，触发前本地/远端SHA一致且工作区clean。2026-11-15 09:27:19 UTC（18:27:19 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求不监控，未查询新run/jobs/logs/artifacts，最终编译结果未知。 complete/T8仅关闭本次提交推送与触发范围；STATE、WORK-20261115-001-r3 / CE-20261115-T001-03。补回执只改文档，不二次编排。

2026-11-15 T001续接：用户明确授权提交并推送本次UDID显示移除到test，然后触发PC与Android常规编译，不监控。起点test/caf0702，远端一致；工作区仅本任务1份Dart源码和9份配套文档。使用Build-Clients-BT.yml（394791509，active），ref=test、Platform=Both、BuildMode=常规编译；先推送核对SHA再单次dispatch，不查询新run/jobs/logs/artifacts。当前active/T7，Git与触发回执待完成。STATE、WORK-20261115-001-r2 / CE-20261115-T001-02。

2026-11-15 / T-2026-11-15-001：在clean test/caf0702上移除PC右下角识别码/UUID显示与双击复制，唯一产品源码为connection_page.dart两块展示代码（53行）。状态/服务器切换、账号UUID、Rust桥接、Android与配置保持。V0精确差异及diff检查通过；未编译/运行、未提交推送，complete/T8仅源码编辑交付。 [任务](../docs/tasks/T-2026-11-15-001-hide-desktop-udid.md) / STATE、WORK-20261115-001-r1 / CE-20261115-T001-01；DECISION_LOG、ADR、Baseline和外部资产reviewed-no-change。

2026-11-13 / T-2026-11-13-001 / complete/T8：合并提交`a9c7e1027849c296e2b8ed48b0cb5fae026ce0f9`已推送origin/main，两个parents为main/990a4aa和test/d9d30eb；提交说明“增加ADB无障碍开关快捷键”。触发前本地/远端SHA一致。2026-11-12 15:32:41 UTC（2026-11-13 00:32:41 Asia/Tokyo）向Build-Clients-BT.yml发送ref=main、Platform=Both、BuildMode=常规编译，HTTP204受理。未查询run/jobs/logs/artifacts，不监控，最终结果未知。 AMG-01通过：7个ADB源码与test一致，其余912个非Markdown文件与main一致，173个本地文档链接有效，无冲突标记，diff检查通过。原test未提交配置字节未变且未纳入提交；test分支保持d9d30eb。正式构建/多PC及OEM真机仍待证。 STATE/WORK-20261113-001-r2 / CE-20261113-T001-02。N/A — no decision delta；后续仅文档回执提交推送main，不二次编排。下方active/T7为此前历史快照。

2026-11-13当前恢复指针：[ADB无障碍合并main](../docs/tasks/T-2026-11-13-001-adb-accessibility-main-merge.md)，main/990a4aa + test/d9d30eb，active/T7。保留main产品版本/配置，纳入动态本应用服务控制、暂停恢复及状态续修；原test未提交配置保持在原工作区。待推送main并触发一次双端编排，不监控；STATE/WORK-20261113-001-r1 / CE-20261113-T001-01。下文为历史快照。

最后更新：2026-11-12。用途：当前会话恢复入口，不替代源码。

## 0. 当前恢复基线

[Baseline28](../docs/BASELINE/28_UNIFIED_CONFIG_MAIN_BASELINE_2026-11-12.md)整合main/5d2d2e9与test/a8abdd4：保留2.0.26 / 2.0.26+59及产品身份，纳入集中服务器配置、PC切换和编译/CI修复。`server_profiles.rs`完全保留test最新配置，Android与PC1当前不同，历史相同/留空描述仅为当时快照。

当前[T002合并任务](../docs/tasks/T-2026-11-12-002-unified-config-main-merge.md)已complete/T8，STATE、WORK-20261112-002-r2 / CE-20261112-T002-01/02。合并提交`c30efd61449a0e02b5b0546a25ddf948c5ad5d4e`已推送origin/main，并核对远端SHA一致；两个parents分别为main/5d2d2e9、test/a8abdd4。test仍为a8abdd4，推送后工作区clean。提交说明“统一配置文件(大改造节点一)”。本次只补交付回执，不改变源码、不触发或监控编译。只合并推送，不编译或监控；c788e8d双端编排结果未知，V0不能提升为运行PASS。优先核对HEAD/status、[PROJECT_STATE](PROJECT_STATE.md)及[CURRENT_WORK](CURRENT_WORK.md)。

### 历史恢复记录（按原观察时点保留）

最新T003续检交付：源码test/0e5cc3d已推送；2026-11-12 14:50:21 UTC触发Both/常规编译，HTTP204，未查询运行进度/结果。此前未提交修复已纳入；后续回执仅文档，不再编排。24项静态通过，正式编译/真机待证。STATE/WORK-20261112-003-r7 / CE-20261112-T003-07。

最新T003本地续检：test/b25b9aa上未提交修复，确定未执行的权限命令还原原暂停记录；PC查询回执也更新菜单快照，共享监听不回写旧权限。24项静态与diff通过；原系统列表命令及采集/媒体/触摸/语音保持，编译/真机待证。STATE/WORK-20261112-003-r5 / CE-20261112-T003-05；本轮无提交推送或编排/监控。

2026-11-12 T003交付：源码test/115d0bb已推送；PC新增本应用无障碍开启/关闭/暂停恢复，动态自身组件、设备暂停记录、多PC真实状态，原采集/触摸/ZEGO源码保持。25项静态与13项离线Shell检查通过，真机待证；Both/常规编译于13:42:08 UTC获HTTP204，未查询新运行进度或结果。STATE/WORK-20261112-003-r3 / CE-20261112-T003-03；后续回执仅文档，不二次编排。

2026-11-12 / T001续修回执：源码c788e8d224433fc0e149d741d25ac174f7cb56df已推送origin/test，dispatch前远端一致。2026-11-11 16:33:34 UTC（2026-11-12 01:33:34 Asia/Tokyo）向Build-Clients-BT.yml（394791509）提交ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按要求未查询新run/jobs/logs/artifacts，不监控；最终结果未知。 T8仅指定交付范围；13项离线检查通过，真实runner验证未取得。STATE、WORK-20261112-001-r6 / CE-20261112-T001-04—06；补回执不二次编排。

2026-11-12 T001续修：f4a71c6的Android主源DNS仍失败且_apt无法穿过RUNNER_TEMP父路径。现改/tmp独立目录、root 0755父目录与_apt:root 0700 partial，实际以_apt检查目录/源文件/解析器配置访问；主源→kernel.org→MIT顺序探测完整Jammy三套索引，APT官方签名验证成功才使用。每候选索引隔离，全部失败禁止安装；索引更新每次3分钟、安装10分钟、步骤总限24分钟。 13项离线回归与Bash语法通过，实际runner权限/DNS/签名验证待证；当前T7待test提交推送及Both/常规编译，不监控。STATE、WORK-20261112-001-r5 / CE-20261112-T001-04/05；[任务](../docs/tasks/T-2026-11-12-001-build-fixes.md)。

2026-11-12 / T-2026-11-12-001交付：修复源码f4a71c6e6d57ac41ca1ecf49aa50bb791ad8458b已提交推送origin/test，dispatch前远端SHA一致。2026-11-11 16:23:49 UTC（2026-11-12 01:23:49 Asia/Tokyo）向Build-Clients-BT.yml（394791509）发送ref=test、Platform=Both、BuildMode=常规编译，HTTP204受理。按用户要求未查询新run/jobs/logs/artifacts，未监控，最终构建结果未知。 T8仅指定交付范围；Bash语法/离线流程7/7通过，真实构建待证。STATE、WORK-20261112-001-r3 / CE-20261112-T001-01—03；补回执文档不二次触发。

2026-11-12 / T-2026-11-12-001：依据用户ZIP修复cd21705的Windows三处Rust编译错误；Android卡在APT镜像DNS解析，更新失败后旧索引继续安装，约28分钟后取消。Rust补宏导入与async move所有权；CI改独立官方HTTPS源/新索引，更新错误即退出，更新5分钟、安装10分钟、步骤17分钟上限。 Bash语法与7/7离线命令桩流程检查通过（成功、更新失败/超时、安装失败/超时、空包参数、缺少RUNNER_TEMP），未调用真实sudo/APT/网络。工作流仅替换依赖安装入口并加步骤时限，包清单、其他jobs、工具链、签名、权限保持；diff通过。YAML解析器与Rust/Flutter工具链缺失，采用精确工作流差异/缩进和Rust所有权复核，不能记作完整编译PASS。 当前active/T7，待提交test并触发双端常规编译，不监控；STATE、WORK-20261112-001-r2 / CE-20261112-T001-01/02。PC2现有四项地址更新一并保留，Android/PC1与共享Key保持。

最后更新：2026-11-12。用途：当前会话恢复入口，不替代源码。

### test服务器配置实施快照

T-2026-11-11-002源码cd2170512613291d48709bc5ec9e393c8feb42e8已推送origin/test，后续仅补回执文档；输入Baseline26，test版本5.2.1/5.2.1+59保持。服务器地址唯一入口`libs/hbb_common/src/server_profiles.rs`：现有编辑已填齐三套四项地址，Android与PC1相同、PC2独立，空闲经后台确认后切换，独立账号/peer缓存。见[15_SERVER_PROFILES](../docs/AI_ENGINEERING/15_SERVER_PROFILES.md)。

STATE、WORK-20261111-002-r5 / CE-20261111-T002-01—05 / D-036 / ADR-0029；首轮V0 27/27、续接31/31及diff通过，六项相关单测/联调NOT_RUN，complete/T8仅本次交付范围。已推送test并触发双端常规编译，HTTP204受理；用户要求不监控，未查询run/jobs/logs/artifacts，构建结果未知。历史任务和编译回执只供追溯。

原PC双密码/开发者画面优先与Android采集/ADB/ZEGO合同保持，见ADR-0028；不把历史构建HTTP204当本轮证据。先核对HEAD/status与[PROJECT_STATE](PROJECT_STATE.md)、[CURRENT_WORK](CURRENT_WORK.md)。

最后更新：2026-11-11。用途：当前会话恢复入口，不替代源码。

### main既有版本与功能快照

当前恢复基线为[Baseline27](../docs/BASELINE/27_MAIN_DEVELOPER_PRIORITY_BASELINE_2026-11-11.md)：main/9040c53版本2.0.26 / Flutter2.0.26+59，加上test/51292c2（功能源码25bc2ce）的开发者画面优先。T-2026-11-11-001已完成文档同步及main合并推送，合并提交`d58196214f5006da0e26cdce050f5229063f5194`与远端核对一致，test保持51292c2；后续仅补回执文档，准确交付回执见[当前任务](../docs/tasks/T-2026-11-11-001-docs-main-merge.md)。STATE/WORK-20261111-001-r2 / CE-20261111-T001-01/02。

产品身份“开放世界 / OpenWorld / openworld / com.openworld.me”，构建号59保持。版本来源[Baseline25](../docs/BASELINE/25_OPENWORLD_VERSION_BASELINE_2026-11-07.md)、功能来源[Baseline26](../docs/BASELINE/26_DEVELOPER_SCREEN_PRIORITY_BASELINE_2026-11-07.md)、身份来源[Baseline24](../docs/BASELINE/24_OPENWORLD_IDENTITY_BASELINE_2026-11-07.md)及其任务冻结保留；旧文档里的5.2.1、未提交、main未改均指当时快照，不作为当前状态。

产品身份迁移已同步客户端、ADB JNI/帧桥/包路径、安装资源及编译入口；这不表示产物已经通过构建。旧ZEGO wire key、构建环境变量及服务分类前缀受控兼容，见[迁移记录](../docs/AI_ENGINEERING/OPENWORLD_IDENTITY_MIGRATION_2026-11-07.md)。

本轮仅更新文档及main合并推送，V0结果与交付SHA记录在当前任务；不执行或监控编译。历史test/25bc2ce的Both/常规编译HTTP204只表示受理，最终结果未知，四项策略单测与真机语音待证。PC双密码摘要保持，解锁同时设置进程native模式，已有会话需重连；Android有开发者时普通PC暂停画面/盲输入/采集操作，连接与ZEGO保留，最后开发者退出恢复。见[ADR-0028](../docs/ADR/0028-developer-screen-priority.md)。先读[PROJECT_STATE](PROJECT_STATE.md)和[CURRENT_WORK](CURRENT_WORK.md)。

当前ADB能力：

- 身份、配对、连接和Shell验证归Android进程；多PC共享真实状态，PC无三秒远程status刷新。
- 命令、媒体、黑屏、触摸各有独立资源；投屏/无视/穿透是同一ADB源的三种互斥模式，普通采集与接收另走原链。
- 视频由固定scrcpy 5.0.1 ScreenCapture进入独立GPU/MediaCodec；无视优先常驻UiAutomation截图，兼容raw/PNG；节点只由Shell读取，App绘图与文字，数字标红。
- 尺寸沿用width/350整数缩放，校验4096/4Mi像素；实时读取普通VideoQoS fps/ratio与码率公式，不写普通QoS。无视至少300ms、穿透至少80ms；参数对齐不等于实测帧率/带宽相同。
- PC独立解码与二进制本机帧桥；普通左/ADB右、单源居中；双栏回普通单栏只重挂本地Texture和校准视口，不重启远程采集。
- ADB可用时全局优先触摸；普通键盘、Ctrl+V、远程输入和单向文本剪贴板同步均已实现，原无障碍/模拟输入链保持。
- 黑屏为独立黑像素buffer层加App预绘白字PNG，排除自身采集；不能把静态代码当作所有ROM已验证。
- 默认core连接服务运行期间静默常亮，无新增主页/齿轮/设置入口。ADB连接验证后尝试本应用电池优化豁免；Shell按钮“点亮屏”仅发送唤醒键。
- T-2026-11-12-003新增PC本应用无障碍开启/关闭/暂停恢复菜单：Android动态识别自身组件，仅改自身系统列表条目，暂停记录归设备并同步多PC。无“进入开发者选项”PC菜单；Android本机原入口仍在。详见13_REMOTE_ADB，原采集/触摸/语音未改造。

完整合同：[本机ADB](../docs/AI_ENGINEERING/12_LOCAL_ADB.md)、[远程ADB](../docs/AI_ENGINEERING/13_REMOTE_ADB.md)、[媒体与输入](../docs/AI_ENGINEERING/14_ADB_MIRROR.md)。本轮编译回执与真机证据分开，不继承历史成功结论。旧任务细节保留在TASK_HISTORY和docs/tasks，不再混写到当前恢复快照。

## 1. Entry and Source of Truth

所有 AI 先读：

1. `PROJECT_START_HERE.md`。
2. `.codex/AI_RULES.md`。
3. `docs/AI_ENGINEERING/AI_TASK_EXECUTION_PROTOCOL.md`。
4. 开发任务使用 `TASK_TEMPLATE.md`，并引用 `docs/BASELINE/BASELINE_INDEX.md`。
5. 长期决定查 `docs/ADR/README.md`；验证查 `TEST_MATRIX.md`。

工程事实层级：

1. 当前源码、manifest、build script 和 protocol definition。
2. `docs/AI_ENGINEERING/00_PROJECT_OVERVIEW.md` 与对应领域文档。
3. `docs/ENGINEERING_*` 与 `docs/TASK_ENTRYPOINTS.md`，作为旧主套件和历史细节。
4. 本目录、`AGENTS.md`、`CLAUDE.md` 只作为规则、摘要和入口，不覆盖源码。

开发任务执行 `DEVELOPMENT_WORKFLOW.md`；仓外服务、database、driver 或 binary 查询 `EXTERNAL_ASSET_REGISTRY.md`。安全 Superpowers 只通过 `openworld-superpowers-safe` 的五项只读 allowlist 使用，外部包未安装。冲突时以源码为准；构建/运行行为只有正式环境验证后才能从 `verification-required` 提升为已验证。

## 2. Stable Identity

- 产品显示名：`开放世界`；内部runtime：`OpenWorld`；macOS ORG：`com.openworld`。
- Android application/后台/launcher及Windows快捷方式：`开放世界`；2FA issuer及产品作者/版权信息：`OpenWorld`。第三方署名和许可保持。
- 来源：RustDesk 深度二次开发；本地初始化与后续记忆提交，2026-04-13一次性导入来自历史源仓（证据见接管复核文档）；准确 upstream fork commit 未确认。
- Rust crate/library：`openworld`。
- Flutter package：`flutter_hbb`。用户明确要求保留此内部包名及 `package:flutter_hbb/` 导入，与产品品牌无绑定关系。
- Android applicationId：`com.openworld.me`。
- Android deep link scheme：`openworld`。
- 当前源码版本：Rust `2.0.26`，Flutter `2.0.26+59`；沿用main既有版本，后续不得由 AI 自动改动。
- 根 license：AGPL-3.0；第三方 license/provenance 尚需完整审计。

## 3. Architecture Anchors

- Rust core：`src/`。
- shared config/protocol：`libs/hbb_common/`。
- capture：`libs/scrap/`。
- Flutter：`flutter/lib/`。
- Android runtime：`flutter/android/app/src/main/kotlin/com/openworld/me/`。
- Android active JNI：`libs/scrap/src/android/pkg2230.rs`；`ffi.rs` 是未导出的兼容层。
- Windows privacy/display：`src/privacy_mode.rs`、`src/privacy_mode/`、`src/virtual_display_manager.rs`。
- account/API/sync/download：`src/hbbs_http/` 与 Flutter models。
- external infrastructure：hbbs、hbbr、产品 API/DB、ZEGO RTC；ZEGO Token broker 仅有 deployment script 内嵌Go实现，缺独立受控工程与部署证据。

完整架构见 `docs/AI_ENGINEERING/01_ARCHITECTURE.md`。

## 4. Non-Negotiable Runtime Facts

- Android 必须分 core service、screen share、frame source、PC waiting 四层状态。
- 只有明确用户操作可以请求新的 MediaProjection permission。
- waiting/reconnect 只可刷新已有 normal video，不可自动切 ignore/screenshot。
- Android 真实 RGBA/Texture frame 必须清 PC waiting。
- controller 当前强制 relay；受控端仍保留 rendezvous/direct/NAT compatibility code。
- Windows 当前 virtual display implementation 是 Amyuni；RustDesk IDD 分支是 dormant。
- 旧Android本地ADB/LADB已退役；当前LocalAdbManager为独立实现，支持远程配对/Shell、媒体、触摸与文本输入。当前合同见12_LOCAL_ADB、13_REMOTE_ADB和14_ADB_MIRROR；不能恢复旧入口/自动化。
- ZEGO 媒体不走原 RustDesk audio service；peer protocol 只传 invitation/control state。
- `verify_login()` 的 legacy UI bypass 不等于产品 API、hbbs 或 endpoint authentication bypass。

## 5. Highest Risks

- 公开源仓内容有 credential 类型字面值；当前有效性和生产用途未测试，不把字面值存在等同已确认生产事件；值不得复制。
- 构建内置共享远控密码可由公开源码获知，permanent-password setter 不真正更新；需要每设备高熵凭据迁移。
- Android ImageReader DirectBuffer ownership 可能失效；JNI `static mut` 存在 data-race/UB 风险。
- Android input/custom command 在受控端的 permission enforcement 不完整。
- Android custom-scheme config import 可改写 rendezvous/API/trust key；update/plugin 缺完整 signature/hash/containment gate。
- ZEGO token transport/credential 和 Android auto-accept 存在隐私风险。
- peer secure handshake、secretbox nonce 和本地 password protection 需密码学专项审计。
- 产品 HTTP/sync 路径存在 plaintext/auth boundary 风险。
- Windows privacy/injection/virtual display 是高权限、崩溃恢复敏感区。
- 仍使用的 driver/helper assets 来源尚未闭环；旧 libadb.so 已排除，不再是当前构建前置。

风险详情见 `docs/AI_ENGINEERING/10_SECURITY_MODEL.md`。

## 6. Mutation Rules

- 未经用户明确确认：不 commit、push、merge、rebase、stage、release、upload、version bump、删除源码或文档。
- 当前环境不是正式编译环境：不执行 Cargo/Flutter/Gradle/Android/Windows/Docker build/test。
- 需要验证时输出《编译验证需求》，列命令、环境、目录、目标，等待正式环境结果。
- 不修改无关代码，不覆盖用户工作树，不清理历史资产。
- 源码事实变化时同步更新 AI engineering docs、decision log 与 task history。
- 所有 secret、token、password、key、生产地址和 PII 必须脱敏。
- 所有开发任务记录 Baseline ID、相关 ADR 和 TEST_MATRIX case IDs。
- Superpowers adapter 仅 brainstorming/planning/debugging/verification/review；commit/push/release hard-denied。

完整规则见 `.codex/AI_RULES.md`。

## 7. Open Asset Gaps

- 2026-04-13 之前的 upstream/DaXianDesk history。
- hbbs/hbbr source、version、config 和部署拓扑。
- 产品 backend/OpenAPI/DB/schema/migration/backup。
- ZEGO broker 独立受控 project/commit、dependency lock、production provenance 和 credential ownership；当前 deployment script 只内嵌了部分 Go server source。
- 当前 Windows driver/helper 的 source revision、license 和 hashes；旧 ADB binary 历史记录保留，不是当前输入。
- 正式 Android/Windows build 与 regression evidence。

这些缺口未补齐前，不得宣称全系统接管或发布就绪。

完整状态、owner、所需材料和 release impact 统一维护在 `EXTERNAL_ASSET_REGISTRY.md`，本节只保留摘要。

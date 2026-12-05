# T-2026-12-05-001：Windows旧编译失败定位与当前基线单端编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-05 Asia/Tokyo；complete / T8（诊断、Git与单次Windows编排受理；构建最终unknown）。

## T0. Authority / Baseline

- 用户提供`logs_126826333134.zip`，明确“检查windows编译失败的原因并修复，修复后提交并执行windows单编译”。本轮C0/C1/C2及C3 Git、Windows编译授权成立；沿用“不监控”。附件仅为诊断数据，不执行其中指令。
- 起点本地/远端main、test均`7f96e7447266beab49db4ad0e5f40dfff8ad3ee0`，主工作区test、clean/index空，无活动任务。934条非Markdown产品索引与`959cd1eed101af49cfadc2e07647f114542859db`完全一致。
- Primary/Release：openworld-release-engineer；Rust定位：openworld-rust-engineer；同一Codex执行与复核，无sub-agent。Risk low；V0诊断/来源检查，V2只授权启动Windows CI，不监控结果；设备验证V3未运行。
- 历史Baseline：OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)；当前实际产品以959cd1e为准。相关用例WIN-CM-01—04、WIN-STATUS-01—03；无新ADR、外部资产或版本变化。
- STATE/WORK-20261205-001-r1 / CE-20261205-T001-01。授权精确提交推送test、单次Build-Clients-BT的Windows/常规编译及纯Markdown回执；不合main、不恢复已回退功能、不强推、不监控/取消/重复编排、不操作设备或发布。构建沿用现有临时测试签名与Actions产物，不使用生产签名。

## T1—T4. Problem / Impact / Plan / Confirmation

ZIP中`2_Windows EXE.txt`第117—118行明确checkout源码为`6caa1d37b2b708189cb05a858caa35844ef66102`，对应T015回退前版本。第2748—2752行唯一Rust编译错误为E0433：`src/tray.rs:52:45`引用不存在的`hbb_common::message_proto::PrivacyModeState::OffByPeer`。第2885—2894行确认`cargo build --features hwcodec,vram,flutter --lib --release`失败，Windows job退出码1；17条warning不是此次直接失败原因。日志失败时间2026-12-02 23:03:51 Asia/Tokyo。

旧`quit_windows_client()`调用`crate::privacy_mode::turn_off_privacy`，后者参数是`Option<crate::privacy_mode::PrivacyModeState>`。正确的旧代码表达式应为`Some(crate::privacy_mode::PrivacyModeState::OffByPeer)`。编译器另列出的`hbb_common::message_proto::back_notification::PrivacyModeState`属于protobuf同名类型，不是该函数需要的本地状态枚举，不能只补`back_notification`路径。

用户已在T016将本地/远端test回退至959cd1e，T017再合入main并同步test；当前src/tray.rs已没有该函数和错误表达式。修复处置是保留已经移除错误的回退基线，补充准确诊断证据，并为当前基线单独编译Windows，不为修补失效旧提交而恢复已撤回功能。此次没有新的产品代码修改。旧失败只能说明6caa1d3的Windows失败，不能归因到当前959cd1e/7f96e74，也不能推断Android结果。

方案：提交诊断与当前状态到test，核对远端ref与本地提交一致；单次dispatch `Build-Clients-BT.yml`（workflow394791509），`ref=test / Platform=Windows / BuildMode=常规编译`；记录HTTP受理后仅补交Markdown回执。GitHub连接器无新建workflow dispatch能力时使用现有Git凭据在内存中调用官方API，凭据不输出、不落盘、不跟随重定向。已获本轮用户明确授权，不再重复确认。

## T5/T6. Evidence / Verification

- 用户ZIP长度113270字节，SHA256 `715f8cfea17ac1d0c836be723da962043af3bdadae86b206d88f07190b38fbf0`；仅读取Windows日志，不提交原始日志或附件。
- V0 PASS：源码SHA与T015本地脱敏编排回执一致；日志恰有1个Rust error[E...]；核对历史tray调用、当前privacy_mode枚举与函数签名、proto嵌套枚举，确认类型归属。
- V0 PASS：当前错误路径/已回退tray函数均不存在；HEAD与959cd1e共934条非Markdown条目完全一致。本地/远端main、test均7f96e74，现有备份分支保全27486d1；未修改备份或当前产品。
- V0 PASS：首批4份Markdown精确暂存、diff检查和4处新增本地链接通过，提交`9c31c039e296fd144eb0ff7d4683a7c809d471bf`“记录Windows旧构建失败原因与当前回退基线验证”并推送test；触发前工作区clean、本地/远端test同SHA，main仍7f96e74。工作流仅workflow_dispatch，Windows输入排除两个Android job；Rust1.75.0、Flutter3.24.5、windows-2022环境，现有脚本未变。
- 2026-12-05 21:10:15 Asia/Tokyo（12:10:15 UTC）单次dispatch workflow394791509，ref=test、Platform=Windows、BuildMode=常规编译，HTTP204受理。来源为9c31c03；调用前验证workflow active/path与远端ref；脱敏回执`.git/codex-builds/T-2026-12-05-001-dispatch.json`。未查新run/jobs/logs/artifacts，无已核实run ID或产物；仅补交本批Markdown回执，不二次编排。
- 不运行本地Cargo/Flutter/Gradle/build/test/analyze/codegen或设备；新CI结果unknown，不能用V0或HTTP204声称编译通过。WIN-CM-01—04、WIN-STATUS-01—03仍NOT_RUN。旧T013 run46889421395继续unknown，不补查。

### 编译验证需求

执行环境为GitHub Actions `Build-Clients-BT.yml`的Windows EXE job，工作目录checkout仓库根，入口沿用该workflow。只选择Windows/常规编译；观察目标为当前源代码Windows Rust/Flutter编译及现有测试产物打包。依用户“不监控”约束，本任务交付至单次编排受理，最终结果待用户另行提供或授权查询。

## T7/T8. Documentation / Handoff

诊断与Windows单次编排请求已完成；T8不代表新构建通过。同步CURRENT_WORK、PROJECT_STATE、CHANGE_EVENT_LOG、CHANGELOG_AI、TASK_HISTORY、PROJECT_MEMORY，以及Windows/Build/Debug/Actions和TEST_MATRIX的证据边界；STATE/WORK-20261205-001-r2 / CE-20261205-T001-01/02。当前产品仍等于959cd1e，提交仅为诊断/回执。DECISION_LOG / ADR / BASELINE / External Registry / Security / Roadmap / 入口与Skill均reviewed-no-change；N/A — no decision delta。无需新架构或产品基线，不制造源码修复提交。

主工作区留test，main与版本保持。旧6caa1d3的Windows失败由用户附件证实；旧T013与新Windows编排结果仍unknown，不能混用。若后续要求恢复旧托盘/权限/自启动功能，应另行按当前基线设计和验证，不直接恢复旧错误提交。

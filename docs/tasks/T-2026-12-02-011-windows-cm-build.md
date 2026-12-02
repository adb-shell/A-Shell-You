# T-2026-12-02-011：Windows被控提示修改提交与Windows编译

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)，2026-12-02 Asia/Tokyo；complete / T8（Git交付与Windows V2编译）。

## T0. Authority / Baseline

- 当前用户明确“提交并仅编译windows”，授权精确stage/commit、为CI推送origin/test及一次现有Windows工作流编排。主分支、版本、Android、生产发布均不在范围；历史授权不继承。
- 起点test/de1fff597f75f91e3cfcb2a1f7d3e7e82d33874e，main及远端test同SHA；11份T010成果（2Dart+9Markdown），index空，无活动任务。保全全部既有成果，不增加产品逻辑。
- Primary：openworld-release-engineer；Flutter/Rust/Security复核沿用[T010](T-2026-12-02-010-windows-cm-hidden.md)；同一Codex执行，无子代理。风险medium；本次目标V2，WIN-CM-01—04等V3仍待设备验收。
- Baseline：[Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，ID OW-BL-2026-11-21-956ecf4-embedded-adb-worktree；实际源码起点de1fff5。STATE/WORK-20261202-011-r1 / CE-20261202-T011-01。ADR/Decision：N/A — no decision delta。

## T1—T4. Scope / Impact / Plan / Confirmation

提交T010成果及本交付记录，说明“隐藏Windows被控连接提示窗口”；精确暂存后核对文件集合、diff和新增本地链接，再commit/push test。推送后核对完整HEAD与远端ref一致，再单次POST `.github/workflows/Build-Clients-BT.yml`，ref=test、Platform=Windows、BuildMode=常规编译。响应不明确不自动重复请求。

当前workflow仅workflow_dispatch，Windows job条件仅Windows/Both，Android job条件仅Android/Both；Windows2022/x64、Rust1.75、Flutter3.24.5及既有缓存、临时测试签名、EXE/ZIP与Actions产物保持。工作流无Git回写/生产发布。本轮不修改workflow，不在本机执行product build，不合main，不改版本，不执行设备验收。

GitHub连接器没有dispatch接口，本机gh不可用时使用既有Git认证在内存向GitHub REST发起请求；不输出/落盘凭据。只读构建结果优先连接器。恢复点为de1fff5，回滚需正常新提交，不强推或重写历史。无外部资产变化；EXT-BUILD-004/EXT-CI-001沿用既有CI。

## T5/T6. Execution / Verification

- V0：12文件精确暂存，产品差异、暂存diff检查及13处新增本地链接通过。提交`b2088a33e80fa86825d2cb4bfe5fec5f8f0350b3`“隐藏Windows被控连接提示窗口”，205增/6删；push origin/test成功，触发前工作区clean、完整远端ref与HEAD一致。
- 2026-12-02 21:33:26 Asia/Tokyo，单次workflow394791509、ref=test、Platform=Windows、BuildMode=常规编译，HTTP204。脱敏回执`.git/codex-builds/T-2026-12-02-011-dispatch.json`，凭据仅在内存。
- [run46882286211](https://github.com/adb-shell/A-Shell-You/actions/runs/46882286211)，run_number30、attempt1、head_sha精确b2088a3。Windows EXE job143464226828于21:50:00 Asia/Tokyo **SUCCESS**，工作流最终 **SUCCESS**；Android Native143464229425与Android APK143464231636均 **skipped**。V2 PASS，仅Windows构建。
- V1/V3/V4：NOT_RUN；V5：N/A。Windows行为验收不以编译成功替代。

### 产物与证据

| Artifact | ID / Size | SHA256 |
|---|---|---|
| [openworld-windows-x64.exe](https://github.com/adb-shell/A-Shell-You/actions/runs/46882286211/artifacts/15604073407) | 15604073407 / 41,715,608 bytes | 2b1b0bd1084293392b0db9bbe8c9c92ded4af7a28613b3f15bb5b16082bfc1a4 |
| [openworld-windows-x64.zip](https://github.com/adb-shell/A-Shell-You/actions/runs/46882286211/artifacts/15604763850) | 15604763850 / 49,563,259 bytes | 9821906614ef465e3d5aba3d99da58c8ad121233e7be1069594bcc328b4cabbc |
| Windows build-info-30-1 | 15603858692 / 70,236 bytes | d113512264f8c7662eaf7b0c16de973d0ad5ce39e0597567352ce5c28b77811e（artifact ZIP） |

已读取build-info archive并核对其SHA256；build-info.json的source/run/attempt/常规编译与本次匹配，Rust1.75.0/Flutter3.24.5。SHA256SUMS中的EXE/ZIP与Actions artifact digest一致；4份Authenticode记录均Valid，签名为runner临时自签名测试证书，不等于用户设备信任或生产发布。编译、Release ZIP内容/哈希检查、portable EXE、临时证书清理及三项上传均成功。证据摘要`.git/codex-builds/T-2026-12-02-011-build-evidence.json`不含凭据。

未下载或执行成品EXE/ZIP进行本机验收；WIN-CM-01—04仍NOT_RUN。测试产物保留14天，ZIP需完整解压运行。

## Security / Release / Documentation

仅使用既有origin/test与CI入口，认证限GitHub，不涉及生产凭据或部署。沿用临时自签名测试产物，不声称生产发布。记录build/source/run/artifact证据，结果与内存同步后纯Markdown补交，不再次编排。

## T7/T8. Handoff

source commit b2088a3已提交推送，单次Windows构建成功；结果与产物已回填，同步Task/State/Work/Changelog/History/Event、Windows合同、TEST_MATRIX及Build/Debug/Actions记录。STATE/WORK-20261202-011-r2 / CE-20261202-T011-01/02/03，N/A — no decision delta；ADR/Baseline/External Registry/规则/Skills无变化。

交付回执纯Markdown补交push test，不二次编排；回执提交与b2088a3的非Markdown产品tree保持一致。保留test，main/de1fff5及版本/工作流保持；未合main、构建Android、安装运行设备或发布。下一验证为Windows真实设备WIN-CM-01—04，不在本次执行范围。

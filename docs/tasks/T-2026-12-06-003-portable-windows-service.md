# T-2026-12-06-003：Windows便携服务、托盘与30秒恢复

依据[TASK_TEMPLATE](../../TASK_TEMPLATE.md)；2026-12-06 Asia/Tokyo；complete/T8（源码与V0交付，V2/V3尚未执行）。

## T0—T4. Authority / Baseline / Design

用户明确授权win分支保留自解压单EXE、双击经UAC以管理员运行，配置自动服务，已有服务不重复创建，重启后台运行且保留停止/卸载。随后追加：停止/卸载后再次双击恢复；普通双击和开机只启动托盘；主PC窗口×断开并关闭全部远程窗口、主窗口从任务栏隐藏至托盘，－仅正常最小化，双击托盘打开主界面；托盘右键停止运行并退出，增加30秒守护。用户通过明确选项确认“主动退出也在30秒后恢复；卸载时停用守护”，并要求菜单简洁、不添加恢复时间说明。上述最新规则替代实施前阶段的停止/退出持久停用草案。

C2编辑授权；本任务没有提交、推送、编译、部署、宿主SCM/注册表写入或设备重启授权。起点win/c1cac5b，与main/test同基点；保全T002默认完整权限未提交成果。历史Baseline OW-BL-2026-11-21-956ecf4-embedded-adb-worktree / [Baseline29](../BASELINE/29_EMBEDDED_ADB_ALIGNED_BASELINE_2026-11-21.md)，实际以c1cac5b为准。Primary openworld-master，Rust/Flutter/Release/Security由同一Codex按领域技能核对，未派生agent。风险high，正式Windows构建V2与生命周期/权限/重启V3不可由V0替代。

## T5. Final implementation

- `libs/portable/manifest.xml`仅提升自解压launcher；UAC拒绝时不运行。内层runner manifest保持。payload落在系统API确定的Program Files/OpenWorldPortable/build-<timestamp>，仅SYSTEM/管理员可写；路径/重解析点/嵌入摘要校验，版本隔离和配置互斥锁。原下载EXE可移动；分发仍单EXE，但服务需要持久文件与系统登记。
- `windows_portable_service.rs`创建/复用同名OpenWorld服务，AutoStart、固定受保护路径、--service。已知旧安装的SCM对象也复用并切至当前payload，不覆盖旧安装文件；陌生同名服务拒绝覆盖。旧版本运行目录保留，失败尝试恢复原服务路径/状态。配置经仅SYSTEM/管理员可读目录交接；保留既有SYSTEM身份和非空配置，持久化失败向上返回。
- `windows_portable_watchdog.rs`独立SCM服务OpenWorldWatchdog，显示名“开放世界运行守护”，AutoStart；只在用户安装启用后运行。监测服务与已登录Explorer会话的托盘，缺失约30秒后恢复；已有服务查询失败不视为不存在。用户Stop/Exit记录毫秒截止时间，主动退出也恢复。只拉起--tray、不打开主界面；服务内--server意外退出也延迟30秒重试。没有登录桌面时不尝试显示托盘。
- 卸载先在受保护注册表发布Removed，再停止并删除守护/主服务、Run及应用列表入口。守护在配置锁下再次检查撤销，不抢占正在卸载的锁；不会在卸载后重建。下一次用户双击/Start可重新配置两项服务。停止/退出是临时操作，卸载才停用守护；运行文件和配置保留。
- 普通双击--portable-managed仅配置并启托盘后结束，不进入Flutter。登录Run:OpenWorldPortableTray只执行--tray。Local mutex每个登录会话一个受管理托盘；Windows托盘保持可见，双击按系统双击时间恢复主窗口，右键有Open/Stop/启动/卸载/停止运行并退出程序，按用户要求没有恢复时间附注。退出通过会话内主窗口消息关闭主GUI进程，再退出托盘，守护独立保留。
- 主窗口×只针对DesktopTabType.main：确保托盘、保存位置，明确关闭Rust outgoing sessions，逐一关闭所有native子窗口，成功后隐藏主窗口并移出任务栏；失败保留主界面并报告。关闭代次阻止正在创建的子窗口晚到，清理窗口登记，恢复焦点后重新登记主窗口。活动窗口为空时Windows不再退出主引擎。－继续windowManager.minimize，保持会话；Connection Manager/installer关闭分支不改。
- 本地build.cmd与Build-Clients-BT使用独立manifest校验，不再修改共享res/manifest.xml；输出仍PC-Bulid/openworld.exe和openworld-windows-x64.exe，Release ZIP保留。旧完整安装器自动更新入口在managed runtime禁用，应运行新版便携EXE。复用common FFI，无generated/protobuf/Android/API/版本变更、无新增crate；只增加已有winapi features。

## T6. Verification

V0已执行：git diff --check；两个Cargo TOML解析、Rust/portable版本2.0.26保持；portable XML requireAdministrator/uiAccess=false、inner manifests与HEAD一致；本地/Actions打包PowerShell块语法解析（未运行脚本）；共享Rust path模块存在；分支win/index空。人工核对SCM创建/更新/停止/删除、守护30秒截止/退订/锁竞争、托盘会话去重、双击/退出路由、全部窗口关闭与会话清理、非Windows条件。新增Markdown相对链接另行核对。

当前PATH未发现rustfmt/cargo/flutter；未安装依赖、未执行build/test/analyze/codegen，未在宿主创建服务或写注册表。V0不证明Rust/Dart/C++编译或Windows运行；WIN-SVC-01—16全部正式运行NOT_RUN，尤其守护服务安装/升级回滚、正常及强制退出后计时、卸载竞态、多用户登录、实际重启、主窗口×的远程断开及任务栏消失。不能用旧CI或源码检查宣称“完美”实测；Windows启动策略、Explorer和SCM调度会影响具体启动时刻。

《编译验证需求》：正式Windows环境、仓库根执行build.cmd，或获准后Build-Clients-BT Windows/常规编译；Rust1.75.0、Flutter3.24.5及PC-Build.md环境。验证单EXE和内层manifest、Release bundle、服务/守护固定路径及所有WIN-SVC用例。不得自动在开发宿主安装服务/重启。

## T7/T8. Documentation / Handoff

当前diff共41文件，包含25份产品/构建文件，其中包含T002三份已有文件的继续修改；保留T002原完整权限/Custom语义。新增相对Markdown链接及新增行空白检查通过，既有无关空白未改。同步Module/Windows/Build/Security、TEST_MATRIX、[ADR-0033](../ADR/0033-portable-windows-service.md)/D-041与STATE/WORK/CHANGELOG/HISTORY/MEMORY/EVENT，STATE/WORK-r4 / CE-03。外部资产registry评估无新依赖/资产；锁定依赖的tray事件及multi-window销毁回调按源码核对，不改依赖版本。

回滚：撤销本任务源码；已配置的服务必须用卸载入口撤销守护和主服务，不能只停止主服务。旧运行目录保留以支持升级失败恢复和再次双击。源码与V0交付，V2/V3待验，留win工作区；main/test/版本保持，未stage/commit/push/编译/监控/部署。

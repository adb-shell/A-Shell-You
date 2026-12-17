# T-2026-12-17-002 Android Native APT 超时与重试

## T0–T4 范围与决定

起点 test/ba4712a，参考 [Baseline28](../BASELINE/BASELINE_INDEX.md)。用户要求仅工作区优化，不提交、推送或编译。朋友的日志显示两次索引更新达到 180 秒上限，另一次 SSL 连接超时。目标是让慢速节点有更多时间并能从短时网络故障恢复。

## T5–T8 变更与验证

官方、Kernel.org、MIT、Princeton 顺序最多两轮。每次重新建索引，首个更新成功后仅安装一次。保留 HTTPS、_apt 和 Ubuntu 官方签名验证。仅调整 Android Native 依赖步骤、脚本、离线用例与文档。回滚时一起还原对应差异。

时间预算为 8 × (3 × 30 + 315) + 15 + 615 = 3870 秒，含终止宽限，步骤 70 分钟，作业 180 分钟。静态核对，未运行测试或编译。

《编译验证需求》用户后续授权提交并推送 test，单次触发 GitHub Actions 的 Build OpenWorld Clients-BT，使用 test / Both / 常规编译。按要求不监控，受理后不查询运行状态、日志或产物，最终结果未知。

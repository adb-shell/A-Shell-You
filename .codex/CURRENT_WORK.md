# OpenWorld Current Work Registry

## 1. Active Tasks

[T-2026-12-23-003](../docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md) · active / T6（修复已写入，V0静态通过；待提交/构建/真机复测）。修复T002的ADB helper反射签名回归：`setFormat(int)`单参数恢复；其余见任务。CE-20261223-T003-01。

## 2. Concurrent Session Rules

- Different Task IDs may coexist only when file/module scope is separable and ownership is explicit.
- A second session seeing the same active Task ID may recover context, but must not resume T5 until the user confirms continuation and T0 is revalidated.
- If task scope overlaps another active row, stop at the concurrency gate and request coordination；do not overwrite or silently assume ownership.
- Missing event references、Baseline/HEAD drift、contradictory T-state or an uncertain owner changes status to `stale-review-required` or `conflict`；time alone does not prove stale.
- Closed rows are not deleted as an event；their detailed history moves to `CHANGELOG_AI.md` and `TASK_HISTORY.md`, while this file keeps only the latest closed pointer.

## 3. Allowed Status Values

`active / awaiting-confirmation / blocked / paused / handoff / stale-review-required / conflict / complete / cancelled / none`

## 4. Last Closed Task

[T-2026-12-23-002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) · complete / T8（V0+V2 PASS；V3/V4 NOT_RUN）· CE-20261223-T002-01/02。无障碍与ADB Shell双入口上半屏遮罩、两侧栏15行及遮罩按钮组、字段41追加23—25、ADR-0034/D-042、文档/矩阵/记忆同步；源码26b5426已push test，用户并发712a48c/3eda090保留在其上；用户手动run51108909873/#57（3eda090）Android Native/APK与Windows EXE三job全success，V2 PASS。未运行真机/安全V3/V4；本地预览与CI日志artifacts未提交。

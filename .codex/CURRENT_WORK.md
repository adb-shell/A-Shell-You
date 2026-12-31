# OpenWorld Current Work Registry

## 1. Active Tasks

[T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · implementing / T6（ADB通话遮罩源码与文档已写入，V0静态核对；待提交/push/双端云编译与回执）。CE-20261231-T001-01。

## 2. Concurrent Session Rules

- Different Task IDs may coexist only when file/module scope is separable and ownership is explicit.
- A second session seeing the same active Task ID may recover context, but must not resume T5 until the user confirms continuation and T0 is revalidated.
- If task scope overlaps another active row, stop at the concurrency gate and request coordination；do not overwrite or silently assume ownership.
- Missing event references、Baseline/HEAD drift、contradictory T-state or an uncertain owner changes status to `stale-review-required` or `conflict`；time alone does not prove stale.
- Closed rows are not deleted as an event；their detailed history moves to `CHANGELOG_AI.md` and `TASK_HISTORY.md`, while this file keeps only the latest closed pointer.

## 3. Allowed Status Values

`active / awaiting-confirmation / blocked / paused / handoff / stale-review-required / conflict / complete / cancelled / none`

## 4. Last Closed Task

[T-2026-12-23-003](../docs/tasks/T-2026-12-23-003-adb-private-overlay-fix.md) · 已提交 05c29b1 并同步 main/test（历史回执见任务与 TASK_HISTORY）；此前 [T-2026-12-23-002](../docs/tasks/T-2026-12-23-002-half-screen-mask.md) complete / V0+V2，V3/V4 NOT_RUN。

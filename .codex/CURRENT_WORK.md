# OpenWorld Current Work Registry

## 1. Active Tasks

[T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · implementing / T6（5 MB 头像、空白头像 shader 修复、无障碍近似还原已写入；V0 静态核对，待提交/push/双端构建回执）。CE-20261231-T002-01。

## 2. Concurrent Session Rules

- Different Task IDs may coexist only when file/module scope is separable and ownership is explicit.
- A second session seeing the same active Task ID may recover context, but must not resume T5 until the user confirms continuation and T0 is revalidated.
- If task scope overlaps another active row, stop at the concurrency gate and request coordination；do not overwrite or silently assume ownership.
- Missing event references、Baseline/HEAD drift、contradictory T-state or an uncertain owner changes status to `stale-review-required` or `conflict`；time alone does not prove stale.
- Closed rows are not deleted as an event；their detailed history moves to `CHANGELOG_AI.md` and `TASK_HISTORY.md`, while this file keeps only the latest closed pointer.

## 3. Allowed Status Values

`active / awaiting-confirmation / blocked / paused / handoff / stale-review-required / conflict / complete / cancelled / none`

## 4. Last Closed Task

[T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · complete / V0+V2 PASS（V3/V4 NOT_RUN）；源码 `d4f8e7b` + `36964a9`，run 52961673780 / #61 三 job success。随后由 T-2026-12-31-002 增量修订。

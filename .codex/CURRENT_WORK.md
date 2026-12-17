# OpenWorld Current Work Registry

## 1. Active Tasks

无活动任务。工作区交接见 [PROJECT_STATE.md](PROJECT_STATE.md)，重新开始前核对已有差异。

## 2. Concurrent Session Rules

- Different Task IDs may coexist only when file/module scope is separable and ownership is explicit.
- A second session seeing the same active Task ID may recover context, but must not resume T5 until the user confirms continuation and T0 is revalidated.
- If task scope overlaps another active row, stop at the concurrency gate and request coordination；do not overwrite or silently assume ownership.
- Missing event references、Baseline/HEAD drift、contradictory T-state or an uncertain owner changes status to `stale-review-required` or `conflict`；time alone does not prove stale.
- Closed rows are not deleted as an event；their detailed history moves to `CHANGELOG_AI.md` and `TASK_HISTORY.md`, while this file keeps only the latest closed pointer.

## 3. Allowed Status Values

`active / awaiting-confirmation / blocked / paused / handoff / stale-review-required / conflict / complete / cancelled / none`

## 4. Last Closed Task

[T-2026-12-17-003](../docs/tasks/T-2026-12-17-003-repository-cleanup.md) · complete / T8 · CE-20261217-T003-01。客户端目录、文档和工具整理留在 test 工作区，未提交、推送或编译。

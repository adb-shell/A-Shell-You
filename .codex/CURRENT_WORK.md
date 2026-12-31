# OpenWorld Current Work Registry

## 1. Active Tasks

无。

## 2. Concurrent Session Rules

- Different Task IDs may coexist only when file/module scope is separable and ownership is explicit.
- A second session seeing the same active Task ID may recover context, but must not resume T5 until the user confirms continuation and T0 is revalidated.
- If task scope overlaps another active row, stop at the concurrency gate and request coordination；do not overwrite or silently assume ownership.
- Missing event references、Baseline/HEAD drift、contradictory T-state or an uncertain owner changes status to `stale-review-required` or `conflict`；time alone does not prove stale.
- Closed rows are not deleted as an event；their detailed history moves to `CHANGELOG_AI.md` and `TASK_HISTORY.md`, while this file keeps only the latest closed pointer.

## 3. Allowed Status Values

`active / awaiting-confirmation / blocked / paused / handoff / stale-review-required / conflict / complete / cancelled / none`

## 4. Last Closed Task

[T-2026-12-31-002](../docs/tasks/T-2026-12-31-002-call-mask-followup.md) · complete / T8（V0+V2 PASS；V3/V4 NOT_RUN）· CE-20261231-T002-01/02。5 MB 头像、自定义头像 shader 空白修复、无障碍近似还原与跨通道互斥；源码 `a52cc73` + 修复 `7328288` 已 push test；run 52972187536 / #63 attempt1 三 job 全 success，前序 #62 APK 因 package-private 失败后修复重跑。未提交 artifacts/cleanup 日志。

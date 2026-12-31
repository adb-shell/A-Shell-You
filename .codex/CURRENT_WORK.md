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

[T-2026-12-31-003](../docs/tasks/T-2026-12-31-003-call-mask-opaque-accessibility.md) · complete / T8（V0+V2 PASS；V3/V4 NOT_RUN）· CE-20261231-T003-01/02。无障碍 API34+ alpha255 + 干净窗口截图注入；API<34 row stride 回退；默认头像资产；源码 `228cb97`→`de37e05`→`6a6ab09` 已 push test；run 52980414176 / #66 三 job 全 success；#64/#65 APK 失败后修复重跑。未提交 artifacts/cleanup 日志。

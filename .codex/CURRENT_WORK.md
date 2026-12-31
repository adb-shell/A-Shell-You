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

[T-2026-12-31-004](../docs/tasks/T-2026-12-31-004-call-clean-frame-frozen.md) · complete / T8（V0+V2 PASS；V3 NOT_RUN）· CE-20261231-T004-01/02。无障碍通话 PC 卡帧：HARDWARE 位图 `copy(ARGB_8888,false)` 软件化修复注入帧被静默丢弃；原生注入期跳过 100ms 过期判断。源码 `945c4d6` 已 push test；run 52984022558 / #67 三 job 全 success；V3 真机未执行。未提交 artifacts/cleanup 日志。

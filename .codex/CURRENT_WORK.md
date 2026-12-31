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

[T-2026-12-31-001](../docs/tasks/T-2026-12-31-001-android-call-mask.md) · complete / T8（V0+V2 PASS；V3/V4 NOT_RUN）· CE-20261231-T001-01/02。ADB Shell 通话遮罩（PC 面板/头像/名称/三样式、字段41 `call_on/call_off` + 26—31、App 渲染 PNG、helper 双非采集层、`full/half/call` 互斥）；源码 `d4f8e7b` + 修复 `36964a9` 已 push test；run 52961673780 / #61 attempt1 三 job 全 success；前序 #60 失败已修复重跑。未运行真机/安全 V3/V4；`artifacts/` 不提交。

# Round Run Log Template

## Purpose

这份模板用于记录某一轮真实执行的运行日志。

目标是让每一轮执行后，团队能够快速回答：

- 这一轮派发了什么
- 哪些角色完成了
- 哪些角色卡住了
- 哪些问题是系统问题，不只是实现问题

## Template

```markdown
# <Feature> <Round> Run Log

## Basic Info

| Field | Value |
|------|------|
| `feature` | `<feature>` |
| `round` | `<round>` |
| `started_at` | `<timestamp>` |
| `ended_at` | `<timestamp or pending>` |
| `status` | `in_progress / completed / blocked` |

## Gates

- [ ] Pre-execution gate passed
- [ ] Pre-reconciliation gate passed

## Dispatch Summary

- Role: `<role>`
  Task: `<task_id>`
  Status: `<pending / done / blocked>`
  Notes: `<short note>`

## Validation Summary

- Validation status: `<pass / concerns / fail>`
- Blocking deviations: `<count>`
- Non-blocking deviations: `<count>`

## What Worked

- `<short point>`

## What Broke

- `<short point>`

## System Learnings

- `<which artifact was unclear>`
- `<which gate caught a real problem>`
- `<what should be improved before next round>`

## Next Action

- `<next step>`
```

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化轮次运行日志模板` | `Codex` |

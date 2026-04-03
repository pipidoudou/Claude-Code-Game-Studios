# Validation Report Alignment Checklist

## Purpose

这份清单用于校对：

- 人类可读的验证报告文档
- 结构化 JSON 验证报告

目标是避免验证结果在“人读版本”和“程序消费版本”之间分叉。

## Applies To

当前首先用于：

- [docs/coin-collection-validation-report.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-validation-report.md)
- [docs/examples/coin-collection-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-validation-report-example.json)

## Alignment Rules

- [ ] `report_id`、`feature`、`phase` 一致
- [ ] `source_contract`、`source_task_pack` 一致
- [ ] `summary.status` 一致
- [ ] `blocking_count`、`non_blocking_count`、`passed_count` 一致
- [ ] 如果报告带了 `root_cause`，`level`、`judgement` 一致
- [ ] 如果报告带了 `root_cause`，`preconditions_checked` 与文档中的“已核对前提”一致
- [ ] 文档版列出的每个 `check_id`，JSON 中都有
- [ ] 文档版列出的每个 `deviation_id`，JSON 中都有
- [ ] 文档版列出的每个 `root_cause_level`，JSON 中都有
- [ ] 文档版列出的每个 `action_id`，JSON 中都有
- [ ] `owner_role`、`priority`、`blocking` 没有冲突
- [ ] 文档版提到的目标对象，在 JSON 的 `target` / `related_targets` 中可追溯
- [ ] 文档版的修正动作，在 JSON 的 `recommended_actions` 中可追溯

## Source-Of-Truth Rule

当前阶段建议：

- 报告意图和解释：以文档版为主
- 结构字段和程序消费形式：以 JSON 为主

如果两者冲突：

1. 先确认 schema
2. 再修文档版
3. 最后修 JSON

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化验证报告文档版与 JSON 版的对齐清单` | `Codex` |
| `2026-04-01` | `补充 root_cause 相关字段的对齐检查项` | `Codex` |

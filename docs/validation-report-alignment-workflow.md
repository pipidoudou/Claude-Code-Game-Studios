# Validation Report Alignment Workflow

## Purpose

这份文档定义什么时候、为什么、以及如何运行验证报告对齐检查。

目标是让验证报告在进入 `architect` 或 `orchestrator` 消费前，先通过一次一致性 gate。

## Why This Check Exists

如果验证报告文档版和 JSON 版分叉，会直接影响：

- `architect` 对偏差的理解
- `orchestrator` 生成下一轮修正任务
- 主控对当前阶段是否通过的判断

## When To Run

建议在下面这些时机运行：

1. 新建一个 feature 的结构化验证报告样例后
2. 更新文档版验证报告后
3. 更新 JSON 验证报告后
4. `architect` 准备据验证结果生成修正任务前
5. `orchestrator` 准备进入 reconciliation 前

如果报告已经开始承载 `root_cause`，也应一起检查下面这些字段是否同步：

- `root_cause.level`
- `root_cause.judgement`
- `root_cause.preconditions_checked`
- `deviations[].root_cause_level`

## Standard Command

```bash
bash tools/check-validation-report-alignment.sh \
  docs/coin-collection-validation-report.md \
  docs/examples/coin-collection-validation-report-example.json
```

## Expected Outcomes

### Pass

说明文档版和 JSON 版在当前受检范围内一致，可以继续进入 reconciliation。

如果 `root_cause` 已对齐，`architect` / `orchestrator` 可以继续按该层级生成 follow-up tasks。

### Fail

说明至少有一处真实分叉，或一处重要表达尚未同步。

建议处理顺序：

1. 先确认 schema
2. 再修文档版验证报告
3. 最后修 JSON
4. 重跑对齐检查直到通过

优先避免这类分叉：

- 文档写的是 `framework_init`，JSON 写成 `business_logic`
- 文档中的 symptom 和 JSON 的 `root_cause_level` 不一致

## Relationship To Other Docs

- 验证报告 schema 见 [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
- 对齐清单见 [docs/validation-report-alignment-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-alignment-checklist.md)
- `Coin Collection` 工件索引见 [docs/coin-collection-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-artifact-index.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化验证报告对齐检查的标准工作流说明` | `Codex` |
| `2026-04-01` | `补充 root_cause 相关字段的对齐要求` | `Codex` |

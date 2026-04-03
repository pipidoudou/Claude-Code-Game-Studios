# Task Pack Alignment Workflow

## Purpose

这份文档定义什么时候、为什么、以及如何运行 [tools/check-task-pack-alignment.sh](/Users/_work/code/Claude-Code-Game-Studios/tools/check-task-pack-alignment.sh)。

目标是让任务包对齐检查成为标准工作流的一部分，而不是“想起来才跑”的辅助脚本。

## Why This Check Exists

当前系统同时存在两种任务包表达：

- 人类可读文档版
- 结构化 JSON 版

两者并存是有价值的，但也天然有分叉风险。

最常见的问题有：

- 文档版更新了任务边界，JSON 没更新
- JSON 新增了交接角色，文档版没写
- 验证输入或交付物在两边口径不同
- 主控和执行 Agent 分别消费不同版本，导致流程漂移

这个检查脚本就是用来尽早抓这种分叉。

## When To Run

建议在下面这些时机运行：

1. 新建一个 feature 的结构化任务包后
2. 更新文档版任务包后
3. 更新 JSON 任务包后
4. `architect` 调整任务边界后
5. `orchestrator` 准备按 JSON 任务包推进执行前

一句话原则：

`只要任务包任一侧发生变化，就应该重新跑一次对齐检查。`

## Current Scope

脚本当前会检查这些维度：

- task count
- `task_id` coverage
- `role`
- `goal`
- `inputs` coverage
- `must_produce` coverage
- `handoff_to`
- `must_not_change`
- `validation`
- `success_definition`

它已经不只是检查“结构存在”，也会开始检查关键内容是否对齐。

## Standard Command

```bash
bash tools/check-task-pack-alignment.sh \
  docs/coin-collection-agent-task-pack.md \
  docs/examples/coin-collection-task-pack-example.json
```

## Expected Outcomes

### Pass

说明文档版和 JSON 版在当前受检范围内是一致的，可以继续往下走。

### Fail

说明至少有一处真实分叉，或一处重要表达尚未同步。

处理顺序建议：

1. 先看失败项属于哪一层
2. 如果是任务意图问题，先回到契约
3. 如果是表达遗漏，先修文档版任务包
4. 再修 JSON
5. 重新运行检查直到通过

## Source-Of-Truth Rule

当前阶段建议：

- 任务意图、边界、说明：以文档版任务包为主
- 结构字段和程序消费形式：以 JSON 为主

如果脚本报错两边不一致，不要只改一边就结束。

应该遵循：

1. 先确认契约
2. 再修文档版
3. 最后修 JSON

## Relationship To Other Docs

- 工件索引见 [docs/coin-collection-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-artifact-index.md)
- 对齐清单见 [docs/task-pack-alignment-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/task-pack-alignment-checklist.md)
- 任务包 schema 见 [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md)

## Recommended Next Step

后续可以把这条检查进一步接到更高层流程里，例如：

- feature 工件维护流程
- `orchestrator` 的 pre-execution gate
- 更通用的 system check 入口

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化任务包对齐检查的标准工作流说明` | `Codex` |

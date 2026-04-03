# Task Pack Alignment Checklist

## Purpose

这份清单用于校对：

- 人类可读的任务包文档
- 结构化 JSON 任务包样例或运行时产物

目标是防止两边逐渐分叉，导致：

- 人看的版本和 Agent 消费的版本不一致
- schema 有字段，但文档没表达
- 文档写了要求，但 JSON 没承载

## Applies To

当前首先用于：

- [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md)
- [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json)

后续也适用于其它 feature 的任务包。

## Alignment Rules

## 1. Top-Level Identity

- [ ] 文档版和 JSON 的 `feature` 指向同一个玩法或系统
- [ ] 文档版和 JSON 的 `phase` 一致
- [ ] 文档版和 JSON 引用的是同一份契约
- [ ] 文档版和 JSON 的全局约束没有互相冲突

## 2. Task Coverage

- [ ] 文档版列出的每个任务，在 JSON 中都存在对应 `task_id`
- [ ] JSON 中没有文档版未说明的额外核心任务
- [ ] 任务总顺序或依赖关系一致

建议最小核对项：

- `T1 Contract Freeze`
- `T2 Lua Scaffold Task`
- `T3 Unity Scene Wiring Task`
- `T4 UI Placeholder Task`
- `T5 Validation Task`
- `T6 Reconciliation Task`

## 3. Role Alignment

- [ ] 每个任务的 `role` 在文档版和 JSON 中一致
- [ ] 没有出现文档版写 `architect`、JSON 却写成别的角色
- [ ] 没有出现新的角色名却未在系统角色集中定义

## 4. Goal Alignment

- [ ] 每个任务的 `goal` 在两边表达的是同一件事
- [ ] 文档版如果有更详细说明，JSON 至少保留核心目标
- [ ] JSON 不应把目标缩短到失去可执行性

## 5. Input Alignment

- [ ] 文档版提到的关键输入，在 JSON 的 `inputs` 中可找到
- [ ] JSON 没有依赖文档完全没提到的重要输入
- [ ] 契约、GDD、场景、规则这些输入的用途明确

## 6. Output Alignment

- [ ] 文档版要求交付的关键文件、对象或报告，在 JSON 的 `must_produce` 中都有体现
- [ ] JSON 没有遗漏文档中的强制交付物
- [ ] JSON 没有新增会改变任务范围的重要交付物

## 7. Boundary Alignment

- [ ] 文档版中的“不要改什么”，JSON 的 `must_not_change` 有体现
- [ ] JSON 的边界约束没有弱化文档版要求
- [ ] 跨域边界保持清晰，例如 Lua 不改 Unity 命名、Unity 不改 Lua 模块命名

## 8. Validation Alignment

- [ ] 文档版的验收方式，在 JSON 的 `validation` 中可找到
- [ ] `blocking` 标记符合文档语义
- [ ] checker、MCP 回读、contract diff 等验证类型没有错位

## 9. Handoff Alignment

- [ ] 文档版说的下一跳角色，在 JSON 的 `handoff_to` 中一致
- [ ] 没有出现 JSON 把任务交给未定义角色
- [ ] 交接顺序与依赖图相容

## 10. Success Definition Alignment

- [ ] 文档版的阶段完成标准，与 JSON top-level `success_definition` 一致
- [ ] JSON 没有删除文档版里关键的完成条件

## Drift Signals

如果出现下面情况，通常说明文档版和 JSON 已经分叉：

- 文档新增了一个任务，但 JSON 没有
- JSON 新增了一个 `role`，但系统里没有定义
- 文档要求某个场景对象必须存在，但 JSON 没把它放进 `must_produce`
- 文档说“需要 MCP 回读”，但 JSON 只有 checker 验证
- JSON 的 `depends_on` 和文档版任务顺序冲突

## Recommended Workflow

每次更新任务包时，建议按这个顺序同步：

1. 先改文档版任务包
2. 再改结构化 JSON
3. 用这份清单做一次对齐检查
4. 如果两边有分歧，优先回到契约确认真实意图

## Source-Of-Truth Rule

当前阶段建议：

- 任务意图和边界：以文档版任务包为主
- 结构字段和可消费形式：以 JSON 为主

如果两者冲突：

1. 先看契约
2. 再修文档版任务包
3. 最后修 JSON

不要反过来只改 JSON 而不回写文档版。

## Next Step

后续如果开始生成真实运行时任务包，建议再补一份：

- “文档版任务包 vs 运行时 JSON 任务包” 的自动 diff 规则

这样对齐就不只是靠人工 checklist。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化任务包文档版与 JSON 版的对齐清单` | `Codex` |

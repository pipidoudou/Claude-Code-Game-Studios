# Orchestrator MVP Scope

## Goal

这份文档定义 `orchestrator` 的第一版最小实现范围。

目标不是一次做成完整自动调度器，而是明确：

`做到哪一层，就算 orchestrator 已经从设计阶段进入实现阶段`

## MVP Definition

`orchestrator MVP` 应满足下面一句话：

`能够围绕一个 feature 的工件链，完成一次真实的阶段判断、gate 检查、派发顺序决策、验证结果消费和下一步决策。`

这里的关键词是：

- 一个 feature
- 一次真实闭环
- 围绕工件链
- 有决策，不只是展示信息

## What MVP Must Do

第一版 `orchestrator` 最少必须完成这 6 件事：

## 1. Read Current Feature State

能够读取：

- 契约
- 文档版任务包
- 结构化任务包
- 文档版验证报告
- 结构化验证报告
- 运行态状态文件

并形成一个当前 feature 状态判断。

### Why This Is Required

如果连当前状态都读不清，后面的派发和修正都会失真。

## 2. Run Or Consume Gates

能够执行或至少消费下面这些 gate 的结果：

- `task pack alignment`
- `validation report alignment`
- `artifact health check`

### Why This Is Required

没有 gate 的主控会直接把不一致的工件派下去。

## 3. Decide Current Phase

能够判断当前属于：

- `ready_to_start`
- `in_progress`
- `validating`
- `reconciling`
- `blocked`

### Why This Is Required

主控如果不知道自己在哪个阶段，就无法决定下一跳。

## 4. Produce Next Action

能够明确输出当前“下一步动作”，例如：

- 派发 `architect`
- 等待 `review-checker`
- 进入 reconciliation
- 升级给用户

### Why This Is Required

这是主控和纯文档查看器的分界线。

## 5. Update Runtime State

能够更新至少下面两个运行态工件：

- `status.json`
- `run-log.md`

### Why This Is Required

如果主控做了判断却不写回状态，系统无法形成可追踪闭环。

## 6. Make One Reconciliation Decision

能够基于一份验证报告输出：

- `advance`
- `fix_then_repeat`
- `escalate`

三选一中的一个。

### Why This Is Required

这是证明 `orchestrator` 不只是流程记录者，而是实际决策者的最小门槛。

## What MVP Does Not Need Yet

第一版暂时不要求：

- 自动生成所有任务包
- 自动调用真正的多 Agent runtime
- 自动实现 Lua 或 Unity 改动
- 支持多个 feature 并行调度
- 做复杂 UI 控制台

这些都属于后续增强，不是 MVP 的必要条件。

## MVP Boundary

### Included

- 以 `Coin Collection` 为第一个 feature
- 消费现有工件链
- 能对 `Round 01` 做真实主控判断

### Excluded

- 第二个 feature 的复用
- 复杂资源生成
- 多轮长期计划编排

## MVP Deliverables

如果要说 `orchestrator MVP` 已经成立，至少应有下面几类产物：

1. 一份最小实现说明
2. 一份 feature 级运行态状态更新
3. 一次真实 next action 输出
4. 一次真实 reconciliation 决策

## Suggested Implementation Form

第一版不一定要做成完整程序，也可以是“脚本 + 运行态工件更新 + 文档驱动”的混合形态。

推荐的第一版形态：

- 读取 `output/agent-runs/<feature>/<round>/status.json`
- 读取当前 gate 结果
- 输出当前 next action
- 更新运行态状态

也就是说，MVP 重点是：

`先让 orchestrator 真正开始做决定`

而不是：

`先做一个很完整但没有真实决策能力的大系统`

## MVP Success Criteria

只有当下面条件同时满足，才算 `orchestrator MVP` 成立：

1. 能读取 `Coin Collection` 当前工件链
2. 能判断当前阶段
3. 能给出下一步动作
4. 能写回运行态状态
5. 能在验证结果返回后做一次真实 reconciliation 决策

## Coin Collection Mapping

对当前 `Coin Collection` 来说，MVP 最近的一步应该是：

- 读取当前 `round-01/status.json`
- 识别 `pre_execution_gate = passed`
- 识别 `status = in_progress`
- 判断当前 `next_action = Wait for architect to complete coin.t1.contract-freeze`

这已经是一个最小但真实的主控行为。

再往前一步，则是在第一份真实验证报告到来后，输出第一次 `fix_then_repeat` 或 `advance`。

## Recommended Next Step

基于这份范围定义，下一步最值得做的是：

`定义 orchestrator MVP 的输入输出接口`

也就是把它真正收敛成一个最小可实现单元。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 orchestrator MVP 范围定义` | `Codex` |

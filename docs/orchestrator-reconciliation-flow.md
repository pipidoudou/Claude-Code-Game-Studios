# Orchestrator Reconciliation Flow

## Purpose

这份文档定义 `orchestrator` 如何把：

- `Agent Task Pack`
- `Validation Report`

串成一条可重复执行的闭环，并最终产出下一轮修正任务。

它回答的核心问题是：

`当一个阶段的任务已经执行并收到验证结果后，主控系统到底如何继续推进？`

## Inputs And Outputs

### Inputs

- 结构化任务包
- 结构化验证报告
- 当前契约
- 当前项目基线

### Outputs

- 阶段判断
- 当前轮次结论
- 是否可进入下一阶段
- 修正任务草案
- 是否需要回写契约
- 是否需要升级给用户决策

## Core Rule

`orchestrator` 不能只看“有没有问题”，而必须把问题转成下一轮可执行任务。

也就是说，下面这种状态不算完成：

- 看过验证报告
- 知道哪里不对
- 但没有生成新的修正任务

真正的闭环必须是：

```text
Task Pack
-> Agent Execution
-> Validation Report
-> Deviation Classification
-> Reconciliation Decision
-> Next Task Pack
```

## Standard Flow

## Step 1: Confirm Report Scope

先确认验证报告是否对应当前任务包。

检查项：

- `feature` 是否一致
- `phase` 是否一致
- `source_contract` 是否一致
- `source_task_pack` 是否一致

如果不一致：

- 不能直接进入修正阶段
- 必须先判定是报告过期、任务包过期，还是契约已漂移

## Step 2: Read Summary First

先读 `summary.status`，把这一轮粗分为三种情况：

- `pass`
- `concerns`
- `fail`

默认策略：

- `pass`：允许推进到下一阶段
- `concerns`：优先生成低风险修正任务，可并行推进
- `fail`：先修阻断项，再决定是否继续

## Step 3: Read Root Cause Layer

如果验证报告提供了 `root_cause`，`orchestrator` 不能跳过这一层。

至少要读取：

- `root_cause.level`
- `root_cause.judgement`
- `root_cause.preconditions_checked`
- `root_cause.why_not_lower_level`

默认层级：

- `framework_init`
- `unity_config`
- `register_ioc`
- `business_logic`
- `mixed`
- `unknown`

这一步的作用不是重复 `review-checker`，而是决定下一轮 follow-up task 应先落在哪一层。

最低要求：

- 如果 `root_cause.level = framework_init`，不能直接把 symptom 全量派给 `lua-programmer`
- 如果 `root_cause.level = unity_config`，优先考虑 `unity-configurer` / `ui-art`
- 如果 `root_cause.level = register_ioc`，优先回到注册链和 Register 生命周期
- 如果 `root_cause.level = business_logic`，才默认进入业务系统或业务 View 修正
- 如果 `root_cause.level = mixed / unknown`，优先生成澄清型任务或补验证任务

如果验证结果已经提供 `violated_rules`，这一步还应补一层：

- 先判断命中的是 `entry / loader / ioc / lifecycle / event / runtime_instance / sample_contract` 哪一类规则
- 再决定 follow-up task 该写给谁

## Step 4: Classify Deviations

`orchestrator` 要把每个 `deviation` 分成 4 类：

1. 契约缺项
   - 说明事实已经变了，但契约没覆盖

2. 执行缺项
   - 说明任务该做但没做完

3. 命名或引用漂移
   - 说明 Lua、Unity、资源或 UI 之间不同步

4. 验证缺口
   - 说明不是实现错了，而是当前验证体系还没覆盖到

这个分类决定下一跳该给谁。

## Step 5: Map To Owner Role

每个偏差都必须映射到一个明确责任角色。

推荐映射：

| Deviation Kind | Default Owner |
|------|------|
| `missing` | `lua-programmer` / `unity-configurer` / `ui-art` |
| `mismatch` | `architect` + 对应执行角色 |
| `drift` | `architect` |
| `unexpected` | `architect` 或 `orchestrator` |
| `validation_gap` | `review-checker` / `unity-inspector` |

原则：

- 执行问题给执行角色
- 事实来源问题给 `architect`
- 流程推进问题给 `orchestrator`

在映射责任角色前，还要先看 `source_report.root_cause.level` 是否改变默认归因。
如果 `source_report` 已给出 `source_rules`，还要检查这些规则是否与默认 owner 冲突。

推荐优先级：

| Root Cause Level | Preferred Owner |
|------|------|
| `framework_init` | `architect` / `unity-configurer` / `review-checker` |
| `unity_config` | `unity-configurer` / `ui-art` |
| `register_ioc` | `lua-programmer` / `architect` |
| `business_logic` | `lua-programmer` / `ui-art` / `unity-configurer` |
| `mixed` | `architect` |
| `unknown` | `review-checker` / `architect` |

## Step 6: Decide Auto-Fix Or User Escalation

不是每个偏差都需要问用户。

### 默认自动生成修正任务

适用于：

- 缺对象
- 缺脚本挂载
- checker 规则未通过
- 占位资源没补齐
- 契约里已有名字，但实现没跟上

### 必须升级给用户

适用于：

- 需要改核心命名
- 需要砍掉玩法范围
- 原契约方向明显走不通
- 需要引入更重的技术路径
- 修正动作会显著改变用户最初目标

## Step 7: Generate Reconciliation Tasks

对每个 `recommended_actions`，`orchestrator` 要判断：

- 是不是可以直接转成新任务
- 是否应合并到已有任务
- 是否需要先更新契约

推荐顺序：

1. 先生成阻断项修正任务
2. 再生成非阻断项修正任务
3. 最后生成验证体系补强任务

生成 follow-up task 时，还要满足一个约束：

- `task.role` 和 `task.goal` 不能与 `source_report.root_cause.level` 明显冲突
- `task.must_follow_rules` 和 `validation.source_rules` 应尽量继承当前问题直接命中的规则

例如：

- `framework_init` 型问题，默认先生成“检查框架入口 / loader / IOC 初始化链”的任务
- 不能把“金币未隐藏”直接翻译成“修改 CoinTriggerView.lua”

## Step 8: Update Source Of Truth

如果验证暴露的问题本质上是“契约没跟上事实”，则不能只发修正任务。

必须额外做其中至少一项：

- 更新契约
- 更新任务包
- 更新验证规则

这一步是防止同一个问题下一轮继续重复出现。

## Reconciliation Decision Table

| Validation Status | Blocking Deviation | Default Decision |
|------|------|------|
| `pass` | no | 进入下一阶段或下一 slice |
| `concerns` | no | 并行生成低风险修正任务 |
| `concerns` | yes | 先修阻断项，再复验 |
| `fail` | yes | 不进入下一阶段，必须回到修正任务 |
| `fail` | no | 检查是否是验证体系误判或契约漂移 |

## Suggested Reconciliation Output

每次 Reconciliation 后，建议主控至少产出下面结构：

| Field | Purpose |
|------|------|
| `reconciliation_id` | 当前修正轮次标识 |
| `source_report` | 关联验证报告 |
| `source_root_cause_level` | 当前 reconciliation 实际消费的主根因层级 |
| `source_rules` | 当前 reconciliation 实际消费的规则列表 |
| `root_cause_applied` | 是否已按根因层级重排 follow-up task |
| `decision` | `advance / fix_then_repeat / escalate` |
| `blocking_deviations` | 当前阻断偏差列表 |
| `followup_tasks` | 生成的后续任务 |
| `pattern_promoted` | 当前模块经验是否提升为可复用模式 |
| `pattern_scope` | 模式适用范围（角色、模块类型、规则簇） |
| `next_module_dispatch_ready` | 是否允许派发下一个仿真模块 |
| `contract_updates_needed` | 是否需要改契约 |
| `user_decision_needed` | 是否需要用户拍板 |

## Phase vs Round In Reconciliation

`orchestrator` 在做 reconciliation 时，必须同时知道两层语义：

### Phase

表示当前 feature 处于哪个较大的开发阶段，例如：

- `prototype`
- `playable`
- `alpha-like`

`phase` 主要影响：

- 当前是否允许推进到更高完成度
- 当前这一轮的成功标准是什么

### Round

表示当前 phase 内的哪一次闭环迭代，例如：

- `round-01`
- `round-02`

`round` 主要影响：

- 当前 follow-up task 应该回写到哪一轮
- 本轮是谁已经完成交付
- 下一轮从哪个 owner 开始

### Orchestrator Rule

- `phase` 决定“我们大体要到哪”
- `round` 决定“这一轮具体怎么收敛”

因此：

- `advance` 通常意味着可以推进到下一个 `phase` 或下一个 `feature slice`
- `fix_then_repeat` 通常意味着保留当前 `phase`，进入下一 `round`

这也是为什么：

- `round-01 / round-02` 不是当前项目临时发明的词
- 而是未来 Agent 工作室成功后也应继续保留的标准运行单位

在模块化仿真模式下，`round` 还承担一层附加语义：

- 每个 round 对应一个 `simulation_module_id`
- reconciliation 需要明确该模块是否已经形成可复用模式，并决定是否允许进入下一模块

## Coin Collection Example Mapping

当前 `Coin Collection` 示例中：

- `coin.dev.missing-manager-object`
- `coin.dev.missing-coin-object`
- `coin.dev.ui-placeholder-gap`

默认都不需要升级给用户，原因是：

- 契约已经给出命名
- 玩法范围没有变化
- 只是执行未完成

因此默认应生成：

- `unity-configurer` 的补对象任务
- `ui-art` 的占位方案补充任务

而不是直接打断流程要求用户重新决策。

如果另一份运行时报告已经把：

- `GetSys nil`
- 金币未隐藏
- UI 未刷新
- Billboard 未跟随

归因为 `framework_init`，那么默认应先生成：

- `architect` 或 `review-checker` 的框架初始化链复核任务
- `unity-configurer` 的 loader / 场景配置复核任务

而不是第一时间派给 `lua-programmer` 去改业务脚本。

## Relationship To Other Docs

- 主控职责见 [docs/orchestrator-role-definition.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-role-definition.md)
- 任务包结构见 [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md)
- 验证报告结构见 [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
- 任务包样例见 [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json)
- 验证报告样例见 [docs/examples/coin-collection-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-validation-report-example.json)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 orchestrator 的 reconciliation 流转规范` | `Codex` |
| `2026-04-01` | `补充 root_cause 驱动的 reconciliation 规则与字段建议` | `Codex` |
| `2026-04-01` | `补充 source_rules 在 reconciliation 和 follow-up task 中的传播建议` | `Codex` |
| `2026-04-03` | `新增 pattern_promoted/pattern_scope/next_module_dispatch_ready 字段，适配模块化仿真收口` | `Codex` |

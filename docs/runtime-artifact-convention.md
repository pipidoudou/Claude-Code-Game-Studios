# Runtime Artifact Convention

## Purpose

这份文档定义真实执行轮次产生的运行时工件应该放在哪里、叫什么、各自承担什么职责。

目标是避免后面开始真实执行后出现这些问题：

- 结果散落在对话里
- JSON 样例和真实运行结果混在一起
- 不同轮次的输出没有统一命名
- `orchestrator` 很难追踪某一轮到底产出了什么

## Core Rule

`docs/examples/` 只放静态示例，不放真实运行结果。

真实运行结果统一放在：

```text
output/agent-runs/<feature>/<round>/
```

## Recommended Layout

以 `Coin Collection` 为例：

```text
output/agent-runs/coin-collection/
  round-01/
    snapshots/
    task-pack.json
    validation-report.json
    reconciliation.json
    run-log.md
    status.json
```

## File Roles

### `task-pack.json`

- 本轮真实消费的结构化任务包
- 如果本轮任务包来自示例改写，必须在这里固化成本轮事实版本

### `validation-report.json`

- 本轮真实验证结果
- 不能再引用 `docs/examples/` 里的示例当作运行结果

### `reconciliation.json`

- 本轮真实修正决策输出
- 记录下一轮 follow-up tasks
- 如果 `validation-report.json` 提供了 `root_cause.level`，建议同步固化到运行态 `reconciliation.json`

推荐至少包含：

- `reconciliation_id`
- `source_report`
- `source_root_cause_level`
- `source_rules`
- `root_cause_applied`
- `decision`
- `blocking_deviations`
- `followup_tasks`
- `contract_updates_needed`
- `user_decision_needed`

### `run-log.md`

- 面向人读的轮次记录
- 记录这一轮派发了什么、卡在哪里、学到了什么

### `snapshots/`

- 面向 Unity / prefab / scene 调试的结构快照目录
- 用于保留关键对象在某次实验前后的事实版本
- 推荐文件名：
  - `et.r06.refinery-shell-compare.01-before.md`
  - `et.r06.refinery-shell-compare.01-after.md`

每份 snapshot 至少建议包含：

- prefab 路径
- scene 对象路径
- root 组件顺序
- 关键 `Collider / Rigidbody / DouyinScript / DouyinNetworkGuid` 信息
- 对应日志文件名

### `status.json`

- 面向主控的极简状态快照
- 适合让 `orchestrator` 快速判断当前轮次状态

## Naming Rules

- `feature` 目录名统一用 kebab-case
- 轮次目录统一用 `round-01`、`round-02`
- 不要用 `latest` 这种会丢历史的名字

## Phase vs Round

这两个词必须严格区分：

### `phase`

表示 feature 当前所处的较大开发阶段，例如：

- `prototype`
- `playable`
- `alpha-like`

`phase` 用来回答：

- 当前我们整体做到哪一层了
- 下一阶段目标是什么

### `round`

表示某个 `phase` 内的一次具体工作室闭环迭代，例如：

- `round-01`
- `round-02`

`round` 用来回答：

- 这一轮是谁做了什么
- 这一轮验证出了什么问题
- 下一轮 follow-up task 是什么

### Practical Rule

- `phase` 是大阶段，不应频繁切换
- `round` 是迭代轮次，应持续存在于系统运行中
- `round` 不是临时概念，而是未来 Agent 工作室自己执行时也要保留的标准单位
- 但 `round` 的默认粒度应优先是 `playable stage pack`，不是单对象微切片

例如：

```text
feature = elemental-tycoon
phase = playable
round = round-02
```

表示：

- 当前正在做 `elemental-tycoon`
- 整体目标处于 `playable` 阶段
- 当前在这个阶段里的第二轮收敛

## Relationship To Existing Docs

- 模板和样例保留在 `docs/`
- 真正的运行态数据写入 `output/agent-runs/`

这两类工件的职责不同：

- `docs/` 负责定义结构
- `output/` 负责记录事实

## Minimum Runtime Artifact Set

如果一开始不想一次写很多文件，最小也建议至少保留：

- `task-pack.json`
- `validation-report.json`
- `run-log.md`

## Preferred Round Granularity

默认 round 粒度应为：

`一个可玩阶段包`

阶段包至少建议包含：

- 一个玩家可感知的目标推进
- 一组相互依赖的玩法对象
- 对应 HUD / 世界提示
- 同轮 QA / validation / reconciliation

只有在下面场景里，才建议退回到微切片 round：

- smoke test
- 单变量根因实验
- 明确 blocker 修复

如果任务涉及 Unity 结构调试，最小集合应升级为：

- `task-pack.json`
- `validation-report.json`
- `run-log.md`
- `snapshots/` 中至少一组 before / after 记录

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化运行时工件约定` | `Codex` |
| `2026-04-01` | `补充 reconciliation 运行态工件中的 source_rules 字段建议` | `Codex` |
| `2026-04-03` | `明确 round 默认粒度为 playable stage pack，而不是单对象微切片` | `Codex` |

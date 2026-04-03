# Coin Collection Artifact Index

## Purpose

这份文档用于明确 `Coin Collection` 相关工件之间的关系，避免后续 Agent、`architect`、`orchestrator`、验证流程混淆：

- 哪个文件是事实来源
- 哪个文件是结构化消费版本
- 哪个文件只是示例
- 哪个文件未来应当变成运行时产物

## Artifact Layers

## 1. Requirement Layer

| File | Role | Source Of Truth |
|------|------|------|
| `/Users/tiger/Desktop/CoinCollection-GDD.md` | 原始玩法需求 | yes |

说明：

- 这是玩法目标的起点
- 不直接用于执行
- 需要先转换成契约和任务包

## 2. Contract Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md) | Lua、Unity、UI、资源依赖的统一契约 | yes |

说明：

- 这是 `Coin Collection` 当前最核心的事实来源
- 命名、对象、模块、验收标准都以它为准
- 如果实现和它冲突，先改契约或修实现，不能双轨漂移

## 3. Human-Readable Task Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md) | 人类可读的任务包说明 | yes |

说明：

- 当前它是 `Coin Collection` 任务组织的主文档
- 适合给人看、审阅和讨论
- 结构化样例应与它保持一致

## 4. Structured Example Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/examples/coin-collection-task-pack-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-task-pack-example.json) | 任务包结构化样例 | no |
| [docs/examples/coin-collection-validation-report-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-validation-report-example.json) | 验证报告结构化样例 | no |
| [docs/examples/coin-collection-runtime-framework-init-validation-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-runtime-framework-init-validation-example.json) | 运行时 `framework_init` 类验证报告样例 | no |
| [docs/examples/coin-collection-reconciliation-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-reconciliation-example.json) | Reconciliation 输出样例 | no |

说明：

- 这些文件当前是“结构示例”，不是最新真实运行结果
- 它们的价值是验证 schema 是否够用
- 它们也用于示范 `root_cause` 如何驱动下一轮任务分派
- 后续当系统开始真实消费这些结构时，应区分“example”和“runtime”

## 5. Schema Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md) | 任务包通用 schema | yes |
| [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md) | 验证报告通用 schema | yes |
| [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md) | `review-checker` 标准输出模板 | yes |

说明：

- schema 文件定义结构，不承载业务事实
- feature 示例不应反向污染 schema

## 6. Orchestration Layer

| File | Role | Source Of Truth |
|------|------|------|
| [docs/orchestrator-role-definition.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-role-definition.md) | 主控角色职责定义 | yes |
| [docs/orchestrator-reconciliation-flow.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-reconciliation-flow.md) | 主控闭环流转规范 | yes |

说明：

- 这两份文档定义“怎么组织”和“怎么闭环”
- 不承载具体玩法命名事实

## Current Source-Of-Truth Policy

针对 `Coin Collection`，当前建议遵循下面的判定顺序：

1. 玩法目标有疑问：
   先看 GDD

2. 命名、对象、模块、依赖有疑问：
   先看 Lua-Unity 契约

3. 任务边界和分工有疑问：
   先看文档版任务包

4. 结构字段怎么表示有疑问：
   先看 schema

5. 想知道结构化数据应该长什么样：
   看 `examples/` 下样例

6. 想判断 symptom 应该先落在哪一层：
   先看验证报告里的 `root_cause`

## Future Runtime Artifact Policy

后续真正进入“由 Agent 消费结构化工件”的阶段时，建议引入独立运行时目录，例如：

```text
output/agent-runs/coin-collection/
  task-pack.json
  validation-report.json
  reconciliation.json
```

到那时应明确区分：

- `docs/examples/`：静态示例
- `output/agent-runs/`：真实运行时产物

如果运行态验证报告已带 `root_cause`，对应的 `reconciliation.json` 也应显式记录：

- `source_root_cause_level`
- `root_cause_applied`

这样可以避免把示例误当成当前真实状态。

## Pre-Execution Gate

在 `orchestrator` 或执行 Agent 准备按结构化任务包推进前，建议先通过这条 gate：

```bash
bash tools/check-task-pack-alignment.sh \
  docs/coin-collection-agent-task-pack.md \
  docs/examples/coin-collection-task-pack-example.json
```

当前建议把它视为 `Coin Collection` 的标准 pre-execution gate。

作用：

- 确认文档版任务包和 JSON 任务包没有分叉
- 避免主控和执行 Agent 分别消费不同版本
- 在进入真实执行前先修掉任务边界、交接链、输入输出定义上的漂移

如果这条 gate 没过，不建议继续把 JSON 任务包交给后续执行流程。

## Pre-Reconciliation Gate

在 `architect` 或 `orchestrator` 准备消费验证结果并进入 reconciliation 前，建议先通过这条 gate：

```bash
bash tools/check-validation-report-alignment.sh \
  docs/coin-collection-validation-report.md \
  docs/examples/coin-collection-validation-report-example.json
```

当前建议把它视为 `Coin Collection` 的标准 pre-reconciliation gate。

作用：

- 确认文档版验证报告和 JSON 验证报告没有分叉
- 避免主控根据一份过时或不一致的验证结果继续派生修正任务
- 在进入 reconciliation 前先修掉 `summary`、`check_id`、`deviation_id`、`action_id` 上的漂移
- 如果已有 `root_cause`，也要先修掉根因层级上的漂移

如果这条 gate 没过，不建议继续按当前验证报告生成下一轮修正任务。

## Unified Artifact Health Check

如果只想跑一个总入口，而不想分别记住两个 gate，可以直接运行：

```bash
bash tools/check-coin-collection-artifacts.sh
```

当前它会顺序执行：

1. `Task Pack Alignment`
2. `Validation Report Alignment`

可以把它视为 `Coin Collection` 当前工件链的统一健康检查入口。

## Recommended Reading Order

第一次接手 `Coin Collection` 时，建议按这个顺序读：

1. `/Users/tiger/Desktop/CoinCollection-GDD.md`
2. [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
3. [docs/coin-collection-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-agent-task-pack.md)
4. [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md)
5. [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
6. [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md)
7. [docs/orchestrator-reconciliation-flow.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-reconciliation-flow.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Coin Collection 工件索引与事实来源约定` | `Codex` |
| `2026-04-01` | `补充 root_cause 驱动的验证与 reconciliation 工件索引` | `Codex` |

# Feature Artifact Chain Template

## Purpose

这份模板用于给任意新玩法或系统建立一条可复用的工件链。

目标是让后续 feature 不需要从头设计：

- 需求如何落成契约
- 任务包如何拆
- 验证报告如何组织
- 哪些 gate 要在执行前和回灌前运行

## Recommended Artifact Set

每个 feature 建议至少包含下面这些工件：

### 1. Requirement

- 原始 GDD 或需求说明

### 2. Contract

- `docs/<feature>-lua-unity-contract.md`

### 3. Human-Readable Task Pack

- `docs/<feature>-agent-task-pack.md`

### 4. Structured Task Pack Example Or Runtime Artifact

- `docs/examples/<feature>-task-pack-example.json`
  或
- `output/agent-runs/<feature>/task-pack.json`

### 5. Human-Readable Validation Report

- `docs/<feature>-validation-report.md`

### 6. Structured Validation Report Example Or Runtime Artifact

- `docs/examples/<feature>-validation-report-example.json`
  或
- `output/agent-runs/<feature>/validation-report.json`

### 7. Reconciliation Example Or Runtime Artifact

- `docs/examples/<feature>-reconciliation-example.json`
  或
- `output/agent-runs/<feature>/reconciliation.json`

如果验证报告已经带了 `root_cause`，推荐让 reconciliation 工件显式记录：

- `source_root_cause_level`
- `source_rules`
- `root_cause_applied`

这样后续主控、复盘和下一轮任务生成都能知道：

- 这轮到底消费了哪个根因层级
- 这轮到底命中了哪些规则
- follow-up task 是否按该层级重排过

### 8. Artifact Index

- `docs/<feature>-artifact-index.md`

## Standard Gates

每个 feature 建议至少挂两条 gate：

### Pre-Execution Gate

检查文档版任务包和结构化任务包是否一致。

推荐脚本：

```bash
bash tools/check-task-pack-alignment.sh \
  docs/<feature>-agent-task-pack.md \
  docs/examples/<feature>-task-pack-example.json
```

### Pre-Reconciliation Gate

检查文档版验证报告和结构化验证报告是否一致。

推荐脚本：

```bash
bash tools/check-validation-report-alignment.sh \
  docs/<feature>-validation-report.md \
  docs/examples/<feature>-validation-report-example.json
```

## Unified Health Check

建议每个 feature 再提供一个统一入口，或者直接使用通用脚本：

```bash
bash tools/check-feature-artifacts.sh \
  docs/<feature>-agent-task-pack.md \
  docs/examples/<feature>-task-pack-example.json \
  docs/<feature>-validation-report.md \
  docs/examples/<feature>-validation-report-example.json
```

## Source-Of-Truth Policy

推荐统一采用下面规则：

1. 需求目标有疑问：
   看 GDD

2. 命名、对象、依赖有疑问：
   看契约

3. 分工和边界有疑问：
   看文档版任务包

如果任务包已经规则化，再看：

- `must_follow_rules`
- `validation.source_rules`

4. 结构字段有疑问：
   看 schema

5. 运行时真实状态有疑问：
   看 `output/agent-runs/`

## Minimal Build Order

新 feature 建议按这个顺序落地：

1. 先建契约
2. 再建文档版任务包
3. 再建结构化任务包样例
4. 再建文档版验证报告
5. 再建结构化验证报告样例
6. 再建 artifact index
7. 最后挂上 gate

如果 feature 已进入规则化阶段，建议同步补：

8. `must_follow_rules`
9. `violated_rules`
10. `source_rules`

## Phase And Round Usage

给新 feature 建工件链时，建议同时明确两层粒度：

### Phase

用于定义这个 feature 当前的大阶段目标，例如：

- `prototype`
- `playable`
- `alpha-like`

### Round

用于记录这个阶段内的具体闭环轮次，例如：

- `round-01`
- `round-02`

推荐理解方式：

- `phase` 决定当前阶段目标和成功标准
- `round` 决定当前轮谁执行、谁验证、谁生成下一轮任务

不要把 `round` 当作一次性过渡名词。  
如果系统未来真的能由 Agent 自主推进，`round` 就应该是长期保留的运行单位。

## Relationship To Current Examples

当前最完整的参考样本是：

- [docs/coin-collection-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-artifact-index.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 feature 工件链模板` | `Codex` |
| `2026-04-01` | `补充 must_follow_rules / violated_rules / source_rules 的工件链建议` | `Codex` |

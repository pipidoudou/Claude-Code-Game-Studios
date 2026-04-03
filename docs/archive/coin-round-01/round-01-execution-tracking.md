# Round 01 Execution Tracking

## Purpose

这份文档定义 `Round 01` 应如何跟踪真实执行进展。

目标不是增加新的流程，而是让第一轮真实执行时，主控能稳定记录：

- 哪个角色已启动
- 哪个角色已完成
- 哪个角色阻塞
- 哪项能力已经得到验证

## Tracking Levels

Round 01 建议同时跟踪两层信息：

### 1. Delivery Status

记录任务是否真的开始、完成或阻塞。

### 2. Capability Status

记录该角色是否已经证明自己具备对应的“开发游戏能力”。

这两层不能混为一谈。

例如：

- 某角色可能完成了一个文档动作，但还没证明真实执行能力
- 某角色可能启动了任务，但因为输入不清而阻塞，这反而说明系统能力缺口

## Recommended Status Vocabulary

### Delivery Status

- `pending`
- `ready`
- `in_progress`
- `completed`
- `blocked`

### Capability Status

- `unverified`
- `partially_verified`
- `verified`
- `failed`

## Minimum Tracking Matrix

Round 01 至少跟踪下面角色：

| Role | Delivery Status | Capability Status | Notes |
|------|------|------|------|
| `architect` | required | required | 契约维护与偏差回写 |
| `lua-programmer` | required | required | Lua 实现能力 |
| `unity-configurer` | required | required | Unity 接线能力 |
| `ui-art` | required | required | UI 占位方案能力 |
| `review-checker` | required | required | 验证报告组织能力 |
| `orchestrator` | required | required | 推进和决策能力 |

## Capability Evidence Examples

### architect

- 能把真实偏差回写成下一轮任务

### lua-programmer

- 能生成最小 Lua 脚手架并通过关键规则

### unity-configurer

- 能按契约完成场景对象与脚本挂载

### ui-art

- 能给出可被消费的占位方案

### review-checker

- 能汇总成结构化验证报告

### orchestrator

- 能做出 `advance / fix_then_repeat / escalate`

## Update Rule

每次 Round 01 有真实推进时，建议同步更新：

- `output/agent-runs/coin-collection/round-01/status.json`
- `output/agent-runs/coin-collection/round-01/run-log.md`

其中：

- `status.json` 适合记录当前状态快照
- `run-log.md` 适合记录解释和上下文

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-03-31` | `初始化 Round 01 执行跟踪说明` | `Codex` |

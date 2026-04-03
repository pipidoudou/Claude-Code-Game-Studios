# Coin Collection Runtime Framework-Init Validation Report

## Purpose

这份文档是 `Coin Collection` 在“真实运行时调试”场景下的人类可读验证报告示例。

它对应的结构化样例见：
[docs/examples/coin-collection-runtime-framework-init-validation-example.json](/Users/_work/code/Claude-Code-Game-Studios/docs/examples/coin-collection-runtime-framework-init-validation-example.json)

它和早期样例的区别是：

- 早期样例主要展示 `unity_config` 类问题
- 本样例专门展示 `framework_init` 类问题

## Summary

| Field | Value |
|------|------|
| `status` | `fail` |
| `blocking_count` | `2` |
| `non_blocking_count` | `2` |
| `passed_count` | `3` |

备注：

- 这是一个面向真实运行时调试的结构样例
- 重点不是证明具体修复完成，而是示范 `review-checker` 如何先做根因分层

## Root Cause Summary

| Field | Value |
|------|------|
| `level` | `framework_init` |
| `judgement` | `当前主要阻断在框架入口或 IOC 初始化链，业务 symptom 应视为连带结果，不应先修改 CoinCollection 业务模块。` |

已核对前提：

- 调试器日志中报错对象为框架服务对象 `AnimSystemRigster`
- 报错类型为 `attempt to call a nil value (global 'GetSys')`
- 玩家侧 symptom 同时表现为金币未隐藏、UI 未刷新、Billboard 未跟随

为什么当前不先判定为更下游问题：

- `GetSys nil` 发生在框架服务对象，早于 `CoinCollection` 业务逻辑执行
- 若框架 IOC 全局未建立，继续修改 `CoinTriggerView` / `CoinBillboardView` 也无法从根上恢复运行时行为

## Key Symptoms

- `AnimSystemRigster.lua` 在运行时报 `GetSys` 为 `nil`
- 玩家碰到 `Coin_001` 后金币没有立即隐藏
- `CoinBillboard` 文本没有从 `Coins: 0` 刷到 `Coins: 1`
- `CoinBillboard` 没有跟随本地 `Actor`

## Interpretation

这类报告最重要的不是把 4 个 symptom 各自拆成 4 个业务修复任务，而是先明确：

`当前更像 framework_init，而不是 business_logic`

因此下一步动作顺序应是：

1. 先复核官方入口与 IOC 初始化链
2. 再复核 Unity 脚本加载前提
3. 只有在上游恢复后，才重新验证 CoinCollection 业务逻辑

## Recommended Actions

### A1

| Field | Value |
|------|------|
| `action_id` | `coin.fix.framework-entry-and-ioc-chain` |
| `owner_role` | `review-checker` |
| `priority` | `p0` |
| `blocking` | `true` |

目标：

- 先按 `getsys-nil` 排查清单核对官方入口、`CustomScriptsPath` 与 IOC 初始化链，再输出二次验证结果

### A2

| Field | Value |
|------|------|
| `action_id` | `coin.fix.framework-scene-loader-review` |
| `owner_role` | `unity-configurer` |
| `priority` | `p0` |
| `blocking` | `true` |

目标：

- 复核 `DouyinWorldRoot`、`DouyinScriptLoader`、`游戏框架.prefab` 与脚本加载前提是否完全符合官方接线要求

### A3

| Field | Value |
|------|------|
| `action_id` | `coin.fix.runtime-loop-reverify-after-framework` |
| `owner_role` | `review-checker` |
| `priority` | `p1` |
| `blocking` | `false` |

目标：

- 仅在 `framework_init` 问题解除后，再重新验证金币隐藏、UI 刷新和 Billboard 跟随是否仍有业务层偏差

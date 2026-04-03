# Elemental Tycoon Validation Report

## Report Metadata

| Field | Value |
|------|------|
| `report_id` | `elemental-tycoon.round-01.validation` |
| `feature` | `Elemental Tycoon` |
| `phase` | `round-01` |
| `source_contract` | `docs/elemental-tycoon-lua-unity-contract.md` |
| `source_task_pack` | `docs/examples/elemental-tycoon-task-pack-example.json` |

## Summary

| Field | Value |
|------|------|
| `status` | `concerns` |
| `blocking_count` | `1` |
| `non_blocking_count` | `2` |
| `passed_count` | `6` |

备注：

- 旗舰样本的首条主路径已经具备可执行骨架
- 但当前仍有一个阻断项会直接影响 Round 01 的可玩性

## Root Cause Summary

| Field | Value |
|------|------|
| `level` | `unity_config` |
| `judgement` | `当前首个阻断主要落在场景与 UI 接线层，而不是平台入口或 Lua 架构层。` |

已核对前提：

- `index.lua` 使用框架入口
- `Register` 生命周期形状已符合要求
- `DouyinWorldRoot` 和 loader 已存在
- 任务包与 contract 已对齐

为什么不是更下游的 symptom：

- 经济与战斗逻辑的职责已经被清晰拆分
- 当前阻断集中在 HUD 与建造反馈未真正接入场景

## Checks

### C1

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.task-pack.structure` |
| `kind` | `checker` |
| `target` | `task-pack-alignment` |
| `status` | `pass` |
| `blocking` | `false` |

证据：

- task pack 文档与 JSON 样例结构一致

### C2

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.contract.coverage` |
| `kind` | `contract_diff` |
| `target` | `docs/elemental-tycoon-lua-unity-contract.md` |
| `status` | `pass` |
| `blocking` | `false` |

证据：

- Scene、Lua、UI、Battle、Validation 五块内容都已存在

### C3

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.loader.scene-root` |
| `kind` | `mcp_readback` |
| `target` | `DouyinWorldRoot / loader baseline` |
| `status` | `pass` |
| `blocking` | `false` |

证据：

- `DouyinWorldRoot`
- `CustomScriptsPath`
- `NetSpawnObjectAsset`

### C4

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.lua.register-shape` |
| `kind` | `checker` |
| `target` | `Register lifecycle` |
| `status` | `pass` |
| `blocking` | `false` |
| `violated_rules` | `-` |

证据：

- Register 生命周期结构已符合要求

### C5

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.ui.hud-wiring` |
| `kind` | `mcp_readback` |
| `target` | `ET_HUDRoot` |
| `status` | `fail` |
| `blocking` | `true` |
| `violated_rules` | `DVR-RULE-SCENE-001` |

证据：

- HUDRoot 已命名，但关键文本/绑定点未完整落地

### C6

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.battle.reward-loop` |
| `kind` | `manual` |
| `target` | `battle-to-economy loop` |
| `status` | `warn` |
| `blocking` | `false` |
| `violated_rules` | `-` |

证据：

- 战斗奖励回流规则已定义，但首轮调试尚未证明节奏清晰

### C7

| Field | Value |
|------|------|
| `check_id` | `elemental-tycoon.qa.player-path` |
| `kind` | `manual` |
| `target` | `first-session player path` |
| `status` | `warn` |
| `blocking` | `false` |
| `violated_rules` | `-` |

证据：

- 玩家主路径已明确，但 QA 预期认为开局引导文本仍可能不够清晰

## Deviations

### D1

| Field | Value |
|------|------|
| `deviation_id` | `elemental-tycoon.dev.hud-not-fully-wired` |
| `severity` | `high` |
| `kind` | `missing` |
| `description` | `HUDRoot 已定义，但关键货币、元素数和目标提示尚未形成完整接线。` |
| `source` | `mcp_readback` |
| `root_cause_level` | `unity_config` |
| `violated_rules` | `DVR-RULE-SCENE-001` |
| `blocking` | `true` |

### D2

| Field | Value |
|------|------|
| `deviation_id` | `elemental-tycoon.dev.battle-reward-feedback-thin` |
| `severity` | `medium` |
| `kind` | `mismatch` |
| `description` | `战斗奖励回流规则存在，但玩家反馈层还不够清晰。` |
| `source` | `manual` |
| `root_cause_level` | `business_logic` |
| `violated_rules` | `-` |
| `blocking` | `false` |

### D3

| Field | Value |
|------|------|
| `deviation_id` | `elemental-tycoon.dev.onboarding-clarity-gap` |
| `severity` | `medium` |
| `kind` | `validation_gap` |
| `description` | `首轮主路径可执行，但 QA 仍预期新玩家会在建造-升级-战斗切换处迷失。` |
| `source` | `manual` |
| `root_cause_level` | `mixed` |
| `violated_rules` | `-` |
| `blocking` | `false` |

## Recommended Actions

### A1

| Field | Value |
|------|------|
| `action_id` | `elemental-tycoon.fix.hud-wiring` |
| `owner_role` | `unity-configurer` |
| `goal` | `把 HUDRoot、核心文本和数据绑定点接完整。` |
| `priority` | `p0` |
| `blocking` | `true` |

### A2

| Field | Value |
|------|------|
| `action_id` | `elemental-tycoon.fix.reward-feedback` |
| `owner_role` | `lua-programmer` |
| `goal` | `让战斗奖励回流在 HUD / 世界空间 UI 中更易读。` |
| `priority` | `p1` |
| `blocking` | `false` |

### A3

| Field | Value |
|------|------|
| `action_id` | `elemental-tycoon.fix.onboarding-copy` |
| `owner_role` | `ui-art` |
| `goal` | `压缩和重写首轮目标提示文案，提高新玩家可理解性。` |
| `priority` | `p1` |
| `blocking` | `false` |

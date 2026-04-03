# Elemental Tycoon Round 01 UI Art Delivery

## Delivery Goal

为 `elemental-tycoon` Round 01 固定一套最小但可读的 UI 结构，让玩家能顺利跑通：

- 开局理解
- 经济增长
- 建造 / 升级决策
- 战斗入口识别
- 奖励回流理解

## HUD Structure

### ET_HUDRoot

首轮 HUD 只保留 3 个核心信息区：

1. `CurrencyText`
   - 显示基础货币
2. `PrimaryElementText`
   - 显示基础元素数量
3. `ObjectiveText`
   - 显示当前最该做的事

### Layout Priorities

- 货币和元素数保持稳定位置，不来回跳
- 当前目标提示比数值更显眼
- 不在首轮里加入复杂面板切换

## World-Space UI Structure

### ET_BuildPromptAnchor

显示两类状态：

- `可建造`
- `可升级`

必须同时能表达：

- 当前动作是什么
- 是否已满足条件

### ET_BattleGateLabelAnchor

显示两类状态：

- `未解锁`
- `可挑战`

必须能表达：

- 为什么现在不能进
或
- 为什么现在值得进

### ET_RewardPopupAnchor

负责奖励回流反馈，至少要表达：

- 获得了什么
- 这会如何推动当前经营循环

## Copy Direction

首轮文案只追求：

- 短
- 明确
- 像行动提示

### Objective Examples

- `激活第一个采集器`
- `收集资源并升级`
- `前往挑战入口获取奖励`

### Build Prompt Examples

- `花费基础元素激活`
- `资源足够，可升级`
- `资源不足，继续收集`

### Battle Prompt Examples

- `达到门槛后可挑战`
- `可进入挑战，赢取稀有奖励`

## Visual Direction

- 优先高可读性，不追求终版质感
- HUD 用清晰对比色块
- 世界空间提示用比环境更亮的高对比颜色
- 奖励反馈和当前目标提示应有明显区分

## Data Mapping

| UI Node | Data Source | Trigger |
|------|------|------|
| `CurrencyText` | `ElementEconomySystem` | `EconomyChanged` |
| `PrimaryElementText` | `ElementEconomySystem` | `EconomyChanged` |
| `ObjectiveText` | `ElementalTycoonSystem` | `ObjectiveChanged` |
| `BuildPrompt` | `BuildPadSystem` | `BuildPadStateChanged` |
| `BattlePrompt` | `BattleLoopSystem` | `BattleGateStateChanged` |
| `RewardPopup` | `BattleLoopSystem` | `BattleRewardGranted` |

## Must Not Do In Round 01

- 不增加复杂库存面板
- 不做多页签 HUD
- 不把世界空间提示做成高保真动画系统
- 不在文案里引入第二轮以后才会出现的功能

## Handoff To Technical Artist

技术美术下一步最需要的是：

- 哪些提示节点是常驻
- 哪些提示节点是短时弹出
- 哪些位置需要高对比占位资源
- 哪些反馈需要轻量特效而不是静态文本

## Exit Criteria

- HUD 和 world-space UI 的最低结构已固定
- Unity Configurer 知道要在什么挂点承载什么信息
- Technical Artist 知道哪些节点需要视觉辅助
- QA Tester 能据此验证“信息是否说清楚”

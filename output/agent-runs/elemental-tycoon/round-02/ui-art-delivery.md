# Elemental Tycoon Round 02 UI Art Delivery

## Delivery Goal

完成 `et.r2.onboarding-copy`，把 round-02 的 HUD、建造提示、挑战提示、奖励提示从技术占位文案收紧为更适合当前抖音虚拟世界样本的首轮中文行动提示。

## Copy Pass Scope

本轮只收敛 round-01 已暴露的“看不懂下一步做什么”问题，不扩展新功能文案。

涉及节点：

- `ET_HUDRoot/CurrencyText`
- `ET_HUDRoot/PrimaryElementText`
- `ET_HUDRoot/ObjectiveText`
- `ET_BuildPromptAnchor`
- `ET_BattleGateLabelAnchor`
- `ET_RewardPopupAnchor`

## Applied Copy Direction

本轮采用的规则：

1. 优先中文行动提示，而不是英文技术名
2. 目标文案统一加 `目标：` 前缀，降低玩家理解成本
3. 建造 / 战斗提示优先表达“现在能做什么”
4. 奖励提示优先表达“获得了什么”

## Applied Copy

### HUD

- `CurrencyText`
  - `金币：0`
- `PrimaryElementText`
  - `元素：0`
- `ObjectiveText`
  - `目标：激活第一个采集器`

### World-Space UI

- `ET_BuildPromptAnchor`
  - 默认文案：`前往这里激活采集器`
  - 已建造状态：`采集器已启动`
- `ET_BattleGateLabelAnchor`
  - 默认文案：`挑战入口未解锁`
  - 可用状态：`挑战入口已开启`
  - 完成状态：`挑战已完成`
- `ET_RewardPopupAnchor`
  - 默认占位：`奖励已发放`
  - 运行时奖励文本：`奖励：+X 金币  +Y 元素`

## Rationale

相较 round-01 的方向稿，本轮收紧点主要是：

- 让 HUD 数值节点直接使用中文资源名，减少语言切换成本
- 让 `ObjectiveText` 从通用说明改成明确目标语气
- 让 world-space 提示更像“下一步行动提示”，而不是系统标签
- 让奖励反馈直接说明收益类型，便于玩家理解它会回流经营循环

## Remaining UI Risks

1. 当前仍以 `TextMesh` 为主，视觉层级和遮挡关系尚未经过真实设备验证
2. `ET_BuildPromptAnchor` / `ET_BattleGateLabelAnchor` 的摆位还只是第一版
3. 奖励弹出仍缺少动画、位移或渐隐效果

## Recommended Next Action

1. 由 `review-checker` 对照 contract / task-pack / rules 复核这次 copy pass
2. 由 `qa-tester` 在调试工具中验证玩家是否能更快理解下一步行动

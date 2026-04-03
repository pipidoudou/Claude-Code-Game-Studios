# Elemental Tycoon Round 01 Technical Artist Delivery

## Delivery Goal

为 `elemental-tycoon` Round 01 提供一套 AI 占位资源与反馈策略，使旗舰样本在不追求终版美术的前提下，仍具备：

- 清晰的交互对象识别
- 清晰的建造 / 战斗 / 奖励反馈层级
- 后续可替换的资源命名边界

## Placeholder Asset Strategy

### Base / Economy

- `ET_CoreCrystal`
  - 视觉方向：发光核心晶体
  - 作用：让玩家第一眼知道基地核心在哪里

- `ET_PrimaryExtractorPad`
  - 视觉方向：元素采集平台 + 简单能量流
  - 作用：让玩家能一眼分辨“这是第一类可交互生产对象”

### Battle

- `ET_BattleGate_Alpha`
  - 视觉方向：高对比入口门框 + 元素色能量边界
  - 作用：把战斗入口和建造位明确区分

### UI Support

- `ET_BuildPromptAnchor`
  - 需要高对比底板或提示牌占位
- `ET_BattleGateLabelAnchor`
  - 需要明显区别于建造提示的提示底板
- `ET_RewardPopupAnchor`
  - 需要短时弹出型高亮占位

## Feedback Hierarchy

### Persistent Feedback

- 基地核心弱发光
- 采集建筑稳定工作状态
- 战斗入口持续可见

### State Feedback

- 可建造：亮起 / 高对比轮廓
- 可升级：更强亮度或上浮提示
- 未解锁战斗：压暗 + 条件提示
- 可挑战战斗：入口高亮

### Burst Feedback

- 奖励获得：短时弹出
- 升级完成：短时强化反馈
- 目标切换：轻量提示变化

## Replacement Boundaries

本轮占位资源必须遵守：

- 只绑定 Round 01 已冻结对象名
- 不额外增加新对象层级
- 占位资源以后可以被真实模型 / 特效替换，但不应改变挂点结构

### Stable Replacement Keys

- `ET_CoreCrystal`
- `ET_PrimaryExtractorPad`
- `ET_BattleGate_Alpha`
- `ET_BuildPromptAnchor`
- `ET_BattleGateLabelAnchor`
- `ET_RewardPopupAnchor`

## Collaboration Notes

### For Unity Configurer

- 占位资源不改变对象命名
- 优先保证挂点稳定，再做表现层替换

### For UI Art

- 提示底板和文本容器需要风格一致
- 奖励反馈应与 HUD 当前目标提示区分开

### For QA Tester

- 测试重点不是“美不美”，而是：
  - 能不能一眼认出交互对象
  - 建造和战斗入口是否容易混淆
  - 奖励弹出是否足够显眼

## Round 01 Visual Priorities

1. 识别度
2. 状态层级
3. 反馈时机
4. 风格统一
5. 终版表现力

## Exit Criteria

- 占位资源策略已能服务当前 UI / Unity / QA 链
- review-checker 后续可以把“可读性 / 提示层级”纳入 validation
- QA 可以围绕识别度和反馈层级提出真实问题

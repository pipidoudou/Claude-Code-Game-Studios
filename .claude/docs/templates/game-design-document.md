# [Mechanic/System Name]

> **Status**: Draft | In Review | Approved | Implemented
> **Author**: [Agent or person]
> **Last Updated**: [Date]
> **Implements Pillar**: [Which game pillar this supports]

## Overview

[One paragraph that explains this mechanic to someone who knows nothing about
the project. What is it, what does the player do, and why does it exist?]

## Player Fantasy

[What should the player FEEL when engaging with this mechanic? What is the
emotional or power fantasy being served? This section guides all detail
decisions below.]

## Detailed Design

### Core Rules

[Precise, unambiguous rules. A programmer should be able to implement this
section without asking questions. Use numbered rules for sequential processes
and bullet points for properties.]

### States and Transitions

[If this system has states (e.g., weapon states, status effects, phases),
document every state and every valid transition between states.]

| State | Entry Condition | Exit Condition | Behavior |
|-------|----------------|----------------|----------|

### Interactions with Other Systems

[How does this system interact with combat? Inventory? Progression? UI?
For each interaction, specify the interface: what data flows in, what flows
out, and who is responsible for what.]

## Formulas

[Every mathematical formula used by this system. For each formula:]

### [Formula Name]

```
result = base_value * (1 + modifier_sum) * scaling_factor
```

| Variable | Type | Range | Source | Description |
|----------|------|-------|--------|-------------|
| base_value | float | 1-100 | data file | The base amount before modifiers |
| modifier_sum | float | -0.9 to 5.0 | calculated | Sum of all active modifiers |
| scaling_factor | float | 0.5-2.0 | data file | Level-based scaling |

**Expected output range**: [min] to [max]
**Edge case**: When modifier_sum < -0.9, clamp to -0.9 to prevent negative results.

## Edge Cases

[Explicitly document what happens in unusual situations. Each edge case
should have a clear resolution.]

| Scenario | Expected Behavior | Rationale |
|----------|------------------|-----------|
| [What if X is zero?] | [This happens] | [Because of this reason] |
| [What if both effects trigger?] | [Priority rule] | [Design reasoning] |

## Dependencies

[List every system this mechanic depends on or that depends on this mechanic.]

| System | Direction | Nature of Dependency |
|--------|-----------|---------------------|
| [Combat] | This depends on Combat | Needs damage calculation results |
| [Inventory] | Inventory depends on this | Provides item effect data |

## Tuning Knobs

[Every value that should be adjustable for balancing. Include the current
value, the safe range, and what happens at the extremes.]

| Parameter | Current Value | Safe Range | Effect of Increase | Effect of Decrease |
|-----------|--------------|------------|-------------------|-------------------|

## Visual/Audio Requirements

### 视觉设计方向

**整体风格**: [描述游戏的视觉风格，如"低多边形卡通风格"、"像素复古风格"、"写实风格"等]

**色调**:
- 主色调：[颜色] - [用途]
- 辅助色调：[颜色] - [用途]
- 强调色调：[颜色] - [用途]

### 平台约束（抖音虚拟世界）

| 约束项 | 限制 | 当前系统预算 |
|--------|------|-------------|
| 总资源量 | ≤ 700MB | [预估] |
| 总面数 | ≤ 130W 面 | [预估] |
| 贴图张数 | ≤ 300 张 | [预估] |
| 贴图分辨率 | ≤ 1024 | [规格] |
| 粒子系统 | ≤ 150 个 | [预估] |
| 材质数量 | ≤ 1500 个 | [预估] |
| Shader 数量 | ≤ 30 个 | [预估] |

### 模型规格

| 物体 | 面数预算 | 贴图分辨率 | 材质类型 | LOD |
|------|----------|-----------|----------|-----|
| [物体名] | [面数] | [分辨率] | [类型] | [是/否] |

### 材质与贴图

| 材质名称 | 颜色 (RGB) | Shader | 贴图 | 用途 |
|----------|-----------|--------|------|------|
| [名称] | (R, G, B) | [Shader] | [贴图名] | [用途] |

### 粒子特效

| 特效名称 | 最大粒子数 | 持续时间 | 材质 | 触发条件 |
|----------|-----------|----------|------|----------|
| [名称] | [数量] | [时间]s | [材质名] | [条件] |

### 动画需求

| 动画名称 | 目标对象 | 时长 | 触发条件 |
|----------|----------|------|----------|
| [名称] | [对象] | [时间]s | [条件] |

### 场景配置

**环境氛围**: [白天/傍晚/黑夜，选择官方环境数据脚本]

**光照设置**:
- 主光源模式：[混合/已烘焙]
- 动态光源数量：[数量] (≤ 8)
- 实时阴影光源：[数量] (≤ 1)
- Lightmap：[分辨率] (≤ 1024)，[张数] (≤ 4)

### UI 视觉

| 元素 | 尺寸 | 颜色 | 字体 | 位置 |
|------|------|------|------|------|
| [元素名] | [尺寸]px | [颜色] | [字体] | [位置] |

### 音效需求

| 音效名称 | 触发时机 | 音频类型 | 优先级 |
|----------|----------|----------|--------|
| [名称] | [时机] | [SFX/Music/Ambient] | [高/中/低] |

### 事件反馈表

| 事件 | 视觉反馈 | 音效反馈 | 优先级 |
|-------|----------------|---------------|----------|
| [事件名] | [描述] | [音效名] | [高/中/低] |

### Unity 配置检查清单

**必须配置项**:
- [ ] DouyinWorldRoot 已配置（场景中有且仅有一个）
- [ ] 游戏框架.prefab 已拖入场景
- [ ] NetSpawnObjects.asset 已配置到 DouyinWorldRoot
- [ ] 地面 (Plane) 已创建
- [ ] Custom Scripts Folder 设置为 `Assets/GamePlay`

**预制体配置**:
- [ ] 所有网络对象预制体已创建
- [ ] 所有预制体已注册到 NetSpawnObjects.asset
- [ ] 预制体名称与代码中 NetSpawn 参数一致

## UI Requirements

[What information needs to be displayed to the player and when?]

| Information | Display Location | Update Frequency | Condition |
|-------------|-----------------|-----------------|-----------|

## Acceptance Criteria

[Testable criteria that confirm this mechanic is working as designed.]

- [ ] [Criterion 1: specific, measurable, testable]
- [ ] [Criterion 2]
- [ ] [Criterion 3]
- [ ] Performance: System update completes within [X]ms
- [ ] No hardcoded values in implementation

## Open Questions

[Anything not yet decided. Each question should have an owner and deadline.]

| Question | Owner | Deadline | Resolution |
|----------|-------|----------|-----------|

---
paths:
  - "Assets/GamePlay/**/Data/**"
  - "Assets/GamePlay/**/Config/**"
---

# Data File Rules

配置数据规范。

## 核心原则

- 配置数据通过 Model 层管理
- 使用 Lua table 格式返回配置
- 命名规范：小写下划线，如 `game_config.lua`
- 关键数值需有注释说明

## 示例

```lua
-- game_config.lua
local GameConfig = {}

GameConfig.COMBAT = {
    BASE_DAMAGE = 10,           -- 基础伤害
    CRITICAL_RATE = 0.2,        -- 暴击率 (20%)
    CRITICAL_MULTIPLIER = 1.5,  -- 暴击倍率
}

GameConfig.PLAYER = {
    MOVE_SPEED = 5.0,           -- 移动速度
    JUMP_FORCE = 10.0,          -- 跳跃力度
    MAX_HEALTH = 100,           -- 最大生命值
}

return GameConfig
```

## 使用方式

```lua
-- ✅ 正确：通过 Model 获取配置
local config = GetMod("GameConfig")
local damage = config.COMBAT.BASE_DAMAGE

-- ✅ 正确：提供默认值
local speed = config.PLAYER.MOVE_SPEED or 5.0
```

## 命名规范

| 类型 | 规范 | 示例 |
|------|------|------|
| 文件名 | 小写下划线 | `game_config.lua` |
| 表名 | 大驼峰 | `GameConfig` |
| 键名 | 大写下划线 | `BASE_DAMAGE` |
# 资源清单 - {GameName}

> **最后更新**: {YYYY-MM-DD}
> **项目阶段**: [原型/制作/打磨]

---

## 平台约束检查

| 约束项 | 限制 | 当前使用 | 剩余 |
|--------|------|----------|------|
| 总资源量 | ≤ 700MB | {X}MB | {Y}MB |
| 总面数 | ≤ 1,300,000 | {X} | {Y} |
| 贴图数量 | ≤ 300 | {X} | {Y} |
| 贴图分辨率 | ≤ 1024 | - | - |
| 粒子系统 | ≤ 150 | {X} | {Y} |
| 材质 | ≤ 1,500 | {X} | {Y} |
| Shader | ≤ 30 | {X} | {Y} |

---

## 模型资源

### P0 - 高优先级（MVP 必需）

| 资源名称 | 占位几何体 | 面数预算 | LOD | 材质 | 状态 |
|----------|------------|----------|-----|------|------|
| CoinObject | Sphere | 100 | 无 | M_Coin | 占位 |
| BasePlatform | Cube | 500 | 无 | M_Base | 占位 |

### P1 - 中优先级

| 资源名称 | 占位几何体 | 面数预算 | LOD | 材质 | 状态 |
|----------|------------|----------|-----|------|------|
| Dropper_L1 | Cube | 300 | 无 | M_Dropper | 占位 |
| Dropper_L2 | Cube | 300 | 无 | M_Dropper | 占位 |
| Dropper_L3 | Cube | 300 | 无 | M_Dropper | 占位 |
| AbilityPedestal_Fire | Cylinder | 200 | 无 | M_AbilityFire | 占位 |
| AbilityPedestal_Ice | Cylinder | 200 | 无 | M_AbilityIce | 占位 |
| AbilityPedestal_Lightning | Cylinder | 200 | 无 | M_AbilityLightning | 占位 |
| AbilityPedestal_Poison | Cylinder | 200 | 无 | M_AbilityPoison | 占位 |
| AbilityPedestal_Ultimate | Cylinder | 200 | 无 | M_AbilityUltimate | 占位 |
| Conveyor | Cube | 200 | 无 | M_Conveyor | 占位 |

### P2 - 低优先级

| 资源名称 | 占位几何体 | 面数预算 | LOD | 材质 | 状态 |
|----------|------------|----------|-----|------|------|
| Projectile_Fire | Sphere | 50 | 无 | M_Fire | 占位 |
| Projectile_Ice | Sphere | 50 | 无 | M_Ice | 占位 |
| Projectile_Lightning | Sphere | 50 | 无 | M_Lightning | 占位 |
| Projectile_Poison | Sphere | 50 | 无 | M_Poison | 占位 |
| Projectile_Ultimate | Sphere | 50 | 无 | M_Ultimate | 占位 |

---

## 材质资源

| 材质名称 | RGB | HEX | Shader | 用途 | 状态 |
|----------|-----|-----|--------|------|------|
| M_Coin | (255, 200, 0) | #FFC800 | Standard | 金币 | ✅ 已创建 |
| M_Fire | (255, 100, 0) | #FF6400 | Standard | 火焰投射物 | ✅ 已创建 |
| M_Ice | (100, 200, 255) | #64C8FF | Standard | 冰冻投射物 | ✅ 已创建 |
| M_Lightning | (150, 0, 255) | #9600FF | Standard | 闪电投射物 | ✅ 已创建 |
| M_Poison | (0, 200, 50) | #00C832 | Standard | 毒素投射物 | ✅ 已创建 |
| M_Ultimate | (255, 215, 0) | #FFD700 | Standard | 终极投射物 | ✅ 已创建 |
| M_Base | (100, 100, 100) | #646464 | Standard | 基地 | ✅ 已创建 |
| M_Dropper | (50, 50, 50) | #323232 | Standard | 掉落器 | ✅ 已创建 |
| M_Conveyor | (150, 150, 150) | #969696 | Standard | 传送带 | ✅ 已创建 |
| M_AbilityFire | (255, 100, 0) | #FF6400 | Standard | 火焰能力台 | 待创建 |
| M_AbilityIce | (100, 200, 255) | #64C8FF | Standard | 冰冻能力台 | 待创建 |
| M_AbilityLightning | (150, 0, 255) | #9600FF | Standard | 闪电能力台 | 待创建 |
| M_AbilityPoison | (0, 200, 50) | #00C832 | Standard | 毒素能力台 | 待创建 |
| M_AbilityUltimate | (255, 215, 0) | #FFD700 | Standard | 终极能力台 | 待创建 |

---

## 贴图资源

### P0 - 高优先级

| 贴图名称 | 分辨率 | 格式 | 用途 | 状态 |
|----------|--------|------|------|------|
| T_Coin | 512×512 | PNG | 金币表面纹理 | 缺失 |
| T_UI_CoinIcon | 256×256 | PNG | UI 金币图标 | 缺失 |
| T_UI_HealthBar | 256×64 | PNG | UI 血条 | 缺失 |
| T_UI_Button | 256×256 | PNG | UI 按钮 | 缺失 |

### P1 - 中优先级

| 贴图名称 | 分辨率 | 格式 | 用途 | 状态 |
|----------|--------|------|------|------|
| T_BasePlatform | 512×512 | PNG | 基地平台纹理 | 缺失 |
| T_Dropper | 512×512 | PNG | 掉落器纹理 | 缺失 |
| T_AbilityPedestal | 512×512 | PNG | 能力台纹理 | 缺失 |
| T_Conveyor | 512×128 | PNG | 传送带纹理 | 缺失 |

### P2 - 低优先级

| 贴图名称 | 分辨率 | 格式 | 用途 | 状态 |
|----------|--------|------|------|------|
| T_Ground | 1024×1024 | PNG | 战场地面纹理 | 缺失 |
| T_Particle | 256×256 | PNG | 粒子通用纹理 | 缺失 |

---

## 粒子特效

### P0 - 高优先级

| 特效名称 | 最大粒子 | 持续时间 | 颜色 | 用途 | 状态 |
|----------|----------|----------|------|------|------|
| P_CoinCollect | 50 | 0.5s | (255, 200, 0) | 金币收取 | 待创建 |
| P_Hit | 20 | 0.2s | (255, 255, 255) | 命中特效 | 待创建 |

### P1 - 中优先级

| 特效名称 | 最大粒子 | 持续时间 | 颜色 | 用途 | 状态 |
|----------|----------|----------|------|------|------|
| P_CoinDrop | 30 | 0.3s | (255, 200, 0) | 金币掉落 | 待创建 |
| P_LevelUp | 100 | 1.0s | (255, 215, 0) | 升级特效 | 待创建 |
| P_FireTrail | 30 | 持续 | (255, 100, 0) | 火焰拖尾 | 待创建 |
| P_IceTrail | 30 | 持续 | (100, 200, 255) | 冰冻拖尾 | 待创建 |
| P_LightningTrail | 30 | 持续 | (150, 0, 255) | 闪电拖尾 | 待创建 |
| P_PoisonTrail | 30 | 持续 | (0, 200, 50) | 毒素拖尾 | 待创建 |
| P_UltimateTrail | 50 | 持续 | (255, 215, 0) | 终极拖尾 | 待创建 |

### P2 - 低优先级

| 特效名称 | 最大粒子 | 持续时间 | 颜色 | 用途 | 状态 |
|----------|----------|----------|------|------|------|
| P_AbilityUnlock | 80 | 1.0s | (255, 215, 0) | 能力解锁 | 待创建 |

---

## 音效资源

### P0 - 高优先级

| 音效名称 | 类型 | 触发时机 | 时长 | 状态 |
|----------|------|----------|------|------|
| SFX_CoinCollect | SFX | 金币收取 | 0.3s | 缺失 |
| SFX_Hit | SFX | 投射物命中 | 0.2s | 缺失 |

### P1 - 中优先级

| 音效名称 | 类型 | 触发时机 | 时长 | 状态 |
|----------|------|----------|------|------|
| SFX_CoinDrop | SFX | 掉落器产出金币 | 0.5s | 缺失 |
| SFX_BaseUpgrade | SFX | 基地升级 | 1.0s | 缺失 |
| SFX_Fireball | SFX | 火焰攻击发射 | 0.3s | 缺失 |
| SFX_Iceball | SFX | 冰冻攻击发射 | 0.3s | 缺失 |
| SFX_Lightning | SFX | 闪电攻击发射 | 0.3s | 缺失 |
| SFX_Poisonball | SFX | 毒素攻击发射 | 0.3s | 缺失 |
| SFX_Ultimate | SFX | 终极攻击发射 | 0.5s | 缺失 |

### P2 - 低优先级

| 音效名称 | 类型 | 触发时机 | 时长 | 状态 |
|----------|------|----------|------|------|
| SFX_Death | SFX | 玩家死亡 | 1.0s | 缺失 |
| SFX_Respawn | SFX | 玩家复活 | 0.5s | 缺失 |

---

## 预制体清单

| 预制体名称 | 脚本 | 占位几何体 | 材质 | 网络同步 | 状态 |
|------------|------|------------|------|----------|------|
| CoinObject | CoinObject.lua | Sphere | M_Coin | ✅ | 占位 |
| BaseObject | BaseObject.lua | Cube | M_Base | ✅ | 占位 |
| DropperObject | DropperObject.lua | Cube | M_Dropper | ✅ | 占位 |
| AbilityPedestal | AbilityPedestal.lua | Cylinder | M_AbilityXxx | ✅ | 占位 |
| ProjectileObject | ProjectileObject.lua | Sphere | M_Xxx | ✅ | 占位 |

---

## 状态说明

| 状态 | 说明 |
|------|------|
| **占位** | 使用 Unity 基础几何体（Cube/Sphere/Cylinder），后期替换为 FBX 模型 |
| **待创建** | 规格已确定，需要在 Unity 中创建 |
| **已创建** | 资源文件已在 Unity 项目中生成 |
| **缺失** | 需要外部制作或获取的资源（贴图、音效等） |
| **正式** | 最终美术资源已导入并配置 |

---

## 当前策略

**原型阶段使用占位资源**：

1. **模型**：Unity 基础几何体（Cube/Sphere/Capsule/Cylinder/Plane）
2. **材质**：纯色材质，直接设置 Albedo 颜色值
3. **贴图**：不创建贴图文件，使用纯色材质
4. **粒子**：Unity Particle System 基础配置
5. **音效**：后期使用免费音效库或外包制作

**制作阶段替换**：

1. 按 `design/art/*-art-spec.md` 规格制作 FBX 模型
2. 创建贴图文件
3. 导入 Unity，替换预制体中的占位几何体
4. 配置材质使用贴图
5. 导入音效文件

---

## 命名规范

| 类型 | 命名格式 | 示例 |
|------|----------|------|
| 模型预制体 | `{ObjectName}` | `CoinObject` |
| 材质 | `M_{ObjectName}` | `M_Coin` |
| 贴图 | `T_{ObjectName}` | `T_Coin` |
| UI 贴图 | `T_UI_{ElementName}` | `T_UI_CoinIcon` |
| 粒子特效 | `P_{EffectName}` | `P_CoinCollect` |
| 特效材质 | `M_VFX_{EffectName}` | `M_VFX_FireTrail` |
| 音效 | `SFX_{Description}` | `SFX_CoinCollect` |
| 背景音乐 | `BGM_{SceneName}` | `BGM_MainMenu` |
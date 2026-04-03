# 材质规格清单

> **状态**: 部分完成
> **生成时机**: 完成系统设计后

---

## 材质总览

| 材质名称 | RGB | Shader | 状态 |
|----------|-----|--------|------|
| M_Coin | (255, 200, 0) | Standard | ✅ 已创建 |
| M_Fire | (255, 100, 0) | Standard | ✅ 已创建 |
| M_Ice | (100, 200, 255) | Standard | ✅ 已创建 |
| M_Lightning | (150, 0, 255) | Standard | ✅ 已创建 |
| M_Poison | (0, 200, 50) | Standard | ✅ 已创建 |
| M_Ultimate | (255, 215, 0) | Standard | ✅ 已创建 |
| M_Base | (100, 100, 100) | Standard | ✅ 已创建 |
| M_Dropper | (50, 50, 50) | Standard | ✅ 已创建 |
| M_Conveyor | (150, 150, 150) | Standard | ✅ 已创建 |
| M_AbilityFire | (255, 100, 0) | Standard | 待创建 |
| M_AbilityIce | (100, 200, 255) | Standard | 待创建 |
| M_AbilityLightning | (150, 0, 255) | Standard | 待创建 |
| M_AbilityPoison | (0, 200, 50) | Standard | 待创建 |
| M_AbilityUltimate | (255, 215, 0) | Standard | 待创建 |

---

## 详细规格

### 已创建材质

#### M_Coin - 金币材质

| 属性 | 值 |
|------|-----|
| **RGB** | (255, 200, 0) |
| **HEX** | #FFC800 |
| **Shader** | Standard |
| **Render Mode** | Opaque |
| **Metallic** | 0.3 |
| **Smoothness** | 0.7 |
| **用途** | 金币对象 |

#### M_Fire - 火焰材质

| 属性 | 值 |
|------|-----|
| **RGB** | (255, 100, 0) |
| **HEX** | #FF6400 |
| **Shader** | Standard |
| **Render Mode** | Opaque |
| **用途** | 火焰投射物 |

#### M_Ice - 冰冻材质

| 属性 | 值 |
|------|-----|
| **RGB** | (100, 200, 255) |
| **HEX** | #64C8FF |
| **Shader** | Standard |
| **Render Mode** | Opaque |
| **用途** | 冰冻投射物 |

#### M_Lightning - 闪电材质

| 属性 | 值 |
|------|-----|
| **RGB** | (150, 0, 255) |
| **HEX** | #9600FF |
| **Shader** | Standard |
| **Render Mode** | Opaque |
| **用途** | 闪电投射物 |

#### M_Poison - 毒素材质

| 属性 | 值 |
|------|-----|
| **RGB** | (0, 200, 50) |
| **HEX** | #00C832 |
| **Shader** | Standard |
| **Render Mode** | Opaque |
| **用途** | 毒素投射物 |

#### M_Ultimate - 终极材质

| 属性 | 值 |
|------|-----|
| **RGB** | (255, 215, 0) |
| **HEX** | #FFD700 |
| **Shader** | Standard |
| **Render Mode** | Opaque |
| **用途** | 终极投射物 |

---

### 待创建材质

#### M_AbilityFire - 火焰能力台材质

| 属性 | 值 |
|------|-----|
| **RGB** | (255, 100, 0) |
| **HEX** | #FF6400 |
| **Shader** | Standard |
| **用途** | 火焰能力台 |

---

## 材质创建命令

Unity 中创建材质的步骤：

```
1. 菜单：Assets > Create > Material
2. 命名为 M_Xxx
3. 设置 Albedo 颜色 (点击颜色块，输入 RGB)
4. 设置 Metallic 和 Smoothness
5. 保存到 Assets/GamePlay/{GameName}/Materials/
```

---

## 命名规范

| 类型 | 命名格式 | 示例 |
|------|----------|------|
| 游戏对象材质 | `M_{ObjectName}` | `M_Coin` |
| 能力材质 | `M_Ability{Type}` | `M_AbilityFire` |
| 特效材质 | `M_VFX_{EffectName}` | `M_VFX_FireTrail` |
| UI 材质 | `M_UI_{ElementName}` | `M_UI_Button` |
# [System Name] - Unity 配置指南

> **版本**: 1.0
> **生成日期**: {date}
> **设计文档**: design/gdd/{system-name}.md
> **Unity 版本**: 2021.3.14f1
> **平台**: 抖音虚拟世界

---

## ⚠️ 重要说明

[关键前置条件说明，如动态创建、预制体要求等]

在输出本指南时，应同时参考：

- `docs/unity-configuration-standard.md`
- `docs/unity-scene-config-checklist.md`

---

## 配置概览

| 配置类别 | 配置项数量 | 预计时间 |
|----------|-----------|----------|
| 场景配置 | X 项 | Y 分钟 |
| 预制体配置 | X 项 | Y 分钟 |
| 美术资源配置 | X 项 | Y 分钟 |
| 网络对象注册 | X 项 | Y 分钟 |

---

## Part 1: 场景配置

### Step 1.1: 创建基础场景结构

**操作步骤**：

1. **创建 SystemManagers GameObject**
   - 菜单：`GameObject > Create Empty`
   - 快捷键：`Ctrl+Shift+N` (Windows) / `Cmd+Shift+N` (Mac)
   - 重命名：在 Hierarchy 中右键新物体 → Rename，输入 `SystemManagers`
   - Position：Inspector → Transform → Position，输入 `(0, 0, 0)`
   - **验证**：Hierarchy 中显示 `SystemManagers`，Transform Position 为 `(0, 0, 0)`

2. **创建子物体 [SystemName]SystemRegister**
   - 右键 `SystemManagers` → `Create Empty`
   - 重命名：输入 `[SystemName]SystemRegister`
   - 添加组件：Inspector → `Add Component` → 搜索 `Douyin Script`
   - 选择脚本：在 Douyin Script 组件的下拉列表中选择 `[SystemName]SystemRegister`
   - **验证**：Inspector 中显示 DouyinScript 组件，脚本名称正确显示

### Step 1.2: 配置 DouyinWorldRoot

**操作步骤**：

1. **检查 DouyinWorldRoot 存在**
   - 在 Hierarchy 搜索框中输入 `DouyinWorldRoot`
   - 如果不存在，从 `Assets/DouyinVCreateSDK/Prefabs/` 拖入 `DouyinWorldRoot` 预制体

2. **配置网络对象生成引用**
   - 选中 `DouyinWorldRoot`
   - 在 Inspector 中找到 `网络对象生成引用` 字段
   - 从 Project 窗口拖入 `NetSpawnObjects.asset`
     - 路径：`Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset`
   - **验证**：字段显示 `NetSpawnObjects (ScriptableObject)`

3. **配置 Custom Scripts Folder**
   - 选中 `DouyinWorldRoot`
   - 在 Inspector 中找到 `Custom Scripts Folder` 字段
   - 输入：`Assets/GamePlay`
   - **验证**：字段显示 `Assets/GamePlay`

### Step 1.3: 配置游戏框架

**操作步骤**：

1. **拖入游戏框架预制体**
   - 从 Project 窗口找到 `Assets/GamePlay/DouyinGameplayLuaFramework/Prefabs/游戏框架.prefab`
   - 拖入 Hierarchy
   - **验证**：Hierarchy 中显示 `游戏框架`

### Step 1.4: 创建地面

**操作步骤**：

1. **创建 Plane**
   - 菜单：`GameObject > 3D Object > Plane`
   - Position：Inspector → Transform → Position，输入 `(0, 0, 0)`
   - Scale：Inspector → Transform → Scale，输入 `(10, 1, 10)`
   - **验证**：Hierarchy 中显示 `Plane`，场景中显示地面网格

---

## Part 2: 预制体配置

### Step 2.1: 创建 [PrefabName] 预制体

**前置条件**：
- 已创建 `Assets/GamePlay/[YourGame]/Prefabs/` 目录

**操作步骤**：

1. **创建预制体文件**
   - 在 Project 窗口右键 `Prefabs` 文件夹
   - 选择 `Create > Prefab`
   - 命名：输入 `[PrefabName]`
   - 双击打开预制体编辑器

2. **配置根节点组件**
   - 添加 DouyinScript：Inspector → `Add Component` → `Douyin Script` → 选择 `[PrefabName]`
   - 添加 Collider：Inspector → `Add Component` → `Box Collider`
     - Is Trigger：勾选
     - Size：输入 `(X, Y, Z)`
     - Center：输入 `(X, Y, Z)`
   - 添加 Rigidbody：Inspector → `Add Component` → `Rigidbody`
     - Is Kinematic：勾选
     - Use Gravity：取消勾选
   - **验证**：Inspector 显示所有组件，参数正确

3. **创建子物体 [ChildName]**
   - 在预制体编辑器中右键根节点 → `3D Object > [Object Type]`
   - 重命名：输入 `[ChildName]`
   - Position：Inspector → Transform → Position，输入 `(X, Y, Z)`
   - 添加组件：[具体组件配置]
   - **验证**：预制体层级结构正确

4. **保存预制体**
   - 快捷键：`Ctrl+S` (Windows) / `Cmd+S` (Mac)
   - 关闭预制体编辑器

---

## Part 3: 美术资源配置

### 3.1 材质规格

| 材质名称 | 颜色 (RGB) | Shader | 贴图分辨率 |
|----------|-----------|--------|-----------|
| M_[Name] | (R, G, B) | Standard | 512x512 |

**创建步骤**：

1. **创建材质文件**
   - 菜单：`Assets > Create > Material`
   - 命名：输入 `M_[Name]`
   - 保存路径：`Assets/GamePlay/[YourGame]/Materials/`

2. **配置材质属性**
   - Albedo 颜色：点击颜色块 → 输入 RGB 值 `(R, G, B)`
   - Metallic：输入 `0.0`
   - Smoothness：输入 `0.5`
   - **验证**：材质预览显示正确颜色

### 3.2 粒子特效规格

| 粒子名称 | 最大粒子数 | 持续时间 | 材质 | 触发条件 |
|----------|-----------|----------|------|----------|
| P_[Name] | 50 | 1.0s | Default-Particle | [条件] |

**平台约束检查**：
- [ ] 总粒子系统数量 ≤ 150 个（抖音虚拟世界限制）

### 3.3 音效规格

| 音效名称 | 触发时机 | 音频类型 | 优先级 |
|----------|----------|----------|--------|
| SFX_[Name] | [时机] | SFX | 高/中/低 |

---

## Part 4: 网络对象注册

### Step 4.1: 注册预制体到 NetSpawnObjects

**操作步骤**：

1. **打开 NetSpawnObjects.asset**
   - 在 Project 窗口找到 `Assets/GamePlay/DouyinGameplayLuaFramework/Scripts/Core/Framework/NetSpawnObjects.asset`
   - 双击或选中后在 Inspector 查看

2. **添加预制体到列表**
   - 找到 `NetSpawnObjects` 列表
   - 点击 `+` 号添加元素
   - 从 Project 窗口拖入 `[PrefabName]` 预制体
   - **验证**：列表中显示 `[PrefabName] (GameObject)`

3. **确认预制体名称**
   - 检查预制体在 Project 窗口显示的名称
   - 必须与代码中 `NetSpawn("PrefabName", ...)` 的第一个参数一致
   - 如果名称不一致，右键预制体 → Rename 修改
   - **验证**：预制体名称与代码匹配

---

## Part 5: 平台约束检查

### 5.1 资源预算检查

| 约束项 | 限制 | 当前系统预算 | 状态 |
|--------|------|-------------|------|
| 总资源量 | ≤ 700MB | [预估] | [✓/✗] |
| 总面数 | ≤ 130W 面 | [预估] | [✓/✗] |
| 贴图张数 | ≤ 300 张 | [预估] | [✓/✗] |
| 贴图分辨率 | ≤ 1024 | [规格] | [✓/✗] |
| 粒子系统 | ≤ 150 个 | [预估] | [✓/✗] |
| 材质数量 | ≤ 1500 个 | [预估] | [✓/✗] |
| Shader 数量 | ≤ 30 个 | [预估] | [✓/✗] |

### 5.2 光照配置检查

| 约束项 | 限制 | 当前配置 | 状态 |
|--------|------|----------|------|
| Directional Light | ≤ 1 个 | [数量] | [✓/✗] |
| 动态光源 | ≤ 8 个 | [数量] | [✓/✗] |
| 实时阴影光源 | ≤ 1 个 | [数量] | [✓/✗] |
| Lightmap 分辨率 | ≤ 1024 | [分辨率] | [✓/✗] |
| Lightmap 张数 | ≤ 4 张 | [张数] | [✓/✗] |

---

## Part 6: 验证清单

场景级通用验收项，优先参考：

- `docs/unity-scene-config-checklist.md`

### 6.1 运行前检查

**Hierarchy 检查**：
- [ ] `DouyinWorldRoot` 存在
- [ ] `游戏框架` 存在
- [ ] `SystemManagers` 存在
  - [ ] 子物体 `[SystemName]SystemRegister` 有 DouyinScript 组件
  - [ ] 脚本名称正确
- [ ] `Plane` (地面) 存在
  - [ ] Position: (0, 0, 0)
  - [ ] Scale: (10, 1, 10)

**NetSpawnObjects 检查**：
- [ ] 所有网络对象预制体已注册
- [ ] 预制体名称与代码匹配

### 6.2 运行时验证

运行游戏，检查控制台日志：

**预期日志顺序**：
```
[PlayerDataSystemRegister] System registered
[PlayerBaseSystemRegister] System registered
[PlayerDataSystem] Player initialized: PlayerName
[PlayerBaseSystem] Local player joined, creating base at: (X, Y, Z)
[PlayerBaseSystem] Base spawning at: (X, Y, Z)
[PlayerBaseSystem] Base spawned successfully, netId: xxx
```

**日志检查**：
- [ ] 看到 `[SystemName]SystemRegister] System registered`
- [ ] 看到系统初始化日志
- [ ] 看到网络对象创建成功日志

---

## 常见问题

### Q1: 小火人一直往下掉

**原因**：没有地面

**解决**：
1. 菜单：`GameObject > 3D Object > Plane`
2. Position 设置为 `(0, 0, 0)`
3. Scale 设置为 `(10, 1, 10)`

### Q2: NetSpawn Object is invalid 错误

**原因**：未配置网络对象生成引用

**解决**：
1. 选中 `DouyinWorldRoot`
2. 将 `NetSpawnObjects.asset` 拖入 `网络对象生成引用` 字段

### Q3: NetSpawn 返回 nil

**原因**：预制体未注册或名称不匹配

**解决**：
1. 打开 `NetSpawnObjects.asset`
2. 将预制体拖入 NetSpawnObjects 列表
3. 确保预制体名称与代码中 `NetSpawn("PrefabName", ...)` 参数一致

### Q4: Lua 脚本不生效

**原因**：index.lua 位置错误或未加载框架

**解决**：
1. 确保 `index.lua` 在 `Assets/GamePlay/` 根目录
2. 确保 index.lua 第一行是 `require "DouyinGameplayLuaFramework.Scripts.index"`

### Q5: 同步变量不显示

**原因**：Lua 脚本中未使用 `@varSync` 注解

**解决**：在 Lua 脚本中正确声明同步变量：
```lua
---@varSync myVar:int
---@end
```

---

> **配置完成后，可以在 Unity 编辑器中测试运行**
> **如有问题，参考官方文档索引**: `/Users/_work/douyin-virtual-world-docs/_API_DOC_INDEX.md`

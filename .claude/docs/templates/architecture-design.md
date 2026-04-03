# [System Name] 架构设计

> **状态**: 设计中 / 已批准
> **设计者**: lead-programmer + douyin-vworld-specialist
> **上游设计文档**: design/gdd/<system-name>.md
> **创建日期**: YYYY-MM-DD

---

## 概述

[一句话描述这个系统架构的目标]

---

## 模块拆分

| 模块 | 文件路径 | 职责 | 实现 Agent |
|------|----------|------|------------|
| | `Assets/GamePlay/<YourGame>/` | | |

**模块依赖关系**:
```
[模块A] → [模块B] → [模块C]
```

---

## 技术约束检查 (抖音虚拟世界)

**必须在实现前确认以下约束：**

- [ ] 项目结构符合 `Assets/GamePlay/<YourGame>/` 规范
- [ ] 网络同步变量使用 `@varSync` 声明
- [ ] 事件监听在 `Start()` 中注册（不是 `Awake` 或 `__init`）
- [ ] `OnDestroy` 清理所有事件监听
- [ ] `GetSys`/`GetMod` 做 nil 检查
- [ ] C# 对象使用 `CS.System.Object.ReferenceEquals` 判空
- [ ] 同步变量修改前检查 `HasOwnership()`
- [ ] 子类 `__init` 第一行调用父类 `__init`

**平台特定约束**:
- [ ] 所有玩家以"小火人"形象活动
- [ ] 多人在线互动为核心
- [ ] 移动端触控操作
- [ ] 性能预算：移动端 30-60 FPS

---

## 接口定义

### 类结构

```
[类继承关系图]

BaseSystem
    └── XxxSystem

BaseModelData
    └── XxxModel

DouyinScript
    └── XxxView
    └── XxxObject (网络对象)
```

### 公共接口

**XxxSystem**:
```lua
-- 公共方法
function XxxSystem:MethodName(param)
end
```

**XxxModel**:
```lua
-- 数据访问
function XxxModel:GetData()
end

-- 数据修改（通过事件通知）
function XxxModel:SetData(value)
end
```

### 事件接口

| 事件名 | 触发时机 | 数据结构 | 监听者 |
|--------|----------|----------|--------|
| `OnXxxChanged` | 数据变化时 | `{ value = number }` | View |

### 数据流

```
[用户操作]
    ↓
View:OnButtonClick()
    ↓
System:DoSomething()
    ↓
Model:SetData()
    ↓
EvtMsgSystem:Emit("OnXxxChanged")
    ↓
View:UpdateDisplay()
```

---

## 网络同步设计

### 同步变量

```lua
---@varSync syncVarName:type
---@end
```

| 变量名 | 类型 | 用途 | 初始值 |
|--------|------|------|--------|
| | | | |

### 主权管理

```lua
-- 修改同步变量前检查主权
if self:HasOwnership() then
    self.syncVarName:SetValue(newValue)
else
    self:RequestOwnership(function(success)
        if success then
            self.syncVarName:SetValue(newValue)
        end
    end)
end
```

---

## Unity 配置要求

| 配置项 | 说明 | 具体数值 |
|--------|------|----------|
| 框架预制体 | `游戏框架.prefab` 拖入场景 | - |
| 网络对象生成引用 | `NetSpawnObjects.asset` 拖入 DouyinWorldRoot | - |
| 地面 (Plane) | 小火人站立平面 | Position: (0, 0, 0), Scale: (10, 1, 10) |
| 预制体位置 | 距离出生点 | 位置 ≠ (0, 1, 0) |

---

## 任务分配

| Task ID | 任务 | 实现 Agent | 依赖 | 预估 |
|---------|------|------------|------|------|
| 1 | 实现 Model | douyin-vworld-specialist | - | |
| 2 | 实现 System | douyin-vworld-specialist | 1 | |
| 3 | 实现网络对象 | douyin-vworld-specialist | 1 | |
| 4 | 实现 View | ui-programmer | 2 | |
| 5 | Unity 配置 | unity-specialist | 1-4 | |

---

## 风险与假设

### 风险

| 风险 | 概率 | 影响 | 缓解措施 |
|------|------|------|----------|
| | | | |

### 假设

- [假设条件列表，影响架构设计的前提]

---

## 验收标准

- [ ] 所有模块按接口定义实现
- [ ] 通过技术约束检查清单
- [ ] 代码通过 `/code-review`
- [ ] Unity 配置完成并运行正常
- [ ] 网络同步在多人环境测试通过

---

## 参考资料

- 设计文档: `design/gdd/<system-name>.md`
- P0 问题清单: `~/.claude/skills/douyin-vworld-dev-v2/SKILL.md`
- 框架文档: `/Users/_work/douyin-virtual-world-docs/_FRAME_DOC_INDEX.md`
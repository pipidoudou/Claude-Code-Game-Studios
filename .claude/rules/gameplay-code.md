---
paths:
  - "Assets/GamePlay/**/Systems/**"
  - "Assets/GamePlay/**/Model/**"
---

# Gameplay Code Rules

System 和 Model 层规范。

## 核心原则

- 所有游戏数值**必须**从 Model/Config 获取，禁止硬编码
- 使用 deltaTime 进行帧率无关的计算
- System 间通信通过事件系统，禁止直接 require
- 实现 MVC 架构：Model-View-System 分离

## 数据驱动

```lua
-- ✅ 正确：数据驱动
local config = GetMod("GameConfig")
local damage = config:GetValue("combat", "base_damage", 10)

-- ❌ 错误：硬编码
local damage = 25  -- 违反数据驱动原则
```

## 帧率无关

```lua
-- ✅ 正确：使用 deltaTime
function MySystem:Update(deltaTime)
    self._timer = self._timer + deltaTime
    if self._timer > CFG.UPDATE_INTERVAL then
        self._timer = 0
        -- 执行逻辑
    end
end

-- ❌ 错误：未使用 deltaTime
function MySystem:Update()
    self._timer = self._timer + 1  -- 帧率相关
end
```

## System 间通信

```lua
-- ✅ 正确：通过事件通信
EvtMsgSystem:Emit("OnRequestDoSomething", data)

-- ❌ 错误：直接调用其他 System
local otherSystem = require("OtherSystem")
otherSystem:DoSomething()
```

## IOC 容器

```lua
-- ✅ 正确：使用全局方法获取
local system = GetSys("CoinSystem")
local model = GetMod("CoinModel")

-- ✅ 正确：在 __init 中注册
function MySystem:__init()
    BaseSystem.__init(self)  -- 必须调用父类
    IOCContainer:RegisterSystem("MySystem", self)
end
```

## MVC 分离

| 层 | 职责 | 禁止 |
|---|------|------|
| Model | 存储数据、通知变化 | 直接调用 System/View |
| View | 显示数据、用户交互 | 直接修改 Model |
| System | 处理逻辑、修改 Model | 直接操作 UI |
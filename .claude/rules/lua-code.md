---
paths:
  - "Assets/GamePlay/**/*.lua"
---

# Lua Code Rules

抖音虚拟世界 Lua 脚本规范。

## ⚠️ P0 阻断问题（必须遵守）

### 1. 事件监听时序

- 事件系统在 Awake 阶段初始化
- **必须在 Start() 中监听事件**，不能在 Awake/__init 中

```lua
-- ❌ 错误：在 Awake 中监听
function MyView:Awake()
    EvtMsgSystem:On("OnCoinChanged", handler)  -- EvtMsgSystem 未初始化
end

-- ✅ 正确：在 Start 中监听
function MyView:Start()
    self._listeners = {}
    table.insert(self._listeners, EvtMsgSystem:On("OnCoinChanged", handler))
end
```

### 2. 事件清理

- OnDestroy 必须清理所有事件监听
- 使用 `EvtMsgSystem:Off(listener)` 移除

```lua
function MyView:OnDestroy()
    for _, listener in ipairs(self._listeners) do
        EvtMsgSystem:Off(listener)
    end
end
```

### 3. IOC nil 检查

- GetSys/GetMod 返回值可能为 nil
- 必须检查后再调用方法

```lua
-- ❌ 错误：直接调用
local system = GetSys("CoinSystem")
system:AddCoin(10)  -- 可能崩溃

-- ✅ 正确：检查后调用
local system = GetSys("CoinSystem")
if not system then
    print("[ERROR] CoinSystem not found")
    return
end
system:AddCoin(10)
```

### 4. 子类构造函数

- 子类 __init 必须在第一行调用父类 __init

```lua
-- ✅ 正确
function MySystem:__init()
    BaseSystem.__init(self)  -- 必须在第一行
    -- 其他初始化
end
```

### 5. 网络对象判空

- 使用 `CS.System.Object.ReferenceEquals(obj, nil)` 判断 C# 对象

```lua
-- ❌ 错误：简单 nil 判断
if actor == nil then return end

-- ✅ 正确：C# 对象判空
if actor == nil or CS.System.Object.ReferenceEquals(actor, nil) then
    return
end

-- ✅ 正确：UnityEngine.Object 判空
if gameObject == nil or gameObject.IsNull() then
    return
end
```

---

## 框架合规

- **必须**先加载框架：`require "DouyinGameplayLuaFramework.Scripts.index"`
- **禁止**修改 `DouyinGameplayLuaFramework/` 下的任何文件
- 使用 IOC 容器管理系统生命周期

---

## 生命周期

| 阶段 | 可用操作 | 禁止操作 |
|------|---------|---------|
| Awake | 初始化成员变量 | 事件监听 |
| Start | 事件监听、获取组件 | - |
| Update | 帧更新 | - |
| OnDestroy | 清理资源、移除监听 | - |

---

## 网络同步变量

```lua
-- 定义同步变量
---@varSync coinBalance:int
---@end

-- ✅ 正确：修改前检查主权
if self:HasOwnership() then
    self.coinBalance:SetValue(newValue)
else
    self:RequestOwnership(function(success)
        if success then
            self.coinBalance:SetValue(newValue)
        end
    end)
end

-- ❌ 错误：用 actor.isLocal 检查主权
if actor.isLocal then
    self.coinBalance:SetValue(newValue)
end
```

---

## 事件系统

```lua
-- ✅ 正确：在 Start 中监听，保存 listener
function MyView:Start()
    self._listeners = {}
    table.insert(self._listeners, EvtMsgSystem:On("OnCoinChanged", function(data)
        self:UpdateUI(data)
    end))
end

function MyView:OnDestroy()
    for _, listener in ipairs(self._listeners) do
        EvtMsgSystem:Off(listener)
    end
end
```

---

## 类定义

```lua
-- ✅ 正确：定义类并实现生命周期
MyClass = BaseClass:DefineClass("MyClass")

function MyClass:__init()
    -- 构造函数
end

function MyClass:__delete()
    -- 析构函数
end

local obj = MyClass.New()
-- 使用完毕后删除
obj:Delete()
```

---

## 项目结构

```
Assets/GamePlay/
├── index.lua                    # 入口脚本（必须在此位置）
├── DouyinGameplayLuaFramework/  # 官方框架（禁止修改）
└── YourGame/                    # 自定义游戏模块
    ├── Views/                   # 视图层
    ├── Systems/                 # 系统层
    ├── Model/                   # 数据模型
    └── Prefabs/                 # 预制体
```

---

## 常见错误

| 错误 | 正确做法 |
|------|----------|
| 在 Awake 中监听事件 | 在 Start() 中监听 |
| 用 `actor.isLocal` 检查主权 | 用 `self:HasOwnership()` 检查 |
| 修改框架代码 | 只在自定义目录开发 |
| 忘记配置地面 | 小火人没有地面会一直往下掉 |
| 忘记配置网络对象生成引用 | 会报 `NetSpawn Object is invalid` 错误 |
| 忘记清理事件监听 | OnDestroy 中必须清理 |
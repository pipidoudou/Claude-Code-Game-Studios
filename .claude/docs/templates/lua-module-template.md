# Lua Module Template

## Purpose

为抖音虚拟世界项目提供可复用的 Lua 模块模板。
优先覆盖最常见的 4 类文件：`System`、`SystemRegister`、`Model`、`View`。

## 1. System Template

```lua
require "DouyinGameplayLuaFramework.Scripts.Core.Framework.BaseSystem"

XxxSystem = BaseClass:DefineClass("XxxSystem", BaseSystem)

function XxxSystem:__init()
    BaseSystem.__init(self)
    self.name = "XxxSystem"
end

function XxxSystem:__delete()
    BaseSystem.__delete(self)
end

function XxxSystem:Start()
end

function XxxSystem:OnUpdate(deltaTime)
end

function XxxSystem:OnDestroy()
end

return XxxSystem
```

## 2. System Register Template

```lua
require "YourGame.Systems.XxxSystem"

local system = nil

function Awake()
    system = XxxSystem.New()
    IOCContainer:RegisterSystem("XxxSystem", system)
end

function Start()
    local system = GetSys("XxxSystem")
    if system and system.Start then
        system:Start()
    end
end

function Update()
    local system = GetSys("XxxSystem")
    if system and system.OnUpdate then
        system:OnUpdate(CS.UnityEngine.Time.deltaTime)
    end
end

function OnDestroy()
    local system = GetSys("XxxSystem")
    if system and system.OnDestroy then
        system:OnDestroy()
    end
    IOCContainer:RemoveSystem("XxxSystem")
    if system and system.Delete then
        system:Delete()
    end
    system = nil
end
```

## 3. Model Template

```lua
require "DouyinGameplayLuaFramework.Scripts.Core.Framework.BaseModelData"

XxxModel = BaseClass:DefineClass("XxxModel", BaseModelData)

function XxxModel:__init()
    BaseModelData.__init(self)
    self._modelName = "XxxModel"
    self.data = {}
end

function XxxModel:__delete()
    BaseModelData.__delete(self)
end

function XxxModel:GetData()
    return self.data
end

function XxxModel:SetValue(key, value)
    self.data[key] = value
end

return XxxModel
```

## 4. View Template

```lua
XxxView = BaseClass:DefineClass("XxxView")

function XxxView:__init()
    self._listeners = {}
end

function XxxView:Start()
    local evtMsgSystem = GetSys("EvtMsgSystem")
    if evtMsgSystem then
        local listener = evtMsgSystem:On("OnXxxChanged", function(data)
            self:Refresh(data)
        end)
        table.insert(self._listeners, listener)
    end
end

function XxxView:Refresh(data)
end

function XxxView:OnDestroy()
    local evtMsgSystem = GetSys("EvtMsgSystem")
    if evtMsgSystem then
        for _, listener in ipairs(self._listeners) do
            evtMsgSystem:Off(listener)
        end
    end
    self._listeners = {}
end

return XxxView
```

## 5. index.lua Template

```lua
require "DouyinGameplayLuaFramework.Scripts.index"
require "DouyinGameplayLuaFramework.Scripts.Core.Framework.BaseSystem"
require "DouyinGameplayLuaFramework.Scripts.Core.Framework.BaseModelData"

require "YourGame.Systems.XxxSystem"
require "YourGame.Model.XxxModel"
require "YourGame.Views.XxxView"
```

注意：

- `index.lua` 只加载类定义，不加载 `XxxSystemRegister.lua`
- `BaseSystem` 需要手动 `require`
- 如果使用 `BaseModelData`，也应显式加载对应基础类

## Checklist

- `Start()` 中监听事件，不在 `Awake()` / `__init()` 中监听
- `OnDestroy()` 中清理监听
- `GetSys()` / `GetMol()` 做 nil 检查
- 子类构造第一行调用父类构造
- 框架代码与项目代码分目录
- Register 脚本的生命周期函数必须是全局函数
- Register 脚本不应在 `index.lua` 中被 `require`
- Register 脚本必须定义 `Update()` 调用 `system:OnUpdate()`

## Usage

适合用于：

- 新系统骨架生成
- AI 自动补全 Lua 文件
- 代码审查时作为结构基准

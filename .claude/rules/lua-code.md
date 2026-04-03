---
paths:
  - "Assets/GamePlay/**/*.lua"
---

# Lua Code Rules

抖音虚拟世界 Lua 脚本规范。

## Source Priority

本规则文件只应承接两类来源：

1. L1 官方文档
2. L2 基于官方文档提炼、且可回溯来源的仓库内文档

来源分级规则见：

- `docs/douyin-vworld-knowledge-source-policy.md`

统一代码生成/审查入口见：

- `docs/douyin-vworld-codegen-playbook.md`
- `docs/douyin-vworld-p0-rule-pack.md`
- `docs/douyin-vworld-role-rule-packs.md`

Obsidian 知识库：

- `/Users/_work/vault/douyin-vworld/`

只可作为补充线索或待验证经验来源，不能自动视为硬规范。

---

## ⚠️ P0 阻断问题（快速参考）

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
- 使用 `EvtMsgSystem:Off("OnCoinChanged", listener)` 这类显式事件名写法移除

```lua
function MyView:OnDestroy()
    for _, listener in ipairs(self._listeners) do
        EvtMsgSystem:Off("OnCoinChanged", listener)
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
- 如果遇到本规则未覆盖的问题，先补读 `docs/douyin-vworld-codegen-playbook.md`，再按需回源官方文档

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

- `OnNetSpawned()` 之后才可安全读取同步变量有效值
- 但 `OnNetSpawned()` 不代表房间网络已经稳定
- 涉及 `HasOwnership()`、`GetOwner()`、发消息、玩家对象依赖时，先判断 `DouyinNetService.isNetworkSettled`
- 如果需要等房间数据同步完成，监听 `DouyinNetService.OnNetworkSettled(...)`

---

## 事件系统

```lua
-- ✅ 正确：在 Start 中监听，保存 listener
function MyView:Start()
    self._listeners = {}
    table.insert(self._listeners, EvtMsgSystem:On("OnCoinChanged", function(eventName, data)
        self:UpdateUI(data)
    end))
end

function MyView:OnDestroy()
    for _, listener in ipairs(self._listeners) do
        EvtMsgSystem:Off("OnCoinChanged", listener)
    end
end
```

- `listener` 不要只写成 `function(data)`
- `GetLocalActor()` / 玩家对象依赖不要默认在 `Start()` 就一定可用
- 需要本地 Actor 时，同时考虑 `OnPlayerJoined()`、`OnActorSpawned()` 和判空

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
└── YourGame/                    # 自定义游戏模块（feature 局部结构）
    ├── Views/                   # 视图层
    ├── Systems/                 # 系统层
    ├── Model/                   # 数据模型
    └── Prefabs/                 # 预制体

注意：

- feature 局部命名和样式规则，优先写入对应 feature contract
- 不要把所有 feature 经验都回填到这份全局 Lua 规则里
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

---

## Source Discipline

- 发现新的“经验规则”时，不要直接写进本文件
- 先确认是否能追溯到官方文档
- 若暂时只有 Obsidian / AI 总结来源，应标记为候选经验
- 只有完成官方校验后，才能进入本规则或自动检查器

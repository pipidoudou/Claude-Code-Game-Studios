# `GetSys` / `GetMol` 为 `nil` Debug Checklist

## Purpose

这份清单定义当运行时出现下面这类错误时，Agent 应按什么顺序排查：

- `attempt to call a nil value (global 'GetSys')`
- `attempt to call a nil value (global 'GetMol')`

目标不是立刻改业务脚本，而是先确认：

- 框架入口是否按官方方式加载
- Unity 场景配置是否满足官方要求
- 框架 IOC 初始化链是否真正进入当前 Lua 运行环境

## Source

- L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
- L1 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
- L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/06_系统的注册，实现一个系统.md`
- L2 [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)

## Core Rule

`GetSys` / `GetMol` 应被视为框架 IOC 提供的全局方法。

当它们本身是 `nil` 时，默认先判定为：

- 框架入口异常
- 脚本加载路径异常
- Lua 环境初始化链异常

不要默认先判定为：

- 某个具体业务 System 写错
- 业务 View 没判空
- 业务代码应该补自定义 fallback

## Step 1: Confirm Official Entry

先检查 [`Assets/GamePlay/index.lua`](/Users/_work/code/Claude-Code-Game-Studios/Assets/GamePlay/index.lua) 的思路是否符合官方最小入口：

```lua
require "DouyinGameplayLuaFramework.Scripts.index"
```

检查点：

- 是否存在 `Assets/GamePlay/index.lua`
- 是否加载 `DouyinGameplayLuaFramework.Scripts.index`
- 是否误 `require XxxRegister.lua`
- 是否混入自定义 `IOCContainer` / `_G.GetSys` / `_G.GetMol` bootstrap

结论规则：

- 如果入口本身偏离官方最小写法，先回到入口问题
- 不要一开始就在 `index.lua` 里继续堆更多兜底

## Step 2: Confirm Unity Loader Configuration

检查 Unity 场景配置是否满足官方加载前提：

- `DouyinWorldRoot` 是否存在
- `DouyinScriptLoader.CustomScriptsPath` 是否指向 `Assets/GamePlay`
- `游戏框架.prefab` 是否已进场景
- `NetSpawnObjects.asset` 是否已绑定到 `DouyinWorldRoot`

结论规则：

- 若 `CustomScriptsPath` 不对，优先修场景配置
- 不要只看 Inspector 是否“像是空的”，优先用 MCP 回读组件字段，并检查场景 override 是否已保存
- 若框架 prefab 没有进场景，不要先怀疑业务 System

## Step 3: Confirm Framework IOC Chain

基于官方框架核心概念，确认这条链是否真的进入当前 Lua 环境：

1. 框架入口 `DouyinGameplayLuaFramework.Scripts.index`
2. `Core.index`
3. `Framework.IOCContainer`
4. `_G.IOCContainer`
5. `_G.GetSys` / `_G.GetMol`

Agent 在 review/debug 时应问的问题：

- 当前报错发生前，框架入口是否已执行
- 该 `DouyinScript` 是否运行在和框架入口一致的 Lua 环境里
- 报错对象是框架服务对象，还是业务对象
- 是否只有某个对象报错，还是所有依赖 `GetSys` 的对象都报错

判断线索：

- 如果框架服务对象本身就报 `GetSys nil`，通常优先怀疑 IOC 初始化链，而不是 feature 代码
- 如果业务对象和框架对象都报同类错误，更应先查全局初始化问题

## Step 4: Confirm Register Usage

确认 Register 脚本是否符合官方使用边界：

- 生命周期函数应为全局函数
- 通过 Unity 场景中的 `DouyinScript` 挂载执行
- `index.lua` 不应直接 `require Register`

如果这里出问题，常见表现是：

- 生命周期互相覆盖
- System 没注册成功
- 后续 `GetSys("XxxSystem")` 返回 `nil`

注意：

- 这一步解释的是“某个系统没注册成功”
- 不是“全局 `GetSys` 本身为 nil” 的首要根因

## Step 5: Only Then Inspect Business Code

只有在前 4 步都成立后，才进入业务代码排查：

- `GetSys("XxxSystem")` 返回值是否判空
- `GetMol("XxxModel")` 返回值是否判空
- Register 是否真的注册了目标 System / Model
- View 是否在错误生命周期访问 System
- `EvtMsgSystem` listener 是否按 `function(eventName, data)` 形态接收参数
- `EvtMsgSystem:Off(...)` 是否显式传了 `eventName + listener`
- 对玩家 / Actor 依赖强的 View，是否同时处理了 `OnPlayerJoined()` 与 `OnActorSpawned()`
- 是否把无效运行时实例挡在监听注册之外，避免同一事件被多个上下文重复处理

## What Agents Should Not Do

遇到 `GetSys nil` 时，不建议 Agent 直接做这些动作：

- 在业务脚本里批量加 `local function get_system()` fallback
- 在 `index.lua` 里手写 `_G.GetSys = ...` 作为默认修复
- 把问题直接归因为某个玩法模块实现错误
- 在没核对官方入口前，继续追加框架内部文件 require

这些做法会把真正的框架初始化问题掩盖掉。

## Review Output Template

当 Agent 发现这类问题时，输出应优先长这样：

1. 先报告：这是“框架初始化链异常”还是“业务模块异常”的判断
2. 列出已核对的官方前提：
   - `index.lua`
   - `CustomScriptsPath`
   - `游戏框架.prefab`
   - `IOCContainer / GetSys`
3. 若进入业务文件，继续报告：
   - `EvtMsgSystem` 监听签名是否正确
   - 本地 `Player / Actor` 生命周期是否处理完整
   - 是否存在运行时多实例导致的重复监听

## Expected Agent Behavior

- `codegen` Agent：不要把自定义 bootstrap 写成默认模板
- `review` Agent：优先指出根因层级，不要只指出 symptom
- `debug` Agent：先查框架入口和 Unity 配置，再看业务逻辑

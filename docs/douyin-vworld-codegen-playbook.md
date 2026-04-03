# Douyin VWorld Codegen Playbook

## Purpose

把分散在官方文档、知识库、FAQ、框架说明里的高风险编码规则，收束成一份可供 AI 生成代码和审查代码时复用的统一手册。

这份手册中的“硬规则”只接受两类来源：

- L1 官方文档
- L2 基于官方文档提炼并可回溯来源的仓库内文档

来源分级规则见：
`docs/douyin-vworld-knowledge-source-policy.md`

候选规则暂存池见：
`docs/douyin-vworld-candidate-rules.md`

这份文档的目标不是替代所有原始文档，而是解决一个更实际的问题：

- 什么规则最容易生成错
- 什么规则一旦错了就会直接崩
- 写某类代码前，最低限度必须先确认哪些点

当前推荐的知识分层结构见：
[docs/douyin-vworld-knowledge-architecture.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-knowledge-architecture.md)

## How To Use

### 生成代码前

至少先过这 4 层：

1. 先读 [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
2. 再按角色读 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
3. 如涉及具体玩法，再读对应 feature contract
4. 只在需要时回源到官方细节文档

### 生成阶段原则

当前仓库的默认原则不是：

- 先生成
- 再靠 review / debug 修正

而是：

- 先加载规则和 contract
- 再生成第一版尽量符合规范的实现

如果某条规则已经稳定、重复命中，且属于平台共性约束，就应前置到生成阶段，而不是继续依赖后验调试。

## Generation-Time Hard Constraints

下面这些规则应视为“首次生成时就必须遵守”的前置约束。

### A. 平台入口与框架约束

- `DVR-RULE-ENTRY-001`
- `DVR-RULE-ENTRY-002`
- `DVR-RULE-IOC-001`
- `DVR-RULE-LIFECYCLE-001`
- `DVR-RULE-LIFECYCLE-002`
- `DVR-RULE-REGISTER-001`

适用：

- `index.lua`
- `Register`
- `System / Model / View`

### B. 事件与运行时约束

- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-EVENT-003`
- `DVR-RULE-EVENT-004`
- `DVR-RULE-RUNTIME-001`
- `DVR-RULE-RUNTIME-002`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-RUNTIME-008`

适用：

- 所有事件驱动 View / System
- 所有会跟随玩家、刷新 HUD、世界提示、奖励反馈的对象

### C. 网络与同步约束

- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SYNC-001`
- `DVR-RULE-SYNC-002`
- `DVR-RULE-SYNC-003`
- `DVR-RULE-SYNC-004`

适用：

- `OnNetSpawned`
- `HasOwnership`
- `@varSync`
- 与本地玩家 / 本地 Actor 初始化相关的逻辑

### D. Unity 交互壳约束

- `DVR-RULE-SCENE-001`
- `DVR-RULE-SPAWN-001`
- `DVR-RULE-RUNTIME-003`
- `DVR-RULE-RUNTIME-004`
- `DVR-RULE-RUNTIME-005`
- `DVR-RULE-RUNTIME-006`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-RUNTIME-009`

适用：

- 自动触碰类 prefab
- 需要实体阻挡的玩法对象
- prefab / scene / collider 调试与生成

### E. Unity MCP 调用约束

- `DVR-RULE-MCP-REF-001`
- `DVR-RULE-MCP-REF-002`
- `DVR-RULE-MCP-PARAM-001`
- `DVR-RULE-MCP-PARAM-002`
- `DVR-RULE-MCP-MODIFY-001`
- `DVR-RULE-MCP-MODIFY-002`

适用：

- `unity-configurer`
- 使用 MCP 生成、修改或回读场景 / prefab 的任务

### F. 屏幕 UI 生成约束

- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`

适用：

- 固定屏幕 HUD
- 新手引导面板
- 常驻信息栏
- 任何需要横竖屏适配的自定义玩法 UI

## Generation-Time Checklists

### `lua-programmer` 生成前必须显式检查

1. 当前任务是否依赖 `GetSys / GetMol / EvtMsgSystem`
2. 当前逻辑是否错误地把事件监听放进 `Awake / __init`
3. 当前逻辑是否依赖 `Start()` 就一定拿到本地 Actor
4. 当前 View 是否需要最小调试日志
5. 当前反馈动画是否会误改根对象 scale

### `unity-configurer` 生成前必须显式检查

1. 当前对象是否属于“自动触碰类对象”
2. 若是，是否应默认采用：
   - root trigger
   - child `SolidCollider`
3. 当前新对象是否应先复用已跑通的 prefab 壳模板
4. 本次改动是否需要 before / after snapshot
5. 当前 MCP 参数是否符合工具真实目标类型，而不是想当然的字符串 / 裸对象
6. 如果是屏幕 HUD，是否明确使用 `Canvas + UGUI + Canvas Scaler`，而不是 `TextMesh`

### `ui-art` 生成前必须显式检查

1. 当前 UI 是世界空间提示还是屏幕 HUD
2. 如果是屏幕 HUD，是否采用 `Canvas + UGUI`
3. 是否设置 `Canvas Scaler`，参考分辨率是否采用 `1170 x 2532`
4. 是否避开官方主界面内容区并落在 creator UI 合法层级
5. 是否把长文本、换行和安全边距作为首次生成约束，而不是留到调试时再修

### 审查代码时

优先把 review 资源集中在：

- 生命周期
- 注册方式
- `index.lua` 加载方式
- `EvtMsgSystem`
- `GetSys / GetMol`
- `@varSync` 和主权
- `OnNetSpawned / OnNetworkSettled` 时序

如果已经能命中规则目录，优先输出：

- `violated_rules`
- `root_cause_level`
- 再给具体 symptom

## P0 Must-Check

这些是最容易出错、且会直接导致运行错误或错误行为的项。

### 1. 事件监听只能在 `Start()`

- 不要在 `Awake()` 或 `__init()` 里监听事件
- `EvtMsgSystem` 在 Awake 阶段未必可用
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`

### 2. `OnDestroy()` 必须清理监听

- 所有 listener 都必须移除
- 不要假设对象销毁会自动解绑
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`

### 3. `Register` 脚本生命周期函数必须是全局函数

- `Awake()`
- `Start()`
- `Update()`
- `OnDestroy()`

不要写成 `function MyRegister:Awake()` 这种类方法。
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/36-Lua 和 C#比较.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/系统的注册，实现一个系统.md`

### 4. `Register` 脚本必须定义 `Update()`

- 需要手动调用 `system:OnUpdate(CS.UnityEngine.Time.deltaTime)`
- 否则系统帧更新逻辑不会执行
- Source:
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/系统的注册，实现一个系统.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/09_关卡的注册，实现一个关卡状态机.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/10_角色的注册，实现一个角色状态机切换.md`

### 5. `index.lua` 只加载类定义，不加载 `Register`

- 可以 `require System / Model / View`
- 不要 `require XxxSystemRegister.lua`
- 否则全局生命周期函数会互相覆盖
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/01_框架 FAQ.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/系统的注册，实现一个系统.md`

### 6. `index.lua` 先遵循官方最小入口，不要自创 bootstrap

官方快速开始给出的项目入口最小写法是：

```lua
require "DouyinGameplayLuaFramework.Scripts.index"
```

在没有明确官方依据前，不要把 `IOCContainer`、`GetSys/GetMol` 兜底、额外框架内部文件加载等自定义 bootstrap 逻辑写进 `Assets/GamePlay/index.lua`。
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`

### 7. `Model` 数据必须在 `__init()` 中初始化为实例属性

- 不要把配置数据挂成类静态字段
- `GetMol()` / `GetMod()` 获取的是实例，不会自动拿到类静态字段
- Source:
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/表格的注册，实现一个配置类.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/数据库的注册，实现一个数据库存储.md`

### 8. `GetSys()` / `GetMol()` 返回值必须判空

- 系统可能未注册
- 模型可能未初始化
- Source:
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/01_框架 FAQ.md`

### 9. 如果 `GetSys()` / `GetMol()` 本身是 `nil`，先查框架初始化链，不要给业务代码发明 fallback

- 官方知识明确把 `GetSys()` / `GetMol()` 视为框架 IOC 提供的全局访问方式
- 当运行时出现 `attempt to call a nil value (global 'GetSys')` 时，优先排查：
  - `Assets/GamePlay/index.lua` 是否按官方方式加载框架入口
  - `DouyinScriptLoader` 的 `CustomScriptsPath` 是否正确
  - 框架入口和 IOC 初始化是否真正进入当前 Lua 环境
- 不要先把业务脚本改成自定义 `get_system()` / `get_model()` fallback，再把真正的框架初始化问题掩盖掉
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`

详细排查顺序见：
[docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)

### 10. `EvtMsgSystem` 必须通过 IOC 获取实例

正确写法：

```lua
local evtMsgSystem = GetSys("EvtMsgSystem")
if evtMsgSystem then
    evtMsgSystem:Emit("OnSomething", data)
end
```
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/14_事件消息系统.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/框架核心概念.md`

补充约束：

- `EvtMsgSystem:On(...)` 的 listener 形态按事件系统约定应写成 `function(eventName, data)` 或 `function(eventName, ...)`
- 不要把 listener 写成 `function(data)`，否则运行时可能把事件名字符串当成数据本体
- `EvtMsgSystem:Off(...)` 应显式带事件名与 listener：`evtMsgSystem:Off("CoinChanged", listener)`
- 不要写成只传 listener 的 `Off(listener)`

### 11. `@varSync` 数据的读写必须遵循网络时序

- 同步变量要先声明
- 在 `OnNetSpawned()` 之后再安全使用
- 修改前先检查 `self:HasOwnership()`
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/30-DouyinScript.HasOwnership.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/05_DouyinScript.HasOwnership.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`

### 11.1 声明了 `@varSync` 的脚本，必须同时满足“网络脚本启用 + 变量绑定可回读”

- 只在 Lua 文件里声明 `@varSync` 不代表运行态一定可用
- 需要在对象侧确认 `DouyinScript.IsNetworked=true`
- 需要确认对象侧能回读到对应同步变量绑定（例如 `ParaLuaBindingData` 中存在目标变量）
- 若运行态出现“主权为真但同步变量对象缺失”，优先判定为同步配置不一致，而不是业务逻辑错误
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/00_DouyinScript_Overview.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/02-Network-Sync_多人联网与同步/多人联网概述.md`

### 11.2 同步写入失败必须输出“可分类原因”，禁止只给笼统失败

- 对同步变量写入路径，至少要能区分前置条件失败类别（例如网络未稳定、无主权、同步变量未绑定、写接口不可用）
- 失败原因分类是通用机制，不要求固定文案；文案可项目自定义
- validation/reconciliation 必须能追溯到失败类别，不应只保留“写入失败”这类不可行动结论
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/01_DouyinNetService.isNetworkSettled.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/05_DouyinScript.HasOwnership.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/douyin-virtual-world-dev-guide.md`

### 12. `OnNetSpawned()` 不等于“网络环境已完全就绪”

- `OnNetSpawned()` 只表示网络对象生成后
- 不保证玩家生命周期已完成
- 不保证房间数据已经同步完成
- 涉及 `GetLocalActor()`、`GetOwner()`、`HasOwnership()`、发消息、主权/控制权判断等网络相关能力时，仍要结合 `DouyinNetService.isNetworkSettled` 或 `DouyinNetService.OnNetworkSettled`
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/00_DouyinNetService_Overview.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/01_DouyinNetService.isNetworkSettled.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/02_DouyinNetService.OnNetworkSettled.md`

### 13. `NetSpawn` 回调里不要直接发事件

- 因为回调同步执行，其他系统的 `Start()` 可能还没完成
- 需要用 Timer 延迟发事件
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/01_框架 FAQ.md`

### 14. C# 对象判空不能只用 `== nil`

System.Object 类型优先用：

```lua
if actor == nil or CS.System.Object.ReferenceEquals(actor, nil) then
    return
end
```
- Source:
  - L2 `/Users/_work/vault/douyin-vworld/规范/P0-阻断问题.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/36-Lua 和 C#比较.md`

### 15. 不要把 `Player` / `Actor` 当成普通场景静态对象手动创建

- `Player`、`Actor`、`Pet` 是不同概念
- 玩家/当前控制的 Actor 通常由运行时提供
- 正式玩法逻辑应优先通过 `DouyinPlayerService`、`DouyinActorService` 和生命周期回调获取
- 不要把 `SamplePlayer` 一类样本 prefab 写成正式玩家依赖
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/玩家与合养精灵/39-玩家与合养精灵.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinPlayer/00_DouyinPlayer_Overview.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinActor/00_DouyinActor_Overview.md`
  - L2 `/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-player-actor-pet-key-knowledge.md`

### 16. 玩家相关初始化不要只押在 `OnPlayerJoined`

- `OnPlayerJoined` 与 `OnActorSpawned` 没有可靠顺序保证
- 本地角色相关初始化需要结合判空和重试
- 以本地角色真正可操作为前提的初始化，可优先参考 `OnActorOperationChanged`
- Source:
  - L1 `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - L1 `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/75_DouyinScript.OnActorSpawned.md`
  - L2 `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/08_数据库的注册，实现一个数据库存储.md`

补充规则：

- 对本地玩家 / 本地 Actor 依赖强的 View，不要默认 `Start()` 时 `GetLocalActor()` 一定可用
- 应同时处理 `OnPlayerJoined()`、`OnActorSpawned()`，必要时再结合 `OnActorOperationChanged()`
- 跟随头顶 UI、近距离收集判定这类逻辑，只有在本地 `player/actor` 绑定成功后再进入正常运行

### 17. `DouyinScriptLoader.CustomScriptsPath` 必须回读确认，不要只看 Inspector 表面状态

- 这次联调中实际出现过：Inspector 看起来像是空值，但组件序列化回读和场景文件 override 已经存在 `Assets/GamePlay`
- Agent 不应只凭截图或 Inspector 表面状态下结论，应优先：
  - MCP 回读 `DouyinScriptLoader` 组件字段
  - 检查场景保存后的 `CustomScriptsPath` override
- 如果 `CustomScriptsPath` 为空或未落盘，框架与业务 Module Script 都可能表现为“未完整预加载”

### 18. 网络运行时里同一脚本可能出现多个执行上下文，监听注册要防重复

- 这次 `CoinBillboardView` 在场景里只挂了一份 `DouyinScript`，但运行时仍出现了多个 `Awake/Start` 执行痕迹
- 不要默认“场景里只绑了一个脚本 = 运行时只会有一个有效实例”
- 对事件监听型 View，应只让真正拿到有效 `self.gameObject` / 关键组件的实例注册监听
- 对无效运行时实例，应跳过 `Start()` 里的事件订阅，避免重复刷新、重复音效、重复动画

### 19. View 脚本优先使用 `self.gameObject` 并在 `Awake()` 缓存关键组件

- 不要依赖裸全局 `gameObject` 作为长期稳定前提
- 对 `TextMesh`、`Renderer`、`Collider` 这类关键组件，优先在 `Awake()` 缓存并判空
- 如果组件本身就拿不到，优先判定为“当前运行时实例无效”，而不是继续注册监听或进入 Update 热路径

## By Code Type

### A. `index.lua`

必须满足：

- 位于 `Assets/GamePlay/index.lua`
- 第一行先加载框架入口
- 默认遵循官方最小入口
- 只加载类定义

标准模式：

```lua
require "DouyinGameplayLuaFramework.Scripts.index"

require "YourGame.Systems.XxxSystem"
require "YourGame.Model.XxxModel"
require "YourGame.Views.XxxView"
```

review / debug 重点：

- 不要把 `IOCContainer` 兜底或自定义全局函数补丁直接塞进 `index.lua`
- 如果运行时报 `GetSys` 为 `nil`，先判定为“框架入口或脚本环境初始化异常”，而不是先判定为业务代码写法错误

### B. `System`

最低要求：

- 继承 `BaseSystem`
- `__init()` 第一行调 `BaseSystem.__init(self)`
- 实现 `OnUpdate(deltaTime)` 时要考虑空值和热路径
- 若发事件，用 `GetSys("EvtMsgSystem")`

### C. `SystemRegister`

最低要求：

- 使用全局函数生命周期
- `Awake()` 中 `New()` + `IOCContainer:RegisterSystem(...)`
- `Start()` 中调用系统 `Start()`
- `Update()` 中调用系统 `OnUpdate(...)`
- `OnDestroy()` 中移除注册，并处理销毁

### D. `Model`

最低要求：

- 继承 `BaseModelData`
- `__init()` 中调用 `BaseModelData.__init(self)`
- 数据存在实例字段里
- 不把实例要访问的数据定义成类静态属性

### E. `View`

最低要求：

- `__init()` 中初始化 listener 列表
- `Start()` 中绑定事件
- `OnDestroy()` 中解绑事件
- 不直接假设任何系统一定已存在

### F. 网络对象 / `DouyinScript`

最低要求：

- 用 `---@varSync` 声明同步变量
- 在 `OnNetSpawned()` 后再安全访问同步变量
- 不要把 `OnNetSpawned()` 当成 `DouyinNetService.isNetworkSettled == true`
- 写同步变量前检查主权
- 涉及主权、owner、发送消息、玩家对象依赖时，先判断 `DouyinNetService.isNetworkSettled`
- 如果依赖玩家、房间、网络稳定状态，不要假设 `OnNetSpawned()` 时全部准备好

## Review Focus by Risk

### Highest Risk

- 生命周期定义方式
- `index.lua` 加载顺序
- `Register` 是否错误被 require
- 把框架初始化异常误修成业务 fallback
- `Update()` 是否存在
- 事件系统是否在错误时机使用
- `OnNetSpawned` 时序假设
- 把 `OnNetSpawned` 误当成“网络稳定完成”

### Medium Risk

- `Model` 是否继承正确
- 是否使用 `GetMol()` / `GetSys()` 判空
- 是否错误使用 `actor.isLocal` 代替主权
- 是否忘记 `OnDestroy()` 清理

### Lower Risk but Common

- 命名不一致
- 目录放错
- 没有给 Unity 预留 `Prefabs / Materials / Effects`

## Source Map

这份手册主要收束自以下资料：

- L1 Official:
  - `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/01-Core-Framework_核心框架/系统的注册，实现一个系统.md`
  - `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/00_DouyinNetService_Overview.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/30-DouyinScript.HasOwnership.md`
  - `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/25-DouyinScript.GetOwner.md`
  - `/Users/_work/douyin-virtual-world-docs/...` 相关 API / 框架文档
- L2 Derived:
  - `/Users/_work/vault/douyin-vworld/规范/P0-阻断问题.md`
  - `/Users/_work/vault/douyin-vworld/规范/生命周期时序.md`
  - `/Users/_work/vault/douyin-vworld/规范/时序依赖与解决方案.md`
  - `/Users/_work/vault/douyin-vworld/规范/项目结构规范.md`
  - `/Users/_work/vault/douyin-vworld/模板/代码模板.md`

注意：

- `vault/douyin-vworld` 中的内容不是默认可信
- 只有与官方文档核对后，才应被继续提炼为仓库规则
- 如果某条规则暂时只有 Obsidian/AI 来源，应视为候选经验，而不是硬规范
- 候选经验应先登记到 `docs/douyin-vworld-candidate-rules.md`

分层消费入口：

- 知识分层结构见 [docs/douyin-vworld-knowledge-architecture.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-knowledge-architecture.md)
- P0 门禁见 [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
- 角色规则包见 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
- 可枚举规则目录见 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## When To Read More

只有在下面这些场景，才需要继续深入原始文档：

- 你要写网络对象同步逻辑
- 你要写 `OnNetworkSettled` 相关初始化
- 你要接具体 Douyin API / 组件
- 你要配置 Unity 场景或网络预制体
- 你要处理 `NetSpawn` 和多人时序

# Douyin VWorld 交互壳调试知识

## Purpose

收敛这轮 `elemental-tycoon` 在 `ET_PrimaryExtractorPad / ET_RefineryPad_A / ET_BattleGate_Alpha` 上踩出的真实问题：

- 官方触发语义
- prefab 交互壳结构
- 触发器与实体碰撞体关系
- 场景实例 / prefab 本体 / 运行态之间的排查顺序

这份文档只记录已经在项目里被验证过的事实，不记录未经验证的猜测。

## 官方结论

### 1. 自动触碰类玩法优先走 Trigger 事件

官方接口：

- `OnActorTriggerEnter`
- `OnPlayerTriggerEnter`

官方教程的自动进入类玩法，也以 `Is Trigger + OnActorTriggerEnter` 为主。

### 2. Trigger 与 Collision 是两套语义

- `Trigger` 负责“进入触发器”
- `Collision` 负责“进入碰撞器”

不能假设一个碰撞体既稳定承担自动触发，又同时天然满足想要的实体阻挡体验。

### 3. `OnInteract` 只适用于明确交互组件方案

如果玩法目标是“靠近后按键交互”，应走 `DouyinInteractor + OnInteract`。

如果玩法目标是“碰到对象就自动触发”，优先仍是 `TriggerEnter`。

## 本轮确认的根因模式

### 1. `Awake + OnSetRunContext + 状态更新` 都正常，但没有任何 `TriggerEnter`

这类情况优先判定为：

- prefab 交互壳问题

不要先判成：

- 业务系统状态不对
- Lua 激活函数逻辑错误
- HUD / 事件系统没刷新

在这轮里，`ET_RefineryPad_A` 就出现了：

- `RefineryPadView Awake`
- `Network:OnSetRunContext ... ET_RefineryPad_A`
- `EmitRefineryPadStateChanged state=available`
- `RefineryPadView apply_visual available`

但完全没有：

- `OnPlayerTriggerEnter`
- `OnActorTriggerEnter`

最后通过把 `ET_RefineryPad_A` 收成与 `ET_PrimaryExtractorPad` 同一套交互壳，触发才恢复。这证明问题在 prefab 壳，不在 `RefineryPadView` 的业务逻辑。

### 2. 如果一个对象能触发、另一个对象不能触发，优先做 A/B 壳对照

正确顺序：

1. 找项目里已验证可工作的同类对象
2. 对比 root 组件顺序
3. 对比 `DouyinNetworkGuid / DouyinScript / Rigidbody / 根 Collider / 子 SolidCollider`
4. 对比 scene 实例是否仍是 `Connected` prefab
5. 必要时直接把失败对象收成“同壳，仅保留脚本和材质差异”

不要先做：

- 继续猜 Lua 业务前置条件
- 继续调 prompt / HUD
- 继续发明自定义距离判定

### 3. 根对象缩放动画会直接改变碰撞体体积

如果根对象同时挂：

- `DouyinScript`
- `Collider`

那么在 `Update()` 里 pulse 根对象 scale，会连带改变触发体和实体阻挡体的有效范围。

这轮里，`ET_RefineryPad_A` 曾出现：

- 对象根节点 pulse 放大
- 只有“物体自己膨胀碰到玩家”时才触发

正确做法：

- 根对象保持固定 scale
- 只让提示文字或独立 visual 子物体做 pulse

### 4. Trigger 不能被 SolidCollider 包在里面

如果：

- `SolidCollider` 比 `Trigger` 更大
- 玩家会先被实体碰撞挡在外面

那么 `TriggerEnter` 可能永远进不去。

正确关系应是：

- `SolidCollider` 负责实体阻挡
- `Trigger` 略大于 `SolidCollider`

### 5. 交互壳问题要同时验证 prefab 本体和场景实例

不能只看其中一层：

- prefab 可能已经改对，但 scene instance 仍有 override
- scene instance 可能看起来对，但 prefab 本体未落盘

至少应回读：

1. prefab 资产
2. scene 里的 connected 实例
3. 运行日志里的 `Awake / OnSetRunContext / TriggerEnter`

### 6. 标签锚点和玩法对象不要混用同一个 gameplay View，除非这是明确设计

这轮里 `BattleGateView` 曾同时出现在：

- `ET_BattleGate_Alpha`
- `ET_BattleGateLabelAnchor`

虽然最后没阻塞功能，但会制造：

- 多个 `Awake / Start`
- 监听归属判断复杂化
- review 时误判“重复绑定”

玩法触发脚本应优先只挂在真正承担交互的对象上。

## 已验证的可用交互壳模式

对本项目当前自动触碰类对象，已验证可工作的结构是：

### Root Object

- `Transform`
- `MeshFilter`
- `MeshRenderer`
- `DouyinNetworkGuid`
- `DouyinScript`
- `Rigidbody`
- `BoxCollider (isTrigger = true)`

### Child Object

- `SolidCollider`
- `BoxCollider (isTrigger = false)`

## 推荐排查顺序

当玩家 symptom 是“碰到对象没反应”时，推荐顺序：

1. 先看运行日志是否有 `Awake`
2. 再看是否有 `OnSetRunContext`
3. 再看是否有 `TriggerEnter / CollisionEnter`
4. 再看系统调用前状态日志
5. 最后才看业务系统拒绝原因

如果第 1、2 步都通过，但第 3 步没有：

- 优先查 prefab 交互壳

如果第 3 步通过，但第 4、5 步失败：

- 再查业务系统条件

## Round Error Map

这轮 round 暴露的错误并不只是一类，后续 Agent 应按下表分层处理：

| Error Family | Symptom | Root-Cause Layer | Primary Doc |
|------|------|------|------|
| 框架入口 / IOC 初始化 | `GetSys` / `BaseClass` / `LevelSystem` 等全局为空 | `framework_init` | [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md) |
| `require` / 包路径错误 | `module not found`、`BaseClass nil` | `lua_loader` | [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md) |
| `Register` 生命周期使用错误 | `Awake/Start` 顺序不对、系统未就绪就监听 | `lifecycle` | [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md) |
| `EvtMsgSystem` 实例漂移 | 状态在变，但 HUD / prompt 不刷新 | `runtime_event` | [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md) |
| MCP 参数 / 引用格式错误 | `Expected start of object token`、`System.String[]` 转换失败 | `tool_usage` | [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md) |
| prefab 本体与 scene 实例不一致 | Inspector 看起来对，但运行不对 | `unity_config` | [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md) |
| 交互 prefab 壳不一致 | `Awake/OnSetRunContext` 正常，但没有任何进入事件 | `runtime_instance` | 本文档 |
| root scale 反馈污染交互体 | 对象自己脉冲碰到玩家时才触发 | `runtime_instance` | 本文档 |
| trigger / solid 尺寸关系错误 | 玩家贴到对象也进不了 trigger | `runtime_instance` | 本文档 |

## Sources

- `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/67_DouyinScript.OnActorTriggerEnter.md`
- `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/69_DouyinScript.OnActorCollisionEnter.md`
- `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/61_DouyinScript.OnInteract.md`
- `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/20-交互组件.md`
- `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/新手入门/脚本教程 - 如何制作存档点和传送门.md`

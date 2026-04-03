# Review-Checker Output Template

## Purpose

这份模板定义 `review-checker` 在做 Lua / Unity / SDK 调试验证时，推荐采用的输出结构。

目标不是只列 symptom，而是让输出能直接支持：

- `architect` 判断事实是否需要回写契约
- `orchestrator` 判断下一步该 `advance / fix_then_repeat / escalate`
- `lua-programmer`、`unity-configurer` 明确先修框架层还是业务层

## Core Rule

`review-checker` 输出时，优先顺序应是：

1. 症状
2. 根因层级判断
3. 已核对前提
4. 偏差列表
5. 建议动作

不要只输出：

- 某个函数报错
- 某个对象没更新
- 某个字段不对

而不说明这是：

- 框架初始化链问题
- Unity 配置问题
- Register / IOC 注册问题
- 业务逻辑问题

## Recommended Structure

### 1. Summary

- `status`: `pass / concerns / fail`
- `root_cause_level`: `framework_init / unity_config / register_ioc / business_logic / mixed / unknown`
- `top_judgement`: `一句话说明当前主要判断`

### 2. Symptoms

列玩家或调试器能看到的现象：

- LuaException
- 金币未隐藏
- UI 未刷新
- Billboard 未跟随

要求：

- 先写运行时现象
- 再写日志症状

### 3. Preconditions Checked

这里必须列“已经核对过什么”：

- `index.lua` 是否符合官方最小入口
- `CustomScriptsPath` 是否正确
- `游戏框架.prefab` 是否已进场景
- `NetSpawnObjects.asset` 是否已绑定
- `Register` 是否由场景 `DouyinScript` 挂载

如果是 `GetSys/GetMol nil` 类问题，这一段必填。

如果是 Unity / prefab / scene 调试，这一段还应尽量补充：

- 是否有 before / after snapshot
- 是否有单变量实验说明
- 当前结论是否建立在可回放证据上

### 4. Root Cause Analysis

这一段必须回答：

- 当前更像哪个层级的问题
- 为什么不是更下游的业务 symptom

推荐分类：

- `framework_init`
- `unity_config`
- `register_ioc`
- `business_logic`
- `mixed`
- `unknown`

### 5. Deviations

每条偏差至少写：

- `deviation_id`
- `severity`
- `kind`
- `description`
- `root_cause_level`
- `violated_rules`
- `blocking`

推荐把“症状偏差”和“根因偏差”分开。

如果已经能定位到规则目录，优先引用：

- `DVR-RULE-ENTRY-*`
- `DVR-RULE-LOADER-*`
- `DVR-RULE-IOC-*`
- `DVR-RULE-LIFECYCLE-*`
- `DVR-RULE-EVENT-*`
- `DVR-RULE-MCP-*`
- `DVR-RULE-RUNTIME-*`
- `DVR-RULE-SAMPLE-*`

### 6. Recommended Actions

动作建议必须按修复顺序给出：

1. 先修根因层
2. 再复验 symptom
3. 最后再进入业务增强

### 7. Diagnostics Adequacy

如果问题涉及交互、生命周期、绑定或 prefab / scene 结构，`review-checker` 还应回答：

- 当前是否已有最小调试日志
- 当前是否已有 before / after 版本快照
- 当前是否可以对“真正根因”下强结论

如果答案是否定的，应在输出里明确写：

- `diagnostics_evidence = insufficient`

而不是直接给出过强结论。

## Minimal Example

```md
status: concerns
root_cause_level: framework_init
top_judgement: 当前错误优先落在框架初始化链，不应先修改 Coin 业务代码。

symptoms:
- SDK 调试器里 AnimSystemRigster 报 `attempt to call a nil value (global 'GetSys')`
- 玩家碰到 Coin_001 后金币未隐藏
- CoinBillboard 未刷新且未跟随

preconditions_checked:
- index.lua 已加载 `DouyinGameplayLuaFramework.Scripts.index`
- 场景存在 `DouyinWorldRoot`
- `CustomScriptsPath = Assets/GamePlay`
- `游戏框架.prefab` 已在场景中

root_cause_analysis:
- 报错出现在框架服务对象 `AnimSystemRigster`，早于 CoinCollection 业务逻辑
- 因此当前应先判定为 `framework_init`

deviations:
- deviation_id: coin.dev.framework-init
  severity: high
  kind: unexpected
  description: 框架服务对象报 `GetSys nil`
  root_cause_level: framework_init
  violated_rules:
    - DVR-RULE-LOADER-001
    - DVR-RULE-IOC-001
  blocking: true

recommended_actions:
1. 先排查框架入口与 IOC 初始化链
2. 再复验 `GetSys` 是否恢复
3. 若恢复后 symptom 仍存在，再进入业务逻辑排查
```

## Relationship To Other Docs

- `GetSys/GetMol nil` 根因排查见 [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)
- Validation schema 见 [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
- 规则目录见 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)
- Unity MCP P1 规则见 [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

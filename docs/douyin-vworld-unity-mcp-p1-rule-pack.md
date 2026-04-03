# Douyin VWorld Unity MCP P1 Rule Pack

## Purpose

这份规则包收敛的是：

- 不一定会像 P0 那样直接崩溃
- 但会显著提高误修概率、Agent 返工率和调试成本

它主要服务：

- `unity-configurer`
- `review-checker`
- `orchestrator`
- 需要消费 Unity MCP 回读结果的 `architect / qa-tester`

## How To Use

推荐顺序：

1. 先过 [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
2. 再读本规则包
3. 最后再进入角色规则包和 feature contract

这份文档不替代：

- [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)

它只是把其中最该被 `review-checker / orchestrator` 命中的部分抽成规则。

## P1 Rules

### P1-1 MCP 引用格式

- `gameObjectRef` / `componentRef` 优先复用 MCP 返回的 `Reference`
- 不要把对象名字直接当成 `gameObjectRef`
- Rule IDs:
  - `DVR-RULE-MCP-REF-001`

### P1-2 MCP 参数形态

- `componentNames`、`searchInFolders`、向量参数必须按工具的真实目标类型传值
- 不要把“看起来像 JSON 的普通对象”或“想当然的字符串”直接塞给 Unity MCP
- Rule IDs:
  - `DVR-RULE-MCP-PARAM-001`
  - `DVR-RULE-MCP-PARAM-002`

补充：

- 当前直连 MCP 调用里，`searchInFolders` 应传原生数组，而不是单个字符串
- `assetRef` 不能传裸 `instanceID`
- Rule ID:
  - `DVR-RULE-MCP-REF-002`

### P1-3 复杂组件修改升级路径

- `component-modify / object-modify` 连续两次因序列化失败时，不再盲试
- 应升级为：
  - `gameobject-component-add`
  - `script_execute`
  - 回读验证
- Rule IDs:
  - `DVR-RULE-MCP-MODIFY-001`
  - `DVR-RULE-MCP-MODIFY-002`

### P1-4 回读与运行时分层

- 如果 MCP 回读已经确认：
  - 对象存在
  - `DouyinScript.ScriptAsset` 已绑定
  - 关键组件已在场
- 但运行时仍“无反应”，不要继续把问题默认判成 `unity_config`
- 先排查：
  - 运行时事件链
  - 物理触发链
  - 生命周期漂移
- Rule IDs:
  - `DVR-RULE-MCP-DIAG-001`
  - `DVR-RULE-MCP-DIAG-002`

### P1-5 样例对照排查

- 新玩法对象如果触发不生效，应优先对照同项目已跑通样例的组件差异
- 例如 Collider / Rigidbody / DouyinScript / TextMesh / Renderer
- Rule ID:
  - `DVR-RULE-SAMPLE-003`

### P1-6 交互 prefab 壳 A/B 收敛

- 当某个交互对象已有：
  - `Awake`
  - `OnSetRunContext`
  - 状态变更日志
- 但没有任何 `TriggerEnter / CollisionEnter`
- 应优先判定为 prefab 交互壳问题
- 下一步应以已跑通对象为模板做“同壳 A/B”，不要先继续猜业务 Lua
- Rule IDs:
  - `DVR-RULE-RUNTIME-003`
  - `DVR-RULE-RUNTIME-004`

### P1-7 事件系统实例漂移

- `EvtMsgSystem` 这类框架系统可能在自定义系统启动后再次被 IOC 覆盖
- 依赖事件监听的 System / View 不能默认“注册一次永远有效”
- Rule IDs:
  - `DVR-RULE-EVENT-003`
  - `DVR-RULE-EVENT-004`

### P1-8 触发器与实体碰撞体分离

- 自动触碰类玩法如果既要“碰到就触发”，又要“不要穿过去”
- 应拆成：
  - root trigger collider
  - child solid collider
- 不能让 trigger 被 solid 完全包在里面
- Rule IDs:
  - `DVR-RULE-RUNTIME-005`
  - `DVR-RULE-RUNTIME-006`

### P1-9 根对象缩放不能带动交互体漂移

- 如果根对象挂着 `DouyinScript + Collider`
- 不要在 `Update()` 里 pulse 根节点 scale 做反馈
- 反馈应放到独立 visual 子物体或 prompt 子物体
- Rule ID:
  - `DVR-RULE-RUNTIME-007`

### P1-10 最小调试日志

- 交互对象与关键系统默认应带最小调试日志
- 至少覆盖：
  - `Awake / Start`
  - `TriggerEnter / CollisionEnter`
  - 当前状态快照
  - 系统调用结果
- 不要只在 symptom 已经堆积很多后才临时加日志
- Rule ID:
  - `DVR-RULE-RUNTIME-008`

### P1-11 Unity 调试版本记录

- 连续做 prefab / scene / collider 调整时，应把 before / after 快照写入运行态工件
- 至少带：
  - 实验目的
  - 单变量说明
  - 对应日志文件
  - 结论
- Rule ID:
  - `DVR-RULE-RUNTIME-009`

## Exit Condition

如果一个 Unity 配置 / 运行时调试任务，仍不能回答下面问题，就不应直接继续修：

1. 当前失败是参数格式错误、工具序列化错误，还是实际 Unity 事实错误
2. 当前对象引用是否来自 MCP 返回的 `Reference`
3. 当前组件修改是否已超过 `component-modify` 的稳定适用范围
4. 当前偏差是场景接线问题，还是运行时事件 / 物理链问题
5. 是否已经和同项目里已跑通的样例做过组件对照

## Relationship To Other Docs

- 详细经验和可用写法见 [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
- 角色入口见 [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
- 编号目录见 [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-02` | `初始化 Unity MCP P1 规则包，收敛对象引用、参数格式、script_execute 升级路径和运行时分层经验` | `Codex` |
| `2026-04-03` | `补充 assetRef / searchInFolders 正确用法，新增交互 prefab 壳 A/B、trigger/solid 分离和根对象缩放隔离规则` | `Codex` |
| `2026-04-03` | `补充最小调试日志与 Unity 调试版本记录规则` | `Codex` |

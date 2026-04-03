# Douyin VWorld Role Rule Packs

## Purpose

这份文档把规范按角色拆成最小可消费切片。

目标：

- 降低 Agent 每次都要读取全部规范的负担
- 让不同角色只加载与自己职责最相关的规则
- 防止 feature 细节继续污染平台总手册

## Usage

所有角色都先读：

- [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
- [docs/douyin-vworld-unity-mcp-p1-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-unity-mcp-p1-rule-pack.md)

然后再按任务角色补读对应 section。

## `lua-programmer`

重点关注：

- 入口加载
- `Register / System / Model / View` 结构
- `GetSys / GetMol` 判空与根因分层
- `EvtMsgSystem` 监听签名与 `Off`
- `OnPlayerJoined / OnActorSpawned` 时序
- `OnNetSpawned / isNetworkSettled / @varSync / HasOwnership`
- `self.gameObject` 与关键组件缓存

核心 rule_ids：

- `DVR-RULE-ENTRY-001`
- `DVR-RULE-ENTRY-002`
- `DVR-RULE-IOC-001`
- `DVR-RULE-LIFECYCLE-001`
- `DVR-RULE-LIFECYCLE-002`
- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SYNC-001`
- `DVR-RULE-SYNC-002`
- `DVR-RULE-SYNC-003`
- `DVR-RULE-SYNC-004`
- `DVR-RULE-REGISTER-001`
- `DVR-RULE-RUNTIME-001`
- `DVR-RULE-RUNTIME-002`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-RUNTIME-008`

建议补读：

- [docs/douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
- [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)

## `unity-configurer`

重点关注：

- `DouyinWorldRoot`
- `CustomScriptsPath`
- `NetSpawnObjectAsset`
- `DouyinWorldRoot` 唯一性
- 动态网络对象注册与 `NetSpawn` 命名一致性
- 场景对象与 `DouyinScript` 绑定
- MCP 回读优先于 Inspector 肉眼判断
- feature 样例中的碰撞半径、文本可读性、对象位置等契约

核心 rule_ids：

- `DVR-RULE-LOADER-001`
- `DVR-RULE-LOADER-002`
- `DVR-RULE-MCP-REF-001`
- `DVR-RULE-MCP-PARAM-001`
- `DVR-RULE-MCP-PARAM-002`
- `DVR-RULE-MCP-MODIFY-001`
- `DVR-RULE-MCP-MODIFY-002`
- `DVR-RULE-MCP-DIAG-001`
- `DVR-RULE-MCP-DIAG-002`
- `DVR-RULE-SPAWN-001`
- `DVR-RULE-SCENE-001`
- `DVR-RULE-SYNC-003`
- `DVR-RULE-RUNTIME-001`
- `DVR-RULE-SAMPLE-003`
- `DVR-RULE-SAMPLE-001`
- `DVR-RULE-SAMPLE-002`
- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`
- `DVR-RULE-MCP-REF-002`
- `DVR-RULE-RUNTIME-003`
- `DVR-RULE-RUNTIME-004`
- `DVR-RULE-RUNTIME-005`
- `DVR-RULE-RUNTIME-006`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-RUNTIME-008`
- `DVR-RULE-RUNTIME-009`

建议补读：

- [docs/unity-configuration-standard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-configuration-standard.md)
- [docs/ai-game-developer-mcp-tool-notes.md](/Users/_work/code/Claude-Code-Game-Studios/docs/ai-game-developer-mcp-tool-notes.md)
- [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
- [docs/unity-debug-versioning-protocol.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-debug-versioning-protocol.md)

## `review-checker`

重点关注：

- symptom 与 root-cause layer 分离
- 先排 framework_init / unity_config，再看业务层
- 输出 `violated_rules`
- 当日志显示多个实例时，不要立刻判定为场景重复绑定
- `OnNetSpawned` 风险与网络稳定时序要单独分层
- 同步变量写入要检查主权，不要把多人同步 bug 误判成普通业务 bug

核心 rule_ids：

- `DVR-RULE-IOC-001`
- `DVR-RULE-LOADER-001`
- `DVR-RULE-LOADER-002`
- `DVR-RULE-MCP-REF-001`
- `DVR-RULE-MCP-DIAG-001`
- `DVR-RULE-MCP-DIAG-002`
- `DVR-RULE-LIFECYCLE-002`
- `DVR-RULE-EVENT-001`
- `DVR-RULE-EVENT-002`
- `DVR-RULE-EVENT-003`
- `DVR-RULE-EVENT-004`
- `DVR-RULE-NET-001`
- `DVR-RULE-NET-002`
- `DVR-RULE-SYNC-001`
- `DVR-RULE-SYNC-002`
- `DVR-RULE-SYNC-003`
- `DVR-RULE-SYNC-004`
- `DVR-RULE-SPAWN-001`
- `DVR-RULE-SCENE-001`
- `DVR-RULE-RUNTIME-001`
- `DVR-RULE-SAMPLE-003`
- `DVR-RULE-MCP-REF-002`
- `DVR-RULE-RUNTIME-003`
- `DVR-RULE-RUNTIME-004`
- `DVR-RULE-RUNTIME-005`
- `DVR-RULE-RUNTIME-006`
- `DVR-RULE-RUNTIME-007`
- `DVR-RULE-RUNTIME-008`
- `DVR-RULE-RUNTIME-009`

建议补读：

- [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md)
- [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
- [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
- [docs/unity-debug-versioning-protocol.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-debug-versioning-protocol.md)

## `architect`

重点关注：

- 什么属于平台规则，什么属于 feature contract
- 什么时候把新发现先放 candidate pool，而不是直接写进全局手册
- 契约里只冻结当前玩法真正需要的命名与对象关系
- 网络时序、同步变量、NetSpawn 这类规则优先视为平台规则，不要散落到 sample 契约里

建议补读：

- [docs/douyin-vworld-knowledge-architecture.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-knowledge-architecture.md)
- [docs/douyin-vworld-candidate-rules.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-candidate-rules.md)

## `orchestrator`

重点关注：

- 先按 `root_cause` 和 `violated_rules` 派发，而不是按 symptom 派发
- 不让 feature 局部问题膨胀成新的全局平台规则
- 让 checker / report / reconciliation 共享同一套 `rule_id`
- 遇到 `OnNetSpawned` / 主权 / NetSpawn / DouyinWorldRoot` 问题时，优先派给对的层级

建议补读：

- [docs/orchestrator-role-definition.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-role-definition.md)
- [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)

## `ui-art`

重点关注：

- 只读取和当前 feature 相关的 UI 契约
- 但屏幕 HUD / 面板类 UI 必须遵循平台 UI 规范
- 自定义屏幕 UI 应优先采用 `Canvas + UGUI`
- 必须使用 `Canvas Scaler` 处理分辨率适配
- 需要避开官方主界面内容区，并落在 creator UI 合法层级区间

核心 rule_ids：

- `DVR-RULE-SAMPLE-002`
- `DVR-RULE-UI-001`
- `DVR-RULE-UI-002`
- `DVR-RULE-UI-003`

建议补读：

- 对应 feature contract，例如 [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- [docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-reference/PLATFORM-CONSTRAINTS.md)
- [docs/unity-configuration-standard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-configuration-standard.md)

## Maintenance Rule

当新增规则时，先问两个问题：

1. 它是所有角色都需要的吗
2. 它是平台稳定规则，还是某个 feature 的局部经验

如果不是所有角色都需要，就不要塞进 P0。

如果只是某个 feature 的实现细节，就优先写到 feature contract。

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-01` | `初始化角色规则包，按角色拆分规则消费入口` | `Codex` |
| `2026-04-02` | `把 Unity MCP P1 规则包接入所有角色默认读取路径，并补充 unity-configurer / review-checker 的 rule_ids` | `Codex` |
| `2026-04-03` | `补充屏幕 HUD / Canvas Scaler / creator UI 层级规则到 unity-configurer 与 ui-art 入口` | `Codex` |
| `2026-04-04` | `新增 DVR-RULE-SYNC-003/004 到 lua-programmer、unity-configurer、review-checker 的核心 rule_ids` | `Codex` |

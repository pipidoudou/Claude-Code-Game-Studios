# Douyin VWorld Candidate Rules Pool

## Purpose

这个文档用于承接抖音虚拟世界相关的“候选规则”。

这些内容通常来自：

- Obsidian 中的模型总结
- 历史项目踩坑记录
- 团队经验
- 暂时无法立即定位官方出处的可疑高风险点

这里的内容默认不是硬规范。

它们的作用是：

- 避免重要线索丢失
- 给后续官方校验提供待办池
- 防止未经验证的经验直接进入 playbook、rules、skills、检查器

## Status Meanings

每条候选规则都必须带一个状态：

- `candidate`：只是线索，尚未核验
- `verifying`：正在找官方依据或做对照验证
- `promoted`：已找到官方依据，并已提升到仓库内 L2 文档
- `rejected`：已确认不可靠、过时或与官方冲突

## Required Fields

每条候选规则至少记录下面这些信息：

- `ID`
- `Status`
- `Topic`
- `Claim`
- `Why It Matters`
- `Observed Source`
- `Official Source`
- `Next Action`

## Entry Template

复制下面模板新增候选规则：

```markdown
### DVR-000

- Status: `candidate`
- Topic: `Lifecycle / Networking / IOC / Unity Config / Project Structure / Other`
- Claim: `一句话描述这条经验或怀疑项`
- Why It Matters: `如果这条是真的，会影响什么`
- Observed Source: `Obsidian 路径、项目记录、口头经验等`
- Official Source: `待补；若已找到，写具体官方文档路径`
- Next Action: `需要去验证什么`
- Notes: `补充上下文、错误案例、相关文件`
```

## Promotion Rule

只有满足下面条件，才能把候选规则提升为硬规则：

1. 找到至少一个 L1 官方来源
2. 表述没有超出官方原意
3. 先写入仓库内的 L2 文档
4. 若可自动化检查，再进入 `.claude/rules/` 或 `tools/*.sh`

## Current Candidates

### DVR-001

- Status: `promoted`
- Topic: `Networking`
- Claim: `某些对象在 OnNetSpawned() 可拿到实例，但依赖的房间状态或其他系统仍未完全就绪，必须继续防御性判空或延迟初始化`
- Why It Matters: `这类时序假设很容易导致多人联机下的偶现空引用和初始化竞态`
- Observed Source: `/Users/_work/vault/douyin-vworld/规范/时序依赖与解决方案.md`
- Official Source: `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/脚本Script/世界时序/50-世界生命周期和调用时序.md`; `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinNetService/00_DouyinNetService_Overview.md`; `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinScript/30-DouyinScript.HasOwnership.md`
- Next Action: `已升级进 playbook 和 lua-code；后续可继续把这条拆成自动检查项`
- Notes: `官方已明确：对象生命周期与玩家生命周期并行、OnNetSpawned 与 OnActorSpawned 无顺序保证；且静态网络对象收到 OnNetSpawned 时，DouyinNetService.isNetworkSettled 可能仍为 false`

### DVR-002

- Status: `promoted`
- Topic: `Unity Config`
- Claim: `NetSpawn 能否正常工作不仅取决于 Lua 调用，还取决于 Unity 侧的网络对象注册配置、预制体资源名、Custom Scripts Folder 和框架基础对象是否按官方步骤配置`
- Why It Matters: `如果把问题全部归因到 Lua 代码，就会漏掉真正的阻断点`
- Observed Source: `/Users/_work/vault/douyin-vworld/规范/P0-阻断问题.md`
- Official Source: `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/02_快速开始.md`; `/Users/_work/douyin-virtual-world-docs/4-douyin-virtual-frame/12_网络对象的注册，实现一个动态创建.md`; `/Users/_work/douyin-virtual-world-docs/3-douyin-virtual-world-api/DouyinObjectService/09-DouyinObjectService.NetSpawn.md`; `/Users/_work/douyin-virtual-world-docs/2-douyin-virtual-world/世界SDK/DouyinWorldRoot组件.md`; `/Users/_work/douyin-virtual-world-docs/5-agent-knowledge-base/04-Lua-Scripting_Lua脚本与API/自定义 Module Script.md`
- Next Action: `已升级进 Unity 配置标准、脚手架规范与检查器；后续可继续拆成“可自动检查”和“必须场景内人工确认”两层`
- Notes: `官方已明确：NetSpawn 的 key 是 prefab 资源名称；动态网络对象需要在 NetSpawnObjects.asset / DouyinWorldRoot 网络对象生成配置中注册；场景需配置游戏框架 prefab 与 Custom Scripts Folder；网络对象预制体需要网络同步组件`

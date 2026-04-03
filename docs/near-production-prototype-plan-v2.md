# Near-Production-Prototype Plan V2

## Purpose

这份文档定义 `elemental-tycoon` 从当前可玩 baseline 继续推进到 `near-production-prototype` 的主计划。

它用于解决一个已经明确暴露出来的问题：

- 之前的旗舰样本总计划足以支撑“把样本跑起来”
- 但不足以支撑“跑起来之后，按什么顺序推进到接近上线原型”

从这份文档开始：

- 中长期产品方向不再由每轮 `producer scope frame` 临场决定
- 后续 round 只负责执行本计划中的一个阶段包

## Current Baseline

截至 `2026-04-03`，当前已经具备：

- 稳定的经营基础链
- 两段扩张与挑战链
- 玩家主动攻击能力
- 攻击驱动经营回流的阶段包
- 完整的 round 工件链与 QA / validation / reconciliation 闭环

当前问题已经不再是“能不能做出功能”，而是：

- 战斗内容还更像验证桩，不像产品原型
- 场景与视觉仍偏工程占位态
- 新手体验与信息设计还不够产品化
- 设计主计划不足，很多决策被下沉到 round 级 scope

## Product Goal

后续要达到的不是商业正式版，而是：

`一个具备清晰空间分区、可读战斗体验、完整成长节奏、可验证新手路径，并能持续由 Agent 工作室流程推进的 near-production-prototype。`

## Prototype Definition

这里的 `near-production-prototype` 明确定义为：

- 不是商业最终版
- 不是只证明单条功能链能跑
- 而是一个可以被新玩家理解、可以被重复演示、可以被持续扩展的高可信原型

它至少应同时满足 4 类要求：

1. 玩法要求
   - 经营、扩张、战斗、回流都存在明确角色
   - 玩家不再只是依次触发验证点，而是在做有目标的推进
2. 体验要求
   - 场景分区、视觉层级、HUD、世界提示具有稳定可读性
3. 工程要求
   - 关键路径在重复验证中稳定
   - 问题能被快速隔离和回放
4. 工作室要求
   - 后续内容能继续由 Agent 工作室流程推进
   - 不主要依赖人工临场决定大方向

## Priority Order

后续开发顺序固定为：

1. 战斗原型化
2. 产品化体验：场景与视觉
3. 产品化体验：新手体验和信息设计
4. Agent 自主交付能力贯穿全程

说明：

- 经营升级路线已足够证明能力，不再作为主投入方向
- 后续若新增经营内容，只能服务于上面 3 条主线，不能重新抢占主优先级

## Planning Rule

从现在开始，计划分两层：

### Layer 1: Master Plan

由本文件承担，负责：

- 近原型目标
- 阶段顺序
- 每阶段的完成标准
- 关键非目标
- 建议 round 映射

### Layer 2: Round Pack

由运行态 round 工件承担，负责：

- 当前 round 做哪个阶段包
- 当前 round 的角色分工
- 当前 round 的验证与收口

禁止再次出现的情况：

- 用 `producer scope frame` 临场决定主产品方向
- 在没有上游设计包的情况下直接开做后续原型内容

## Phase Structure

### Phase 6: Combat Prototype

目标：

- 把当前“攻击节点 / 门 / 晶体”式验证战斗，推进成真正可读的轻战斗原型

必须完成：

- 至少一类可被攻击的战斗实体，而不只是功能门或功能区
- 更明确的命中反馈、受击反馈、战斗目标反馈
- 一条完整的战斗阶段主路径，不依赖“站进区里按 Throw 即完成”
- 战斗结果仍然回流经营主循环

不做：

- 完整敌人 AI 体系
- 多种武器系统
- 独立复杂战斗 HUD

完成标准：

- 玩家能明确分辨“经营对象”和“战斗对象”
- 战斗具有目标、过程和结果三段感受
- QA 不再把战斗描述成“验证输入是否生效”

建议 round 映射：

- `round-12`: 第一类真正战斗实体 + 命中反馈 + 战斗完成反馈
- `round-13`: 战斗节奏强化 + 更像挑战而不是按钮验证

### Phase 7: Productized Scene And Visual

目标：

- 把当前工程占位态场景，推进成具有产品原型可读性的空间和视觉表达

必须完成：

- 基地、主循环区、扩张区、战斗区的视觉区分
- 占位物体的体量、材质、颜色、轮廓体系
- 世界空间提示与场景构图的统一规则
- 空间动线和视觉焦点的明确化

不做：

- 商业最终美术
- 高保真复杂模型生产

完成标准：

- 从静态场景截图就能读出区域关系
- 关键目标不会继续像“对象排队摆在地上”
- `ui-art` 与 `technical-artist` 的设计前置工件成为刚性输入

建议 round 映射：

- `round-14`: 场景分区、体量语言、占位视觉统一
- `round-15`: 视觉回读与场景构图收口

### Phase 8: Productized Onboarding And Information Design

目标：

- 把当前“能理解”提升到“更自然、更产品化地理解”

必须完成：

- 新手开局引导路径
- HUD 信息层级重整
- 目标切换、奖励反馈、世界提示统一风格
- 关键状态的默认文案与提示节奏

不做：

- 大量剧情文本
- 多语言本地化

完成标准：

- 新玩家无需上下文说明也能理解前几分钟做什么
- QA 可以单独评估“信息设计”而不只是“功能是否正确”

建议 round 映射：

- `round-16`: 新手前几分钟目标链和引导重整
- `round-17`: HUD / 世界提示 / 奖励反馈统一收口

### Phase 9: Prototype Hardening

目标：

- 收敛稳定性、异常路径和演示可靠性

必须完成：

- 关键异常路径验证
- 乱序操作回归
- 触发区重复进入 / 退出稳定性验证
- 运行态最小诊断日志保留策略
- 关键布局与 prefab 配置快照

完成标准：

- 原型在重复验证中不依赖频繁人工兜底
- 调试能快速隔离到规则层、Lua 层、Unity 配置层或运行态层

建议 round 映射：

- `round-18`: 异常路径、乱序操作、触发边界 hardening
- `round-19`: 演示稳定性与回归包

## Stage Exit Criteria Matrix

| Phase | Player-Facing Outcome | Required Design Pack | Required Runtime Proof | Exit Decision |
|------|------|------|------|------|
| `Phase 6` | 战斗不再只是攻击门/区/晶体 | `combat-experience-pack` | 用户完成至少一条真正战斗路径 | `advance_to_scene_visual` |
| `Phase 7` | 场景与对象具备原型级可读性 | `scene-visual-pack` | 截图与 runtime 都能读出区域关系 | `advance_to_onboarding` |
| `Phase 8` | 新手无需口头解释也能理解前几分钟 | `onboarding-information-pack` | 新手路径 QA 明确通过 | `advance_to_hardening` |
| `Phase 9` | 原型可重复演示且问题可定位 | hardening checklist | 连续回归通过，异常路径可控 | `near_prototype_ready` |

## Required Deliverables Per Phase

每个阶段包默认至少要有下面这些交付：

### Design / Decision

- 一个阶段设计包
- 一个布局或体验约束包
- contract 更新

### Execution

- Lua / Unity 变更
- UI / 世界空间提示变更
- 必要的占位资源或反馈配置

### Verification

- QA playtest 报告
- validation-report
- reconciliation
- context / 运行态状态回写

## Role Responsibility By Upcoming Phase

### Producer

- 控制阶段范围，不允许把一个 phase 混成多个方向
- 每轮只允许一个主目标

### Game-Designer

- 对每个阶段先产出体验目标
- 不再只给玩法点子，要给玩家路径与阶段 promise

### UI-Art

- 对 `Phase 7` 和 `Phase 8` 提前承担正式输入职责
- 不能只在实现末端做文案和位置修补

### Technical-Artist

- 对 `Phase 7` 提前给出体量、颜色、材质、轮廓规则
- 不能只在问题出现后补一个对象颜色

### Architect

- 负责把设计包冻结进 contract
- 阻止未冻结的方向直接进入 Unity 接线

### Lua-Programmer / Unity-Configurer

- 只执行已冻结的阶段包
- 不自行扩范围

### Review-Checker / QA-Tester

- 不只验证功能是否触发
- 要明确判断该阶段是否达到“接近原型”的阶段目标

## Round Packaging Rule

后续 round 默认采用以下粒度：

- 一个 round = 一个明确阶段包
- 一个阶段包 = 一个主体验目标 + 一组配套对象/反馈/UI

推荐大小：

- 至少包含 3 类改动：
  - 玩法或交互
  - 场景或视觉
  - 验证与收口

不接受的打包方式：

- 单对象 round
- 单文本 round
- 单摆位 round

例外：

- blocker fix round
- root-cause isolation round
- smoke test round

## Risks And Controls

### Risk 1: 再次回到“先开发再补设计”

控制：

- 没有上游设计包，不开新阶段 round

### Risk 2: 战斗原型化失控，变成完整 combat game

控制：

- 不做完整敌人 AI
- 不重写输入系统
- 只做“足够像产品原型”的轻战斗

### Risk 3: 场景美术投入过深，挤占主线

控制：

- 只做占位产品化，不做终版美术
- 所有视觉工作必须服务于可读性和区域表达

### Risk 4: QA 仍然只验证成功路径

控制：

- 从 `Phase 8` 开始必须加入新手理解验证
- 从 `Phase 9` 开始必须加入异常路径验证

## Explicit Non-Goals For This Plan Window

在完成 `Phase 6` 到 `Phase 9` 之前，默认不做：

- 第二个大型旗舰样本
- 多人强联网经营
- 排行榜 / 社交主玩法
- 复杂剧情包装
- 高保真最终美术
- 完整敌人 AI 体系
- 新资源系统大扩张

## Round Policy

从本计划起，round 只能做“阶段包执行”，不能再承担主计划设计。

允许的 round 类型：

- combat stage pack
- scene / visual stage pack
- onboarding / information stage pack
- hardening pack

不建议的 round 类型：

- 只新增一个 pad
- 只新增一个 gate
- 只新增一个 HUD 文本
- 只做一个局部摆位修正

除非当前 round 属于：

- blocker 修复
- smoke test
- 单变量根因隔离

## Required Upstream Design Packs

从 Phase 6 开始，每个新阶段包默认要求先有这些前置工件：

1. `combat-experience-pack`
   - 战斗对象类型
   - 交互节奏
   - 命中反馈
   - 奖励回流关系

2. `scene-visual-pack`
   - 区域视觉分层
   - 占位资产语言
   - 颜色 / 材质方向
   - 视线焦点与主路径关系

3. `onboarding-information-pack`
   - HUD 结构
   - 世界提示优先级
   - 目标推进节奏
   - 新手前几分钟认知路径

## Agent Capability Requirement

`Agent 自主交付能力` 不作为独立末尾阶段处理，而是每一步都必须一起推进。

每个阶段包都必须回答：

- 哪些设计约束已经前移到生成期
- 哪些 checker / gate 已直接绑定到规则
- 哪些 runtime diagnostics 是最小必备
- 哪些工件由哪类 Agent 负责维护

## Definition Of Success

达到 `near-production-prototype` 时，应满足：

- 玩法上：
  - 经营、扩张、战斗、回流形成自然闭环
- 体验上：
  - 场景、视觉、UI、引导具备产品原型可读性
- 工程上：
  - 关键路径稳定，可持续验证
- 系统上：
  - Agent 工作室流程能够持续推进，而不是主要依赖人工兜底

## Immediate Next Step

下一步默认不是继续扩经营节点，而是：

- 打开 `round-12`
- 将其定义为 `combat prototype stage pack`
- 在不重写现有攻击输入层的前提下，接入第一类真正的战斗实体与更明确的战斗反馈

## Change Control

如果后续要改本计划，只允许两种触发方式：

1. 用户明确调整主优先级
2. validation / QA 连续两轮证明当前阶段路线不可行

除此之外：

- round 级工件不得自行改写本计划
- 实现层发现的问题只能推动局部修正，不能擅自改主路线

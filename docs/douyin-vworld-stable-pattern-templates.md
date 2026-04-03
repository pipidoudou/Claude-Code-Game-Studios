# Douyin VWorld Stable Pattern Templates

## Purpose

这份文档把当前已经在 `elemental-tycoon` 中验证通过的稳定模式固化成模板。

它有两个用途：

1. 当前旗舰样本后续 round 直接复用
2. 以后 Agent 生成新的 Douyin 游戏时作为默认起点

## Template 1: Interactive Prefab Shell

### Use For

- extractor / refinery / production pad
- battle gate / challenge gate
- expansion zone / unlock zone

### Root Structure

- `Transform`
- `MeshFilter`
- `MeshRenderer`
- `DouyinNetworkGuid`
- `DouyinScript`
- `Rigidbody`
- `trigger collider`

### Child Structure

- child object name: `SolidCollider`
- collider type may differ by shape
- `isTrigger = false`

### Rules

- root collider is responsible for trigger events
- child `SolidCollider` is responsible for physical blocking
- `trigger` must not be fully enclosed by `solid`
- new interactive prefabs should start by cloning a verified shell, not by rebuilding from scratch

### Current Verified Examples

- `ET_PrimaryExtractorPad`
- `ET_RefineryPad_A`
- `ET_BattleGate_Alpha`
- `ET_ExpansionZone_A`
- `ET_BattleGate_Beta`

## Template 2: World Prompt Text

### Use For

- world-space prompt text above interactive objects
- challenge state text
- unlock guidance text

### Stable Pattern

- create prompt text as a dedicated prompt node
- do not let prompt readability depend on parent non-uniform scale
- fixed world rotation is the default baseline
- compensate parent scale by inverse `lossyScale`
- pulse only the prompt node, not the gameplay root

### Anti-Patterns

- scaling the gameplay root for pulse
- using camera-facing rotation as the first guess
- allowing parent `Y` squash to distort `TextMesh`

## Template 3: Objective Refresh

### Use For

- any feature where more than one event source can change the objective

### Stable Pattern

- define a single `RefreshObjectiveFromState()` or equivalent
- event listeners call that reconciliation function
- objective text is treated as derived state, not as scattered event-local state

### Anti-Patterns

- `buildListener` writes one objective
- `expansionListener` writes another objective
- `rewardListener` writes a third objective
- final HUD objective then depends on event order instead of game state

## Template 4: Runtime Debug Baseline

### Use For

- all interaction Views
- all orchestration-heavy Systems

### Minimum Log Set

- lifecycle:
  - `Awake`
  - `Start`
- entry:
  - `OnPlayerTriggerEnter`
  - `OnActorTriggerEnter`
  - collision callbacks if used
- state:
  - current state snapshot
- result:
  - success / failed / skipped / aborted

### Why It Stays

- this is not only for debugging
- it is the minimum observability needed for future Agents to review and repair runtime issues without re-discovering basic execution facts

## Template 5: Single-Variable Unity Debug Experiment

### Use For

- prefab shell issues
- collider behavior
- world text transform issues

### Required Steps

1. capture before snapshot
2. change one variable group only
3. run runtime test
4. capture after snapshot
5. bind the experiment to a log file

### Anti-Pattern

- changing shell structure, collider sizes, scale behavior, and scene instance overrides all at once
- then claiming a single exact root cause

## Usage Rule

When a new object is introduced, the default process should be:

1. choose the closest verified template
2. clone the template shape
3. change only the feature-local fields
4. validate through checker and runtime QA

This is preferred over “understand the docs and rebuild from scratch”.

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-03` | `初始化稳定模式模板文档` | `Codex` |

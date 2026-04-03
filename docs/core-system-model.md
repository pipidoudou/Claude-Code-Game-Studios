# Core System Model

## Purpose

This document is the shortest active description of how this repository is supposed to work as a Douyin VWorld game-development system.

It merges two older concerns into one active model:

- what capabilities Agents must have
- how those capabilities are exercised through the working pipeline

## System Goal

The repository is building:

`a Codex-first, rule-aware, multi-agent development system for Douyin Virtual World games`

The success bar is not “can write some code”.

The real bar is:

- can understand a game goal
- can stay inside Douyin platform rules
- can produce Lua and Unity work products
- can validate, diagnose, and repair across rounds

## Capability Pillars

An Agent is considered capable of game development only if it can operate across all four pillars below.

### 1. Design Understanding

The Agent can read a GDD or feature request and identify:

- the player goal
- the first-round scope
- the non-goals
- the object, event, UI, and feedback requirements
- what is still missing and must be written back into a contract

### 2. Platform Compliance

The Agent can follow Douyin VWorld rules instead of improvising “probably correct” structures.

This includes:

- Lua module structure
- `Register / System / Model / View` boundaries
- `DouyinWorldRoot / CustomScriptsPath / NetSpawnObjectAsset` expectations
- P0 blocker rules before role-local rules
- checker / MCP-validated paths instead of custom fallback bootstraps

### 3. Implementation Execution

The Agent can produce actual project artifacts:

- Lua modules
- Unity scene wiring
- HUD and world-space UI placeholders
- runtime task-pack or validation outputs

### 4. Validation And Repair

The Agent can verify and improve results, not just generate them.

This includes:

- static rule checking
- Unity MCP readback
- root-cause classification
- reconciliation and follow-up task generation

## Operating Pipeline

The active pipeline is contract-first and artifact-driven:

```text
Requirement / GDD
-> Contract
-> Task Pack
-> Agent Execution
-> Validation
-> Reconciliation
-> Next Round
```

Every stage must leave reusable artifacts behind.

## Stage Model

### Stage 1: Intake

Primary roles:

- `game-designer`
- `architect`

Outputs:

- feature goal summary
- first-round scope
- non-goals
- minimal playable or verifiable slice

### Stage 2: Contract Build

Primary role:

- `architect`

Outputs:

- Lua-Unity contract
- scene object list
- module list
- naming and validation expectations

### Stage 3: Task Pack Build

Primary roles:

- `architect`
- `orchestrator`
- `producer` when flagship scope control matters

Outputs:

- dispatchable tasks
- dependencies
- handoff order
- `must_follow_rules`
- validation expectations

### Stage 4: Execution

Primary roles:

- `lua-programmer`
- `unity-configurer`
- `ui-art`
- `technical-artist`

Outputs:

- Lua files
- Unity scene changes
- UI or placeholder assets
- delivery notes

### Stage 5: Validation

Primary roles:

- `review-checker`
- `qa-tester`
- `unity-inspector` when readback is needed

Outputs:

- validation report
- violated rules
- root-cause judgment
- QA findings

### Stage 6: Reconciliation

Primary roles:

- `orchestrator`
- `producer`
- `architect`

Outputs:

- updated task priorities
- next-round follow-up tasks
- contract or rule feedback when needed

## Role Expectations

| Role | Core Expectation |
|------|------|
| `producer` | controls scope, blockers, risk, and handoff rhythm |
| `game-designer` | turns feature intent into executable gameplay boundaries |
| `architect` | freezes names, boundaries, contracts, and change propagation |
| `lua-programmer` | implements Lua logic within framework and rule constraints |
| `unity-configurer` | performs scene, object, and script binding work that MCP can verify |
| `ui-art` | makes HUD and world-space information readable without inventing new system rules |
| `technical-artist` | supplies placeholder assets and feedback without breaking the contract |
| `review-checker` | identifies deviations, violated rules, and root-cause level |
| `qa-tester` | tests the player path, not just single points |
| `orchestrator` | advances the artifact chain and chooses the next role or gate |

## Current Sample Strategy

### Flagship Sample

`elemental-tycoon` is the main proof target.

It exists to validate:

- producer-driven scope control
- architect-driven cross-domain propagation
- real multi-role round execution
- validation plus QA plus reconciliation across rounds

### Smoke Test Sample

`coin-collection` is still important, but only as:

- platform smoke test
- Unity MCP smoke test
- checker and artifact-chain regression sample

## Rule Consumption Model

Agents should not read all rules every time.

The active rule model is:

1. `P0 blocker rules`
2. `role rule packs`
3. `feature-local contracts`
4. `checker-consumable rule catalog`

This keeps the system scalable as rule count grows.

## Completion Standard

The system can claim “game development capability” only when all of the following are true:

1. it can turn GDD into contract
2. it can turn contract into task pack
3. it can produce real Lua or Unity artifacts
4. it can validate against platform and contract rules
5. it can use validation output to drive the next round
6. it can do this on the flagship sample across multiple rounds

## Relationship To Other Docs

- active rules: [douyin-vworld-knowledge-architecture.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-knowledge-architecture.md)
- generation-time guardrails: [douyin-vworld-codegen-playbook.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-codegen-playbook.md)
- orchestrator role: [orchestrator-role-definition.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-role-definition.md)
- stable patterns: [douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)

## Change Log

| Date | Change | By |
|------|------|------|
| `2026-04-02` | `merged capability model and pipeline into a single active core system model` | `Codex` |

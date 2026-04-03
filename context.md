# Project Context

## Purpose

This file is the durable handoff context for this repository.

Use it when:

- a new thread needs to take over quickly
- model switching or remote compact fails
- the active session context is incomplete or stale

Read this file first, then jump into the linked source-of-truth docs and runtime artifacts.

## Project Mission

This repository is not just a game project.

It is a Codex-first AI development system for Douyin Virtual World games, with the goal of making Agents capable of:

- design
- architecture
- Lua implementation
- Unity configuration
- review
- debug
- QA
- orchestration and reconciliation

The current validation target is:

`Use one flagship sample with one-time master planning plus multi-module simulation rounds to verify a compact, rule-first multi-agent game studio workflow in Codex.`

## Current North Star

The flagship sample is now `elemental-tycoon`.

`coin-collection` still exists, but only as:

- platform compliance smoke test
- Unity MCP smoke test
- checker / artifact-chain regression sample

Current phase:

- `Master-plan replacement completed; shifted to one-time planning plus module-simulation execution`

Current objective:

- keep `elemental-tycoon` as the main validation object
- preserve first-pass compliance by pushing more rules into generation-time constraints and gates
- stop using round scope frames to redesign the master route
- run module-simulation rounds where each round covers one distinct development type and rule focus
- measure success by compliance hit rate and workflow stability, not total game content size

Priority order for decisions:

1. protect platform compliance
2. protect the flagship-sample studio loop
3. improve design-description depth
4. add AI asset generation assist

Primary references:

- [PLAN.md](/Users/_work/code/Claude-Code-Game-Studios/PLAN.md)
- [docs/current-phase-plan.md](/Users/_work/code/Claude-Code-Game-Studios/docs/current-phase-plan.md)
- [docs/system-development-roadmap.md](/Users/_work/code/Claude-Code-Game-Studios/docs/system-development-roadmap.md)
- [docs/near-production-prototype-plan-v2.md](/Users/_work/code/Claude-Code-Game-Studios/docs/near-production-prototype-plan-v2.md)
- [docs/phase4-plan-gap-analysis.md](/Users/_work/code/Claude-Code-Game-Studios/docs/phase4-plan-gap-analysis.md)

## Studio Model

The working model is a compact three-layer studio, adapted from the richer `main` branch rather than copied from it.

Core roles:

- `orchestrator`
- `producer`
- `game-designer`
- `architect`
- `lua-programmer`
- `unity-configurer`
- `ui-art`
- `technical-artist`
- `review-checker`
- `qa-tester`

High-level division:

- coordination: `orchestrator`, `producer`
- design and technical decisions: `game-designer`, `architect`
- execution and verification: remaining six roles

Key operating rule:

- `producer` controls scope, risks, blockers, and handoff rhythm
- `orchestrator` controls artifact progression, phase judgment, and next-role dispatch

Primary references:

- [docs/elemental-tycoon-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-orchestrator-runboard.md)
- [docs/main-branch-agent-studio-principles.md](/Users/_work/code/Claude-Code-Game-Studios/docs/main-branch-agent-studio-principles.md)
- [docs/orchestrator-role-definition.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-role-definition.md)

## Knowledge And Rule System

Official Douyin VWorld rules should not be treated as a flat handbook.

The repository now uses a four-layer knowledge architecture:

1. `P0 blocker rules`
2. `role-based rule packs`
3. `feature-local contracts`
4. `checker-consumable rule catalog`

This structure exists to reduce token load, improve compliance, and stop feature-specific lessons from polluting global rules.

Primary references:

- [docs/douyin-vworld-knowledge-architecture.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-knowledge-architecture.md)
- [docs/douyin-vworld-p0-rule-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-p0-rule-pack.md)
- [docs/douyin-vworld-role-rule-packs.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-role-rule-packs.md)
- [docs/douyin-vworld-rule-catalog.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-rule-catalog.md)
- [docs/douyin-vworld-knowledge-source-policy.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-knowledge-source-policy.md)

Important operating policy:

- when a new pitfall is discovered, do not immediately push it into global rules
- record it as candidate knowledge first
- verify it against official docs
- then promote it into the right layer only if it is reusable

## Official-Docs Lessons Already Learned

These points matter because earlier debugging revealed that "sounds reasonable" often still violates the official framework.

Key lessons:

- `Assets/GamePlay/index.lua` must follow the official framework entry style instead of custom bootstrap shortcuts
- package loading must follow the official Lua package structure and relative usage pattern expected by the framework
- IOC access should use the framework container and `GetSys` / `GetMol`, not custom fallback bootstraps
- `Register` scripts and lifecycle timing must match official expectations; do not pull them into `index.lua` manually
- Unity scene wiring matters as much as Lua code; `CustomScriptsPath`, framework prefab presence, and loader configuration can be the real root cause
- Agents must debug `GetSys nil` as a framework-initialization issue first, not as a business-logic issue first

Primary references:

- [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)
- [docs/sample-scene-douyin-init-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/sample-scene-douyin-init-checklist.md)
- [docs/unity-scene-config-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-scene-config-checklist.md)
- [docs/unity-configuration-standard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-configuration-standard.md)

## Coin Collection Status

`coin-collection` is no longer the flagship sample, but it is still important.

What it already proved:

- Agents can drive a full smoke-test workflow through Lua, Unity config, review, QA, validation, and reconciliation
- Unity MCP-based configuration and verification can work in the current environment
- several Douyin-framework pitfalls were found and converted into reusable rules and debug checklists

Why it still matters:

- it is the fastest regression sample for platform rules and checker alignment
- it remains the best place to verify `task-pack -> validation -> reconciliation` mechanics quickly

Primary references:

- [docs/coin-collection-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-artifact-index.md)
- [docs/coin-collection-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-lua-unity-contract.md)
- [docs/coin-collection-validation-report.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-validation-report.md)
- [output/agent-runs/coin-collection/round-04/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/coin-collection/round-04/status.json)

## Elemental Tycoon Status

`elemental-tycoon` is the flagship sample and the main system-level validation object.

Player-loop target for v1:

1. enter the world
2. finish onboarding
3. build the first elemental production building
4. receive production output
5. buy an upgrade or unlock another production object
6. unlock a second-layer economy or area
7. enter the first combat or challenge zone
8. receive battle rewards
9. feed rewards back into the economy
10. sustain the expand -> battle -> higher-output loop

Round status:

- `round-01`: completed
- `round-02`: completed
- `round-03`: completed
- `round-04`: completed
- `round-05`: completed
- `round-06`: completed
- `round-07`: completed
- `round-08`: completed
- `round-09`: completed
- `round-10`: completed
- `round-11`: completed
- `round-12`: in_progress

What the first 6 rounds achieved:

- `round-01`: built the flagship artifact chain and role loop
- `round-02`: made the first extractor -> HUD -> battle reward loop playable
- `round-03`: strengthened HUD / world-space feedback readability
- `round-04`: added the first real upgrade/growth node
- `round-05`: added passive economy ticks and Lv1/Lv2 production pacing
- `round-06`: connected `ET_RefineryPad_A` as the second economy node and promoted the prefab interaction-shell lessons into rules, docs, and checker coverage

What round-07 achieved:

- added `ET_ExpansionZone_A` as the first unlockable expansion slice
- proved the dual-node economy can pay for a spatial-growth sink
- enlarged the playable area and removed legacy coin scene objects from `SampleScene`
- closed with `validation = pass` and `reconciliation = advance`

What round-08 achieved:

- added `ET_BattleGate_Beta` as the first post-expansion challenge entry
- proved the expansion-unlocked area can host a second challenge reward loop
- fixed one real objective-orchestration bug by routing updates through total-state refresh instead of scattered event-local objective writes
- fixed expansion-area world-text rendering by compensating parent scale instead of relying on camera-facing rotation
- closed with `validation = pass` and `reconciliation = advance`

What round-09 achieved:

- added `ET_ExpansionZone_B`, `ET_CatalystPad_B`, and `ET_BattleGate_Gamma` as the first real frontier stage pack
- proved a full post-expansion stage pack can be implemented and validated in one round
- promoted spatial layout from an implementation afterthought into a required upstream artifact
- closed with `validation = pass` and `reconciliation = advance`

What round-10 achieved:

- added `ET_AttackUnlockPad_C`, `ET_AttackTrialZone_C`, and `ET_BattleGate_Delta` as the first player-attack stage pack
- proved the flagship sample can progress from trigger-only advancement to player-driven elemental attack input through the official `Throw` button
- closed the full `unlock attack -> trial -> challenge -> reward return` loop without introducing a new resource type or rewriting the combat stack
- closed with `validation = pass` and `reconciliation = advance`

What round-11 achieved:

- added `ET_ChargeCrystal_D`, `ET_OverdrivePad_D`, and `ET_BattleGate_Epsilon` as the next playable stage pack
- extended Lua state, objective routing, and scene wiring so player attack can drive a new economy node and then a new challenge
- found and closed one real runtime blocker in `ET_ChargeCrystal_D` scene placement
- completed runtime QA, validation, and reconciliation with `advance_round`

What round-12 has opened:

- defined `ET_CombatArena_F`, `ET_ElementalSentinel_F`, and `ET_BattleGate_Zeta` as the first real combat-entity stage pack
- added a dedicated `combat-experience-pack` so this round is framed by battle experience goals instead of only scene or code tasks
- extended the GDD and Lua / Unity contract with the round-12 combat prototype state machine and spatial band
- opened runtime artifacts and passed orchestration gates; current next action is `Dispatch et.r12.lua-implementation to lua-programmer`

Current stable gameplay baseline:

- first extractor activation works
- battle gate reward loop works
- extractor upgrade to `Lv2` works
- passive economy ticks work
- `ET_RefineryPad_A` now unlocks, becomes available, and can be activated as the second production node
- `ET_ExpansionZone_A` now becomes available after the dual-node baseline and unlocks for `40 currency / 20 primary element`
- `ET_BattleGate_Beta` now grants the post-expansion reward loop
- objective progression now reaches `目标：扩张区后的挑战已完成，等待下一轮内容`

Round-06 root-cause conclusion:

- the critical blocker was `prefab interaction shell mismatch`
- it was **not** a Lua business-logic problem
- it was **not** a size-only problem
- the exact single offending field was not isolated; the strongest validated conclusion is still at the interaction-shell level

Current process upgrade:

- do not default to single-object micro-slice rounds anymore
- next rounds should open as `playable stage packs`
- stable interaction shell, world prompt text, and objective refresh patterns should be reused as templates first

Round-09 opening point:

- round-09 is the first round that explicitly adopts the new `playable stage pack` granularity
- current in-scope pack:
  - `ET_ExpansionZone_B`
  - `ET_CatalystPad_B`
  - `ET_BattleGate_Gamma`
- scene layout is now treated as a contract, not ad-hoc placement:
  - the playable path expands along world `X`
  - `Plane` must include one future reserved band beyond the current frontier objects
  - current stage bands are frozen in the GDD + contract so later rounds do not pile objects onto the edge

Round-10 opening point:

- round-10 is a completed `player elemental attack stage pack`
- target pack:
  - `ET_AttackUnlockPad_C`
  - `ET_AttackTrialZone_C`
  - `ET_BattleGate_Delta`
- the design intent was to create the first clear `unlock attack -> trial -> challenge` rhythm, and that path is now stable

Primary speed-up references:

- [docs/flagship-speedup-package.md](/Users/_work/code/Claude-Code-Game-Studios/docs/flagship-speedup-package.md)
- [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)

Primary references:

- [design/gdd/elemental-tycoon.md](/Users/_work/code/Claude-Code-Game-Studios/design/gdd/elemental-tycoon.md)
- [docs/elemental-tycoon-lua-unity-contract.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-lua-unity-contract.md)
- [docs/elemental-tycoon-agent-task-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-agent-task-pack.md)
- [docs/elemental-tycoon-agent-dispatch-pack.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-agent-dispatch-pack.md)
- [docs/elemental-tycoon-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-artifact-index.md)
- [output/agent-runs/elemental-tycoon/round-01/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-01/status.json)
- [output/agent-runs/elemental-tycoon/round-08/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/status.json)
- [output/agent-runs/elemental-tycoon/round-08/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/run-log.md)
- [output/agent-runs/elemental-tycoon/round-08/qa-playtest-report.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/qa-playtest-report.md)
- [output/agent-runs/elemental-tycoon/round-08/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/validation-report.json)
- [output/agent-runs/elemental-tycoon/round-08/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/reconciliation.json)

## Threading And Handoff

Cross-thread continuation is expected in this repository because session compaction can fail.

Key rule:

- do not assume a new thread knows prior chat context

Use the repository handoff chain instead:

1. `context.md`
2. [docs/README.md](/Users/_work/code/Claude-Code-Game-Studios/docs/README.md)
3. [docs/thread-handoff.md](/Users/_work/code/Claude-Code-Game-Studios/docs/thread-handoff.md)
4. the active feature contract
5. the active round artifacts

Preferred working model:

- one coordinator thread controls phase, scope, and round state
- worker threads take bounded write scopes and must write results back into artifacts

## Artifact Chain

The repository now expects a stable artifact chain for feature work:

`GDD -> Contract -> Task Pack -> Execution -> Validation Report -> Reconciliation`

Required structured fields now include:

- `must_follow_rules`
- `validation.source_rules`
- `root_cause`
- `violated_rules`
- `source_root_cause_level`
- `root_cause_applied`

Why this matters:

- it makes review and reconciliation traceable
- it allows rule IDs to propagate across tasks, validation, and follow-up
- it reduces the chance of symptom-only fixes

Primary references:

- [docs/agent-task-pack-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/agent-task-pack-schema.md)
- [docs/validation-report-schema.md](/Users/_work/code/Claude-Code-Game-Studios/docs/validation-report-schema.md)
- [docs/review-checker-output-template.md](/Users/_work/code/Claude-Code-Game-Studios/docs/review-checker-output-template.md)
- [docs/orchestrator-reconciliation-flow.md](/Users/_work/code/Claude-Code-Game-Studios/docs/orchestrator-reconciliation-flow.md)

## Runtime State To Check First

If a new thread needs to resume work, check files in this order:

1. [context.md](/Users/_work/code/Claude-Code-Game-Studios/context.md)
2. [docs/README.md](/Users/_work/code/Claude-Code-Game-Studios/docs/README.md)
3. [docs/thread-handoff.md](/Users/_work/code/Claude-Code-Game-Studios/docs/thread-handoff.md)
4. [production/session-state/active.md](/Users/_work/code/Claude-Code-Game-Studios/production/session-state/active.md) if it exists
5. [docs/current-phase-plan.md](/Users/_work/code/Claude-Code-Game-Studios/docs/current-phase-plan.md)
6. [docs/elemental-tycoon-orchestrator-runboard.md](/Users/_work/code/Claude-Code-Game-Studios/docs/elemental-tycoon-orchestrator-runboard.md)
7. latest runtime `status.json` and `run-log.md` under `output/agent-runs/elemental-tycoon/`
8. the relevant contract or validation doc for the feature being resumed

If the task is about framework-init errors, read this next:

- [docs/getsys-nil-debug-checklist.md](/Users/_work/code/Claude-Code-Game-Studios/docs/getsys-nil-debug-checklist.md)

If the task is about smoke-test regression, read this next:

- [docs/coin-collection-artifact-index.md](/Users/_work/code/Claude-Code-Game-Studios/docs/coin-collection-artifact-index.md)

## Current Resume Point

If no newer session note overrides this file, resume from:

- `elemental-tycoon` module-simulation master plan rollout
- next concrete task: execute Stage A artifacts as single source of truth, then dispatch one delta module round with full execution/validation/QA/reconciliation outputs
- keep `coin-collection` available for smoke-test and checker regression only

## Auto-Generated Runtime Snapshot

<!-- AUTO-GENERATED:START -->
- Last auto-refresh: `2026-04-02 05:20:00 CST`
- Current branch: `codex-douyin-vworld-system`
- Latest commit: `644873b Adapt project for Douyin Virtual World development`
- Active session state: not present
- Working tree entries: `112`
- Runtime summary:
- `elemental-tycoon`: latest round `round-02`, status `completed`, next action: open round-03 for feedback polish and fuller loop playtest
  source: `output/agent-runs/elemental-tycoon/round-02/status.json`
- `coin-collection`: latest round `round-04`, status `completed`, next action: Review reconciliation output and start the next round
  source: `output/agent-runs/coin-collection/round-04/run-log.md`
<!-- AUTO-GENERATED:END -->

## Update Rules

Update this file whenever one of these changes:

- the flagship sample changes
- the current phase changes
- the next resume point changes
- a new official-rule pitfall is confirmed and affects multiple roles
- round status changes for `elemental-tycoon`
- the meaning of `coin-collection` changes

When updating, prefer:

- stable facts over chat-style narration
- links to source-of-truth docs over duplicating long details
- explicit dates only when they disambiguate real state changes
- keep the manual sections stable and let the auto-generated snapshot absorb fast-changing runtime data

## Last Reviewed

- `2026-04-02`: initialized for cross-thread recovery after repeated remote compact failures

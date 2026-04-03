# Thread Handoff Protocol

## Purpose

This document defines how to continue work safely when:

- session compaction fails
- model switching drops active context
- a second thread needs to take a bounded subtask
- multiple threads work on the same feature in parallel

The goal is not "more threads".

The goal is to reduce repeated diagnosis, prevent conflicting edits, and keep active work aligned to the current contract and round status.

## Default Rule

Prefer:

- one coordinator thread
- zero or more bounded worker threads
- file-based handoff

Do not rely on chat memory as the source of truth.

Treat repository artifacts as the source of truth.

## Roles By Thread

### Coordinator Thread

The coordinator thread owns:

- current round selection
- scope decisions
- blocker ownership
- next-role dispatch
- artifact-chain consistency
- final reconciliation

The coordinator thread should update:

- `context.md`
- active `status.json`
- active `run-log.md`
- validation / reconciliation decisions

The coordinator thread should not absorb all implementation by default.

### Worker Thread

A worker thread owns one bounded slice only, such as:

- Lua gameplay implementation
- Unity scene wiring
- UI or world-space feedback
- review / validation
- QA playtest and regression
- rules or checker updates

A worker thread must not redefine round scope or silently change the active contract.

## When To Open A New Thread

Open a new thread only if all of the following are true:

1. the task has a clear write scope
2. the output can be written back into artifacts
3. the task does not require constant round-level replanning

Good candidates:

- implement one Lua subsystem
- configure one Unity slice
- produce one validation report
- produce one QA regression report
- promote a verified pitfall into rules

Bad candidates:

- broad "continue the whole project"
- active scope negotiation
- mixed Lua + Unity + review changes in one pass
- any task that depends on unresolved design decisions

## Required Read Order For A New Thread

Every new thread should read these inputs in this order:

1. `context.md`
2. `docs/README.md`
3. active feature contract
4. active round `status.json`
5. active round `run-log.md`
6. the most recent validation or QA artifact for the same feature

If the task is a flagship-speed or template task, also read:

- `docs/flagship-speedup-package.md`
- `docs/douyin-vworld-stable-pattern-templates.md`

If the task is Unity-facing, also read:

- `docs/douyin-vworld-unity-mcp-p1-rule-pack.md`
- `docs/ai-game-developer-mcp-tool-notes.md`

If the task is review-facing, also read:

- `docs/douyin-vworld-rule-catalog.md`
- `docs/review-checker-output-template.md`

## Current Active Snapshot

As of `2026-04-03`:

- flagship feature: `elemental-tycoon`
- latest completed runtime round: `round-08`
- next round to open: `round-09`
- stable baseline:
  - extractor activation
  - battle reward loop
  - extractor upgrade
  - passive economy
  - second node `ET_RefineryPad_A` unlock + activation
  - expansion unlock `ET_ExpansionZone_A`
  - post-expansion challenge `ET_BattleGate_Beta`

- current workflow rule:
  - do not default to single-object micro-slice rounds
  - open the next round as a `playable stage pack` unless the task is a blocker fix or a single-variable experiment

Use these runtime artifacts first:

- [output/agent-runs/elemental-tycoon/round-08/status.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/status.json)
- [output/agent-runs/elemental-tycoon/round-08/run-log.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/run-log.md)
- [output/agent-runs/elemental-tycoon/round-08/validation-report.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/validation-report.json)
- [output/agent-runs/elemental-tycoon/round-08/reconciliation.json](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-08/reconciliation.json)

If the thread touches interactive prefab behavior, also read:

- [docs/douyin-vworld-interaction-shell-debug-knowledge.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-interaction-shell-debug-knowledge.md)
- [docs/unity-debug-versioning-protocol.md](/Users/_work/code/Claude-Code-Game-Studios/docs/unity-debug-versioning-protocol.md)
- [output/agent-runs/elemental-tycoon/round-06/snapshots/et.r06.refinery-shell-compare.01-before.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-06/snapshots/et.r06.refinery-shell-compare.01-before.md)
- [output/agent-runs/elemental-tycoon/round-06/snapshots/et.r06.refinery-shell-compare.01-after.md](/Users/_work/code/Claude-Code-Game-Studios/output/agent-runs/elemental-tycoon/round-06/snapshots/et.r06.refinery-shell-compare.01-after.md)
- [docs/douyin-vworld-stable-pattern-templates.md](/Users/_work/code/Claude-Code-Game-Studios/docs/douyin-vworld-stable-pattern-templates.md)

## Required Handoff Payload

Before another thread starts, the coordinator should provide a minimal handoff with these fields:

- `goal`
- `current round`
- `task scope`
- `must read`
- `must not change`
- `expected output`
- `writeback targets`
- `known blockers`

Use this template:

```md
# Thread Handoff

- Goal:
- Feature:
- Round:
- Task scope:
- Must read:
  - /absolute/path/one
  - /absolute/path/two
- Must not change:
  - /absolute/path/or/scope
- Known blockers:
- Expected output:
- Writeback targets:
  - /absolute/path/target-one
  - /absolute/path/target-two
```

## Write Scope Rules

Each active thread should own one write surface at a time.

Examples:

- Lua thread: `/Users/_work/unity_workspace/TEST-Codex-01/Assets/GamePlay/Scripts/System/**`
- Unity thread: scene objects, prefab wiring, component configuration
- review thread: `output/agent-runs/<feature>/<round>/validation-report.json`
- QA thread: `output/agent-runs/<feature>/<round>/qa-playtest-report.md`
- coordinator thread: `context.md`, `status.json`, `run-log.md`, `reconciliation.json`

Avoid concurrent edits to:

- the same Lua file
- the same scene wiring target
- the same `status.json`
- the same validation or reconciliation artifact

If two threads need the same write target, merge them back through the coordinator first.

## Mandatory Writeback

Every worker thread must write results back into repository artifacts before handoff is considered complete.

Minimum writeback set:

- one delivery note, validation note, or QA note
- the active round `run-log.md` if runtime-relevant facts changed
- the active round `status.json` if task status changed

Optional but preferred:

- rule updates when a pitfall is verified and reusable
- checker updates when a repeated failure mode can be gated earlier

## Round Completion Rule

A round is not complete because the runtime "looks fixed".

A round is complete only when:

1. the intended player path works
2. the corresponding validation artifact is updated
3. the reconciliation decision is updated
4. the round `status.json` reflects the new state

## Conflict Resolution

If artifacts disagree, resolve in this order:

1. runtime evidence
2. current feature contract
3. current round `status.json`
4. current round `run-log.md`
5. historical docs

Do not preserve stale planning text over newer runtime evidence.

## Current Practical Recommendation

For this repository, the default pattern should be:

1. coordinator thread drives `orchestrator` + `producer`
2. one worker thread handles Lua or Unity implementation
3. one worker thread handles review or QA when needed
4. all results write back to the same round artifact folder

This gives most of the gain from parallel work without making the project state incoherent.

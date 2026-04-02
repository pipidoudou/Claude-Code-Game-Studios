# Snapshot: et.r06.refinery-shell-compare.01-before

- feature: `elemental-tycoon`
- round: `round-06`
- target: `ET_RefineryPad_A`
- log_file:
  - `/Users/tiger/Downloads/ProximaLog_2026-04-03_03-13-04.log`

## intent

- compare failed refinery shell against the later stable shell
- preserve the last clearly known failed prefab-shell facts

## prefab

- path: `/Users/_work/unity_workspace/TEST-Codex-01/Assets/GamePlay/Prefabs/ElementalTycoon/ET_RefineryPad_A.prefab`
- scene object path:
  - `ET_BuildPads/ET_RefineryPad_A`

## known failed-shell facts

- root localScale:
  - `(1.2, 0.7, 1.2)`
- root component order:
  - `Transform -> MeshFilter -> BoxCollider -> MeshRenderer -> DouyinNetworkGuid -> DouyinScript -> Rigidbody`
- root collider:
  - `BoxCollider`
  - `isTrigger = true`
  - previously observed world bounds:
    - `(1.68, 0.98, 1.68)`
- child `SolidCollider`:
  - `BoxCollider`
  - `isTrigger = false`
  - observed world bounds:
    - `(1.20, 0.70, 1.20)`

## failed runtime symptom

- `BuildPadSystem` could emit `state=available`
- `RefineryPadView` could run `apply_visual`
- but no `OnPlayerTriggerEnter / OnActorTriggerEnter` reached the refinery view

## conclusion

- size alone was not sufficient to recover the trigger chain
- the failed version should be treated as a prefab-shell configuration problem, not a Lua business-logic problem

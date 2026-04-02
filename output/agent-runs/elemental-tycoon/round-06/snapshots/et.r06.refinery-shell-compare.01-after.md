# Snapshot: et.r06.refinery-shell-compare.01-after

- feature: `elemental-tycoon`
- round: `round-06`
- target: `ET_RefineryPad_A`
- log_file:
  - `/Users/tiger/Downloads/ProximaLog_2026-04-03_03-46-30.log`

## intent

- preserve the stable refinery shell that restored activation

## prefab

- path: `/Users/_work/unity_workspace/TEST-Codex-01/Assets/GamePlay/Prefabs/ElementalTycoon/ET_RefineryPad_A.prefab`
- scene object path:
  - `ET_BuildPads/ET_RefineryPad_A`

## stable-shell facts

- root localScale:
  - `(1.2, 0.7, 1.2)`
- root component order:
  - `Transform -> MeshFilter -> MeshRenderer -> DouyinNetworkGuid -> DouyinScript -> Rigidbody -> BoxCollider`
- root collider:
  - `BoxCollider`
  - `isTrigger = true`
  - observed world bounds:
    - `(1.32, 0.77, 1.32)`
- child `SolidCollider`:
  - `BoxCollider`
  - `isTrigger = false`
  - observed world bounds:
    - `(1.20, 0.70, 1.20)`

## stable runtime symptom

- refinery reaches `available`
- player contact now reaches the refinery view
- live playtest confirms refinery can be activated normally

## conclusion

- the smaller final size is valid
- recovery came from the repaired interaction shell, not from enlarging the object

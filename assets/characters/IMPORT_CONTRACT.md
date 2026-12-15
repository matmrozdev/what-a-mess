# Authored character import contract

This contract defines how the four authored character silhouettes can replace the current procedural player visual without changing gameplay, networking, or class rules.

## Source mapping

| Species ID | Source | Required fallback |
|---|---|---|
| `fox` | `fox.svg` | procedural `AnimalVisual` fox |
| `boar` | `boar.svg` | procedural `AnimalVisual` boar |
| `deer` | `deer.svg` | procedural `AnimalVisual` deer |
| `badger` | `badger.svg` | procedural `AnimalVisual` badger |

The SVGs are authored reference silhouettes, not imported animated models. A future `.glb` or scene replacement must keep the same species IDs and must not make an unknown ID fatal.

## Runtime contract

- Keep the shared player root and capsule hitbox dimensions unchanged; authored art must fit the existing player footprint.
- Preserve the shared rig-part names used by `AnimalVisual`: `body`, `head`, `ear_left`, `ear_right`, `leg_front_left`, `leg_front_right`, `leg_back_left`, `leg_back_right`, and `tail`.
- Provide the shared states `idle`, `walk`, `attack`, `hurt`, `downed`, and `dead`. Missing authored clips must resolve to the procedural state fallback.
- Species and cosmetic color are presentation data. Class selection remains independent and continues to select weapon/skill presentation.
- Do not add clothing or equipment geometry to the base species asset. Equipment is an optional presentation layer attached after the base visual is loaded.
- Keep the current procedural visual active until import, animation coverage, hitbox alignment, and browser presentation are verified.

## Import and approval gate

1. Import the source as a texture/reference only, or replace it with an approved `.glb` scene that satisfies the runtime contract.
2. Record dimensions, source/license, approval state, and runtime path in `docs/ASSET_REGISTRY.md`.
3. Run the character visual contract tests and the client presentation smoke.
4. If any import or animation check fails, retain the procedural fallback and report the missing state; never block player creation.

Current status: `MVP_APPROVED_PENDING_ART_REVIEW`. No authored source is runtime-authoritative yet.

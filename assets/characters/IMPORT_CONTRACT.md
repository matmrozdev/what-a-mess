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

## Recommended next-generation pipeline

The current client is a 3D `Node3D` scene with a top-down `Camera3D`, so the preferred production route is a rigged, low-poly `.glb` per compatible character family. A 3D model rotates with movement and aim direction and therefore does not need a separate PNG for every angle. A 2D `AnimatedSprite2D`/SpriteFrames implementation is a deliberate fallback only; it must use one documented 4- or 8-direction sheet contract and complete state coverage. Do not mix per-character 2D and 3D conventions without an explicit adapter and registry entry.

Production imports must preserve the shared root, scale, socket names, animation names, collision footprint, and procedural fallback described above. Detailed quality, weapon modularity, deterministic item appearance, VFX, showcase review, and performance budgets are tracked in `docs/ASSET_TASKS.md` and claimed in `docs/AGENT_TASK_BOARD.md`.

## Explicit `.glb` export and Godot import preset

The production source may be Blender or an equivalent DCC, but the committed runtime interchange format is `.glb` with embedded animation clips and no machine-local texture paths.

| Contract field | Required value |
|---|---|
| Coordinate system | Godot Y-up; +X right, +Y up, +Z forward; apply transforms before export |
| Scene root | `CharacterRoot` (`Node3D`), with the visual origin at the feet/floor contact and no gameplay collision child |
| World scale | 1 Blender unit = 1 Godot metre; shared visual height target is 1.8 m and must fit the existing capsule |
| Forward axis | Model faces +Z in the source; the runtime adapter owns movement/aim rotation |
| Skeleton | `AnimalRig` with stable bones for `body`, `head`, `ear_left`, `ear_right`, four legs, and `tail`; optional species bones may be added without renaming required bones |
| Equipment sockets | `SocketHandPrimary`, `SocketHandSecondary`, `SocketBack`, `SocketHead`, `SocketBody`; sockets are presentation-only and never alter collision |
| Materials | Maximum 4 material slots per species; matte PBR, shared palette, no embedded external media or per-frame material swaps |
| Textures | Prefer vertex colors or shared atlases; if textures are required, use power-of-two PNG/WebP sources at or below 1024 px and record them in the registry |
| Animation clips | Exact names `idle`, `walk`, `attack`, `hurt`, `downed`, `dead`; `idle`/`walk` loop, action clips do not loop; 24–30 FPS, trimmed tracks, no baked root translation |
| Godot import | Import meshes, skins, materials, and animations; preserve names, disable root-motion extraction, and reject missing animation tracks rather than silently renaming them |

Before approval, import one sample into the real `Node3D` arena scene, verify floor contact and 1.8 m scale, play all six clips in cardinal and diagonal facing, and record the result in `docs/ASSET_REGISTRY.md`. A failed import keeps the procedural `AnimalVisual` path active.

## Deliberate 2D fallback

`AnimatedSprite2D` is allowed only when a source cannot meet the 3D contract. The fallback must use one complete SpriteFrames atlas with either 4 directions (`south`, `west`, `east`, `north`) or 8 directions (adding `south_west`, `south_east`, `north_west`, `north_east`). Each direction has rows for the same six states and a consistent feet pivot. The adapter must be marked `presentation_mode = "2d_fallback"` in the registry; a character must not mix a partial 2D sheet with a 3D animation controller. Missing frames resolve to the procedural visual and are reported by import QA.

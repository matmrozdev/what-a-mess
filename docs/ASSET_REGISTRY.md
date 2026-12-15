# Asset registry

## `assets/concepts/visual-direction-v0.1.png`

- Type: visual-direction concept sheet; not a runtime asset yet.
- Content: original bipedal animal hero with a sword and original animal enemy, with small top-down readability views.
- Tool: built-in Codex/OpenAI image-generation tool.
- Generation date: 2026-12-15.
- Source: generated for this project, without reference images or imported external elements.
- License/status: generated for this project; current tool terms and similarity review must be confirmed before commercial use or publication. Status: `CONCEPT_REVIEW`.
- Intended use: approve color direction, silhouettes, and readability; do not use as a final 3D model or in-game sprite yet.
- Prompt: “Original visual direction sheet for a browser desktop 3D cooperative arena roguelite; exactly two original bipedal animal characters, friendly teal-and-gold player hero with simple sword and warm red-orange enemy, stylized low-poly 3D, readable top-down camera, no logos, text, watermark, gore or copyrighted character resemblance.”

## Rules for future assets

- Every asset gets a record containing tool, date, source, license/status, and intended use.
- Concepts are not automatically approved as production assets.
- Final 3D models and animations require a separate preparation process and Godot runtime verification.

## `assets/concepts/character-roster-v0.2.png`

- Type: selectable-player roster concept sheet; not a runtime model.
- Content: fox, wild boar, deer, and badger as unclothed, shared-proportion forest avatars.
- Tool: built-in Codex/OpenAI image-generation tool.
- Generation date: 2026-12-15.
- Source: generated for this project using the previous visual-direction concept as a style reference.
- License/status: generated for this project; current tool terms and similarity review must be confirmed before commercial use or publication. Status: `CONCEPT_REVIEW`.
- Intended use: guide the procedural Godot models and future `.glb` replacements; not loaded by the game.

## Runtime model implementation

- `client/features/characters/animal_visual.gd` is the current MVP runtime model. It builds low-poly meshes procedurally in Godot so each species can be spawned without external model files.
- Supported selectable species: `fox`, `boar`, `deer`, `badger`.
- Supported shared animations: `idle`, `walk`, `attack`, `hurt`, `downed`, `dead`.
- Classes remain independent of species: `fighter`, `ranger`, and `mage` select the weapon silhouette and attack presentation.
- All species use the existing shared capsule hitbox and common rig-part names. Replacing the procedural implementation with per-species `.glb` files should preserve those contracts.
- `assets/characters/IMPORT_CONTRACT.md` defines the species mapping, shared rig/state requirements, optional equipment boundary, approval gate, and non-fatal procedural fallback for future authored imports.

## Runtime combat visuals

- `client/features/combat/combat_visual.gd` builds the current MVP weapon and skill visuals procedurally; these are runtime assets, not concept art.
- Weapon families currently represented: `sword` and `staff`.
- Skill visuals currently represented: `slash`, `spin`, `thrust`, `cleave`, `volley`, `fire_bolt`, `ice_bolt`, `nova`, and `arcane_burst`.
- Effects are intentionally short, readable, and independent of the animal species. Server combat rules remain authoritative and are not changed by these presentation assets.
- Future `.glb` weapons, particle scenes, and VFX can replace these nodes while keeping the same skill IDs.

## Runtime enemy presentation

- `client/features/enemies/enemy_view.gd` is the current client-only enemy view for catalog families and variants.
- The view supports spawn configuration, state snapshots, hit flash/recoil, death fade/shrink, and delayed despawn removal.
- It consumes the existing `enemy_spawn`, `enemy_state`, and `enemy_despawn` message shapes without owning simulation, HP, AI, or rewards.

## Runtime forest presentation

- `client/features/forest/forest_visual.gd` builds the MVP forest slice procedurally: ground cover, cross paths, trees, bushes, a cabin, and destructible fence segments.
- Fence segments use `shared/features/world/forest_rules.gd` for deterministic HP and destruction state; collision is disabled when a segment is destroyed.
- These are presentation/runtime placeholders, not approved final art assets. Future authored environment assets must preserve the fence segment interaction contract.

## Runtime forest environment

- `client/features/forest/forest_visual.gd` now builds the MVP forest environment procedurally: ground cover, cross-shaped forest paths, trees, bushes, a small cabin, and six cabin-fence segments.
- `shared/features/world/forest_rules.gd` defines deterministic fence segment validation, HP damage, destruction, and reset data for future server-authoritative prop messages.
- Fence visuals and collisions are removed locally when a segment reaches zero HP; networked destruction state and persistence remain outside this task.

## Registry audit — 2026-12-15

The current repository asset inventory is complete and classified as follows:

| Path | Classification | Source/license/status | Runtime reference or fallback |
|---|---|---|---|
| `assets/concepts/visual-direction-v0.1.png` | Generated visual-direction concept, 1774×887 PNG | Built-in Codex/OpenAI image-generation tool; `CONCEPT_REVIEW` | No runtime reference; direction only |
| `assets/concepts/character-roster-v0.2.png` | Generated player-roster concept, 1774×887 PNG | Built-in Codex/OpenAI image-generation tool; `CONCEPT_REVIEW` | No runtime reference; procedural character fallback remains authoritative |
| `assets/weapons/sword.svg`, `assets/weapons/staff.svg` | Authored weapon silhouettes, SVG | In-repository project-authored; `MVP_APPROVED_PENDING_ART_REVIEW` | Referenced by `combat_asset_registry.gd`, with procedural fallback |
| `assets/effects/melee_arc.svg`, `assets/effects/projectile.svg`, `assets/effects/burst.svg` | Authored combat effect symbols, SVG | In-repository project-authored; `MVP_APPROVED_PENDING_ART_REVIEW` | Referenced by current skill IDs, with procedural fallback |

The `.import` files beside generated concept PNGs are Godot import metadata, not independently authored assets; they remain generated project state and are intentionally not listed as source media. No unlicensed or scraped files were found in the tracked `assets/` inventory.

Missing authored runtime groups are intentionally left to their focused queue rows: player characters (`T13-CHARACTER-ASSETS`), enemies (`T13-ENEMY-ASSETS`), forest environment (`T13-FOREST-ASSETS`), and optional VFX/audio slots (`T13-VFX-AUDIO-PLACEHOLDERS`). The current procedural implementations are documented fallbacks and were not modified by this audit.


## Art review — 2026-12-15

The review follows [`docs/ASSET_POLICY.md`](ASSET_POLICY.md). The decision is about source retention and provenance, not runtime replacement; existing procedural fallbacks remain active.

| Asset group | Review decision | Evidence and follow-up |
|---|---|---|
| `assets/characters/*.svg` | `APPROVED_SOURCE` | Project-authored SVGs have bounded `128×192` viewBoxes and no external media. Preserve the shared species/animation contract in `assets/characters/IMPORT_CONTRACT.md`; Godot import, animation coverage, hitbox alignment, and browser presentation remain required before runtime replacement. |
| `assets/enemies/*.svg` | `APPROVED_SOURCE` | Project-authored `128×128` family silhouettes cover mushroom, wolf, goblin, and slime. Keep normal/elite/boss variant presentation and procedural `EnemyView` fallback until import and top-down readability are verified. |
| `assets/environment/*.svg` | `APPROVED_SOURCE` | Project-authored bounded SVG sources cover ground, tree, bush, rock, fence, and shrine/portal. Keep procedural forest visuals and rule-owned fence collision; verify destruction readability and event-marker visibility before replacement. |
| `assets/weapons/*.svg`, `assets/effects/*.svg` | `APPROVED_SOURCE` | Project-authored bounded SVG silhouettes/symbols match the registered weapon and skill families. Keep procedural combat visuals until texture/material import and presentation smoke verification pass. |
| `assets/concepts/*.png` | `REVIEW_NEEDED` | Generated concept sheets are readable direction references, not runtime assets. Confirm tool terms, similarity, publication rights, and final model suitability before commercial publication or deriving final runtime media. |
| `*.import` metadata | `FALLBACK_ONLY` | Generated Godot import metadata is not authored media or independent provenance. It must not be approved separately; source review and runtime fallback rules apply to the corresponding source file. |

No source was deleted, relicensed, or made runtime-authoritative by this review.

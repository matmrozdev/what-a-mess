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

# MVP asset task queue

This document expands the asset rows in `docs/AGENT_TASK_BOARD.md`. Each task is independent and may be claimed by one agent. Before starting, claim the matching board row and inspect `ASSET_POLICY.md`, `THIRD_PARTY.md`, and the current working tree.

## Shared rules

- Player and enemy assets are not complete when only a static silhouette exists: every playable visual needs readable idle, directional facing, walking, and attack/action states. Movement rotates the visual from actual movement direction, while idle preserves the last facing.

- Do not delete, overwrite, reformat, or relocate another agent's files.
- Keep authored assets separate from generated exports and temporary source files.
- Record source, license, author, format, dimensions, and import notes in the asset manifest.
- Preserve the shared animation and presentation contracts; do not change server authority, combat balance, network payloads, AI, or world rules.
- Use placeholders only when clearly marked and documented. Never commit unlicensed or scraped copyrighted material.
- Add or update a focused presentation smoke test when runtime references change.
- Update `docs/TASK_STATUS.md` and the English `releases.md`; create one focused commit and report the commit hash on the board.
- The current runtime is a 3D `Node3D`/`Camera3D` scene. Prefer authored low-poly 3D `.glb` assets with a rig and animation clips; do not create a separate PNG for every angle unless the asset is explicitly assigned to the 2D fallback lane.
- “Generative appearance” means deterministic assembly from approved meshes, materials, wear masks, ornaments, and VFX selected by an item descriptor/seed. Do not generate or download images at runtime, and do not let visual rarity alter authoritative stats.
- Every visual task must include a quality review at the actual top-down gameplay camera, a four-player browser performance check, and a fallback path for missing or rejected art.

## T13-ASSET-REGISTRY

Audit `assets/` and create or update the asset manifest. Inventory existing authored, procedural, generated, and placeholder files; record license/source/format/import metadata; identify missing runtime references; and document any deliberate fallback. This task must not create new art or modify gameplay code.

Acceptance: every existing asset is classified, no asset is deleted, missing references are listed with an owner task, and the manifest is readable by future agents.

## T13-CHARACTER-ASSETS

Create an MVP roster of four readable desktop-scale player character assets matching the existing animal/class direction. Provide idle, walk, attack, hurt, downed, and dead states where the chosen format supports animation; otherwise document the fallback and preserve the shared animation names. Include source/license metadata and only touch client visual resource references needed to load the assets.

Acceptance: all four characters can be selected or previewed without changing creator validation, network payloads, or server rules; the character presentation smoke test passes.

## T13-ENEMY-ASSETS

Create authored visuals for mushroom, wolf, goblin, and slime enemy families, with readable normal/elite/boss scale or accent differences. Preserve the existing family/variant identifiers, health bar, threat ring, death fade, and enemy protocol. Do not edit AI, HP, damage, spawning, or combat rules.

Acceptance: each family and required variant has a visual resource, the client can load it through the current identifiers, and the enemy presentation smoke test passes.

## T13-WEAPON-ASSETS

Create sword and staff silhouettes plus lightweight hit/cast effects for the current weapon and skill IDs. Keep this presentation-only: no damage, cooldown, payload, or skill-rule edits. Document texture/material dimensions and import settings.

Acceptance: weapon and effect visuals load for the current IDs, missing assets fall back safely, and no server/shared combat files are changed.

## T13-FOREST-ASSETS

Create a cohesive forest pack covering ground, trees, rocks, fences, shrine/portal props, and any required visual collision/readability notes. Integrate only with the existing forest presentation layer; preserve authoritative map bounds and destructible-fence rules.

Acceptance: the forest scene remains playable, props are readable at the desktop camera distance, and existing world tests and presentation smoke pass.

## T13-VFX-AUDIO-PLACEHOLDERS

Define lightweight MVP slots for attack, hit, death, revive, loot, event, and forest ambience VFX/audio. Use approved assets or clearly marked placeholders only. Record source/license, format, import settings, fallback behavior, and whether the slot is optional when no runtime asset exists.

Acceptance: no generated build output or unlicensed media is committed; missing optional assets do not break scene loading; the manifest and asset policy remain consistent.

## Detailed next-generation asset quality tasks

These tasks address the gap between the current simple MVP silhouettes and the approved concept-art direction. They extend the existing T13/V12-V14 work; they do not replace completed task IDs or create a second backlog. Claim the matching row in `docs/AGENT_TASK_BOARD.md` before editing assets.

## T13-ART-DIRECTION-QUALITY

Turn the concept sheets and `docs/VISUAL_DIRECTION.md` into a measurable production art brief. Define silhouette rules, proportion targets, camera readability, material language, palette roles, lighting direction, edge/detail density, and a “too childish / too noisy / too realistic” review checklist. Include small gameplay-camera thumbnails for player, enemy, sword, staff, common rusty item, rare item, and boss. The brief must distinguish direction reference from approved runtime art and must not silently approve the current concept PNGs as final assets.

Acceptance: an agent can review a new asset without subjective guesswork; the brief defines the minimum readable detail at the actual camera, the allowed palette/material families, and rejection reasons. No gameplay, protocol, hitbox, or server files change.

Review fixture contract:

- Record one consistent gameplay-camera thumbnail set for local player, ally, normal enemy, elite/boss enemy, sword, staff, common rusty item, rare item, and boss.
- Annotate each thumbnail with stable ID, role/faction, approximate screen height at 1280×720, dominant palette tokens, material family, state/action cue, source/license, and fallback path.
- Review each subject with the color layer disabled and at 50% thumbnail scale; the role, silhouette, state/action cue, and ground contact must remain identifiable.
- Reject a candidate for any of: childlike proportions, noisy detail, muddy silhouette/background separation, color-only state communication, inconsistent lighting, missing metadata/fallback, or runtime geometry that exceeds the approved performance budget.
- Keep the fixture as review evidence only. Do not load concept PNGs or review thumbnails into the playable scene.

### Review fixture matrix

Use these stable review IDs and approximate screen-height targets at the 1280x720 gameplay camera. The ranges are presentation targets, not collision or gameplay dimensions.

| Review ID | Subject / role | Approx. screen height | Dominant palette tokens | Material family | Required state/action cue | Fallback path |
|---|---|---:|---|---|---|---|
| `review.player.local` | Local player / friendly | 72–96 px | `sky`, `forest-mid`, `paper` | matte painted fur + cloth | bright identity outline and ground shadow | procedural animal visual |
| `review.player.ally` | Ally / friendly | 72–96 px | `sky`, `forest-mid`, `muted` | matte painted fur + cloth | thinner ally outline and name marker | procedural remote-player visual |
| `review.enemy.normal` | Normal enemy / hostile | 56–84 px | `ember`, `forest-deep`, `muted` | matte organic or painted low-poly | threat ring and readable attack pose | procedural enemy family visual |
| `review.enemy.elite` | Elite/boss enemy / hostile | 92–132 px | `ember`, `sun-gold`, `forest-deep` | matte low-poly with controlled accent | scale/silhouette change plus telegraph | normal enemy family with variant cue |
| `review.weapon.sword` | Sword / held item | 38–58 px | `paper`, `forest-deep`, `sun-gold` | matte metal + restrained edge highlight | held direction and slash arc | procedural sword visual |
| `review.weapon.staff` | Staff / held item | 52–76 px | `paper`, `sky`, `sun-gold` | matte wood/metal + restrained rune | held direction and cast glow | procedural staff visual |
| `review.item.common-rusty` | Common rusty pickup | 24–36 px | `muted`, `ember`, `forest-deep` | worn matte metal | chipped silhouette plus common symbol | base item silhouette |
| `review.item.rare` | Rare pickup | 24–36 px | `sky`, `sun-gold`, `paper` | inlaid matte metal/stone | rarity frame/symbol and restrained glint | base item silhouette + rarity cues |
| `review.enemy.boss` | Boss / event threat | 120–168 px | `ember`, `sun-gold`, `forest-deep` | matte low-poly with one emissive accent | boss marker, HP bar, telegraph, action pose | giant enemy variant |

Review each row with the color layer disabled, at 50% thumbnail scale, and at both desktop resolutions. A row fails if its role, silhouette, state/action cue, or ground contact cannot be identified without reading a tooltip. The source/license and fallback fields must be copied into the asset registry before runtime approval.

## T13-MVP-ART-PACK-DELIVERY

Deliver the first usable art pack instead of adding more placeholder or specification-only assets. This is a coordination task over the focused character, enemy, weapon, environment, item-composer, HUD, inventory, and equipment tasks below. Claim it only when the focused rows are assigned or when you are explicitly taking ownership of the complete delivery.

The minimum pack must include:

- four detailed player characters with readable idle, walk, attack, hurt, downed, and dead states; movement must support arbitrary 3D directions and preserve the last facing while idle;
- four detailed enemy families with at least normal and one stronger/variant presentation, readable movement, attack, hurt, and death states, and no childlike placeholder silhouettes as the primary runtime presentation;
- a modular sword/staff foundation with common plain/rusty/broken, rare, epic, and mythic visual signals, plus safe fallback for missing parts;
- item ground/pickup visuals and inventory icons that visibly match the same item descriptor, condition, material, rarity, and skill language;
- a complete concept-aligned HUD, inventory, equipment, stats, reward, upgrade, and skill presentation using native Godot controls and authored UI assets where useful; legacy text-only inventory/equipment/HUD presentation must not remain the primary visible UI;
- a small set of authored or approved effects for pickup, equip, attack, hit, defeat, level-up, and rarity feedback without unbounded nodes or particles.

For every asset, record stable ID, source/author, license, format, dimensions, import settings, animation/state coverage, runtime owner, and fallback in `docs/ASSET_REGISTRY.md`. Prefer detailed `.glb` assets for the existing `Node3D` runtime; use the documented 2D route only when a complete 4/8-direction SpriteFrames set is supplied. Do not fetch art at runtime, change server-owned item identity/stats, or encode gameplay balance in visuals.

Acceptance:

- a clean checkout loads the pack without missing-resource errors and the playable arena uses the new assets rather than the old placeholder path;
- the item shown on the ground, in the inventory, in equipment, and in the character hand shares one deterministic descriptor and visual language;
- the HUD has a coherent forest-roguelite composition at 1280x720 and 1920x1080, with no overlapping legacy labels, readable icon/rarity/state cues, keyboard/mouse focus flow, and explicit empty/loading/rejected states;
- all required animation states are visible from the actual gameplay camera in cardinal and diagonal movement, and idle does not rotate the character toward enemies automatically;
- focused presentation smokes, the full Godot test runner, clean-import verification, and a four-player browser performance check pass; the 60 FPS target and no sustained sub-45 FPS gate remain mandatory;
- screenshots or a showcase capture are recorded for player, enemy, weapon, loot, inventory, equipment, HUD, and rarity variants, and rejected/temporary assets are marked as follow-up rather than silently shipped.

## T13-CHARACTER-3D-PIPELINE

Establish the authored character pipeline for the existing 3D runtime. Specify Blender or equivalent source format, export to Godot-compatible `.glb`, coordinate system, forward/up axes, root-node name, world scale, origin at the feet, material slots, texture resolution, maximum material count, and naming conventions. Define the Godot import preset for meshes, skins, animations, loop flags, FPS, trimming, and immutable tracks. Document the 2D `AnimatedSprite2D`/SpriteFrames route as a fallback only: it requires a deliberate 4- or 8-direction sheet contract and must not be mixed randomly with 3D characters.

Acceptance: one sample character imports into the current `Node3D` scene at the correct scale and orientation, plays all required clips, and falls back without breaking selection or spawning. The import contract and asset registry record source, license, dimensions, import settings, and approval state.

## T13-CHARACTER-RIG-DIRECTION

Define and implement the shared player rig/animation contract for fox, boar, deer, and badger. Use one compatible skeleton layout where possible, with species-specific proportions and optional bones for ears, tail, antlers, and carried equipment. Required clips are `idle`, `walk`, `attack`, `hurt`, `downed`, and `dead`; clips must be readable from the top-down camera and have consistent root motion policy. The character should rotate toward movement/aim direction in 3D so arbitrary movement directions work naturally; do not bake only one facing direction into a flat sprite. Document whether turn-in-place or additive hit reactions are supported.

Acceptance: the same runtime controller can drive all four species; movement in cardinal and diagonal directions rotates the model correctly; attack direction follows the authoritative aim/input direction; animation state names stay compatible with the current fallback. No client visual state is allowed to decide damage or movement.

## T13-CHARACTER-DETAIL-PASS

Replace the childlike placeholder silhouettes with four production-quality, stylized low-poly animal assets guided by the approved concept language. Preserve distinct fox muzzle/ears/tail, boar snout/tusks/shoulders, deer muzzle/ears/antlers, and badger face stripe/body mass. Add controlled facial planes, paws/feet, tail volume, layered fur masses, clean bevels, intentional color blocking, and readable material separation without tiny details that disappear at gameplay scale. Keep species base assets class-neutral; weapons, armor, and cosmetics must be separate layers.

Acceptance: each species is recognisable in a small gameplay-camera thumbnail, has a distinct silhouette and palette, fits the shared footprint, passes all six animation states, and has no visible clipping through the capsule or floor. Provide source files or reproducible authoring inputs and a registry entry; retain procedural fallback until browser QA passes.

## T13-CHARACTER-EQUIPMENT-LAYER

Create modular sockets/attachment points for hands, back, head, body, and optional cosmetic accents. A sword, staff, armor piece, or cosmetic must attach to a stable socket without duplicating a complete character model for every loadout. Define socket names, local transforms, scale limits, handedness, hide/show rules, and fallback behavior when an item has no compatible visual. Keep authoritative item IDs and equipment state unchanged.

Acceptance: at least sword and staff attach correctly to every species in idle, walk, and attack; no equipment causes visible transform explosions or changes the collision capsule; unknown item visuals use the safe base fallback.

## T13-WEAPON-MODULAR-LIBRARY

Build a higher-quality modular weapon library beginning with sword and staff and leaving extension points for axe, bow, and dagger. Each family needs a readable base silhouette, intentional bevels, grip/hand alignment, material slots, and variants for plain/common, worn/rusty, rare, epic, and mythic presentation. Keep gameplay collider, range, cooldown, and damage in code; the visual mesh must not encode balance. Provide approved part variants for blade/head, handle, guard, ornament, gem/rune, and glow socket.

Acceptance: the weapon reads at gameplay camera distance, aligns to both hand sockets, survives all required animation states, and can be swapped without scene duplication. Asset metadata records source/license, dimensions, material/texture budget, and fallback.

## T13-ITEM-VISUAL-COMPOSER

Implement the presentation-side deterministic item visual composition contract. Given an item descriptor containing seed, family, rarity, condition, material, ornament, and optional skill identity, select approved mesh/material/attachment/VFX parts. Common items may be rusty, chipped, plain, broken, or cracked; rare/epic/mythic items should gain controlled silhouette, material, ornament, rune, or restrained emissive differences. The same descriptor must always produce the same result on every client. Runtime composition must never call an image generator, fetch external art, or change authoritative stats.

Acceptance: fixtures cover at least common rusty sword, broken staff with no skill, rare sword with skill, epic staff, and mythic weapon; generated names, rarity cues, appearance, and missing-part fallback agree; identical seeds produce identical descriptors and different seeds stay within the approved palette/library.

## T13-SKILL-VFX-LIBRARY

Create a small, polished VFX library for slash, spin, thrust, cleave, volley, fire bolt, ice bolt, nova, and arcane burst. Use authored meshes/materials/particles or clearly licensed sources, with distinct shapes and color/material language per skill family. Effects must support cast, travel, impact, area telegraph, and expiry where applicable; they consume bounded nodes/particles and receive server-authoritative event data without implementing damage logic.

Acceptance: every current skill ID has a readable effect and safe fallback, effects are oriented from source to target/aim direction, rejected attacks do not show successful impact VFX, and the four-player browser smoke stays within the documented visual budget.

## T13-ENEMY-DETAIL-PASS

Upgrade mushroom, wolf, goblin, and slime visuals from simple silhouettes to a cohesive enemy family set. Define normal, elite, giant, jumping, archer, and boss readability through silhouette, scale, material, accent, and telegraph differences rather than random decoration. Add enough animation detail for idle, move, attack, hurt, and death while preserving family/variant IDs, HP bars, threat rings, state messages, and procedural fallback.

Acceptance: an observer can identify family, threat tier, and attack state at the gameplay camera; no visual asset changes AI, HP, spawn, reward, or protocol behavior; all variants load without missing-resource errors.

## T13-ENVIRONMENT-DETAIL-PASS

Polish the forest ground, trees, bushes, rocks, fences, cabin, shrine, and portal using a coherent material/lighting language from the art brief. Add layered silhouettes, controlled color variation, landmarks, and readable interaction accents while avoiding noisy repetition and collision ambiguity. Visual props must remain separate from authoritative bounds, destructible-fence state, event state, and navigation assumptions.

Acceptance: the arena has depth and landmarks at the gameplay camera, interactable/destructible objects remain obvious, four-player scenes remain readable, and missing authored props fall back to the existing procedural environment.

## T13-IMPORT-AND-ANIMATION-QA

Create a repeatable import and runtime verification checklist for every authored `.glb`, texture, material, particle scene, and optional 2D fallback. Check clean checkout import, scale/orientation, root and socket names, material paths, animation names/looping, missing textures, shadow settings, floor alignment, state transitions, and browser export. Record failures in the registry and retain fallback instead of blocking the game.

Acceptance: a fresh checkout can import and render the approved asset pack without local-only paths; focused presentation smoke and the full test runner pass; the checklist includes evidence at idle, walk, attack, hurt, downed, dead, all major movement directions, and a four-player load.

## T13-RUNTIME-ASSET-IMPORT-GATE

Turn the current asset registry into a real runtime gate. Test every referenced character, enemy, weapon, effect, UI icon, material, texture, animation, and optional fallback from a clean `.godot` cache and from the Web export. Detect missing files, stale paths, case-sensitive path errors, invalid imports, unsupported formats, missing animation names, bad scale/origin, broken sockets, and assets that exist in the registry but are never used by the live scene.

Acceptance: a clean checkout and fresh Web export load the playable arena without missing-resource errors; the gate lists the exact asset ID/path/state on failure; fallback presentation remains usable; no agent may mark an asset complete based only on a source file existing on disk.

## T13-ASSET-SHOWCASE-SCENE

Build an isolated visual review scene using the real gameplay camera and lighting. Show all four player species, enemy families/tiers, sword/staff variants, item conditions/rarities, skill VFX, and required animation states with labels for asset ID and source version. Keep this scene presentation-only and separate from the playable arena so artists can iterate without changing gameplay.

Acceptance: reviewers can compare assets side by side at gameplay scale, cycle states and directions, identify fallback/missing assets, and capture deterministic evidence. The showcase does not become a hidden second runtime registry.

## T13-ASSET-PERFORMANCE-BUDGET

Set and verify browser budgets for triangles, texture memory/resolution, material slots, draw calls, animation cost, particle count, shadow casters, and simultaneous four-player/enemy/effect load. Define when to use LOD, impostors, shared materials, atlases, pooling, or reduced VFX. Budgets must be documented per asset family and checked in the showcase/runtime smoke.

Acceptance: the approved pack remains responsive in the four-player browser scenario; no unbounded particle/node growth occurs; any asset over budget has an owner and an explicit optimization task rather than a silent exception.

## T13-2D-FALLBACK

Use this task only for assets that cannot meet the 3D pipeline. Define a consistent 2D SpriteFrames contract with either 4 or 8 directions, frame dimensions, pivot/origin, state rows, naming, filtering, and atlas import settings. A character using this route must have complete direction/state coverage and must be clearly marked so it is not mixed with a 3D controller accidentally.

Acceptance: the fallback renders correct movement direction and animation state through `AnimatedSprite2D`, has a safe placeholder for missing frames, and documents why 3D was rejected. It must not require a separate ad-hoc sprite convention per character.

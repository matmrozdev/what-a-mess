# MVP visual direction

This visual bible defines the desktop-first presentation language for the cooperative forest arena. It is a reference for UI, authored art, and client effects; it does not promote generated concept art to runtime content. Source retention and publication decisions follow [`ASSET_POLICY.md`](ASSET_POLICY.md).

## Experience target

The game should read as a warm, low-poly forest adventure with fast, legible combat. The camera is a slightly elevated top-down perspective at 1280×720 and 1920×1080 desktop layouts. Gameplay information wins over decoration: a player must identify their own avatar, an ally, a dangerous enemy, a downed state, a loot drop, and an event objective within one glance.

## Palette

Use the following semantic tokens rather than one-off colors:

| Token | Hex | Use |
|---|---|---|
| `forest-deep` | `#173C35` | dark world accents, panel chrome, danger-area grounding |
| `forest-mid` | `#2F6B4F` | foliage, safe environment accents |
| `forest-light` | `#8FBF72` | grass, path edges, positive environmental contrast |
| `sun-gold` | `#F2C14E` | objectives, selected states, rare rewards |
| `ember` | `#E76F51` | damage, hostile telegraphs, rejected actions |
| `sky` | `#56B4D3` | player/ally identity, information highlights |
| `ink` | `#17252A` | readable text and outlines |
| `paper` | `#F4F1DE` | primary text, light panels, readable labels |
| `muted` | `#A9B7B0` | secondary text and unavailable states |
| `shadow` | `#0B1718` | translucent overlay and silhouette separation |

Color must never be the only state cue. Pair it with a label, icon, outline, shape, or motion treatment.

## Silhouette and material language

- Players use friendly, rounded animal silhouettes with a distinct head/ears or horns and a clear separation between body, held weapon, and ground shadow.
- Allies use `sky` accents and a thin readable outline; the local player gets the strongest outline and a small identity marker.
- Enemies use compact, asymmetrical silhouettes and a warm accent. Normal, elite, and boss variants must change scale, outline/accent, or threat marker in addition to color.
- Downed and dead states use a low-profile silhouette, explicit state text/icon, and reduced motion. Never communicate defeat only by fading saturation.
- Forest props use simplified layered shapes: dark trunk/structure, mid-tone mass, and one light edge/highlight. Destructible fences retain a clearly readable intact-versus-destroyed shape.
- Materials are matte and low-detail. Reserve bright highlights for actionable objects, effects, and selected UI states.

## Typography and hierarchy

Use a compact sans-serif system fallback until an approved font asset is introduced. Text hierarchy is:

1. Critical state: short uppercase label or icon plus value, high contrast, 16–20 px at 1280×720.
2. Panel heading: 14–18 px, semibold, `paper` or `sun-gold`.
3. Primary value: 14–16 px, bold enough to scan during combat.
4. Supporting copy: 11–13 px, `muted`, never the only explanation of a critical state.

Keep labels short, use sentence case for normal copy, and reserve uppercase for state tags such as `DOWNED`, `READY`, and `FAILED`. Text must remain readable over the forest through a panel, shadow, or outline rather than a raw text overlay.

## UI and feedback treatment

- Panels use `shadow` at moderate opacity, a 1–2 px `forest-deep` border, 8 px corner radius, and consistent 8/12/16 px spacing.
- Critical HP, downed, reconnect, and defeat information sits in a stable location and is never displaced by transient toast messages.
- Positive confirmations use `forest-light` plus a check/icon; warnings use `sun-gold` plus a caution/icon; hostile or rejected feedback uses `ember` plus an error/icon.
- Damage and reaction feedback is brief, bounded, and anchored to the affected entity. It must not obscure HP bars or objectives.
- Selection is shown with a border/shape change and a short focus cue. Hover, keyboard focus, pressed, unavailable, and server-rejected states must be distinguishable without relying on color alone.
- Effects are restrained: one clear hit cue, one telegraph shape, and one terminal reward treatment are preferable to persistent screen-wide noise.

## Approved direction versus fallback

The generated files `assets/concepts/visual-direction-v0.1.png` and `assets/concepts/character-roster-v0.2.png` are `CONCEPT_REVIEW` references only. They establish the intended warm palette, rounded low-poly silhouettes, and top-down readability, but are not loaded by the game and are not final models or textures.

The generated file `assets/concepts/ui-concept-v0.1.png` is the UI concept reference for the next implementation pass. It shows the target relationship between live combat HUD, inventory, equipment, rarity treatment, item details, party frames, objective/timer, action bar, and reward toast. It is not a runtime screen and its text/icons must be recreated with Godot controls and approved project assets rather than cropped into the game.

Current procedural characters, forest props, enemy meshes, combat visuals, and UI controls remain valid fallbacks. An authored replacement must retain the existing IDs, hitbox/state contracts, server-authority boundaries, and browser/runtime smoke coverage described in the asset registry.

## Review checklist

- Can the local player and an ally be identified in under one second?
- Can a normal enemy, elite/boss variant, telegraph, and loot object be distinguished at gameplay zoom?
- Are HP/downed/reconnect/reward states readable with color disabled?
- Does the UI fit 1280×720 without overlap and retain safe margins at 1920×1080?
- Does missing art fall back without breaking scene loading or gameplay feedback?
- Are generated or external sources still classified and licensed according to the asset policy?

## Production review gates

Use these measurable gates before an asset is marked approved for runtime review:

| Gate | Minimum bar | Reject when |
|---|---|---|
| Camera readability | The primary silhouette, held item, ground shadow, and state/action cue remain distinct at the gameplay camera in both 1280×720 and 1920×1080 captures. | The asset merges into the forest, loses its weapon/state cue, or requires zooming to identify its role. |
| Proportion and silhouette | Players and normal enemies occupy a readable 0.8–1.2× family baseline; elite/boss variants use a deliberate 1.25×+ scale or silhouette change. | Scale changes are accidental, childlike, or do not communicate threat/faction at a glance. |
| Palette and contrast | Use at most three dominant material colors plus one semantic accent; the subject/background edge remains readable with color disabled. | More than four competing accents, muddy values, or color-only state communication. |
| Material and lighting | Matte low-poly materials use one consistent warm key light from upper-left/front, with a controlled rim or highlight on actionable edges. | Gloss, noisy micro-detail, or lighting direction changes obscure the silhouette or imply an unsupported material family. |
| Detail density | Add detail to head/weapon/state-critical regions first; preserve a clean outer contour and ground contact. | Texture/detail density is uniform noise, hides animation landmarks, or creates unnecessary runtime geometry. |
| Runtime safety | Stable ID, source/license, import settings, animation/state coverage, and procedural fallback are recorded before approval. | Missing metadata, missing fallback, or a visual-only change that changes gameplay IDs, hitboxes, or authority. |

### Camera-thumbnail review set

Every review packet should include small gameplay-camera thumbnails for: local player, ally, normal enemy, elite/boss enemy, sword, staff, common rusty item, rare item, and boss. Use the same camera, scale reference, background value, and lighting direction for all thumbnails. A thumbnail is evidence for review only; it does not approve the source asset for runtime.

## UI concept implementation map

Use `assets/concepts/ui-concept-v0.1.png` as a visual review target for the existing task IDs, without creating a parallel UI backlog:

- `V03-HUD-SHELL`: recreate the top-left player block, top-center objective/timer, right-side party frames, bottom action bar, and bounded reward/loot toast with responsive desktop anchors.
- `V04-HEALTH-BAR` and `V04-PLAYER-STATS-HUD`: use compact HP/XP bars, revive-token pips, state labels, and delayed damage treatment; preserve authoritative snapshots.
- `V07-SKILL-BAR`: use icon-first action slots with key labels, cooldown rings, pressed/disabled states, and a consistent gold/ember/blue semantic treatment.
- `V09-LOOT-ITEM-PRESENTATION` and `V09-ITEM-INVENTORY-UI`: recreate the rarity filter row, icon grid, selected item details card, condition bar, affix rows, skill/no-skill treatment, and pickup toast.
- `V09-CHARACTER-EQUIPMENT`: recreate the character-centered equipment composition with weapon, rune, relic, and cosmetic sockets; use the approved character model when available and a safe silhouette fallback otherwise.
- `V10-OBJECTIVES-HUD` and `V10-RUN-TIMER`: keep objective and elapsed time visible without competing with combat feedback.

Concept review must compare screenshots at 1280×720 and 1920×1080, and must reject implementations that use plain debug labels, inconsistent panel geometry, color-only rarity, or a full-screen overlay that hides critical combat state.

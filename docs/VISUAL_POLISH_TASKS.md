# Visual polish task pack

This queue is for the MVP presentation pass. The goal is a readable, cohesive desktop game with strong feedback for combat, progression, loot, and player state. These tasks are presentation-focused and must consume authoritative state that already exists; they must not invent damage, XP, cooldown, loot, or enemy state on the client.

## Shared rules

- Claim the matching `V` row in `docs/AGENT_TASK_BOARD.md` before editing. Check the working tree and do not overwrite another agent's uncommitted files.
- Keep the existing procedural/fallback presentation working until an authored asset is imported and verified.
- Follow `docs/ASSET_POLICY.md`, `docs/THIRD_PARTY.md`, and `docs/ASSET_REGISTRY.md`. Record provenance, license, dimensions, import settings, and fallback behavior for every new asset.
- Keep UI desktop-first for keyboard and mouse at 1280x720 and 1920x1080. Do not add mobile layouts in this MVP pass.
- Use existing server messages and presenters. If a required value is not in the protocol, document a contract follow-up instead of estimating it from client timers.
- Add a focused unit or runtime/integration smoke for every behavior change. Update `docs/TASK_STATUS.md` and English `releases.md` with one focused entry, then make one focused commit.
- Visual work must not change server authority, combat formulas, AI, spawning, persistence, or network validation unless the task explicitly names a shared presentation contract.

## Task order and dependencies

The recommended order is: `V01` -> `V02` -> `V03` -> `V04`/`V05`/`V06`/`V07`/`V08`/`V09`/`V10` -> `V11`/`V12`/`V13`/`V14` -> `V15` -> `V16`. Independent asset tasks may run in parallel after `V01` defines the direction.

| ID | Priority | Task | Main scope | Dependencies |
|---|---|---|---|---|
| V01-VISUAL-DIRECTION | P0 | Define the MVP visual language and reference sheet | `docs/`, approved concept/reference assets | none |
| V02-UI-TOKENS | P0 | Create reusable UI colors, typography, spacing, panels, and rarity tokens | `client/ui/` or shared client style resources | V01 |
| V03-HUD-SHELL | P0 | Build the consistent in-game HUD layout and panel hierarchy | `client/features/arena/` and UI resources | V02 |
| V04-PLAYER-STATS-HUD | P0 | Present HP, max HP, level, XP, revive tokens, and class clearly | `client/features/arena/`, `client/features/progression/`, tests | V03, T11 |
| V04-HEALTH-BAR | P0 | Build the readable animated player and party health-bar treatment | `client/features/arena/`, `client/features/session/`, focused HUD smoke | V02, V03, T11 |
| V04-CHARACTER-STATS | P0 | Build an inspectable character sheet with live authoritative stats and updates | `client/features/progression/`, `client/features/character/`, UI tests | V02, V03, T04, T07 |
| V04-LEVEL-UP-CHOICE | P0 | Design the level-up offer screen with clear choices and result feedback | `client/features/progression/`, `client/features/arena/`, runtime smoke | V02, T07 |
| V05-COMBAT-FLOATING-TEXT | P0 | Add readable authoritative damage, heal, crit, blocked, and miss feedback | `client/features/combat/`, presentation tests | V02, T05 |
| V06-COMBAT-IMPACT-FEEDBACK | P0 | Add hit flash, enemy HP delta, death feedback, telegraphs, and restrained screen feedback | `client/features/combat/`, `client/features/enemies/`, VFX assets | V01, T05, T12 |
| V07-SKILL-RESOURCE-HUD | P1 | Show weapon, skill, cooldown, and resource state without client authority | `client/features/combat/`, HUD tests | V03, T05 |
| V07-SKILL-BAR | P0 | Build the primary skill/action bar with clear readiness and input feedback | `client/features/combat/`, HUD resources, runtime smoke | V02, V03, T05 |
| V08-EFFECT-HUD-WIRING | P1 | Integrate the existing effect presenter into the live HUD | `client/features/effects/`, `client/features/arena/` | T10-EFFECT-HUD |
| V09-LOOT-ITEM-PRESENTATION | P1 | Add item icons, rarity, affix readability, pickup toast, and tooltip treatment | `client/features/inventory/`, `assets/weapons/`, `assets/ui/` | V02, T09 |
| V09-ITEM-INVENTORY-UI | P0 | Build the readable item grid, details panel, filters, sorting, and item states | `client/features/inventory/`, `assets/ui/`, inventory smoke | V02, T09 |
| V09-CHARACTER-EQUIPMENT | P0 | Build the character equipment screen with slots, paper-doll layout, and equip feedback | `client/features/inventory/`, `client/features/character/`, equipment smoke | V02, T09-EQUIPMENT-HUD, T09-EQUIPMENT-RUNTIME |
| V10-REWARD-SESSION-HUD | P1 | Make XP, kill reward, event reward, victory, defeat, and restart states visually coherent | `client/features/progression/`, `client/features/arena/` | V03, T05-REWARD-HUD, T12-EVENT-HUD |
| V10-OBJECTIVES-HUD | P0 | Present current event/objective, progress, reward, and completion state | `client/features/arena/`, `client/features/director/`, runtime smoke | V03, T12-EVENT-HUD |
| V10-RUN-TIMER | P0 | Show authoritative elapsed run time and important time milestones | `client/features/arena/`, session/event presentation tests | V03, T12 |
| V11-CREATOR-POLISH | P1 | Polish the creator screen, previews, selection states, and validation feedback | `client/features/creator/`, cosmetic assets | V01, T14 |
| V12-CHARACTER-ART-PASS | P1 | Finish player silhouettes, states, scale, and palette consistency | `assets/characters/`, client visual resources | V01, T13-CHARACTER-ASSETS |
| V13-ENEMY-ART-PASS | P1 | Finish enemy family silhouettes, variants, bars, markers, and animation readability | `assets/enemies/`, `client/features/enemies/` | V01, T13-ENEMY-ASSETS |
| V14-WORLD-VFX-PASS | P1 | Polish forest props, event landmarks, attack effects, telegraphs, death, revive, and loot VFX | `assets/environment/`, `assets/vfx/`, client presentation | V01, T13-FOREST-ASSETS, T13-VFX-AUDIO-PLACEHOLDERS |
| V15-ACCESSIBILITY-READABILITY | P1 | Verify contrast, colorblind-safe state cues, text scale, and no-color-only communication | UI/client tests and docs | V02, V03, V04, V05 |
| V16-VISUAL-QA | P0 | Run the visual acceptance pass in browser and record before/after evidence | `docs/`, runtime smoke scripts, screenshots | all relevant visual tasks |
| V17-PARTY-FRAMES | P0 | Build compact co-op party frames with distance, state, and revive readability | `client/features/session/`, `client/features/arena/`, runtime smoke | V03, T11 |
| V18-MINIMAP-ORIENTATION | P1 | Add a lightweight minimap/objective compass for the forest arena | `client/features/world/`, `client/features/arena/`, world presentation tests | V03, T03, T12 |
| V19-COMBAT-LOG | P1 | Add an optional bounded combat/reward log for recent authoritative events | `client/features/combat/`, `client/features/progression/`, unit tests | V05, V10 |
| V20-PLAYER-INSPECT | P2 | Add a readable inspect panel for local and remote player loadouts | `client/features/character/`, `client/features/inventory/`, runtime smoke | V04, V09 |
| V21-PAUSE-SETTINGS | P1 | Build pause/settings UI for audio, visuals, input, and accessibility | `client/features/settings/`, client settings resources | V02, V15 |
| V22-KEYBINDS-CONTROLS | P1 | Present keyboard/mouse controls and safe rebind feedback | `client/features/settings/`, input tests | V21, desktop-only scope |
| V23-ERROR-EMPTY-STATES | P0 | Polish loading, reconnecting, unavailable, empty, and server-error states | `client/features/session/`, `client/features/arena/`, smoke tests | V03, T02, T06 |
| V24-LOBBY-SESSION-UI | P1 | Build a friendly private lobby/session entry screen for invited players | `client/features/session/`, creator/session scenes | V21, T06 |
| V25-MAP-OBJECTIVE-OVERLAY | P2 | Add an expanded map/objective overlay for event landmarks and discovered areas | `client/features/world/`, `client/features/director/` | V18, T12 |
| V26-AUDIO-FEEDBACK | P1 | Define and integrate readable audio cues for combat, loot, revive, rewards, and events | `assets/audio/`, client presentation resources | V06, V10, T13-VFX-AUDIO-PLACEHOLDERS |
| V27-VISUAL-PERFORMANCE | P0 | Keep browser visual layers bounded under enemy and effect load | client presentation, runtime performance smoke | V05, V06, V14 |
| V28-UI-REGRESSION-SNAPSHOTS | P1 | Establish deterministic UI smoke fixtures and visual regression evidence | `tests/runtime/`, `scripts/`, `docs/` | V03-V16 |
| V29-ITEM-IDENTITY-CONTRACT | P0 | Define deterministic item presentation metadata from seed, type, rarity, and affixes | `shared/features/loot/`, item presentation tests, docs | T08, T09 |
| V30-ITEM-NAME-GENERATOR | P0 | Generate readable names from item type, material, condition, rarity, and affixes | `shared/features/loot/`, `client/features/inventory/`, unit tests | V29 |
| V31-ITEM-APPEARANCE-VARIANTS | P0 | Map item metadata to deterministic color, silhouette, material, wear, and ornament variants | `assets/weapons/`, `assets/ui/`, client visual resources | V29, T13-WEAPON-ASSETS |
| V32-RARITY-READABILITY | P0 | Make common-to-mythic rarity readable through color, frame, symbol, and material cues | `client/features/inventory/`, UI tokens, accessibility tests | V02, V29 |
| V33-ITEM-GENERATOR-HUD | P1 | Present generated item identity, rolled affixes, seed-stable appearance, and comparison UI | `client/features/inventory/`, `client/features/character/`, runtime smoke | V09, V29-V32 |
| V34-ITEM-GENERATOR-COVERAGE | P0 | Cover deterministic generation, rarity/name/appearance combinations, and safe fallbacks | `tests/unit/loot/`, `tests/integration/loot/`, runtime smoke | V29-V33 |
| V35-WEAPON-CONDITION-RULES | P0 | Model damaged, broken, worn, repaired, and pristine weapon conditions | `shared/features/loot/`, `server/features/loot/`, balance/tests | V29, T08, T09 |
| V36-SKILL-RARITY-RULES | P0 | Define when generated weapons grant no skill or a common-to-rare skill | `shared/features/loot/`, `server/features/combat/`, tests | V29, T05, T09 |
| V37-WEAPON-SKILL-COMPATIBILITY | P0 | Validate weapon/skill compatibility and safe no-skill loadouts | `shared/features/loot/`, `server/features/combat/`, integration tests | V36, T05, T09 |
| V38-CONDITION-SKILL-PRESENTATION | P1 | Show condition, skill availability, and quality warnings consistently in UI | `client/features/inventory/`, `client/features/combat/`, UI smoke | V30-V37 |
| V39-LOOT-GENERATION-BALANCE | P1 | Add deterministic fixtures for weak common weapons and exceptional rare drops | `docs/`, `shared/features/loot/`, balance tests | V35-V37, T05-BALANCE |

## Detailed briefs

### V01 — Visual direction

Define a compact visual bible: camera assumptions, silhouette rules, palette, outline/shadow treatment, material language, enemy danger language, panel style, typography hierarchy, and examples of approved versus fallback assets. Keep it small enough that every future agent can apply it. Acceptance: a reviewer can choose colors, spacing, scale, and state treatment without guessing; no generated concept is promoted to runtime without the asset policy review.

### V02 — UI design tokens

Create reusable tokens/resources for background, panel, border, primary text, muted text, positive/negative/warning states, rarity tiers, spacing, corner radius, and font sizes. Replace duplicated ad-hoc constants only in the assigned UI scope. Acceptance: two independent panels render with the same visual language and a token change updates both; add a lightweight presenter or scene smoke where practical.

### V03 — HUD shell

Build the layout skeleton: local player block, party/remote-player area, combat/skill strip, event/objective area, inventory/equipment affordance, and unobtrusive notifications. Define safe margins and priority so critical HP/downed/revive states remain visible during combat. Acceptance: the shell works at 1280x720 and 1920x1080, has no overlapping controls in the normal desktop flow, and stays presentation-only.

Current implementation note: the existing shell is only a technical panel background around many standalone labels. It is not complete. The finished pass must apply one coherent game UI language: dark forest/ink panels, warm paper surfaces for inspectable cards, gold accents for progression/rewards, ember accents for danger, cool blue accents for information, 8/12/16/24 spacing, clear section headers, icon-led states, and a consistent border/corner/shadow treatment. Do not solve this by adding more text labels. Acceptance additionally requires screenshot review at 1280x720 and 1920x1080 showing a readable player block, bottom action bar, compact party/status area, objective/timer area, and non-overlapping combat space.

Concept reference: `assets/concepts/ui-concept-v0.1.png`. Implement the concept as native Godot controls in this order: (1) anchor zones and safe margins, (2) reusable panel/header/slot styles, (3) player/party/objective/action-bar components, (4) notification and reward layering, (5) keyboard/mouse focus and open/close transitions, (6) 1280×720 and 1920×1080 regression fixtures. The concept is a visual target, not a bitmap to display.

### V04 — Player stats HUD

Present authoritative current/max HP, downed/dead state, level, XP progress, revive tokens, class, and relevant active modifiers. Use existing health/progression messages and do not derive XP or HP locally. Acceptance: a runtime smoke covers full HP, damage, level-up, downed, revive, token exhaustion, and reconnect-preserved state; values remain correct when messages arrive out of order or are repeated.

### V04-HEALTH-BAR — Health bar

Create the primary local-player health bar and compact party/remote-player bars. Show current HP relative to max HP, a short delayed damage trail, immediate healing response, downed/dead state, and a clear revive/protection cue. Use server-authoritative player-state messages; never calculate health from client-side hit effects. The bar must remain readable over the forest, show a numeric value or accessible label, and use shape/icon/state text in addition to color. Acceptance: a focused HUD smoke covers full HP, damage, healing, downed, dead, revive, temporary disconnect protection, and repeated/out-of-order state messages without stale values or unbounded animation nodes.

### V04-CHARACTER-STATS — Character statistics screen

Create an inspectable character sheet for level, XP, HP/max HP, attack, defense, movement, attack speed, range, cooldown/resource values, class, weapon, skill, active effects, rune, relic, and equipment modifiers. Separate base, upgrade, and item contributions so an update is understandable. Acceptance: the sheet refreshes from authoritative snapshots, highlights changed values briefly, handles missing optional stats safely, and never invents a client-only value. Add a runtime smoke for equipment, upgrade, level-up, reconnect, and reset.

### V04-LEVEL-UP-CHOICE — Level-up selection

Design the level-up offer as a focused choice state: three readable cards or equivalent options, icon, name, short effect summary, affected stat preview, keyboard/mouse selection, selected state, confirmation, and rejected/expired feedback. Do not apply a stat locally before the server result arrives. Acceptance: offers cannot be double-submitted, a rejected choice leaves prior stats intact, accepted choices update the character sheet and HUD, and keyboard focus is visible.

### V05 — Combat floating text

Add a bounded, readable floating-text layer for authoritative attack results: damage, critical hit, heal, blocked, miss, and resistance/reaction labels only when the server provides the event. Pool or expire labels so a large enemy wave cannot create unbounded nodes. Acceptance: text is positioned near the affected presentation entity, remains legible over the forest background, and a unit/runtime test covers formatting, missing optional fields, and bounded cleanup.

### V06 — Combat impact feedback

Coordinate enemy hit flash, damage-bar animation, death fade, attack telegraphs, cast markers, and a restrained local impact cue. Use existing enemy presentation identifiers and `CombatVisual`; do not infer a hit from an input event. Acceptance: accepted, rejected, out-of-range, enemy-dead, and enemy-despawned outcomes look distinct; no feedback fires for a rejected authoritative attack.

### V07 — Skill and resource HUD

Present weapon/skill identity, key binding, cooldown progress, unavailable state, and any resource cost using authoritative state. If cooldown/resource state is not yet in the protocol, create a documented contract task and show a neutral unavailable state rather than a guessed timer. Acceptance: the display never claims a skill is ready when the server rejects it and preserves keyboard/mouse readability.

### V07-SKILL-BAR — Skill/action bar

Create the main bottom-center action bar for the equipped weapon and available skills. Each slot needs an icon or safe fallback, key binding, selected/hover/pressed state, cooldown overlay, unavailable state, and resource/cost feedback. Keep the bar compact enough not to hide gameplay and avoid using color as the only readiness cue. Acceptance: a runtime smoke covers ready, cooldown, rejected use, changed equipment, missing icon fallback, and keyboard/mouse input; the client never predicts a successful skill use.

### V08 — Effect HUD wiring

Use the existing `EffectHudPresenter` rather than creating a second formatter. Wire statuses, stacks, durations, rune, relic, and reaction history into the shared HUD with clear expiration and overflow behavior. Acceptance: live arena presentation smoke covers an empty state, one active effect, multiple stacks, expiry, rune/relic slots, and reaction history without changing the existing effect rules.

### V09 — Loot and item presentation

Create a consistent icon/shape language for weapon, skill, rune, relic, and loot categories. Add rarity treatment, compact affix rows, pickup confirmation, full-inventory rejection, and a tooltip that distinguishes server-owned fields from flavor text. Reuse the current inventory/equipment panels; do not duplicate item validation. Acceptance: unknown or missing art falls back safely, item identity and equipped state remain authoritative, and the inventory smoke covers accepted and rejected pickup feedback.

### V09-ITEM-INVENTORY-UI — Item inventory

Build the item grid with stable slot sizing, item icon, type, rarity, quantity, equipped marker, new-item marker, empty state, full-capacity state, tooltip/details panel, and keyboard/mouse navigation. Make sorting/filtering presentation-only over the server-provided inventory and keep item IDs stable. Acceptance: accepted pickup, rejected pickup, duplicate retry, full inventory, unknown item, and persisted inventory all render safely; no item is removed or equipped from a client-only click.

The current implementation does not satisfy this acceptance yet: it renders truncated item names inside plain `Label` slots and has no visual item identity. The finished screen must be a deliberate game inventory, not a debug list. Define and implement a modal or docked inventory frame with title/capacity bar; 4xN or 5xN icon slots with selected/hover/equipped/new/empty states; deterministic icon/material/condition/rarity frames; a right-side details panel with large item silhouette, name, rarity, condition, skill/no-skill state, affixes, comparison against equipped gear, and pickup source; compact filter/sort controls; keyboard and mouse focus; readable full-inventory and unavailable states; and a clear close/back action. Reuse `InventoryGridPresenter`, `EquipmentRules`, `UiTokens`, and authoritative item fields instead of creating parallel item logic. The same item must look consistent in pickup toast, inventory slot, details panel, equipment screen, and reward message.

Concept implementation sequence: start with the inventory frame and rarity filter strip; then add deterministic item icons and condition overlays; then add the selected details card and stat comparison; then wire open/close, keyboard focus, hover, and server rejection states; finally match the paper-doll/equipment side panel from the concept without hiding combat-critical HUD state. Use fixture items for common rusty sword, broken no-skill staff, rare skill weapon, epic item, and mythic item.

### V09-CHARACTER-EQUIPMENT — Equipment screen

Create a character-centered equipment view: paper-doll or slot layout, weapon slot, skill slot, rune/relic slots, item comparison, current-versus-new stat delta, equip/unequip affordance, and clear confirmation/rejection feedback. Reuse the existing authoritative equipment state and `EquipmentPanel` rules instead of implementing a second equip system. Acceptance: the screen distinguishes selected from equipped, displays compatible/incompatible states, updates after server confirmation, preserves fallback icons, and has a runtime smoke for equip, reject, reconnect, and persistence restore.

Visual bar: the finished screen needs a recognizable character/loadout composition, not a second text panel. Use a central character silhouette or approved 3D preview, clearly named equipment slots, item rarity frames, stat delta arrows, skill socket, rune/relic sockets, and explanations for empty, incompatible, broken, and no-skill states. Keep it readable against the forest palette and avoid covering the active combat HUD when opened as an overlay.

Concept implementation sequence: establish the paper-doll bounds and socket positions first; attach the current equipped weapon through the existing equipment presenter; add item comparison and server-confirmed equip feedback; add rune/relic/skill sockets and empty/locked/incompatible states; then replace the fallback silhouette with the approved authored character model when the character import contract passes.

### V10 — Rewards and session states

Give XP gain, kill reward, event reward, upgrade offer, victory, defeat, and new-session reset one coherent visual treatment. Avoid stacking permanent notifications; use a bounded queue and clear priority between critical state and flavor feedback. Acceptance: a presentation smoke covers a normal kill, boss/event reward, level-up, defeated player, and reset; every number comes from an authoritative message.

### V10-OBJECTIVES-HUD — Tasks and objectives

Create a compact objective panel showing the current director event or task, progress, remaining target count when authoritative, event state, and terminal reward. Use clear hierarchy for active, succeeded, failed, and unavailable states. Acceptance: active, successful, failed, and empty-event states render without stale text; progress is driven by server event messages and the panel does not claim completion from local enemy counts.

### V10-RUN-TIMER — Game time

Show elapsed run time in a stable HUD location, formatted as `MM:SS` and expanding safely beyond one hour. The timer must use the authoritative run/session clock or a documented synchronized server timestamp, pause or change state only when the server says the run is paused/ended, and remain stable across reconnect presentation. Acceptance: a smoke covers start, minute/hour rollover, reconnect, victory, defeat, and reset; no client-only timer affects rewards, scaling, or gameplay.

### V11 — Creator polish

Polish the creator screen with a clear preview, class/cosmetic selection, selected/unavailable states, validation copy, profile confirmation, and keyboard focus order. Use approved character art or documented fallback silhouettes. Acceptance: creator selection and server confirmation remain unchanged, invalid names are obvious, and the screen communicates that cosmetic choice is separate from gameplay stats.

### V12/V13 — Character and enemy art passes

Bring the authored roster and enemy families to a common silhouette, outline, scale, palette, and state readability standard. Preserve animation names, threat rings, HP bars, family/variant IDs, and procedural fallback. Acceptance: a reviewer can identify player, ally, normal enemy, elite, boss, downed, and dead states at gameplay zoom without reading labels; asset metadata and import notes are complete.

### V14 — World and VFX pass

Make the forest, shrine/portal, fences, attack effects, hit/death effects, revive cue, loot cue, and event telegraphs feel like one game. Keep effects lightweight for browser performance and never make an effect the only source of gameplay information. Acceptance: the arena remains readable with several enemies, important telegraphs have contrast and timing, optional missing VFX do not break loading, and the authored/fallback decision is recorded.

### V15 — Accessibility and readability

Check contrast, minimum text sizes, colorblind-safe combinations, motion intensity, flashing frequency, state icons, and color-plus-shape redundancy. Add a short manual checklist and focused tests for tokenized contrast/state mapping where feasible. Acceptance: damage, danger, downed, reward, rarity, and effect states remain distinguishable without relying on color alone.

### V16 — Visual QA

Run the local browser flow with at least two players and record evidence for idle, movement, combat, enemy death, loot, upgrade, revive, disconnect, event, and defeat/restart. Compare screenshots or a short capture against the visual bible. Acceptance: no overlapping HUD, unreadable text, missing critical feedback, broken fallback, or browser console error remains; unresolved polish issues become new board tasks rather than silent omissions.

### V17 — Party frames

Show each connected player with name, HP/max HP, class or role, downed/dead/reconnecting state, distance or out-of-range cue, and revive affordance where applicable. Keep the local player visually primary and remote players compact. Acceptance: two-to-four-player state changes are readable, stale players disappear safely, and no client-only revive state is shown.

### V18/V25 — World orientation

Add a lightweight minimap or compass that shows the player, allies, active event landmark, portal/shrine, and relevant objective direction. Keep it presentation-only and bounded; do not expose hidden enemies or undiscovered content. The expanded overlay may show discovered landmarks and objective details. Acceptance: markers follow authoritative world/event state and remain useful at desktop resolution without covering combat HUD.

### V19 — Combat log

Create an optional, bounded recent-event log for damage dealt/received, kills, XP, loot, reactions, and revive events. Use server event payloads only, group duplicates when appropriate, and provide clear severity/type icons. Acceptance: the log can be hidden, never grows without bound, and does not replace immediate floating feedback.

### V20 — Player inspect

Allow inspecting the local or remote character sheet with appropriate privacy and stale-state labels. Reuse the character stats and equipment presenters; do not duplicate item or stat formatting. Acceptance: inspect data is clearly marked as a snapshot, unknown fields are omitted safely, and a disconnected player cannot appear falsely live.

### V21/V22 — Settings and controls

Build pause/settings panels for audio volume, effects intensity, text scale, contrast/accessibility options, and keyboard/mouse bindings. Make local-only settings explicit and never present them as server account state. Acceptance: settings survive scene reload locally, invalid rebinds are rejected visibly, and gameplay remains playable with the default bindings.

### V23/V24 — Session and error states

Design consistent loading, connecting, reconnecting, expired-session, server-full, invalid-account, empty-inventory, empty-objective, and unavailable-feature states. Provide one clear next action and avoid technical error dumps in the player-facing UI. Acceptance: every state is reachable from a smoke fixture and does not trap the player without a recovery action.

### V26 — Audio feedback

Add optional, provenance-documented cues for hit, critical, enemy death, loot pickup, rejected action, revive, level-up, objective completion, and defeat. Keep audio cues complementary to visual/accessibility cues and provide volume/mute control. Missing optional audio must never break loading.

### V27/V28 — Visual performance and regression

Bound floating text, particles, tweens, notifications, log entries, and map markers under a dense encounter. Add deterministic runtime fixtures for representative HUD states and record a repeatable visual QA command/evidence set. Acceptance: the reference desktop browser targets 60 FPS during normal play, does not sustain below 45 FPS in a representative four-player event, remains responsive during a multi-enemy encounter, has no presentation node leaks, and future agents can detect accidental UI regressions.

### V29 — Item identity contract

Define the stable presentation metadata produced from an item seed: base type, weapon/skill category, rarity, material, condition, silhouette variant, ornament, palette family, affixes, and optional visual effect tier. The same authoritative item record must produce the same identity after reconnect, persistence restore, and browser reload. Keep gameplay stats and presentation metadata separate, and never trust a client-provided rarity or appearance.

### V30 — Item name generator

Build a deterministic name grammar. Examples include `Rusty Common Sword`, `Moonlit Rare Staff`, `Ashen Epic Blade`, and `Crownforged Mythic Sword`. Names should combine readable prefixes/materials, condition, rarity tier where useful, base type, and one or two meaningful affix descriptors without becoming silly or excessively long. Acceptance: names are stable for the same seed, localized-ready, unique enough within a run, and safe for unknown/fallback item records.

### V31 — Appearance variants

Map item metadata to visual variants: blade/staff silhouette, metal or wood material, rust/wear, wrap/ornament, glow intensity, and optional particles. A common weapon may be visibly worn or rusty; rare items can have cleaner materials or distinctive accents; mythic items may add a restrained glow or rune motif. Do not make expensive effects mandatory, and keep a safe base silhouette when an asset is missing.

### V32 — Rarity readability

Define the rarity ladder and visual language, for example common, uncommon, rare, epic, legendary, and mythic. Use color plus border treatment, icon shape, label, material, and a small symbol so rarity is not communicated by hue alone. Acceptance: common versus mythic is readable in inventory, tooltip, world loot, and equipment screen at desktop scale; contrast and colorblind checks pass.

### V33 — Item generator HUD

Present the generated name, rarity, category, appearance preview, rolled affixes, condition, comparison against equipped gear, and source/reward context. Clearly separate rolled gameplay effects from flavor text and visual descriptors. Acceptance: pickup toast, inventory slot, tooltip, character equipment screen, and reward screen all resolve the same identity metadata.

### V34 — Generator coverage

Add deterministic tests for identical seeds, different seeds, each rarity tier, damaged/common variants, rare/mythic appearance cues, unknown metadata, persistence round-trip, and missing asset fallback. Add a runtime smoke that renders a small showcase set without changing combat balance or server authority.

### V35 — Weapon condition rules

Define condition as a separate generated property from rarity: broken, cracked, worn, standard, repaired, and pristine. Condition affects the authoritative item stat package according to documented balance fixtures and drives the name/appearance, for example `Broken Common Staff`, `Cracked Worn Sword`, or `Pristine Rare Blade`. A broken item may be intentionally weak and may be unable to grant a skill. Acceptance: condition is deterministic, persisted, visible in UI, validated server-side, and cannot be changed by a client payload.

### V36 — Skill rarity rules

Define the skill grant policy independently from weapon rarity where useful. Common or damaged weapons may grant no skill; uncommon weapons may grant a basic skill; rare or higher weapons may grant a compatible skill with stronger presentation and a documented roll policy. Do not silently invent a skill from an item name. Acceptance: no-skill items are valid and usable as basic weapons, rare skill grants are deterministic, and the server remains the source of truth.

### V37 — Weapon/skill compatibility

Create an explicit compatibility matrix for weapon family, skill family, condition restrictions, and class requirements. Invalid combinations must be rejected during generation, persistence restore, equip, and attack payload validation. Acceptance: a broken staff with no skill is valid, a staff with a sword-only skill is rejected, and an unequipped/no-skill state produces a clear safe combat action state rather than a crash.

### V38 — Condition and skill presentation

Show condition, durability/quality warning where applicable, skill slot state, and the reason a skill is unavailable in inventory, tooltip, equipment, character sheet, and action bar. Use icon/state text in addition to color: cracked icon, broken marker, `No skill`, `Skill locked`, or `Compatible skill`. Acceptance: players can understand why a weapon is weak or has no skill without inspecting raw data.

### V39 — Loot generation balance

Create fixtures for the intended progression: weak rusty/broken common drops early, useful standard weapons, uncommon upgrades, and rare or mythic weapons with distinctive compatible skills. Verify that stronger appearance does not automatically imply stronger gameplay unless the authoritative rarity/affix rules say so. Acceptance: fixtures are deterministic, readable, and do not inflate XP, loot, or combat rewards.

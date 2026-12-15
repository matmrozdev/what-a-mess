# MVP asset task queue

This document expands the asset rows in `docs/AGENT_TASK_BOARD.md`. Each task is independent and may be claimed by one agent. Before starting, claim the matching board row and inspect `ASSET_POLICY.md`, `THIRD_PARTY.md`, and the current working tree.

## Shared rules

- Do not delete, overwrite, reformat, or relocate another agent's files.
- Keep authored assets separate from generated exports and temporary source files.
- Record source, license, author, format, dimensions, and import notes in the asset manifest.
- Preserve the shared animation and presentation contracts; do not change server authority, combat balance, network payloads, AI, or world rules.
- Use placeholders only when clearly marked and documented. Never commit unlicensed or scraped copyrighted material.
- Add or update a focused presentation smoke test when runtime references change.
- Update `docs/TASK_STATUS.md` and the English `releases.md`; create one focused commit and report the commit hash on the board.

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

Review fixture contract:

- Record one consistent gameplay-camera thumbnail set for local player, ally, normal enemy, elite/boss enemy, sword, staff, common rusty item, rare item, and boss.
- Annotate each thumbnail with stable ID, role/faction, approximate screen height at 1280×720, dominant palette tokens, material family, state/action cue, source/license, and fallback path.
- Review each subject with the color layer disabled and at 50% thumbnail scale; the role, silhouette, state/action cue, and ground contact must remain identifiable.
- Reject a candidate for any of: childlike proportions, noisy detail, muddy silhouette/background separation, color-only state communication, inconsistent lighting, missing metadata/fallback, or runtime geometry that exceeds the approved performance budget.
- Keep the fixture as review evidence only. Do not load concept PNGs or review thumbnails into the playable scene.

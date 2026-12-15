# Version 1.0 roadmap

## Purpose

This document defines the post-MVP work required for a proposed 1.0 release. It is an executable backlog, not a promise that every item is already approved. The current MVP remains the priority; 1.0 work must not destabilize the MVP contracts or silently expand the MVP scope.

The roadmap is split into work lanes so multiple agents can work in parallel. Each task has a stable ID, an owner lane, dependencies, and acceptance criteria. An agent should claim a task by changing its status to `IN_PROGRESS` and recording the touched files in the task notes before editing shared contracts.

## 1.0 definition of done

Version 1.0 should provide:

- a complete, persistent character creator with a larger roster of forest animals, natural appearance customization, equipment cosmetics, and saved profiles;
- a broader combat system with additional attributes, weapon families, skills, status interactions, readable VFX, and server-authoritative validation;
- a complete enemy and encounter set with AI behaviors, bosses, biomes, events, and director-driven runtime presentation;
- persistent progression, unlocks, collections, account recovery, and a stable invitation/account administration flow;
- reliable desktop Web deployment with WSS, observability, performance budgets, recovery behavior, and regression coverage;
- production-ready asset replacement for the current procedural models where visual quality requires authored models, animations, or VFX.

## Collaboration rules

- Read `README.md`, `docs/DECISIONS.md`, `docs/TASK_STATUS.md`, and this file before starting a lane.
- Preserve existing agent changes. Do not reset, revert, or mass-format unrelated files.
- Prefer new feature files and shared contracts over editing another lane's implementation directly.
- When changing a shared contract, add or update unit and integration tests in the same change.
- Update the relevant task row here, `docs/TASK_STATUS.md`, and `docs/ASSET_REGISTRY.md` for asset work. Add a dated entry to `releases.md` when a coherent increment is complete.
- Keep server authority: client presentation may predict or animate, but the server owns accounts, RNG, combat, loot, progression, and session state.
- Every new asset record must include source/tool, date, license/status, intended use, and runtime verification state.

## Dependency map

```text
V10-FOUNDATION ─┬─ V10-CREATOR ─────── V10-META
                ├─ V10-COMBAT ──────── V10-BIOMES
                ├─ V10-ENEMIES ─────── V10-BIOMES
                └─ V10-PRODUCTION ──── V10-RELEASE
```

`V10-FOUNDATION` is the only broad prerequisite. The creator, combat, enemy, and production lanes can start after its schemas are agreed. `V10-META`, `V10-BIOMES`, and `V10-RELEASE` consume the earlier lanes.

## Lane A — Shared 1.0 foundation

Owner: one agent responsible for versioned shared contracts and migration safety.

### V10-FOUNDATION-01 — Versioned content registries

Status: `BACKLOG`

Create data-driven registries for species, classes, weapons, skills, attributes, elements, statuses, enemies, biomes, and rarity tiers. Keep IDs stable and separate display text from simulation data.

Dependencies: none.

Acceptance criteria:

- invalid IDs are rejected by shared validation rules;
- registries can be extended without editing combat/session services;
- deterministic serialization includes content version and schema version;
- unit tests cover unknown IDs, duplicate IDs, and migration defaults.

### V10-FOUNDATION-02 — Content versioning and migration

Status: `BACKLOG`

Add protocol/content compatibility checks and migration helpers for saved profiles, inventories, loadouts, and session snapshots.

Dependencies: `V10-FOUNDATION-01`.

Acceptance criteria:

- an older supported profile migrates deterministically;
- incompatible clients receive a clear rejection reason;
- migrations never grant duplicate items, XP, currency, or unlocks;
- integration tests cover reconnect and mixed-version rejection.

### V10-FOUNDATION-03 — Shared balance/config pipeline

Status: `BACKLOG`

Move tunable balance values into validated data/config resources with server-only authority and a deterministic test fixture.

Dependencies: `V10-FOUNDATION-01`.

Acceptance criteria:

- server and tests load the same named balance profile;
- client cannot submit balance values;
- invalid or missing values fail closed with diagnostics;
- a balance snapshot can be recorded for replay/debugging.

## Lane B — Characters and creator expansion

Owner: character/creator agent.

### V10-CREATOR-01 — Expanded forest species roster

Status: `BACKLOG`

Add an approved 1.0 roster beyond the MVP fox, boar, deer, and badger. Candidate species: rabbit, squirrel, raccoon, otter, lynx, and bear. Final choices require owner approval and must preserve shared gameplay proportions or define explicit hitbox classes.

Dependencies: `V10-FOUNDATION-01`.

Acceptance criteria:

- each approved species has a stable ID, silhouette rules, palette, and asset record;
- species selection remains independent from class and stats unless explicitly approved;
- every species passes shared rig, animation, and hitbox validation;
- roster selection is covered by creator and profile tests.

### V10-CREATOR-02 — Natural appearance customization

Status: `BACKLOG`

Add constrained, believable customization: fur palette, pattern, eye color, ear/tail variant where compatible, and optional markings. Do not expose arbitrary RGB values or changes that invalidate readability/hitboxes.

Dependencies: `V10-CREATOR-01`, `V10-FOUNDATION-01`.

Acceptance criteria:

- all choices come from approved palettes/presets;
- customization is deterministic and persists through reconnect and new sessions according to the profile rules;
- color contrast remains readable against every supported biome;
- invalid combinations are rejected server-side and tested.

### V10-CREATOR-03 — Authored character models and animation replacement

Status: `BACKLOG`

Replace procedural placeholders where needed with authored per-species models, shared rigs, animation clips, and equipment sockets. Preserve the current runtime contracts.

Dependencies: `V10-CREATOR-01`, `V10-CREATOR-02`.

Acceptance criteria:

- each production model has a separate loadable asset and documented license/status;
- shared animation names remain `idle`, `walk`, `attack`, `hurt`, `downed`, and `dead`;
- models fit the approved hitbox envelope and camera readability budget;
- browser scene verification covers local and remote players.

### V10-CREATOR-04 — Equipment cosmetics and loadout presentation

Status: `BACKLOG`

Add cosmetic slots for head, neck/torso, back, weapon skin, and small markings. Cosmetics must be separate from combat stats and must not hide attack telegraphs.

Dependencies: `V10-CREATOR-03`, `V10-META-01`.

Acceptance criteria:

- cosmetics can be equipped, unequipped, saved, and rendered for local/remote players;
- no cosmetic changes the authoritative hitbox or class behavior;
- missing assets fall back to a safe default;
- asset registry and visual smoke tests cover every slot.

## Lane C — Weapons, skills, attributes, and combat depth

Owner: combat/content agent.

### V10-COMBAT-01 — Expanded attribute model

Status: `BACKLOG`

Evaluate and add post-MVP attributes such as luck, critical damage, elemental power, elemental resistance, armor penetration, healing power, skill duration, area/range, projectile speed, and cooldown recovery. Only attributes with clear gameplay roles should enter the final schema.

Dependencies: `V10-FOUNDATION-01`, MVP telemetry or balance review.

Acceptance criteria:

- every attribute has a formula, source, cap/soft cap, and UI explanation;
- formulas are server-authoritative and deterministic;
- additive/multiplicative stacking order is documented and tested;
- unused or ambiguous attributes are not added just for completeness.

### V10-COMBAT-02 — Additional weapon families

Status: `BACKLOG`

Add new weapon families beyond sword and staff. Candidate families: bow, dagger, axe, spear, and wand. Each family must have a distinct range/tempo/telegraph identity and a compatible skill pool.

Dependencies: `V10-COMBAT-01`, `V10-FOUNDATION-01`.

Acceptance criteria:

- every family has authoritative damage, cooldown, range, and requirement rules;
- generated weapons remain deterministic and compatible with family skills;
- each family has a runtime weapon asset, idle pose, attack animation, and readable hit effect;
- integration tests cover invalid family/skill combinations.

### V10-COMBAT-03 — Skill system beyond the MVP

Status: `BACKLOG`

Expand basic skills into active skills, passive skills, modifiers, and upgrade paths. Candidate skills include chain lightning, dash, trap, healing pulse, poison volley, whirlwind, meteor, and summoned companion. Final content requires balance approval.

Dependencies: `V10-COMBAT-02`, `V10-COMBAT-01`.

Acceptance criteria:

- every skill has a stable ID, trigger/input, cost/cooldown, target rules, damage/effect formula, and telegraph;
- server validates ownership, cooldown, target, resource, and state;
- client animation/VFX can be driven from a skill result without becoming authoritative;
- each skill has unit, integration, and presentation smoke coverage.

### V10-COMBAT-04 — Elemental/status expansion

Status: `BACKLOG`

Extend the current fire/gas, fire/lightning, and ice/impact reactions with a reviewed elemental matrix, status immunity/resistance, dispels, and status visualization.

Dependencies: `V10-COMBAT-01`, existing T10 rules.

Acceptance criteria:

- reaction order, duration, stacks, refresh, immunity, and damage ownership are explicit;
- simultaneous effects resolve deterministically on the server;
- VFX distinguish damage, crowd control, debuff, and immunity;
- regression tests protect existing MVP reactions.

### V10-COMBAT-05 — Combat presentation pass

Status: `BACKLOG`

Replace or extend the procedural weapon/skill visuals with authored weapon models, attack clips, projectile trails, impact effects, hit flashes, cast telegraphs, and audio hooks.

Dependencies: `V10-CREATOR-03`, `V10-COMBAT-03`.

Acceptance criteria:

- every skill has a wind-up, active, impact, and recovery presentation where applicable;
- effects remain readable in a four-player arena and respect a performance budget;
- skill IDs map to assets through a registry, not hardcoded scene branches;
- all imported/generated assets have registry entries and runtime verification notes.

## Lane D — Enemies, bosses, biomes, and encounters

Owner: world/enemy agent.

### V10-ENEMIES-01 — Enemy AI behavior library

Status: `BACKLOG`

Implement reusable authoritative behaviors: chase, flee, patrol, ranged attack, telegraphed charge, area denial, support, summon, and elite modifiers.

Dependencies: `V10-FOUNDATION-01`, current T12 director runtime bridge.

Acceptance criteria:

- AI decisions are server-authoritative and bounded by CPU/object budgets;
- behaviors work with reconnect, downed players, and capped active units;
- each behavior has deterministic rule tests and runtime smoke coverage;
- clients receive enough state to render behavior without simulating authority.

### V10-ENEMIES-02 — Full enemy families and elite affixes

Status: `BACKLOG`

Expand the current mushroom, wolf, goblin, and slime catalogs with approved variants, elites, resistances, attacks, animation states, and loot tables.

Dependencies: `V10-ENEMIES-01`, `V10-COMBAT-04`.

Acceptance criteria:

- every enemy variant has a catalog entry, threat value, counterplay, and presentation asset;
- elite modifiers do not create invalid stat combinations;
- enemy rewards are deterministic and protected against duplicate grants;
- director tests cover family/variant distribution under player scaling.

### V10-ENEMIES-03 — Bosses and multi-phase encounters

Status: `BACKLOG`

Add bosses with phase transitions, arena telegraphs, adds, enrage/fail conditions, rewards, and reconnect-safe state snapshots.

Dependencies: `V10-ENEMIES-01`, `V10-ENEMIES-02`, `V10-COMBAT-03`.

Acceptance criteria:

- boss phases are deterministic and server-owned;
- every dangerous action has a readable telegraph and recovery window;
- a reconnecting player sees the correct phase without duplicate rewards;
- boss defeat, wipe, and timeout paths have integration tests.

### V10-BIOMES-01 — Biome and arena content framework

Status: `BACKLOG`

Add data-driven biome definitions with floor, obstacles, spawn zones, lighting, music/audio hooks, environmental hazards, and camera/readability rules.

Dependencies: `V10-FOUNDATION-01`, `V10-CREATOR-03`.

Acceptance criteria:

- a biome can be selected without hardcoding scene logic;
- collision, navigation/spawn bounds, and visual asset references are validated;
- players and enemies remain readable with all approved palettes;
- one complete additional biome passes local and browser scene smoke tests.

### V10-BIOMES-02 — Event and encounter director expansion

Status: `BACKLOG`

Expand the current event director with biome-specific events, elite waves, objectives, timed rewards, escort/defense variants, and boss transitions.

Dependencies: `V10-ENEMIES-02`, `V10-BIOMES-01`.

Acceptance criteria:

- events respect active-unit, threat, and performance caps;
- rewards resolve once and survive reconnect;
- event state is visible in the HUD and recoverable from a snapshot;
- director regression tests cover solo through four-player sessions.

## Lane E — Progression, inventory, and account persistence

Owner: progression/platform agent.

### V10-META-01 — Persistent profiles and account storage

Status: `BACKLOG`

Replace temporary/in-memory profile handling with a secure persistence layer for profile, species, appearance, class preferences, cosmetics, unlocks, inventory, and progression.

Dependencies: `V10-FOUNDATION-02`, secure invitation/account decision.

Acceptance criteria:

- passwords are never stored in plaintext;
- writes are atomic and idempotent;
- reconnect and duplicate-request tests do not duplicate rewards or items;
- the persistence boundary is unavailable-safe and observable.

### V10-META-02 — Inventory, equipment, and loadouts UI

Status: `BACKLOG`

Complete runtime inventory/equipment integration, loadout slots, comparison UI, sorting/filtering, stash behavior, and safe item replacement.

Dependencies: `V10-META-01`, `V10-COMBAT-02`.

Acceptance criteria:

- all item mutations are server-authoritative and atomic;
- equipped weapon/skill presentation matches the authoritative loadout;
- full inventory, disconnect, reconnect, and duplicate-click paths are tested;
- the UI exposes rarity, affixes, skill compatibility, and source.

### V10-META-03 — Long-term unlocks and collections

Status: `BACKLOG`

Add account-level unlocks for species, palettes, cosmetics, weapons, skill variants, achievements, bestiary, and collection progress without affecting competitive/session fairness unless explicitly designed.

Dependencies: `V10-META-01`, `V10-CREATOR-01`, `V10-COMBAT-03`, `V10-ENEMIES-02`.

Acceptance criteria:

- unlock grants are idempotent and auditable;
- locked content cannot be selected through client manipulation;
- collection state is included in profile snapshots and migrations;
- UI clearly distinguishes cosmetic unlocks from power progression.

### V10-META-04 — Economy and rewards review

Status: `BACKLOG`

Define any persistent currency, sinks, reward pacing, pity/protection rules, and anti-exploit limits. This task must remain optional until the owner approves an economy direction.

Dependencies: `V10-META-01`, `V10-BIOMES-02`.

Acceptance criteria:

- every currency has a source, sink, cap, and rollback/audit policy;
- no reward can be granted twice through reconnect or replay;
- balance assumptions are documented and testable;
- no monetization is added without a separate product/legal decision.

## Lane F — Production, operations, and release quality

Owner: platform/QA agent.

### V10-PRODUCTION-01 — Web deployment and WSS

Status: `BACKLOG`

Move from local HTTP/WS to a documented production Web deployment with TLS/WSS, environment separation, secrets handling, health checks, and rollback.

Dependencies: `V10-META-01`, owner hosting decision.

Acceptance criteria:

- production credentials are not committed;
- WSS handshake, version rejection, reconnect, and graceful shutdown are tested;
- deployment can be rolled back to the previous known-good build;
- operational runbooks are stored in `docs/`.

### V10-PRODUCTION-02 — Observability and replay diagnostics

Status: `BACKLOG`

Add structured server logs, session IDs, combat/event traces, error categories, metrics, and a privacy-safe deterministic debug/replay fixture.

Dependencies: `V10-FOUNDATION-03`, `V10-PRODUCTION-01`.

Acceptance criteria:

- a reported combat or reward issue can be traced by session/request ID;
- sensitive account data is redacted;
- deterministic fixtures reproduce balance and director bugs;
- log volume and retention are bounded.

### V10-PRODUCTION-03 — Performance and capacity budget

Status: `BACKLOG`

Set browser frame-time, memory, network, server tick, active-unit, VFX, and asset-size budgets for 1–4 players and the maximum intended session.

Dependencies: `V10-BIOMES-01`, `V10-ENEMIES-01`, `V10-COMBAT-05`.

Acceptance criteria:

- automated smoke checks fail when critical budgets regress;
- the game remains readable and responsive at four players;
- asset import and Web export sizes are tracked;
- performance-sensitive VFX degrade gracefully.

### V10-PRODUCTION-04 — Security, abuse, and recovery review

Status: `BACKLOG`

Review authentication, authorization, input validation, replay/duplicate requests, rate limits, session isolation, persistence integrity, and recovery procedures.

Dependencies: `V10-META-01`, `V10-PRODUCTION-01`.

Acceptance criteria:

- all client-provided IDs, values, and timestamps are validated;
- unauthorized account/session/item access is rejected and logged;
- rate limits cover handshake, attack, upgrade, pickup, revive, and profile writes;
- recovery runbooks are tested against a staging fixture.

### V10-RELEASE-01 — 1.0 acceptance and regression gate

Status: `BACKLOG`

Create the final release checklist, test matrix, browser compatibility matrix, asset/license audit, migration rehearsal, performance report, and owner sign-off process.

Dependencies: all lanes.

Acceptance criteria:

- all 1.0 must-have tasks are complete or explicitly waived;
- full unit/integration/runtime/browser test suites pass;
- no unresolved critical security, data-loss, or progression-duplication issue remains;
- `releases.md`, `docs/TASK_STATUS.md`, and `docs/ASSET_REGISTRY.md` match the shipped build.

## Suggested parallel assignment

| Agent | Initial lane | Safe first tasks |
|---|---|---|
| Agent A | Shared contracts | `V10-FOUNDATION-01`, `V10-FOUNDATION-02` |
| Agent B | Characters/assets | `V10-CREATOR-01`, asset registry preparation |
| Agent C | Combat/content | `V10-COMBAT-01`, `V10-COMBAT-02` |
| Agent D | Enemies/world | `V10-ENEMIES-01`, `V10-BIOMES-01` |
| Agent E | Persistence/meta | `V10-META-01`, `V10-META-02` |
| Agent F | Operations/QA | `V10-PRODUCTION-01`, `V10-PRODUCTION-03` |

Agents should not implement the same shared contract in parallel. Once `V10-FOUNDATION-01` is merged, each lane can branch from the agreed registry schema and continue independently.

## Owner decisions required before implementation

- Which additional animal species are definitely in 1.0 beyond the four MVP species?
- Which new weapon families are must-have versus optional?
- Is 1.0 still desktop browser only, or should it add mobile/gamepad/Steam support?
- Is there persistent currency, or only unlocks and collections?
- Which hosting/database provider and account recovery policy are approved?
- Which assets require authored `.glb` models and which may remain procedural?

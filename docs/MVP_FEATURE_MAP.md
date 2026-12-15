# MVP feature map

This map turns the current implementation status into a practical feature plan. The MVP target is a private desktop-browser game for up to four invited friends, with one complete approximately two-hour session loop. New features should be evaluated against that loop before being added.

## MVP definition

An invited player can authenticate, enter a room, create/select a character, start a session, move and fight with server authority, collect and equip loot, level up, revive or reconnect, defeat an event/boss, and reach a clear session result. The host can restart the session and the client can be run from a reproducible Web export.

## Priority P0 — required before friend playtest

### F-01 Session lifecycle and room control

Flow: authenticated lobby → room ready → host starts → active run → success/failure → summary → new run.

Remaining work: explicit start/end messages, host-only start validation, late-join rejection during an active run, clean session reset, and a client summary state.

Dependencies: existing allowlist, lobby, new-session reset, persistence runtime.

Acceptance: two to four allowlisted accounts can start one run, cannot join after the start boundary, see the same terminal result, and start a fresh run without stale XP, inventory, enemies, or event state.

### F-02 Complete browser playtest path

Flow: Web export → two browser windows → authenticated handshake → movement → combat → reconnect → session end.

Remaining work: execute the browser-capable smoke, fix only reproducible integration defects, and record environment prerequisites.

Dependencies: Web export, WSS/HTTPS configuration, current client/server protocol.

Acceptance: a real desktop browser test covers two clients and has a repeatable command/checklist result.

### F-03 Authoritative combat loop

Flow: input → validated attack/skill payload → server range/cooldown/state check → damage/effect → enemy state → XP/loot → HUD.

Remaining work: verify all current weapon/skill IDs through the live path, ensure rejected attacks never grant rewards, and add an end-to-end combat smoke.

Dependencies: combat idempotency, equipment modifiers, enemy AI, reward HUD.

Acceptance: sword and staff runs are playable; duplicate, stale, out-of-range, invalid-skill, dead-target, and wrong-loadout requests are rejected deterministically.

### F-04 Loot, equipment, and progression loop

Flow: enemy defeat → loot spawn → distance/ownership pickup → inventory → equip → authoritative stat change → level-up offer → HUD.

Remaining work: inventory persistence, equipment/loadout HUD, equip feedback, and a restart integration test.

Dependencies: inventory runtime, equipment rules, persistence, progression.

Acceptance: a player can collect, equip, reconnect, and continue with the same valid inventory/equipment without client-controlled stats.

### F-05 Death, revive, disconnect, and recovery

Flow: damage → downed/dead → team or solo revive → temporary disconnect protection → reconnect → continue/end.

Remaining work: live multi-client verification and a single recovery smoke covering HP, tokens, cooldowns, inventory, and event state.

Dependencies: existing revive rules, reconnect grace, player-state HUD.

Acceptance: no duplicate character, lost progression, free revive, or stale client state occurs across each recovery branch.

### F-06 Session result and restart safety

Flow: final boss/event result → rewards once → summary → explicit reset → clean new session.

Remaining work: terminal reward idempotency through the live runtime, summary presentation, and reset cleanup for all runtime registries.

Dependencies: director protocol, persistence, progression, inventory, session reset.

Acceptance: retrying terminal messages cannot duplicate XP/loot, and a new session starts with no stale enemies, effects, offers, or pickup replay cache.

## Priority P1 — required for a credible MVP build

### F-07 Movement and world interaction

Add authoritative obstacle collision for intact forest fences, local presentation for destroyed fences, and a movement smoke against world bounds and obstacles.

### F-08 Effects and readability HUD

Display authoritative statuses, rune/relic slots, elemental reactions, cooldown/resource feedback, and director objectives without calculating damage or duration on the client.

### F-09 Creator and loadout usability

Finish creator browser smoke, clear validation errors, profile confirmation, equipment slots, and safe fallbacks for missing authored assets.

### F-10 Performance and observability gate

Run the four-player entity budget, bounded AI cadence, message/replay cache limits, server event traces, and a basic soak test before friend playtest.

### F-11 Asset integration pass

Keep authored weapon/enemy/forest/character assets optional and fallback-safe, then verify import metadata, scale, camera readability, and licenses in a browser scene.

### F-12 Release and recovery checklist

Produce one command for static checks, full tests, Web export, local server startup, and manual two-browser verification. Record known limitations instead of hiding warnings.

## Priority P2 — defer until MVP feedback

- Additional weapon families and a larger skill tree.
- More species, cosmetic slots, pets, mounts, or procedural character customization.
- Additional biomes, bosses, events, and enemy families.
- Ranked play, public matchmaking, chat, social reporting, Discord integration, Steam, mobile, and gamepad support.
- Complex account recovery, admin panel, currencies, collections, achievements, and long-term meta progression.

## Recommended execution order

1. F-01 and F-06: make start/end/reset authoritative and complete.
2. F-02: verify the real browser path early, before adding content.
3. F-03 and F-04: validate the combat-to-loot-to-progression loop.
4. F-05: run recovery branches with two clients.
5. F-07 through F-12: close usability, performance, asset, and release gaps.
6. Only after a friend playtest, select P2 work from observed problems rather than adding breadth speculatively.

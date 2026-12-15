# MVP closure task pack

This queue is derived from `docs/MVP_FEATURE_MAP.md`, `docs/MVP_RELEASE_CHECKLIST.md`, and the current `docs/TASK_STATUS.md`. It covers the remaining end-to-end gaps before invited-friend playtest. These tasks are not a replacement for the visual queue or the existing T01–T15 rows.

Task IDs and ownership live only in `docs/AGENT_TASK_BOARD.md`. This file contains the detailed briefs and execution order for the `M01–M10` rows; do not create another sprint or closure backlog for the same work.

## Shared rules

- Claim the matching `M` row in `docs/AGENT_TASK_BOARD.md` before editing.
- Inspect the working tree and avoid files currently owned or modified by another agent.
- Preserve server authority, invite-only access, deterministic tests, and existing procedural fallbacks.
- Treat stable frame pacing as a release gate: target 60 FPS on the reference desktop browser and no sustained drop below 45 FPS in the representative four-player encounter.
- Add focused unit/integration/runtime coverage for behavior changes. Update `docs/TASK_STATUS.md` and English `releases.md`.
- A browser smoke may expose a defect, but do not broaden a smoke task into an unrelated refactor. Create a follow-up row for a separate defect.

## Queue

| ID | Priority | Task | Scope | Dependencies |
|---|---|---|---|---|
| M01-SESSION-LIFECYCLE | P0 | Complete authoritative lobby → active → terminal session lifecycle | session protocol, server session, client session HUD, integration tests | T06, T12, T14 |
| M02-TERMINAL-RESET | P0 | Make terminal rewards and fresh-run reset complete and idempotent | server session/director/progression/loot, reset integration tests | M01, T07, T08, T12, T14 |
| M03-LIVE-COMBAT-SMOKE | P0 | Verify the complete browser combat-to-reward loop for sword and staff | runtime/browser smoke, client/server integration | T05, T09, T12 |
| M04-RECOVERY-SMOKE | P0 | Verify downed, revive, disconnect, reconnect, and state preservation with two clients | runtime/browser smoke, recovery fixtures | T02, T06, T11 |
| M05-CREATOR-ROUTING | P0 | Route creator and new-session flow from the real main Web scene | client main/creator/session, browser smoke | T14, T14-CREATOR-BROWSER-SMOKE |
| M06-EFFECT-LIVE-DELIVERY | P1 | Deliver authoritative effect snapshots through the live runtime and render them in browser | protocol/server movement/client effects, integration/browser smoke | T10, V08 |
| M07-FOUR-PLAYER-SOAK | P1 | Run a bounded four-player encounter soak with entity/message/replay budgets | scripts, runtime harness, observability docs | T12-PERFORMANCE, T01-OBSERVABILITY |
| M08-WEB-RELEASE-GATE | P0 | Produce one repeatable local command/checklist for tests, export, server, and browser smoke | scripts, CI/release docs | T01, T02, T15 |
| M09-AUTHORED-RUNTIME-IMPORT | P1 | Verify approved authored assets in the actual browser scene with safe fallbacks | assets, client visual resources, presentation smoke | T13, V12-V14 |
| M10-FRIEND-PLAYTEST-PACK | P0 | Prepare the invited-friend test build, account matrix, scenario sheet, and issue template | docs, seed accounts, release evidence | M01-M09 |

## Recommended execution order

Use the existing rows as the single source of truth. Do not create a second sprint task for the same scope.

1. `M01-SESSION-LIFECYCLE` and `M05-CREATOR-ROUTING` — make the real Web main flow reach active gameplay.
2. `M02-TERMINAL-RESET` — close the run, deliver rewards once, and start cleanly again.
3. `V03-HUD-SHELL`, `V04-PLAYER-STATS-HUD`, `V04-HEALTH-BAR`, `V07-SKILL-BAR`, `V10-OBJECTIVES-HUD`, and `V10-RUN-TIMER` — make the current slice understandable while playing.
4. `V29-V39`, `V09-ITEM-INVENTORY-UI`, and `V09-CHARACTER-EQUIPMENT` — finish the generated item/equipment presentation without adding content breadth.
5. `V05-COMBAT-FLOATING-TEXT`, `V06-COMBAT-IMPACT-FEEDBACK`, and `V26-AUDIO-FEEDBACK` — make combat outcomes readable and satisfying.
6. `M03-LIVE-COMBAT-SMOKE`, `M04-RECOVERY-SMOKE`, and `M06-EFFECT-LIVE-DELIVERY` — validate the real two-client loop.
7. `M07-FOUR-PLAYER-SOAK` and `M09-AUTHORED-RUNTIME-IMPORT` — verify stable FPS/frame pacing and actual runtime assets.
8. `M08-WEB-RELEASE-GATE` and `M10-FRIEND-PLAYTEST-PACK` — produce the testable build and handoff scenario.

The playtest bar is: two invited players can enter from the exported Web main scene, complete or fail one run, see correct combat/loot/progression/recovery feedback, and restart without stale state. More biomes, classes, bosses, and item breadth remain deferred until after this playtest.

## Detailed acceptance criteria

### M01 — Session lifecycle

Implement or verify explicit server-authoritative state transitions for lobby ready, host start, active run, success, failure, summary, and new-run availability. Reject late joins after the active boundary and make every client converge on the same terminal state. Acceptance: two to four allowlisted accounts see the same lifecycle and invalid transitions have stable rejection reasons.

### M02 — Terminal reward and reset

Ensure terminal rewards are delivered once, terminal messages are idempotent, and a fresh run clears enemies, effects, offers, pickup replay state, temporary disconnect state, and stale HUD data. Acceptance: repeating terminal messages or reconnecting around the terminal boundary does not duplicate XP, loot, or rewards; a new run starts cleanly.

### M03 — Live combat smoke

Run sword and staff through the real Web export and server. Cover valid attacks, cooldown, range, wrong loadout, dead target, enemy despawn, hit/death presentation, XP, reward, and loot. Acceptance: rejected requests never create damage, XP, loot, floating hit feedback, or duplicate rewards.

### M04 — Recovery smoke

Use two browser clients to cover damage, downed state, teammate revive, solo/token behavior, disconnect grace, reconnect, and expired grace. Verify HP, level, inventory, equipment, cooldowns, effects, and event state. Acceptance: no duplicate player entity, free revive, lost progression, or stale state remains.

### M05 — Creator routing

Expose creator/profile confirmation and new-session reset from the actual main Web flow, not only a standalone scene. Preserve invite-account validation and server-side profile persistence. Acceptance: a friend can open the exported game, select a character, confirm, start a run, and return to a clean new session without manual scene launching.

### M06 — Live effects

Connect authoritative status/rune/relic/reaction snapshots to the live movement/session transport and shared arena HUD. Preserve bounded expiry and avoid client-side duration authority. Acceptance: a browser client sees applied, stacked, expired, and reconnect-restored effects with stable IDs and no duplicate presentation.

### M07 — Four-player soak

Run a short deterministic encounter with four clients and representative enemies/effects/loot. Record FPS/frame-time percentiles, entity count, message count, AI cadence, replay-cache size, presentation node count, and browser responsiveness. Acceptance: the reference browser targets 60 FPS with no sustained drop below 45 FPS, budgets from the balance/performance docs hold, no unbounded growth appears, and limitations are recorded rather than hidden.

### M08 — Web release gate

Provide a documented local command or sequence that checks static diagnostics, full tests, Web export, server startup, account prerequisites, and the two-browser smoke. Keep live-network checks opt-in but explicit. Acceptance: a fresh developer can follow the docs and produce evidence without modifying repository source or staging generated output.

### M09 — Authored runtime import

Load the approved character, enemy, weapon, forest, VFX, and UI assets in the actual browser scene. Verify scale, camera readability, animation/state fallback, import metadata, and missing-asset behavior. Acceptance: approved assets are visible in runtime, generated concepts remain non-runtime unless reviewed, and a missing optional asset never prevents loading.

### M10 — Friend playtest pack

Prepare a short scenario sheet for invited players: login, creator, start, move, fight, loot, equip, level-up, revive, disconnect/reconnect, event, defeat/victory, and restart. Include seeded account names, expected outcomes, issue-report fields, and the exact build/test date. Acceptance: a non-developer can execute the playtest and report a reproducible issue with enough evidence for an agent to claim follow-up work.

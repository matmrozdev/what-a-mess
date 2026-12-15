# Release history

## [0.1.101] — Loot lifecycle and equip validation hardening — 2026-12-15

Type: `fix` / `network` / `test` / `docs`

- Rejected broken weapons before mutating the authoritative combat loadout, closing a server-side inventory/loadout inconsistency.
- Replaced the obsolete client `pickup_result` branch with the canonical `loot_pickup_result` protocol message for accepted and rejected pickup feedback.
- Added `loot_despawn` messages so pickup and requested expiry paths remove world loot from every connected client exactly once; the picker still receives its private inventory snapshot.
- Added protocol, runtime, and combat regression coverage, and documented the remaining periodic-cleanup broadcast and full equip-transaction tasks.
- Verified with the full Godot test runner: all tests passed. One pre-existing non-fatal typed-array diagnostic remains in `creator_polish_presenter_test.gd`.

## [0.1.102] — Periodic loot expiry broadcast — 2026-12-15

Type: `fix` / `network` / `test`

- Added the server-loop TTL cleanup call so expired world loot is removed without waiting for another pickup intent.
- Broadcasts one authoritative `loot_despawn` message per expired item to all connected clients.
- Preserves deterministic cleanup ordering from `InventoryService` and keeps client inventory authority unchanged.

## [0.1.103] — Atomic equip flow — 2026-12-15

Type: `fix` / `server` / `test`

- Added a non-mutating inventory equip validation step before combat loadout mutation.
- Added combat loadout snapshot restoration when the final inventory mutation rejects unexpectedly.
- Added regression coverage for broken-item validation and full loadout snapshot restoration.

## [0.1.104] — Deterministic MVP player-flow gate — 2026-12-15

Type: `test` / `docs`

- Ran the repeatable MVP bug-bash matrix through all unit and integration checks; all tests passed.
- Recorded the remaining live phase explicitly: two-browser transport validation is still pending because the current environment cannot bind the required local socket/HTTP listeners.
- Kept `M13-MVP-PLAYER-FLOW` in progress until the invited-player flow is verified from load-in through reward and reset.

## [0.1.105] — Repeatable Web MVP release gate — 2026-12-15

Type: `test` / `docs`

- Verified `scripts/mvp_release_check.sh` as the single local gate for static validation, deterministic tests, client presentation smokes, and the two-hour balance fixture.
- Kept live two-client smoke explicitly opt-in because it requires a socket-capable environment; no generated build output is treated as source or staged automatically.

## [0.1.106] — Authored asset import smoke — 2026-12-15

Type: `test` / `assets` / `presentation`

- Added a runtime smoke that loads every registered authored character, enemy, forest, VFX, weapon, and skill source.
- The smoke also instantiates the live arena and verifies that procedural fallbacks remain available when authored assets are presentation-only.
- Generated concept PNGs remain review references and are not promoted to runtime assets.

## [0.1.107] — Authoritative session lifecycle contract — 2026-12-16

Type: `feature` / `server` / `test`

- Added a server-side lobby → active → terminal lifecycle service.
- Allowlisted joins are accepted only in the lobby; late joins and repeated terminal transitions are rejected deterministically.
- Added integration coverage for player count, lifecycle state snapshots, and invalid transitions.

## [0.1.108] — Idempotent runtime run reset — 2026-12-16

Type: `feature` / `server` / `test`

- Added `RunResetService` to clear active combat entities/effects, runtime progression, world loot and pickup replay state, and director events.
- Preserved account-owned inventory while resetting the temporary run state.
- Added integration coverage proving a reset is repeatable and leaves no stale enemy, loot, event, XP, or level state.

## [0.1.109] — Movement runtime reset boundary — 2026-12-16

Type: `fix` / `server` / `test`

- Connected the reset service to an explicit `MovementServer.reset_runtime_run()` boundary.
- Reset now also clears enemy AI/damage registries, revive/disconnect state, defeated-enemy bookkeeping, and stale enemy IDs while preserving registered combat players and account inventory.
- Added coverage that the reset does not leave a stale enemy target available for attack.

## [0.1.87] — Tab upgrade panel and small stat increments — 2026-12-15

Type: `feature` / `ui` / `test`

- Replaced the numeric 1/2/3 level-up choice flow with a reusable upgrade card panel opened with `Tab`.
- Added concrete upgrade labels and effects, including `+1% movement speed`, `+1% damage`, `+1% attack speed`, and `+5 maximum HP`.
- Kept upgrade selection and stat application server-authoritative; the client only sends the selected upgrade intent.
- Updated the HUD hint, revive prompt, presenter tests, runtime smoke, and progression documentation.
- Tests: focused upgrade HUD smoke passes; full runner remains the final verification step for this change.

## [0.1.88] — Character movement and attack animation playback — 2026-12-15

Type: `fix` / `presentation` / `test`

- Fixed the procedural walk cycle so leg and arm movement advances across frames instead of restarting every physics tick.
- Accepted local and remote attack results now restart the character attack animation and weapon effect.
- Remote characters return to idle after reaching their authoritative snapshot target while preserving their last facing direction.
- Added runtime coverage that verifies the walking leg animation advances.

## [0.1.89] — Concept-aligned HUD and inventory styling — 2026-12-15

Type: `ui` / `presentation`

- Applied the approved forest-roguelite visual language to the live HUD using dark green panels, gold/green accent strips, readable hierarchy, contrast, and restrained text shadows.
- Restyled inventory and equipment into bordered panels with occupied/empty item slot cards, gold section headings, item feedback, and preserved tooltips.
- Kept the generated concept image as a visual reference only; runtime UI remains native Godot controls and authoritative data flows are unchanged.
- Tests: HUD shell smoke and equipment HUD smoke pass; full runner and browser visual QA remain part of the final MVP gate.

## Versioning

The project uses `0.x` versions until MVP. Version `0.1` represents the technical foundation and first testable skeleton, not a finished game. Version `0.3` is the MVP target with the agreed playable content, multiplayer, loot, progression, and stability testing.

- `0.1.x` — project foundation, domain rules, tests, and code structure;
- `0.2.x` — working multiplayer vertical prototype;
- `0.3.x` — MVP with the agreed playable content.

## [0.1.26] — Repository language standardization — 2026-12-15

Type: `docs` / `chore`

Translated repository documentation, release history, project comments, and user-facing generated item names to English. Technical identifiers and the project name remain unchanged.

## [0.1.0] — Project foundation — 2026-12-15

Type: `feature` / `chore`

One coherent task/PR: repository setup and implementation rules before building the multiplayer prototype.

- Created the minimal Godot 4 client/server/shared project;
- added feature-based structure, clean-code rules, and separation of responsibilities;
- added session, revive, reconnect, team-scaling, progression, level-100, and XP rules;
- added unit/integration test runner, CI validation, and safe ignore rules;
- recorded browser, invitation-account, and no-Discord-OAuth decisions.

## [0.1.1] — Handshake contract — 2026-12-15

Type: `feature`

Added versioned `hello` messages, bounded JSON encoding/decoding, handshake validation, client/server bootstrap adapters, and protocol/integration tests.

## [0.1.2] — WebSocket transport adapter — 2026-12-15

Type: `feature`

Connected the handshake contract to client/server WebSocket adapters, connection states, headless server entrypoint, and environment-configured port handling.

## [0.1.3] — Arena and authoritative movement — 2026-12-15

Type: `feature`

Added sanitized movement intent, speed and arena bounds, authoritative position service, first 3D arena, camera, lighting, player placeholder, WASD input, and movement tests.

## [0.1.4] — Movement synchronization — 2026-12-15

Type: `feature`

Added `movement_intent` and `position_snapshot`, authoritative server updates, headless `MovementServer`, and protocol tests.

## [0.1.5] — Stat and combat rules — 2026-12-15

Type: `feature`

Added stat resolution, damage mitigation, minimum damage, cooldown rules, stat requirements, deterministic RNG, and unit tests.

## [0.1.6] — Basic attack and CombatService — 2026-12-15

Type: `feature`

Added sword/staff damage and cooldowns, attack readiness validation, player/enemy registration, server-side damage resolution, resistance, HP updates, and combat tests.

## [0.1.7] — Attack intent protocol — 2026-12-15

Type: `feature`

Added `attack_intent` and `attack_result`, server-owned stats/time, a single test enemy, and protocol coverage for attack messages.

## [0.1.8] — Lobby and reconnect — 2026-12-15

Type: `feature`

Added four-player lobby cap, account allowlist, persistent session account ID, player snapshots, reconnect validation, and lobby/session tests.

## [0.1.9] — Shared XP and individual levels — 2026-12-15

Type: `feature`

Added shared session XP, individual levels and offers, deterministic offers based on session/account/level, server-side offer validation, and progression tests.

## [0.1.10] — Weapon and affix generator — 2026-12-15

Type: `feature`

Added deterministic sword/staff generation, compatible skills, rarity-based affix counts, deterministic IDs/seeds, names, and generator tests.

## [0.1.11] — Backpack and atomic pickup — 2026-12-15

Type: `feature`

Added 24–60 slot backpack limits, private/public loot, 60-second TTL, atomic pickup, and protection against duplication, unauthorized pickup, and full inventories.

## [0.1.12] — Statuses, runes, and reactions — 2026-12-15

Type: `feature`

Added stack-limited elemental statuses, expiry, fire/gas, fire/lightning, and ice/impact reactions, one-rune and one-relic rules, and effect tests.

## [0.1.13] — Downed state, revive, and tokens — 2026-12-15

Type: `feature`

Added alive/downed/spectator states, player-count token capacity, ally revive with one-token cost, solo five-second auto-revive, 50% HP restoration, and session tests.

## [0.1.14] — Spawn director and events — 2026-12-15

Type: `feature`

Added enemy families and variants, base HP/damage/threat, time-based spawn budget, 120-unit cap, player-count scaling, five event types, event outcomes, and director tests.

## [0.1.15] — Animal presentation and forest foundation — 2026-12-15

Type: `feature`

Added the shared rig/animation contract, animal presentation placeholder, deterministic forest placement, and visual-contract tests.

## [0.1.16] — Character creator and HUD contract — 2026-12-15

Type: `feature`

Added creator rules, three classes, new-session progression reset, cosmetic preservation, and HUD data contract tests.

## [0.1.17] — Godot 4.8 validation and test runner — 2026-12-15

Type: `fix`

Installed the local Godot 4.8 tool, fixed strict typing issues, corrected authoritative movement tick testing, ignored generated UID files, and verified project import plus the full test runner.

## [0.1.18] — T11 completion and token regeneration — 2026-12-15

Type: `feature`

Completed revive token lifecycle: three-minute regeneration, no-token session end, reconnect preservation, solo/team revive behavior, and regression coverage.

## [0.1.19] — Web export and Godot workflow — 2026-12-15

Type: `feature`

Added the Web export preset, repeatable test/export scripts, local Godot 4.8 export templates, verified Web artifacts, and dependency records. Public hosting remains out of scope.

## [0.1.20] — Real client-server handshake — 2026-12-15

Type: `feature`

Replaced the incompatible multiplayer-peer prototype with a manual `TCPServer + WebSocketPeer` adapter, added text-frame handling, rejected-handshake reporting, and a real client/server handshake smoke test.

## [0.1.21] — Two-client movement smoke test — 2026-12-15

Type: `test`

Added a repeatable two-client WebSocket movement test that verifies authoritative position snapshots and remote-player movement.

## [0.1.22] — Remote-player presentation and runtime collisions — 2026-12-15

Type: `feature`

Added local server URL configuration, peer ID in the handshake, interpolated remote-player views, networked local input, gravity, runtime floor-collision test, and two-client scene presentation smoke test.

## [0.1.23] — First server-authoritative attack — 2026-12-15

Type: `feature`

Integrated attack intents into the main session server, added Space input, enemy placeholder, broadcast attack results, enemy defeat handling, and combat smoke test.

## [0.1.24] — Enemy cycle, XP, and loot — 2026-12-15

Type: `feature`

Added enemy defeat protection, shared `25 XP` reward, deterministic common sword loot, one-time reward protection, client enemy hiding, and a four-attack end-to-end smoke test.

## [0.1.25] — Asset visual-direction concept — 2026-12-15

Type: `asset`

Added the original [visual direction concept](assets/concepts/visual-direction-v0.1.png) for the hero and enemy, plus [asset registry](docs/ASSET_REGISTRY.md). It is a review concept, not a final runtime model or sprite.

## [0.1.35] — Procedural animal models, weapons, and skill visuals — 2026-12-15

Type: `asset` / `feature`

- Added four selectable procedural low-poly animal models: fox, wild boar, deer, and badger, all using shared proportions and hitbox expectations.
- Added shared runtime animation states: `idle`, `walk`, `attack`, `hurt`, `downed`, and `dead`.
- Added procedural sword/staff weapon presentation and short readable visuals for class and generated loot skills without changing server-authoritative combat rules.
- Added the character roster concept and updated the asset registry, task status, and runtime asset contracts for parallel agents.
- Full Godot unit/integration test runner passes. Browser/WebSocket scene verification remains environment-dependent.

## [Unreleased]

Next entry should cover multi-enemy spawning through the director, enemy AI, and the first real Web-export browser test.

## 0.1.71 — Director event HUD smoke

- Added a runtime smoke for active director events, successful terminal rewards, and failed events without rewards.
- Included the director event smoke in `scripts/mvp_release_check.sh` alongside the existing MVP presentation checks.
- Full unit/integration tests and the MVP release check pass; live browser verification remains environment-dependent.

## 0.1.72 — Reproducible MVP release gate

- Fixed the clean-snapshot release check for relative `GODOT_BIN` paths by normalizing the pinned executable before creating the snapshot.
- Added tooling assertions for the external executable contract; the isolated MVP release gate now passes from the repository snapshot.

## 0.1.73 — Static diagnostics checker

- Added `scripts/check_static_warnings.sh`, which keeps Godot diagnostics visible on stderr and fails on script load or parse errors.
- Added tooling coverage for the checker; environment-only listener errors are not treated as source diagnostics.
- CI integration remains a separate follow-up because the shared CI script currently contains another agent's uncommitted changes.

## 0.1.38 — Enemy runtime protocol and AI

- Added authoritative enemy spawn, despawn, and state messages carrying catalog identity, position, and HP.
- Connected the runtime director to enemy AI targeting, movement, attack range, and cooldown handling.
- Integrated enemy AI with `CombatService` and `EnemyDamageService` while preserving server authority over damage and defeat.
- Added protocol, AI, and runtime integration coverage; client-side spawn presentation remains for the next task.
## 0.1.27 — Local Web development launcher

- Added `scripts/dev_web.sh` to export the Web client and start the local authoritative WebSocket server plus a static HTTP server together.
- Documented the two-browser local verification flow in the repository README.
- Kept deployment and WSS explicitly outside this local MVP workflow.
- Verified the exported client in two local browser tabs with no browser console errors; both tabs rendered the arena and separate player placeholders.
- Ignored Godot-generated asset import metadata so local exports do not dirty the repository.

## 0.1.28 — Movement intent validation smoke

- Extended the two-client movement smoke test to send an intentionally oversized movement vector.
- Asserted that authoritative server movement remains within the expected bounded displacement.
- Kept movement validation in the shared movement rules and reused the existing runtime client.

## 0.1.29 — Transport account allowlist

- Added optional account/token credentials to the WebSocket handshake.
- Added server-side allowlist configuration through `CO_ZA_SZPONT_ACCOUNTS`.
- Kept unauthenticated handshakes available only for explicit local development when the variable is unset.
- Added integration coverage for accepted and rejected credentials.
- Updated the real WebSocket handshake smoke to run with an allowlisted account/token pair.
- Preserved authenticated player state and progression across a temporary transport disconnect; a later connection for the same account replaces the old peer state.

## 0.1.30 — Minimal gameplay HUD

- Added a lightweight in-game HUD for connection state, player id, shared XP, and keyboard controls.
- Kept presentation limited to the current MVP loop and reused the existing arena scene.

## 0.1.31 — Runtime progression offers

- Added server-authoritative progression state messages containing shared XP, level, and deterministic upgrade offers.
- Added validated upgrade intents and preserved progression when an account reconnects.
- Added a minimal client offer display with `1`/`2`/`3` keyboard selection.

## 0.1.32 — Applied upgrade effects

- Added shared upgrade effect rules for damage, attack speed, maximum HP, and movement speed.
- Applied selected upgrades on the authoritative server to combat cooldowns, damage, and movement speed.
- Exposed the updated stats in the client HUD and added unit/integration coverage.

## 0.1.33 — Runtime health state

- Added authoritative player-state messages for HP, max HP, alive/downed state, revive tokens, and session end.
- Connected the existing revive service to the live server lifecycle, including solo auto-revive and teammate revive intents.
- Added a client health/downed HUD and protocol/integration coverage.
- Kept T11 in progress until enemy damage and complete revive interaction UI are integrated.

## 0.1.34 — Teammate revive interaction

- Added a client-side session controller that tracks downed teammates and sends a validated revive intent when the player presses `R`.
- Added a contextual HUD hint for the revive interaction without coupling session logic to character presentation or asset code.
- Included a stable `peer-*` account identifier in accepted local-development handshakes so health and revive state work without configured accounts.
- Added scene smoke coverage and kept T11 in progress until enemy damage is connected to the runtime player-state service.

## 0.1.35 — Enemy damage and downed state integration

- Added a server-side enemy damage service with range checks and attack intervals.
- Connected enemy contact damage to authoritative player HP and downed-state transitions.
- Added unit/integration coverage for proximity attacks, cooldown timing, HP reduction, and lethal damage.
- Marked T11 complete; T12 remains focused on director-driven enemy spawning, AI, and runtime enemy presentation.

## 0.1.36 — Director runtime bridge

- Connected the spawn director to the authoritative server loop and connected-player scaling.
- Registered director-spawned enemies with the catalog, combat service, and enemy damage service.
- Kept T12 in progress until enemy spawn messages, AI movement, and client scene presentation are implemented.

## 0.1.37 — Client enemy presentation

Type: `feature`

- Added client-only enemy views with hit flash/recoil, death fade/shrink, and delayed despawn cleanup.
- Prepared the arena client for the existing `enemy_spawn`, `enemy_state`, and `enemy_despawn` message shapes without changing server authority or protocol code.
- Added scene coverage for enemy spawn, state updates, and despawn cleanup.

## 0.1.38 — Client combat presentation

Type: `feature` / `asset`

- Connected the local player attack path to the existing `CombatVisual` weapon and skill presentation.
- Added attack-result-driven enemy hit/death presentation coverage without changing authoritative combat.
- Included the presentation smoke test in the client scene smoke launcher.
- Kept authoritative combat, protocol, and movement server implementation unchanged in this change.

## 0.1.39 — Player skill presentation wiring

Type: `feature` / `asset`

- Scope: client-only presentation for the existing player attack path and skill IDs.
- Changed files/folders: `client/features/characters/animal_visual.gd`, `client/features/movement/player_controller.gd`, and the existing `client/features/combat/combat_visual.gd` dependency; updated `docs/TASK_STATUS.md`.
- Tests: client presentation smoke passed with player attack, enemy hit reaction, enemy state update, and delayed despawn coverage; the full Godot runner is currently blocked by unrelated parse errors in concurrently modified server/test files.
- Limitations: no authoritative combat, protocol, server, movement-server, or balance changes; the WebSocket scene launcher remains environment-dependent when socket creation is blocked by the sandbox.

## 0.1.40 — Client inventory presentation

Type: `feature`

- Scope: client-only inventory panel with capacity, item slots, loot insertion, and pickup feedback.
- Changed files/folders: `client/features/inventory/`, `client/features/arena/arena.gd`, and `tests/runtime/client_inventory_smoke.gd`; updated `docs/TASK_STATUS.md` and the task board.
- Tests: `./scripts/test.sh` and the client inventory presentation smoke test passed.
- Limitations: item mutations remain server-authoritative; this change adds no server inventory flow, equipment/loadout actions, or network protocol constants.

## 0.1.41 — Procedural forest environment slice

Type: `feature` / `asset`

- Scope: client-side forest presentation with ground cover, paths, trees, bushes, a cabin, and destructible fence segments.
- Changed files/folders: `client/features/forest/`, `client/features/arena/arena.tscn`, `shared/features/world/`, `tests/unit/world/`, and `tests/runtime/forest_map_smoke.gd`; updated the asset registry and task status.
- Tests: `./scripts/test.sh` and the standalone forest map smoke test pass.
- Limitations: environment art is procedural placeholder content; the full arena smoke remains blocked by unrelated concurrent parse errors in `client/features/arena/arena.gd`, and no server collision authority was added.

## 0.1.40 — Server-authoritative attack range

- Added weapon-family attack ranges for sword and staff attacks.
- Validated attacker and enemy positions on the authoritative server before applying damage.
- Added coverage for valid attacks, out-of-range attacks, and attacks targeting despawned enemies.
- Kept client presentation and asset files outside this change.

## 0.1.41 — Enemy AI target locking and archetypes

- Scope: extended server-authoritative enemy AI with stable target lock/hysteresis, deterministic tie-breaking, disconnect retargeting, arena-bound movement, and normal, jumping, giant, and archer archetype profiles sourced from `EnemyCatalog`.
- Changed files/folders: `server/features/enemies/`, `tests/unit/enemies/`, `tests/integration/enemies/`, and `tests/test_runner.gd`.
- Tests: full Godot test runner passes, including target lock, disconnect, bounds, cooldown, catalog, and archetype integration coverage.
- Limitations: runtime integration remains with the main agent; no changes were made to `movement_server.gd`, the network protocol, client, assets, or existing `EnemyDamageService`.

## 0.1.42 — Enemy AI performance budget

- Added a server-side cap of 120 active AI enemies and a deterministic per-tick update budget of 64 entities with rotating cadence.
- Added performance statistics for active entities, processed/skipped updates, configured budget, and tick count.
- Changed files/folders: `server/features/enemies/`, `tests/unit/enemies/`, `tests/test_runner.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`.
- Tests: full Godot test runner passes, including entity-cap and update-cadence coverage.
- Limitations: no runtime benchmark harness or changes to `MovementServer`, network protocol, client, assets, or shared contracts.

## 0.1.42 — Authoritative skill and weapon payload validation

Type: `security` / `feature`

- Added canonical weapon-family and skill compatibility rules for sword and staff attack payloads.
- Validated unknown weapon families, unknown skills, and cross-family skills before cooldown, range, or damage processing on the server.
- Added an optional `skill_id` to attack intents while preserving legacy clients through a family default skill.
- Added unit and integration coverage for valid, invalid, incompatible, and legacy payloads.
- Added shared agent collaboration rules and a claimable task board at `AGENTS.md` and `docs/AGENT_TASK_BOARD.md`.
- Tests: `./scripts/test.sh` passes; the runner still reports its existing expected invalid-JSON log and ObjectDB leak warning.

## 0.1.43 — Authoritative kill rewards and XP HUD

Type: `feature`

- Scaled kill XP from the authoritative server according to the active player count while preserving the solo reward baseline.
- Added structured defeat reward data containing XP, killer, defeated enemy, and loot references.
- Updated the client HUD to display the reward immediately while keeping progression state as the authoritative XP source, preventing duplicate local XP increments.
- Added unit coverage for XP scaling and protocol coverage for reward payloads.
- Tests: `./scripts/test.sh` and the client presentation smoke pass. The combined client scene smoke remains environment-dependent when local socket creation is blocked.

## 0.1.44 — Temporary disconnect player protection

Type: `fix` / `feature`

- Removed disconnected peers from active movement and combat simulation immediately, preventing enemy AI from damaging an offline player.
- Preserved the player's authoritative position, stats, progression, and revive state during a 15-second reconnect grace period.
- Restored the account on reconnect without resetting the character; expired disconnected accounts are removed from active revive state.
- Added session-rule and revive-service coverage for the protection contract.
- Tests: `./scripts/test.sh` passes; the runner retains its existing expected invalid-JSON log and ObjectDB leak warning.

## 0.1.46 — Structured server observability

- Scope: added a deterministic, bounded server observability service for join, combat, reward, and disconnect events, including session/request correlation and event counters.
- Changed files/folders: `server/features/observability/`, `tests/unit/observability/`, `tests/integration/observability/`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `docs/AGENT_TASK_BOARD.md`.
- Tests: `./scripts/test.sh` passes, including unit and integration observability coverage; the runner retains its existing expected invalid-JSON log, unavailable `user://` log-file warning, and ObjectDB leak warning.
- Limitations: this change does not wire logging into existing runtime services, change the network protocol, alter client/assets, or add persistence/export sinks; runtime integration remains a follow-up for the owning server agent.

## 0.1.45 — Runtime inventory and loot integration

Type: `feature`

- Connected authoritative enemy-defeat loot generation to `InventoryService` world items with owner and position metadata.
- Added loot spawn, pickup intent/result, and inventory-state protocol messages with server-side distance, ownership, expiry, and capacity checks.
- Preserved inventories across reconnects and sent the authoritative inventory snapshot on session join.
- Connected the client inventory panel and `E` pickup interaction to runtime loot messages and pickup feedback.
- Added protocol coverage; existing inventory service integration coverage remains green.
- Tests: `./scripts/test.sh`, client presentation smoke, and server script compilation pass. Live socket smoke is unavailable when sandbox socket creation is blocked.

## 0.1.45 — Forest environment slice and destructible fence rules

- Scope: added a procedural forest map slice with paths, trees, bushes, a cabin, and six fence segments; added shared fence HP and destruction rules.
- Changed files/folders: `client/features/forest/forest_visual.gd`, `client/features/arena/arena.tscn`, `shared/features/world/`, `tests/unit/world/`, `docs/ASSET_REGISTRY.md`, and task documentation.
- Tests: `./scripts/test.sh` passes; Godot editor scene validation passes; client scene smoke remains blocked because local socket creation is unavailable in the sandbox.
- Limitations: fence destruction is currently local presentation plus a shared rule contract; server-authoritative prop synchronization, persistence, authored meshes, and browser verification remain future work.

## 0.1.47 — Upgrade choice feedback

Type: `feature`

- Added an explicit server response for accepted and rejected upgrade choices.
- Added stable rejection reasons for stale, invalid, or unavailable offers.
- Updated the runtime HUD to show whether the selected upgrade was applied or unavailable.
- Added protocol coverage for both successful and rejected upgrade results.
- Tests: `./scripts/test.sh` and the client presentation smoke pass.

## 0.1.48 — Restart-safe account and session persistence boundary

- Scope: added a versioned server persistence service for account and session snapshots with namespace isolation, identifier validation, atomic temporary-file replacement, restart loading, deletion, and fail-closed handling for corrupt state.
- Changed files/folders: `server/features/persistence/`, `tests/unit/persistence/`, `tests/integration/persistence/`, `tests/test_runner.gd`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes, including persistence round-trip, restart, isolation, traversal rejection, deletion, and corrupt-file integration coverage.
- Limitations: existing session/movement runtime services are not wired to the boundary; the default `user://` path and production storage/backup policy require deployment-level configuration. No client, asset, protocol, or network changes were made.

## 0.1.48 — CI quality validation

- Scope: expanded repository CI with static hygiene checks, shell-script syntax validation, Godot 4.8 test execution, and Web export validation.
- Changed files/folders: `.github/workflows/validate.yml`, `scripts/ci_validate.sh`, `docs/CI.md`, `docs/TASK_STATUS.md`, and task documentation.
- Tests: `./scripts/ci_validate.sh --static` and `./scripts/ci_validate.sh --godot` pass locally; Godot retains the existing expected invalid-JSON log, unavailable `user://` log warning, socket warning, and ObjectDB leak warning.
- Limitations: browser/WebSocket smoke tests remain separate because CI and sandbox environments may not provide local sockets or a browser; the workflow downloads Godot and export templates from the pinned official release URL.

## 0.1.49 — MVP balance fixtures

Type: `docs` / `test`

- Scope: documented deterministic two-hour combat and reward planning fixtures for one-to-four players.
- Changed files/folders: `docs/MVP_BALANCE_FIXTURES.md`, `shared/features/scaling/balance_fixtures.gd`, `tests/unit/scaling/balance_fixture_test.gd`, and `tests/runtime/balance_fixture_smoke.gd`; updated `docs/TASK_STATUS.md` and the task board.
- Tests: full Godot test runner and the standalone balance fixture smoke test pass.
- Limitations: fixtures are planning/regression references only; existing combat, enemy, spawn, XP, and reward values were not changed, and runtime tuning still requires product playtest approval.

## 0.1.50 — Richer client enemy presentation

- Scope: improved client-only enemy presentation with family-specific silhouettes, archetype scale cues, accent meshes, and readable HP bars.
- Changed files/folders: `client/features/enemies/enemy_view.gd`, `tests/runtime/client_presentation_smoke.gd`, `docs/TASK_STATUS.md`, and task documentation.
- Tests: `./scripts/test.sh` and `client_presentation_smoke.gd` pass; existing Godot invalid-JSON, persistence parse, log-file, socket, and ObjectDB warnings remain non-fatal.
- Limitations: presentation remains procedural and client-owned; server authority, network message shapes, AI behavior, authored models, and browser verification are unchanged.

## 0.1.51 — Invite-account provisioning workflow

Type: `security` / `server`

- Added server-side parsing for pre-provisioned invite accounts from environment entries or a local seed file, with strict account ID validation, minimum token length, duplicate detection, and fail-closed startup behavior.
- Documented a local seed-file workflow that keeps invite credentials outside the public repository and avoids logging token values.
- Tests: `./scripts/test.sh` passes, including provisioning and authenticated-handshake integration coverage.
- Limitations: seed files are a local/deployment input, not a password database; production still requires secret-managed tokens and WSS.

## 0.1.52 — Runtime account snapshot wiring

Type: `feature` / `server`

- Added optional `CO_ZA_SZPONT_PERSISTENCE_PATH` wiring to the live movement server.
- On disconnect, the server persists the authoritative player position and server-owned stats; a later handshake restores them, while in-memory reconnect grace remains higher priority.
- Added runtime persistence integration coverage and documented the local configuration.
- Limitations: progression, inventory, and revive state are not yet persisted; production storage, backups, and secret deployment policy remain follow-up work.

## 0.1.50 — Two-client WebSocket smoke coverage

Type: `test` / `tooling`

- Added a combined two-client runtime smoke that verifies handshake, authoritative movement snapshots, repeated attack resolution, and disconnect cleanup in one scenario.
- Added `scripts/smoke_two_clients.sh` with an isolated server port and cleanup handling for local development and CI runners.
- The smoke confirms that the disconnected second client stops receiving authoritative snapshots after the server processes the close.
- Tests: the two-client live WebSocket smoke passes outside the sandbox; static/unit checks remain green.
- Limitation: sandboxed environments may reject local socket creation, so the script requires a socket-capable runner.

## 0.1.52 — MVP release checklist

Type: `tooling` / `docs`

- Scope: added a local MVP release checklist covering automated gates, client presentation smoke, browser verification, reconnect, loot, and sign-off requirements.
- Changed files/folders: `docs/MVP_RELEASE_CHECKLIST.md` and `scripts/mvp_release_check.sh`.
- Tests: `./scripts/mvp_release_check.sh` passes static checks, the full Godot runner, and all local presentation smoke tests.
- Limitations: live two-client WebSocket smoke is opt-in via `RUN_LIVE_SMOKE=1` and requires a socket-capable environment; browser verification remains manual.

## 0.1.51 — Player-count boss scaling and director event rewards

- Scope: added deterministic player-count scaling for boss HP and damage, plus scaled EventDirector rewards with one-time reward claiming.
- Changed files/folders: `shared/features/scaling/`, `server/features/director/`, `tests/unit/scaling/`, `tests/integration/director/`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes, including boss profile, player-count reward, event completion, expiry, and duplicate-claim coverage.
- Limitations: no network protocol, client, asset, or runtime movement changes; event reward delivery remains an integration concern for the owning runtime agent.

## 0.1.51 — Runtime combat effects

Type: `feature`

- Scope: connected existing status, rune, relic, and elemental reaction rules to authoritative combat results and enemy effect state.
- Changed files/folders: `server/features/combat/combat_service.gd` and `tests/integration/effects/effects_integration_test.gd`; updated `docs/TASK_STATUS.md` and the task board.
- Tests: `./scripts/test.sh` passes, including burning status, overload reaction, rune slot, and relic modifier coverage.
- Limitations: this adds the existing effect rules to combat runtime without new network messages, client VFX, persistence, or balance changes; the runner retains expected malformed-JSON diagnostics and storage corruption diagnostics.

## 0.1.51 — Character creator UI

- Scope: added a standalone client character creator panel with validated name entry, class selection, cosmetic selection, preview, and profile confirmation.
- Changed files/folders: `client/features/creator/` and `tests/runtime/creator_scene_smoke.gd`; updated `docs/TASK_STATUS.md`.
- Tests: creator scene smoke passes and `./scripts/test.sh` passes.
- Limitations: the panel is client-side presentation only; profile persistence, account wiring, server-side save/load, authored cosmetic art, and browser verification remain out of scope.

## 0.1.52 — Client snapshot reconciliation contract

- Scope: added a standalone client movement reconciliation helper that smooths newer authoritative snapshots, rejects stale sequence numbers, ignores updates while disconnected, and hard-reconciles position after reconnect.
- Changed files/folders: `client/features/movement/snapshot_reconciliation.gd`, `tests/unit/movement/snapshot_reconciliation_test.gd`, `tests/test_runner.gd`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes, including snapshot ordering, smoothing, disconnect, reconnect, and correction-error coverage.
- Limitations: existing `remote_player_view.gd` and network protocol wiring were intentionally left untouched because they are concurrently owned; runtime view integration and browser verification remain follow-up work.

## 0.1.54 — Combat effect expiry

Type: `fix` / `server`

- Added authoritative combat-effect ticking so temporary statuses expire from live enemy state.
- Bounded retained reaction history per enemy to prevent unbounded memory growth while preserving existing status stacking and reaction behavior.
- Tests: `./scripts/test.sh` passes, including burning expiry and bounded reaction integration coverage.
- Limitation: status damage-over-time application remains outside this task; only state lifetime and retention are managed.

## 0.1.55 — Director event lifecycle protocol

Type: `feature` / `network`

- Added server-authoritative event lifecycle messages for active, success, and failed director events, including stable event IDs and objectives.
- Terminal messages may include the scaled reward; clients cannot create or claim event state through the protocol.
- Tests: `./scripts/test.sh` passes, including director integration and protocol coverage.
- Limitation: no automatic event-start UI was added; clients only receive the authoritative lifecycle state.

## 0.1.53 — Client reconnect status feedback

Type: `client` / `session`

- Scope: added client-only connection status presentation for reconnectable disconnects and expired sessions.
- Changed files/folders: `client/features/movement/reconnect_status.gd`, `client/features/arena/arena.gd`, `client/features/network/websocket_client.gd`, `tests/unit/movement/reconnect_status_test.gd`, and `tests/runtime/reconnect_status_smoke.gd`.
- Tests: `./scripts/test.sh` and `reconnect_status_smoke.gd` pass.
- Limitations: no automatic reconnect, server grace-period, protocol, or authoritative session changes; browser and live WebSocket verification remain outside the local sandbox.

## 0.1.54 — Authoritative health HUD transitions

Type: `client` / `session`

- Scope: improved client presentation of authoritative HP, downed/dead states, revive tokens, and recovery transitions.
- Changed files/folders: `client/features/session/health_hud_presenter.gd`, `client/features/arena/arena.gd`, `tests/unit/session/health_hud_presenter_test.gd`, and `tests/runtime/health_hud_smoke.gd`.
- Tests: `./scripts/test.sh` and `health_hud_smoke.gd` pass.
- Limitations: presentation-only; revive rules, token authority, network messages, and server state transitions are unchanged.

## 0.1.55 — Revive interaction prompts

Type: `client` / `session`

- Scope: added clear client prompts for teammate revive, solo revive, and exhausted revive-token states.
- Changed files/folders: `client/features/session/revive_controller.gd`, `client/features/session/revive_prompt_presenter.gd`, `tests/unit/session/revive_prompt_presenter_test.gd`, and `tests/runtime/revive_prompt_smoke.gd`.
- Tests: `./scripts/test.sh` and `revive_prompt_smoke.gd` pass; unrelated creator-profile parse diagnostics remain from concurrent work.
- Limitations: presentation-only; revive authority, token counts, timing, and network messages are unchanged.

## 0.1.53 — Idempotent attack intents

Type: `fix` / `server`

- Added server-side client-tick deduplication for attack intents, rejecting repeated or stale requests before cooldown, damage, XP, loot, or reward processing.
- Updated both combat server entry points and added integration coverage proving a retried attack cannot damage an enemy twice.
- Tests: `./scripts/test.sh` passes.
- Limitation: idempotency is scoped to the in-memory player session; reconnecting starts a fresh client tick sequence.

## 0.1.54 — Deterministic loot TTL cleanup

- Scope: added deterministic server cleanup for expired unclaimed world loot while preserving private ownership, public drop transitions, atomic pickup, and inventory state.
- Changed files/folders: `server/features/loot/inventory_service.gd`, `tests/integration/loot/inventory_ttl_cleanup_integration_test.gd`, and `tests/test_runner.gd`.
- Tests: `./scripts/test.sh` passes, including expiry ordering, private/public cleanup, idempotency, and drop-time TTL coverage.
- Limitations: cleanup is an explicit server service call; runtime scheduling/wiring into a periodic movement tick remains a follow-up, and no client/protocol changes were made.

## 0.1.54 — HTTPS/WSS deployment guidance

- Scope: documented the provider-neutral HTTPS/WSS reverse-proxy boundary, production secrets/state requirements, operational checks, and matched client/server rollback guidance.
- Changed files/folders: `docs/HTTPS_DEPLOYMENT.md`, `server/README.md`, and `scripts/https_config_check.sh`; updated `docs/TASK_STATUS.md`.
- Tests: development and complete production-shaped configuration checks pass, invalid production configuration is rejected, `bash -n` passes, and `./scripts/ci_validate.sh --static` passes.
- Limitations: the check is local and non-destructive; it does not provision TLS, contact a hosting provider, perform a browser handshake, or replace deployment-specific security review.

## 0.1.55 — Reproducible local release gate

- Scope: added a clean-snapshot wrapper for the MVP release gate that isolates temporary build and Godot user-data output without modifying the developer checkout.
- Changed files/folders: `scripts/mvp_release_repro_check.sh`, `tests/unit/tooling/release_reproducibility_test.gd`, `tests/test_runner.gd`, `docs/CI.md`, and `docs/TASK_STATUS.md`.
- Tests: shell syntax, the full Godot test runner, and the reproducibility wrapper pass locally.
- Limitations: the wrapper validates an isolated snapshot of the current working tree, copies the local `.godot` class cache only into that snapshot, still requires the pinned Godot executable, and does not replace browser/live-network verification.

## 0.1.54 — Persistent creator profiles

- Scope: added server-side validation and persistence for creator display name, class, and cosmetic selection while preserving existing account progression and position data.
- Changed files/folders: `server/features/creator/`, `tests/integration/creator/creator_profile_persistence_integration_test.gd`, `tests/test_runner.gd`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes, including creator profile round-trip, invalid cosmetic rejection, and snapshot merge coverage.
- Limitations: profile persistence is a server boundary service; client submit wiring, authored cosmetic assets, and browser verification remain follow-up work.

## 0.1.54 — Stat resolution coverage

- Scope: expanded stat tests across creator classes, progression upgrades, generated equipment affixes, missing-stat combinations, and unsupported equipment payloads without changing balance rules.
- Changed files/folders: `tests/unit/stats/`, `tests/integration/stats/`, and `tests/test_runner.gd`; existing shared stat/equipment rules remain unchanged.
- Tests: `./scripts/test.sh` passes.
- Limitations: this increment adds coverage only; no new stat types, balance values, or server combat behavior were introduced.

## 0.1.56 — Local development diagnostics

- Scope: added a non-destructive prerequisite command for Godot 4.8, project/export/test files, Web templates, and configured WebSocket/HTTP ports.
- Changed files/folders: `scripts/local_dev_diagnostics.sh`, `tests/unit/tooling/local_dev_diagnostics_test.sh`, `scripts/ci_validate.sh`, and `docs/CI.md`.
- Tests: shell syntax, the tooling shell test, and `./scripts/ci_validate.sh --static` pass; missing Web templates are reported as a non-blocking warning.
- Limitations: diagnostics do not install dependencies, start services, perform a Web export, or replace browser/live-network verification.

## 0.1.57 — Deterministic loot pickup retries

- Scope: made successful loot pickup intents idempotent for the requesting account and exposed a stable `already_collected` rejection for competing retries after atomic collection.
- Changed files/folders: `server/features/loot/inventory_service.gd` and `tests/integration/loot/inventory_service_integration_test.gd`.
- Tests: `./scripts/test.sh` passes, including accepted retry, competing-account retry, capacity, ownership, and inventory integration coverage.
- Limitations: pickup result caching is process-local and bounded; durable replay protection across a server restart remains outside this MVP task.

## 0.1.58 — Authoritative equipment combat modifiers

Type: `server` / `combat`

- Scope: applied equipped weapon affixes and selected compatible skills to authoritative combat family, skill, damage, and cooldown resolution.
- Changed files/folders: `shared/features/loot/equipment_rules.gd`, `server/features/combat/combat_service.gd`, `tests/unit/loot/equipment_rules_test.gd`, and `tests/integration/combat/combat_service_integration_test.gd`.
- Tests: `./scripts/test.sh` passes the equipment unit/integration coverage; unrelated concurrent inventory/creator diagnostics remain in the shared runner.
- Limitations: this adds the combat loadout boundary; inventory UI, persistence, and network equip intents remain follow-up work.

## 0.1.59 — Enriched client enemy presentation

Type: `client` / `presentation`

- Scope: added readable enemy threat rings, family/variant labels, and death-fade marker behavior to the existing client enemy visuals.
- Changed files/folders: `client/features/enemies/enemy_view.gd` and `tests/runtime/client_presentation_smoke.gd`.
- Tests: `client_presentation_smoke.gd` passes; `git diff --check` passes.
- Limitations: presentation-only; server authority, AI behavior, protocol messages, authored art, and browser verification are unchanged.

## 0.1.60 — Authored combat asset sources

Type: `assets` / `client`

- Scope: added project-authored SVG sword/staff silhouettes and lightweight melee, projectile, and burst effect sources for the current weapon and skill IDs.
- Changed files/folders: `assets/weapons/`, `assets/effects/`, `client/features/combat/combat_asset_registry.gd`, `tests/unit/combat/combat_asset_registry_test.gd`, and `docs/ASSET_REGISTRY.md`.
- Tests: `./scripts/test.sh` passes, including all weapon/skill asset registry mappings; missing `.import` metadata is handled by source-file fallback.
- Limitations: procedural CombatVisual meshes remain the active fallback until texture/material integration; no combat balance, protocol, or server changes were made.

## 0.1.57 — Authoritative new-session reset

- Scope: added an explicit server session entry point that validates the account/profile boundary, resets progression and selected upgrades, preserves the chosen cosmetic, and starts the player alive.
- Changed files/folders: `server/features/session/new_session_service.gd`, `tests/integration/session/new_session_reset_integration_test.gd`, `tests/test_runner.gd`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` completes with all assertions passing, including valid, invalid-account, invalid-profile, and authoritative snapshot coverage.
- Limitations: runtime browser/live-network verification remains unavailable; the test runner still reports expected diagnostics from concurrent loot changes and missing `user://` log rotation in this environment.

## 0.1.61 — Focused asset task queue

- Scope: split the broad authored-assets item into independent registry, character, enemy, weapon/VFX, forest, and sourcing tasks so parallel agents can work without overlapping files or deleting each other's work.
- Changed files/folders: `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Coordination: each asset task requires manifest/license notes, follows `ASSET_POLICY.md`, preserves the shared animation contract, and excludes authoritative gameplay changes.
- Limitations: the queue defines work and acceptance criteria; no new authored art is included by this documentation change.

## 0.1.62 — Loot test constructor diagnostics

- Scope: fixed the loot integration test dependency warning that caused misleading `GDScript.new()` diagnostics and aligned TTL cleanup coverage with the stable `already_collected` retry contract.
- Changed files/folders: `server/features/loot/inventory_service.gd`, `tests/integration/loot/inventory_service_integration_test.gd`, and `tests/integration/loot/inventory_ttl_cleanup_integration_test.gd`.
- Tests: `./scripts/test.sh` passes with both loot integration tests green.
- Limitations: expected malformed-JSON and Godot user-log diagnostics remain separate queued cleanup tasks.

## 0.1.60 — Director event HUD presentation

- Scope: added client-side presentation for authoritative director event lifecycle messages, including status, objective, and terminal XP reward feedback.
- Changed files/folders: `client/features/arena/arena.gd`, `client/features/arena/arena.tscn`, and `tests/runtime/client_presentation_smoke.gd`.
- Tests: full Godot unit/integration runner and the client presentation smoke test pass.
- Limitations: the HUD is presentation-only; event state, completion, and rewards remain server-authoritative.

## 0.1.62 — Quiet corrupted persistence fallback

- Scope: changed persistence JSON decoding to use a structured parser result so intentionally corrupted snapshots fail closed without emitting an unstructured parse error.
- Changed files/folders: `server/features/persistence/persistence_service.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: the persistence integration test passes and valid account/session round-trips remain intact; the full runner reaches persistence successfully.
- Limitations: the full runner remains blocked by an unrelated concurrent loot TTL assertion, while expected network JSON and Godot user-log diagnostics are handled by separate queued tasks.

## 0.1.63 — Isolated Godot test logs

- Scope: updated the repository test wrapper to use a temporary HOME/XDG user-data tree, preventing `user://` log failures without changing global user directories.
- Changed files/folders: `scripts/test.sh`, `scripts/ci_validate.sh`, `tests/unit/tooling/test_script_user_dir_test.sh`, `docs/CI.md`, and `docs/MVP_RELEASE_CHECKLIST.md`.
- Tests: static validation, tooling shell tests, and `./scripts/test.sh` run without Godot user-log errors.
- Limitations: direct Godot invocations still use the normal Godot user-data location; unrelated concurrent combat asset assertions remain outside this task.

## 0.1.64 — Clean presentation test teardown

- Scope: freed standalone `AnimalVisual` and `ForestVisual` nodes created by the visual contract integration test.
- Changed files/folders: `tests/integration/characters/visual_contract_integration_test.gd` and `docs/TEST_FAILURE_TASKS.md`.
- Tests: `./scripts/test.sh` passes with no ObjectDB leak, node-path, JSON parser, or user-log diagnostics.
- Limitations: the cleanup targets test-owned temporary nodes only; runtime scene lifecycle is unchanged.

## 0.1.65 — MVP VFX and audio sourcing slots

- Scope: documented presentation-only slots for combat, hit, death, revive, loot, director-event, and forest ambience feedback with safe fallbacks and sourcing requirements.
- Changed files/folders: `assets/vfx/README.md` and `assets/audio/README.md`.
- Tests: `./scripts/test.sh` passes and the new asset documentation passes `git diff --check`.
- Limitations: no audio binaries or unapproved media were added; runtime remains silent/procedural until an asset is approved and registered.

## 0.1.66 — Forest obstacle collision smoke coverage

- Scope: extended the forest presentation smoke to verify that an intact fence participates in collision and a destroyed fence removes both collision layer and mask.
- Changed files/folders: `tests/runtime/forest_map_smoke.gd`.
- Tests: forest presentation smoke and `./scripts/test.sh` pass.
- Limitations: server movement authority and networked obstacle state remain separate follow-up work; direct Godot smoke invocation may still use the host `user://` log directory.

## 0.1.64 — Authored forest environment sources

- Scope: added a cohesive original SVG source pack for the MVP forest floor, trees, bushes, rocks, destructible fence visuals, and shrine/portal props, with import and collision/readability guidance.
- Changed files/folders: `assets/environment/`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions; asset files are presentation-only and do not alter world rules or map bounds.
- Limitations: assets remain `MVP_APPROVED_PENDING_ART_REVIEW`; the existing procedural 3D forest remains the runtime fallback until scene import and browser verification are completed.

## 0.1.65 — Asset registry audit

- Scope: audited the tracked asset inventory and documented source, license/status, dimensions/format, runtime references, generated import metadata, procedural fallbacks, and remaining asset gaps.
- Changed files/folders: `docs/ASSET_REGISTRY.md`, `docs/TASK_STATUS.md`, and `releases.md`; no asset or runtime files were modified.
- Tests: repository static validation and the full local test command remain available; this documentation-only audit does not change executable behavior.
- Limitations: authored assets remain pending art review where noted, and missing character, enemy, and optional VFX/audio groups remain assigned to their focused queue tasks.

## 0.1.66 — Authored enemy family asset sources

Type: `assets` / `client`

- Scope: added project-authored SVG silhouettes for mushroom, wolf, goblin, and slime enemy families, with normal/elite/boss IDs safely sharing the family source while existing variant presentation remains active.
- Changed files/folders: `assets/enemies/`, `client/features/enemies/enemy_asset_registry.gd`, `tests/unit/enemies/enemy_asset_registry_test.gd`, and `docs/ASSET_REGISTRY.md`.
- Tests: `./scripts/test.sh` passes, including all family and variant fallback mappings.
- Limitations: procedural enemy meshes remain the active runtime fallback until texture/material integration; no enemy AI, HP, spawning, protocol, or combat changes were made.

## 0.1.67 — Authored player character roster

- Scope: added original fox, boar, deer, and badger SVG character silhouettes aligned with the shared species palette and documented the idle/walk/attack/hurt/downed/dead procedural fallback contract.
- Changed files/folders: `assets/characters/`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: assets remain `MVP_APPROVED_PENDING_ART_REVIEW`; procedural Godot character meshes and animations remain the active runtime implementation until authored model import and browser verification.

## 0.1.68 — Authored character import contract

- Scope: defined the presentation-only import contract for replacing procedural player visuals with authored character sources while preserving species IDs, shared rig/state names, hitbox footprint, optional equipment separation, and a non-fatal fallback.
- Changed files/folders: `assets/characters/IMPORT_CONTRACT.md`, `docs/ASSET_REGISTRY.md`, `docs/TASK_STATUS.md`, and `tests/unit/assets/character_import_contract_test.sh`.
- Tests: the focused character import contract test and `git diff --check` pass; no gameplay, server, protocol, or runtime authority was changed.
- Limitations: the SVG roster remains `MVP_APPROVED_PENDING_ART_REVIEW`; procedural character meshes and animations remain the active runtime implementation until an authored import is verified in Godot and in the browser.

## 0.1.68 — Max-HP and damage stat integration coverage

- Scope: expanded integration coverage for class and equipment max HP resolution, resistance-mitigated damage, and authoritative revive-state HP updates.
- Changed files/folders: `tests/integration/stats/stat_resolution_integration_test.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: this increment adds coverage only; balance rules, damage formulas, and runtime server behavior remain unchanged.

## 0.1.66 — MVP release evidence snapshot

- Scope: recorded the current automated release-gate evidence, Godot version, local presentation smokes, and explicit browser/live-network limitations for MVP sign-off.
- Changed files/folders: `docs/MVP_RELEASE_CHECKLIST.md`, `docs/MVP_RELEASE_EVIDENCE.md`, and `releases.md`; no runtime or asset files were changed.
- Tests: `./scripts/mvp_release_repro_check.sh` passes, including static validation, the full Godot runner, and local presentation smokes.
- Limitations: two-browser handshake/movement/combat/reconnect verification remains manual and was not claimed from headless results; the working tree still contains parallel-agent changes.

## 0.1.69 — Persistent authoritative inventory

- Scope: persisted server-owned inventory item records and capacity through account snapshots, restored them on a fresh runtime, and filtered duplicate or over-capacity entries during restore.
- Changed files/folders: `server/features/loot/inventory_service.gd`, `server/features/movement/movement_server.gd`, `tests/integration/persistence/inventory_runtime_persistence_integration_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions, including inventory round-trip, order, capacity, and duplicate filtering.
- Limitations: world loot drops and in-flight pickup retries remain process-local; durable world-item persistence and browser verification remain outside this task.

## 0.1.70 — Upgrade HUD runtime smoke

- Scope: added a presentation-only runtime smoke for authoritative upgrade offers, keyboard selection, accepted/rejected result feedback, and resolved stat display.
- Changed files/folders: `tests/runtime/upgrade_hud_smoke.gd`, `scripts/mvp_release_check.sh`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: focused Godot smoke passes; the smoke is included in `./scripts/mvp_release_check.sh` and the full local release gate remains the validation path.
- Limitations: no server logic, network protocol, client gameplay authority, assets, or upgrade balance values were changed; browser verification remains separate.

## 0.1.71 — Equipment HUD presentation

- Scope: added a client loadout panel that presents the server-marked equipped weapon, compatible skill, and resolved equipment affix modifiers from the existing inventory state.
- Changed files/folders: `client/features/inventory/equipment_panel.gd`, `client/features/arena/arena.gd`, `tests/runtime/equipment_hud_smoke.gd`, `scripts/mvp_release_check.sh`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: focused equipment HUD smoke, `./scripts/test.sh`, and `./scripts/mvp_release_check.sh` pass.
- Limitations: presentation-only; no network protocol, server authority, combat balance, asset, or equipment persistence changes were made.

## 0.1.71 — Environment and event prop registry

- Scope: registered authored forest and shrine/portal presentation props with stable IDs, import metadata, procedural fallbacks, and explicit server-authority boundaries.
- Changed files/folders: `assets/environment/PROP_REGISTRY.md`, `docs/ASSET_REGISTRY.md`, `docs/TASK_STATUS.md`, and `tests/unit/assets/prop_registry_test.sh`.
- Tests: the focused prop registry test and `git diff --check` pass; no server, protocol, collision rule, or gameplay behavior was changed.
- Limitations: SVG sources remain `MVP_APPROVED_PENDING_ART_REVIEW`; procedural forest visuals remain active until authored import and client presentation verification are complete.

## 0.1.72 — Effect HUD snapshot presenter

- Scope: added deterministic client formatting for authoritative status stacks/durations, rune and relic slots, and elemental reaction history.
- Changed files/folders: `client/features/effects/effect_hud_presenter.gd`, `tests/unit/effects/effect_hud_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: this increment is an isolated presenter; wiring into the shared arena HUD and live browser verification remain outside this task because that HUD is concurrently owned.

## 0.1.74 — Live effect HUD wiring

- Scope: connected the existing authoritative effect snapshot presenter to the arena HUD, showing status stacks/durations, rune and relic slots, and reaction history with a safe empty state.
- Changed files/folders: `client/features/arena/arena.gd`, `client/features/arena/arena.tscn`, `tests/runtime/effect_hud_smoke.gd`, `scripts/mvp_release_check.sh`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: the effect HUD smoke, full `./scripts/test.sh`, and the local release gate pass; no combat rules, server authority, or protocol message was added.
- Limitations: the HUD consumes optional `effects`/`effect_state` fields when delivered by an authoritative snapshot; the current protocol does not yet deliver a dedicated live effect-state message, so the empty state remains the safe fallback.

## 0.1.75 — Combat impact feedback

- Scope: added presentation-only enemy HP-delta labels, attack telegraph rings, and restrained accepted-hit feedback while preserving existing death/despawn reactions; rejected attack results produce no hit feedback.
- Changed files/folders: `client/features/enemies/enemy_view.gd`, `client/features/arena/arena.gd`, `tests/runtime/combat_impact_smoke.gd`, `scripts/mvp_release_check.sh`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: combat impact smoke, full `./scripts/test.sh`, and the local release gate pass; no combat formula, server authority, protocol, or collision rule changed.
- Limitations: telegraphs render only when an authoritative enemy snapshot uses an attacking/telegraph state; no client-side attack prediction or invented timing was added.

## 0.1.73 — Local two-tab browser smoke

- Scope: verified the current Web export and authoritative local server in two browser tabs, including distinct handshakes, movement and attack input, remote-player presentation, and clean browser logs.
- Changed files/folders: `docs/MVP_BROWSER_SMOKE.md`, `docs/TASK_STATUS.md`, `docs/AGENT_TASK_BOARD.md`, and `releases.md`; no runtime code or protocol files changed.
- Tests: local browser smoke against `http://127.0.0.1:8000/` and `ws://127.0.0.1:8080` passed; both tabs reached connected state and cross-tab presentation was observed.
- Limitations: this was local HTTP/WS rather than production HTTPS/WSS; creator remains a standalone scene not routed from `client/main.tscn` and is a follow-up.

## 0.1.73 — Authored asset art review

- Scope: added a repository asset policy and reviewed authored SVG sources and generated concept sheets with explicit approval, review-needed, and fallback-only states.
- Changed files/folders: `docs/ASSET_POLICY.md`, `docs/ASSET_REGISTRY.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime or gameplay files changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass; the review also checked SVG dimensions/viewBoxes and visually inspected both concept sheets.
- Limitations: SVG approval covers source retention only; Godot import, top-down readability, animation/hitbox alignment, browser verification, and generated-concept publication-rights review remain required before runtime or commercial use.

## 0.1.74 — Visual polish task pack

- Scope: added a coordinated MVP presentation backlog for visual direction, reusable UI tokens, HUD layout, player statistics, authoritative damage feedback, skill/resource state, effects, loot, rewards, creator polish, authored character/enemy/world art, VFX, accessibility, and browser visual QA.
- Changed files/folders: `docs/VISUAL_POLISH_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay authority or network behavior changed.
- Coordination: tasks `V01` through `V16` are `READY`, have explicit dependencies and file scopes, and require agents to preserve fallbacks, asset provenance, tests, and English release notes.
- Limitations: this increment queues and scopes work only; visual implementation and two-player browser acceptance remain follow-up tasks.

## 0.1.75 — Extended visual and UX task queue

- Scope: added presentation tasks for party frames, minimap and map orientation, combat log, player inspection, settings, keybinds, session/error states, private lobby UI, audio feedback, visual performance, and UI regression evidence.
- Changed files/folders: `docs/VISUAL_POLISH_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay authority or network behavior changed.
- Coordination: tasks `V17` through `V28` are `READY`, with explicit ownership boundaries, dependencies, fallback requirements, and acceptance criteria.
- Limitations: implementation and browser visual validation remain follow-up work for the assigned agents.

## 0.1.76 — Deterministic item identity task pack

- Scope: added tasks for seed-stable item names, rarity tiers, materials, condition/wear, silhouettes, ornaments, color and non-color rarity cues, generated-item HUD presentation, and deterministic test coverage.
- Changed files/folders: `docs/VISUAL_POLISH_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no item balance or client authority changed.
- Design direction: common items may be visibly worn or rusty, while rare, epic, legendary, and mythic items gain increasingly distinctive but bounded materials, symbols, silhouettes, and optional effects. Rarity must never rely on color alone.
- Limitations: this increment queues the generator/presentation work; implementation remains in `V29` through `V34`.

## 0.1.77 — Weapon condition and skill quality tasks

- Scope: extended the item generator backlog with damaged/broken/worn/repaired/pristine weapon conditions, valid no-skill weapons, common-to-rare skill grants, weapon-skill compatibility validation, UI explanations, and balance fixtures.
- Design direction: a broken or rusty common staff may be weak and have no skill; higher-quality compatible weapons may grant increasingly distinctive skills, while the server remains authoritative over all gameplay effects.
- Changed files/folders: `docs/VISUAL_POLISH_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime balance or protocol code changed in this planning increment.
- Limitations: implementation is queued as `V35` through `V39`.

## 0.1.78 — MVP closure task pack

- Scope: derived and queued the remaining end-to-end MVP work from the feature map and release checklist: authoritative session lifecycle, terminal reset, live combat/recovery browser smokes, creator routing, live effect delivery, four-player soak, Web release gate, authored runtime import, and invited-friend playtest preparation.
- Changed files/folders: `docs/MVP_CLOSURE_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime code changed in this planning increment.
- Coordination: tasks `M01` through `M10` are `READY`, with explicit dependencies, non-overlapping scopes, and acceptance criteria focused on closing the playable two-hour loop.
- Limitations: friend playtest remains pending until the closure tasks produce browser evidence.

## 0.1.79 — MVP closure execution order

- Scope: consolidated the playable-MVP execution order into the existing closure task collection instead of maintaining a duplicate sprint queue.
- Changed files/folders: `docs/MVP_CLOSURE_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no new gameplay content was added.
- Coordination: agents use the single `M01` through `M10` source of truth for main flow, session closure, HUD/item presentation, combat feedback, recovery, browser acceptance, runtime assets, and friend playtest packaging.
- Limitations: the build is not ready for friend testing until the closure tasks produce browser and release evidence.

## 0.1.80 — Single task registry rules

- Scope: formalized the task-board workflow so `docs/AGENT_TASK_BOARD.md` is the only source of truth for task IDs, status, ownership, scopes, and handoffs.
- Changed files/folders: `AGENTS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/MVP_CLOSURE_TASKS.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Coordination: agents must search existing task collections before creating work, extend the relevant collection, and avoid duplicate backlogs, sprint files, or aliases.
- Limitations: no runtime or gameplay behavior changed.

## 0.1.81 — Clean Godot test runner boot

- Scope: fixed the test runner's clean-checkout parser failure by replacing compile-time test `preload()` entries with runtime path loading after explicitly loading the shared `TestCase` base script.
- Changed files/folders: `tests/test_runner.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay or server behavior changed.
- Tests: `./scripts/test.sh` passes all unit and integration tests; a copied project with the local `.godot` cache excluded also passes all tests.
- Limitations: the fix is currently a local working-tree change and still needs a focused commit and push.

## 0.1.75 — MVP visual direction bible

- Scope: defined the desktop-first visual language for the forest arena, including semantic palette tokens, silhouette/material rules, typography hierarchy, UI feedback treatment, and a readability checklist.
- Changed files/folders: `docs/VISUAL_DIRECTION.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime, gameplay, network, or asset source files changed.
- Tests: `git diff --check` passes; the direction document was reviewed against the existing asset policy and concept references.
- Limitations: this is a documentation reference only; generated concept sheets remain `CONCEPT_REVIEW`, and implementation plus browser visual QA remain follow-up tasks.

## 0.1.76 — Desktop HUD shell

- Scope: added a bounded desktop HUD panel hierarchy for player/progression state, loadout/inventory affordances, and controls while preserving existing authoritative labels and input behavior.
- Changed files/folders: `client/features/arena/hud_shell.gd`, `client/features/arena/arena.tscn`, `tests/runtime/hud_shell_smoke.gd`, `scripts/mvp_release_check.sh`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: focused `hud_shell_smoke.gd` and `git diff --check` pass; the smoke is included in the local MVP release gate.
- Limitations: presentation-only; no network protocol, server authority, gameplay values, asset sources, or responsive/mobile layout was changed.

## 0.1.77 — Authoritative player stats HUD

- Scope: added a read-only player stats formatter and arena integration for authoritative level, XP, HP, max HP, revive tokens, and optional class metadata.
- Changed files/folders: `client/features/session/player_stats_hud_presenter.gd`, `client/features/arena/arena.gd`, `tests/unit/session/player_stats_hud_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: the existing protocol does not carry class metadata in progression/player-state messages, so the HUD explicitly shows `Class: Unavailable` rather than guessing; adding class to the protocol is a separate follow-up.

## 0.1.78 — Authoritative health bar

- Scope: added a compact local-player health bar with authoritative HP ratio, downed/dead state tinting, and accessible HP/state labeling.
- Changed files/folders: `client/features/session/health_bar_presenter.gd`, `client/features/arena/arena.gd`, `client/features/arena/arena.tscn`, `tests/unit/session/health_bar_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: presentation-only; party bars, delayed damage trails, and browser layout QA remain follow-up work; no protocol or server authority changed.

## 0.1.79 — Level-up choice presentation

- Scope: added deterministic numbered upgrade-offer formatting and explicit accepted/rejected result feedback in the arena HUD.
- Changed files/folders: `client/features/progression/level_up_choice_presenter.gd`, `client/features/arena/arena.gd`, `tests/unit/progression/level_up_choice_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: the focused presenter assertions pass and `./scripts/test.sh` reaches `All tests passed`.
- Limitations: presentation-only; the runner still emits a pre-existing type diagnostic from the concurrently owned creator-polish test, and no local stat application or protocol change was made.

## 0.1.80 — Deterministic item identity metadata

- Scope: added shared deterministic presentation metadata for item type, rarity, affixes, seed, material, and silhouette, including an explicit unsupported fallback for unknown identities.
- Changed files/folders: `shared/features/loot/item_identity.gd`, `tests/unit/loot/item_identity_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: the focused item identity assertions pass and `./scripts/test.sh` reaches `All tests passed`.
- Limitations: this is a metadata contract only; it does not change item balance, persistence, network payloads, client rendering, or asset loading. The existing creator-polish type diagnostic remains outside this scope.

## 0.1.81 — Deterministic item names

- Scope: added readable, localization-ready item names from server-owned type, material, condition, rarity, and affix identifiers using stable token ordering.
- Changed files/folders: `shared/features/loot/item_name_generator.gd`, `tests/unit/loot/item_name_generator_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: focused item-name assertions pass and `./scripts/test.sh` reaches `All tests passed`.
- Limitations: metadata/presentation contract only; no item balance, persistence, network payload, client rendering, or asset behavior changed. The unrelated creator-polish type diagnostic remains in the runner output.

## 0.1.82 — Deterministic item appearance variants

- Scope: added deterministic mapping from server-owned item metadata to semantic rarity color, silhouette, material, wear, and ornament identifiers.
- Changed files/folders: `client/features/inventory/item_appearance_presenter.gd`, `tests/unit/inventory/item_appearance_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: focused appearance assertions pass and `./scripts/test.sh` reaches `All tests passed`.
- Limitations: presentation metadata only; no authored asset replacement, item balance, persistence, network behavior, or gameplay authority changed. The unrelated creator-polish diagnostic remains in runner output.

## 0.1.83 — Weapon condition rules

- Scope: added deterministic weapon condition thresholds and validation for pristine, worn, damaged, repaired, and broken states, including repair output and broken-equip rejection.
- Changed files/folders: `shared/features/loot/weapon_condition_rules.gd`, `tests/unit/loot/weapon_condition_rules_test.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: focused condition assertions pass and `./scripts/test.sh` reaches `All tests passed`.
- Limitations: this increment defines shared rules only; server persistence/runtime wiring, repair economy, UI, and network payload changes remain follow-up work. The unrelated creator-polish diagnostic remains in runner output.

## 0.1.76 — Shared UI design tokens

- Scope: added reusable client-side colors, spacing, typography roles, panel geometry, rarity tokens, and fallback accessors aligned with the MVP visual direction.
- Changed files/folders: `client/ui/ui_tokens.gd`, `tests/unit/ui/ui_tokens_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no server, protocol, combat, or gameplay authority changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including shared-token and fallback coverage.
- Limitations: tokens are not yet wired into existing HUD scenes; panel migration and browser visual QA remain follow-up tasks.

## 0.1.77 — Authoritative combat floating-text formatter

- Scope: added a bounded client formatter for server-provided damage, healing, critical, blocked, miss, reaction, rejection, and empty-result feedback.
- Changed files/folders: `client/features/combat/combat_floating_text_presenter.gd`, `tests/unit/combat/combat_floating_text_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no combat formulas, protocol messages, or server authority changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including missing-field and rejected-result coverage.
- Limitations: this increment provides formatting only; arena wiring, pooled scene nodes, and browser visual QA remain outside this task and the concurrent impact-feedback task.

## 0.1.78 — Inventory grid presentation

- Scope: added a presentation-only inventory grid presenter for rarity/name filtering, deterministic sorting, item details, equipped/new/affix markers, and empty-slot fallback.
- Changed files/folders: `client/features/inventory/inventory_grid_presenter.gd`, `tests/unit/inventory/inventory_grid_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no inventory authority, item identity, or equip behavior changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including sorting, filtering, details, and empty-state coverage.
- Limitations: this increment is an isolated presenter; wiring into the live inventory scene, icons/tooltips, and browser visual QA remain follow-up work.

## 0.1.79 — Detailed asset quality and directional-art plan

- Scope: expanded the existing asset task collection with a measurable art-quality brief, a preferred rigged low-poly 3D `.glb` pipeline for the current `Node3D` runtime, shared directional character animation requirements, detailed player/enemy/environment passes, modular weapon and equipment layers, deterministic seed-based item visual composition, skill VFX, import/showcase/performance QA, and one documented 2D SpriteFrames fallback.
- Changed files/folders: `docs/ASSET_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `assets/characters/IMPORT_CONTRACT.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay, server authority, protocol, or balance behavior changed.
- Tests: `git diff --check` passes; this increment is documentation and import-contract planning only, so no runtime test behavior changed.
- Limitations: the current procedural visuals remain the safe runtime fallback until individual asset tasks are claimed, imported, reviewed at the gameplay camera, and verified in a browser four-player smoke.

## 0.1.85 — UI concept and implementation brief

- Scope: generated and registered a forest-roguelite UI concept board covering live combat HUD, party frames, objective/timer, action bar, inventory, equipment, rarity, item details, and reward feedback. Mapped the concept onto the existing V03/V04/V07/V09/V10 task IDs with implementation order, fixtures, desktop resolutions, and rejection criteria.
- Changed files/folders: `assets/concepts/ui-concept-v0.1.png`, `docs/VISUAL_DIRECTION.md`, `docs/VISUAL_POLISH_TASKS.md`, `docs/ASSET_REGISTRY.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime UI or gameplay code changed.
- Tests: `git diff --check` passes; this increment adds a concept reference and implementation brief only.
- Limitations: the generated image is `CONCEPT_REVIEW` direction art, not a runtime texture. Native Godot UI implementation and browser visual QA remain.

## 0.1.86 — Directional facing and auto-attack presentation

- Scope: rotate local and remote character visuals only when movement supplies a direction, select the nearest visible living enemy for client attack intents without changing facing while idle, remove Space as the attack trigger, and play the local attack animation only after an accepted server result.
- Changed files/folders: `client/features/characters/animal_visual.gd`, `client/features/movement/player_controller.gd`, `client/features/movement/remote_player_view.gd`, `client/features/arena/arena.gd`, `client/features/arena/arena.tscn`, `client/features/session/revive_prompt_presenter.gd`, `scripts/dev_web.sh`, `tests/runtime/client_presentation_smoke.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: runtime presentation smoke now verifies directional rotation; full unit/integration runner and focused smoke must pass before commit.
- Limitations: the current procedural model remains the visual fallback; aiming direction, ranged target selection, and polished authored directional animations remain follow-up asset/presentation work.

## 0.1.83 — Corrected UI and inventory readiness

- Scope: corrected the task status so the technical HUD shell and inventory presenter are not treated as finished visual UI. Expanded the existing HUD, inventory, and equipment briefs with a concrete forest-roguelite style bar, icon/rarity language, item details composition, interaction states, desktop layout requirements, and visual QA criteria.
- Changed files/folders: `docs/AGENT_TASK_BOARD.md`, `docs/VISUAL_POLISH_TASKS.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay, protocol, server authority, or item rules changed.
- Tests: `git diff --check` passes; this increment changes planning/status documentation only.
- Limitations: the current live inventory remains a functional prototype with text-only slot treatment until `V09-ITEM-INVENTORY-UI`, `V09-LOOT-ITEM-PRESENTATION`, and `V09-CHARACTER-EQUIPMENT` are completed and browser-verified.

## 0.1.79 — Character stats sheet presenter

- Scope: added a read-only client presenter for authoritative level, XP, class, weapon, skill, resolved stats, active effects, and separate base/upgrade/item contributions.
- Changed files/folders: `client/features/progression/character_stats_presenter.gd`, `tests/unit/progression/character_stats_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no stat formulas, progression authority, or protocol behavior changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including missing-field fallback and contribution-separation coverage.
- Limitations: this increment is an isolated presenter; live character-sheet wiring, update highlighting, and browser visual QA remain follow-up work.

## 0.1.80 — Character art asset registry

- Scope: registered the approved fox, boar, deer, and badger authored character silhouettes with a shared presentation scale and safe unknown-species fallback.
- Changed files/folders: `client/features/characters/character_asset_registry.gd`, `tests/unit/characters/character_asset_registry_test.gd`, and `tests/test_runner.gd`; no server, protocol, or gameplay authority changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including asset existence, case-insensitive lookup, shared scale, and unknown-species fallback coverage.
- Limitations: the SVGs remain static authored sources; procedural runtime animation and model fallback remain in use until imported animated assets receive separate runtime/browser verification.

## 0.1.81 — Enemy presentation variant registry

- Scope: centralized enemy variant scale cues and readable family/variant labels for normal, elite, boss, giant, jumping, and archer presentations while preserving existing family IDs and fallback assets.
- Changed files/folders: `client/features/enemies/enemy_asset_registry.gd`, `client/features/enemies/enemy_view.gd`, and `tests/unit/enemies/enemy_asset_registry_test.gd`; no AI, HP, reward, protocol, or server logic changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including asset fallback, variant scale, and label coverage.
- Limitations: family art remains authored SVG plus procedural runtime geometry; imported animated enemy models and browser visual QA remain follow-up work.

## 0.1.82 — Forest and VFX presentation registry

- Scope: registered authored forest props and the available melee, projectile, and area VFX slots for presentation-side lookup with safe missing-asset fallbacks.
- Changed files/folders: `client/features/forest/forest_asset_registry.gd`, `tests/unit/world/forest_asset_registry_test.gd`, and `tests/test_runner.gd`; no world authority, collision, event, combat, or protocol logic changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including authored prop/VFX existence and unknown-slot fallback coverage.
- Limitations: the registry does not replace procedural runtime geometry or implement gameplay-triggered VFX; runtime import and browser camera QA remain follow-up work.

## 0.1.83 — Skill and resource presentation formatter

- Scope: added a client formatter for authoritative weapon, skill, key binding, cooldown, resource, and readiness fields with explicit unavailable and fallback states.
- Changed files/folders: `client/features/combat/skill_resource_presenter.gd`, `tests/unit/combat/skill_resource_presenter_test.gd`, and `tests/test_runner.gd`; no combat formulas, protocol messages, or client prediction changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including populated and missing-optional-field coverage.
- Limitations: this increment provides the presentation contract only; live HUD placement and delivery of optional cooldown/resource fields remain follow-up work.

## 0.1.84 — Skill bar presentation formatter

- Scope: added a bounded client formatter for multiple authoritative skill entries with key bindings, readiness, cooldown, cost, and unavailable-state feedback.
- Changed files/folders: `client/features/combat/skill_bar_presenter.gd`, `tests/unit/combat/skill_bar_presenter_test.gd`, and `tests/test_runner.gd`; no input handling, combat authority, protocol, or client prediction changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including populated, cooldown, cost, and empty-payload coverage.
- Limitations: this increment is the presentation contract only; live HUD placement and optional server delivery remain follow-up work.

## 0.1.85 — Loot item presentation contract

- Scope: added item presentation metadata for authored sword/staff icons, safe fallback symbols, rarity colors, affix readability, equipped-state tooltips, and accepted/rejected pickup toasts.
- Changed files/folders: `client/features/inventory/item_presentation_presenter.gd`, `tests/unit/inventory/item_presentation_presenter_test.gd`, and `tests/test_runner.gd`; no inventory authority, item identity, equip behavior, or protocol changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including known-icon, fallback, affix, tooltip, and pickup-result coverage.
- Limitations: the live inventory panel still requires separate visual integration and browser QA; unknown art intentionally remains a text fallback.

## 0.1.81 — Creator presentation polish

- Scope: added a presentation-only creator polish contract for deterministic preview copy, selected/available choice states, actionable validation, confirmation labels, and keyboard focus order.
- Changed files/folders: `client/features/creator/creator_polish_presenter.gd`, `tests/unit/creator/creator_polish_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; creator rules, profile persistence, and server confirmation remain unchanged.
- Tests: `git diff --check` passes; the focused test is registered in the full Godot runner but could not be executed because the local Godot binary is unavailable.
- Limitations: the presenter is not yet wired into the live creator scene, authored cosmetic art and browser visual QA remain follow-up work, and no server/client authority was changed.

## 0.1.84 — Accessibility readability contract

- Scope: added a presentation-only accessibility contract for WCAG-style contrast checks, minimum text scaling, explicit state symbols/patterns, rarity labels, and a manual desktop/browser readability checklist.
- Changed files/folders: `client/ui/accessibility_presenter.gd`, `tests/unit/ui/accessibility_presenter_test.gd`, `tests/test_runner.gd`, `docs/ACCESSIBILITY_CHECKLIST.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay, protocol, or server authority changed.
- Tests: `git diff --check` passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: live panel wiring, reduced-motion settings, color-vision simulation, and browser visual evidence remain follow-up work.

## 0.1.85 — Local settings presentation contract

- Scope: added a presentation-only local settings contract for audio volume, effects intensity, text scale, high contrast, reduced motion, labels, and normalized summaries.
- Changed files/folders: `client/features/settings/settings_presenter.gd`, `tests/unit/settings/settings_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no server/account state, protocol, or gameplay behavior changed.
- Tests: `git diff --check` passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: pause-scene wiring, persistence across reload, input settings, and browser visual QA remain follow-up work.

## 0.1.86 — Keyboard and mouse controls contract

- Scope: added a presentation-only controls/rebind contract with deterministic desktop defaults, readable action rows, duplicate-binding rejection, and safe unknown-action feedback.
- Changed files/folders: `client/features/settings/keybinds_presenter.gd`, `tests/unit/settings/keybinds_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no actual input-map, gameplay, server, or account state changed.
- Tests: `git diff --check` passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: live rebind UI, input-map mutation, persistence across reload, and browser visual QA remain follow-up work.

## 0.1.87 — Audio feedback cue contract

- Scope: added a presentation-only registry for combat, loot, revive, reward/event, and forest ambience cue slots with authoritative-trigger metadata and safe silent or HUD fallbacks.
- Changed files/folders: `client/features/audio/audio_feedback_presenter.gd`, `tests/unit/audio/audio_feedback_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no audio files, gameplay timing, protocol, or server authority changed.
- Tests: `git diff --check` passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: approved audio sourcing/import, live playback wiring, volume integration, and browser QA remain follow-up work.

## 0.1.86 — Co-op party frame presentation

- Scope: added a presentation-only formatter for compact party frames with authoritative player identity, class, HP ratio, state, distance, and explicit downed/revive or defeated cues.
- Changed files/folders: `client/features/session/party_frame_presenter.gd`, `tests/unit/session/party_frame_presenter_test.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no server authority, protocol, movement, or revive logic changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: the presenter contract is not wired into the live arena scene yet, and browser visual QA remains follow-up work; revive state remains authoritative.

## 0.1.87 — Deterministic weapon skill rarity rules

- Scope: added deterministic no-skill, common-skill, and rare-skill grants for generated weapons, plus server-side validation that preserves valid no-skill basic weapons.
- Changed files/folders: `shared/features/loot/weapon_skill_rarity_rules.gd`, `shared/features/loot/weapon_generator.gd`, `server/features/combat/combat_service.gd`, `tests/unit/loot/weapon_skill_rarity_rules_test.gd`, and the test runner registration; board/status documentation was updated for V36.
- Tests: `./scripts/test.sh` passes with `All tests passed`; the suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: weapon/skill compatibility expansion remains V37 follow-up; no client, asset, movement, protocol, or network contract changes were made.

## 0.1.87 — Connection and empty-state presentation

- Scope: added a presentation-only state contract for loading, reconnecting, unavailable, empty, and server-error feedback with safe copy, explicit recovery actions, and a ready fallback for unknown states.
- Changed files/folders: `client/features/session/connection_state_presenter.gd`, `tests/unit/session/connection_state_presenter_test.gd`, `tests/runtime/connection_state_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no protocol, input map, server authority, or gameplay behavior changed.
- Tests: focused connection-state smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: this contract is not wired into a live arena/session scene yet, retry actions remain presentation intents, and browser visual QA remains follow-up work.

## 0.1.88 — Reward and session-state presentation

- Scope: added a presentation-only formatter for authoritative progression text, XP/loot rewards, victory, defeat, reset, and safe unknown session states.
- Changed files/folders: `client/features/progression/reward_session_presenter.gd`, `tests/unit/progression/reward_session_presenter_test.gd`, `tests/runtime/reward_session_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no reward calculation, reset authority, protocol, or server behavior changed.
- Tests: focused reward/session smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: the presenter is not wired into the live arena HUD yet, terminal actions remain server-owned, and browser visual QA remains follow-up work.

## 0.1.89 — Objective progress presentation

- Scope: added a presentation-only objective formatter for authoritative event text, bounded progress, completion status, and success rewards while keeping failed events reward-free in the UI.
- Changed files/folders: `client/features/arena/objective_presenter.gd`, `tests/unit/arena/objective_presenter_test.gd`, `tests/runtime/objective_presenter_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no event authority, enemy counting, protocol, or reward calculation changed.
- Tests: focused objective smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: the presenter is not wired into a new live HUD panel yet, event completion remains server-authoritative, and browser visual QA remains follow-up work.

## 0.1.90 — Authoritative run timer presentation

- Scope: added a presentation-only run timer for authoritative elapsed seconds, server-timestamp fallback, stable `MM:SS` formatting, and minute milestone cues.
- Changed files/folders: `client/features/arena/run_timer_presenter.gd`, `tests/unit/arena/run_timer_presenter_test.gd`, `tests/runtime/run_timer_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no client wall-clock prediction, protocol, or server timing behavior changed.
- Tests: focused timer smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: live HUD wiring and browser visual QA remain follow-up work; timer data remains dependent on authoritative session/event messages.

## 0.1.91 — Objective compass presentation

- Scope: added a presentation-only forest objective compass with cardinal direction, horizontal distance, known-target labeling, and safe unavailable fallback.
- Changed files/folders: `client/features/world/orientation_presenter.gd`, `tests/unit/world/orientation_presenter_test.gd`, `tests/runtime/orientation_presenter_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no world authority, enemy discovery, protocol, or navigation behavior changed.
- Tests: focused compass smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: live minimap/HUD wiring and browser visual QA remain follow-up work; only known objective positions are eligible for presentation.

## 0.1.92 — Bounded combat log presentation

- Scope: added an optional bounded combat/reward log for recent authoritative attack results, enemy defeats, and event rewards while retaining immediate floating feedback.
- Changed files/folders: `client/features/combat/combat_log_presenter.gd`, `tests/unit/combat/combat_log_presenter_test.gd`, `tests/runtime/combat_log_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no combat authority, reward calculation, protocol, or gameplay behavior changed.
- Tests: focused combat-log smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: live HUD wiring and browser visual QA remain follow-up work; the archive is intentionally limited to six entries and does not replace immediate combat feedback.

## 0.1.93 — Read-only player inspect presentation

- Scope: added a read-only player inspect snapshot formatter for identity, class, level, weapon, skill, compact stats, and explicit stale-data feedback.
- Changed files/folders: `client/features/character/player_inspect_presenter.gd`, `tests/unit/characters/player_inspect_presenter_test.gd`, `tests/runtime/player_inspect_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no inventory/equipment authority, protocol, or gameplay state changed.
- Tests: focused inspect smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: live inspect panel wiring and browser visual QA remain follow-up work; stale remote snapshots are labeled rather than refreshed or predicted locally.

## 0.1.94 — Known-landmark map overlay presentation

- Scope: added a read-only forest map overlay formatter for the current objective and explicitly discovered landmarks with a clear empty-state fallback.
- Changed files/folders: `client/features/world/map_overlay_presenter.gd`, `tests/unit/world/map_overlay_presenter_test.gd`, `tests/runtime/map_overlay_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no world authority, exploration discovery, navigation, protocol, or hidden-content rules changed.
- Tests: focused map-overlay smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: live map panel wiring and browser visual QA remain follow-up work; only explicitly known/discovered landmarks are rendered.

## 0.1.95 — Deterministic UI regression fixture

- Scope: added a deterministic arena HUD regression smoke that verifies required panel/label presence and the initial no-network fixture text, plus documentation for repeatable evidence capture.
- Changed files/folders: `tests/runtime/ui_regression_snapshot_smoke.gd`, `docs/UI_REGRESSION_SNAPSHOTS.md`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no HUD behavior, gameplay, protocol, or server authority changed.
- Tests: focused UI regression smoke, `git diff --check`, and `./scripts/test.sh` pass; the full runner reports `All tests passed`.
- Limitations: this is deterministic text/layout-contract evidence, not a browser screenshot system; 1280x720/1920x1080 captures and live network QA remain follow-up work.

## 0.1.96 — Paper-doll equipment presentation

- Scope: added a presentation-only paper-doll equipment contract for weapon, skill, armor, and cosmetic slots, empty-slot fallbacks, inventory-derived equipped items, and explicit equip feedback.
- Changed files/folders: `client/features/character/equipment_screen_presenter.gd`, `tests/unit/characters/equipment_screen_presenter_test.gd`, `tests/runtime/equipment_screen_presenter_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, and `docs/TASK_STATUS.md`; no inventory authority, equip mutation, protocol, or gameplay behavior changed.
- Tests: focused equipment smoke and `git diff --check` pass. The full runner reaches the existing unrelated `rarity_presenter_test` case-sensitivity failure; no other task files were changed to mask it.
- Limitations: live paper-doll scene wiring and browser visual QA remain follow-up work; equipment changes remain server-authoritative.

## 0.1.88 — Server weapon-skill compatibility

- Scope: enforced weapon/skill compatibility at server equip and attack boundaries, including explicit safe handling for generated no-skill weapons.
- Changed files/folders: `shared/features/loot/weapon_skill_rarity_rules.gd`, `server/features/combat/combat_service.gd`, and `tests/integration/combat/combat_service_integration_test.gd`; V37 status was updated in `docs/AGENT_TASK_BOARD.md` and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes with `All tests passed`; the suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: presentation of skill availability remains V38 follow-up; no client, asset, movement, protocol, or network contract changes were made.

## 0.1.89 — Deterministic loot balance fixtures

- Scope: added shared deterministic weapon power scoring and fixtures for weak common weapons versus exceptional rare drops, combining rarity, affix count, and skill rarity.
- Changed files/folders: `shared/features/loot/weapon_balance_rules.gd`, `tests/unit/loot/weapon_balance_rules_test.gd`, and the test runner registration; V39 status was updated in `docs/AGENT_TASK_BOARD.md` and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes with `All tests passed`; the suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: this is a balance contract/fixture only; generated content tuning and client rarity presentation remain separate follow-up work.

## 0.1.90 — Local browser visual QA evidence

- Scope: completed a read-only visual acceptance pass against the local Web export at 1280x720, covering connected arena rendering, enemy presentation, fallback inventory/equipment state, and the shared-session player-count signal.
- Changed files/folders: `docs/V16_VISUAL_QA.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no client, asset, scene, protocol, or gameplay files changed.
- Tests: browser DOM/screenshot inspection reported no console warnings or errors; the existing full Godot suite remains green from the preceding task.
- Limitations: only one tab was controlled because a second player was already present in the local session; HUD density and technical inventory panels remain follow-up work owned by the active visual agents.

## 0.1.91 — Initial visual node-budget smoke

- Scope: added a deterministic runtime check for initial arena and HUD presentation node budgets to catch accidental unbounded scene growth.
- Changed files/folders: `tests/runtime/visual_performance_smoke.gd`, `docs/V27_VISUAL_PERFORMANCE.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no client scene or gameplay implementation was modified.
- Tests: the focused runtime smoke and `./scripts/test.sh` pass; the full suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: structural node budgets do not replace browser FPS profiling; four-player soak, frame-time evidence, and sustained sub-45 FPS verification remain follow-up work.

## 0.1.92 — Private lobby presentation contract

- Scope: added a presentation-only private lobby state formatter for invited hosts and guests, bounded player counts, full-room feedback, and safe start/leave affordances.
- Changed files/folders: `client/features/session/lobby_presenter.gd`, `tests/unit/session/lobby_presenter_test.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no session protocol or server lifecycle behavior changed.
- Tests: `./scripts/test.sh` passes with `All tests passed`; the suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: the presenter is not wired into the live lobby scene yet; invite validation and session transitions remain server-authoritative follow-up work.

## 0.1.93 — Weapon quality and skill warning presenter

- Scope: added a presentation-only combat formatter for condition labels, skill/no-skill state, broken weapon equip warnings, and safe missing metadata fallbacks.
- Changed files/folders: `client/features/combat/weapon_quality_presenter.gd`, `tests/unit/combat/weapon_quality_presenter_test.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no inventory implementation, protocol, or gameplay authority changed.
- Tests: `./scripts/test.sh` passes with `All tests passed`; the suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: live inventory/equipment panel wiring remains V09 follow-up work owned by the active inventory agent.

## 0.1.90 — Stable FPS as a cross-cutting MVP gate

Type: `docs` / `quality`

- Made stable desktop-browser performance a general MVP priority alongside correctness, responsive input, and readable game feedback.
- Set the reference target to 60 FPS during normal play and no sustained drop below 45 FPS during a representative four-player encounter.
- Added frame pacing, bounded presentation work, and repeatable performance evidence requirements to the agent rules, MVP closure criteria, and performance task board.

## 0.1.91 — Wall-spawn enemy chase and directional animation

Type: `feature` / `fix` / `presentation`

- Enemy spawns now start at deterministic positions along the arena walls instead of inside the central play area.
- The authoritative AI continues to select the nearest available player, chase that player, and attack only after entering the archetype range.
- Enemy state snapshots are broadcast regularly, including attack state, so clients see movement instead of stationary placeholders.
- Enemy visuals now include procedural detail parts, directional facing, a leg-based walking cycle, and attack playback.
- Added wall-spawn and enemy movement/animation coverage; the full test runner and client presentation smoke pass.

## 0.1.95 — Authoritative loot pickup and equipment flow

- Scope: fixed repeated pickup responses duplicating the same item in the client inventory, changed network inventory snapshots to carry full authoritative item records, and added server-authoritative weapon equip through clickable inventory slots.
- Changed files/folders: `server/features/loot/inventory_service.gd`, `server/features/movement/movement_server.gd`, `shared/features/network/protocol.gd`, `client/features/network/websocket_client.gd`, `client/features/inventory/inventory_panel.gd`, `client/features/arena/arena.gd`, and loot/network tests.
- Tests: client inventory smoke, inventory/equip integration coverage, `./scripts/test.sh`, and `git diff --check` are required for this change; the full runner reports `All tests passed`.
- Limitations: the current HUD still contains legacy text labels alongside the new concept-aligned panels; a separate visual integration pass is still required before calling the UI final.

## 0.1.96 — Detailed MVP art-pack delivery task

- Scope: added one coordination task for delivering the missing detailed player, enemy, weapon, item, effect, HUD, inventory, and equipment assets and replacing the remaining placeholder-quality runtime presentation.
- Changed files/folders: `docs/AGENT_TASK_BOARD.md`, `docs/ASSET_TASKS.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay, server authority, protocol, or balance behavior changed.
- Acceptance focus: clean-import and runtime asset coverage, deterministic ground-to-inventory item language, multi-state directional animation, concept-aligned 1280x720/1920x1080 UI, four-player performance, and documented source/license/fallback metadata.
- Coordination: the task extends existing focused T13 and V03/V09 rows and must not be used to overwrite or duplicate work already claimed by asset/UI agents.

## 0.1.96 — Multi-signal rarity readability contract

- Scope: added a presentation-only common-to-mythic rarity formatter with semantic color, text symbol, frame, material, and explicit unknown-rarity fallback metadata.
- Changed files/folders: `client/ui/rarity_presenter.gd`, `tests/unit/ui/rarity_presenter_test.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; live inventory wiring remains with the active V09 agent.
- Tests: `./scripts/test.sh` passes with `All tests passed`; the suite still prints the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: no gameplay, protocol, server, asset, or runtime scene behavior changed; inventory panel integration and browser visual QA remain follow-up work.


## 0.1.97 — Deterministic item generator coverage

- Scope: expanded loot generator unit coverage across rarity/affix combinations, seed stability, item identity, generated names, appearance metadata, and unsupported fallbacks.
- Changed files/folders: `tests/unit/loot/weapon_generator_test.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no generator, inventory UI, protocol, or runtime scene implementation changed.
- Tests: `./scripts/test.sh` passes with `All tests passed`; `git diff --check` passes, and the suite retains the pre-existing creator polish presenter typed-array diagnostic.
- Limitations: live item-generator HUD/runtime smoke remains dependent on V33/V09 and was not claimed by this slice.


## 0.1.98 — Generated item presentation card

- Scope: added a client-only generated item card and equipment comparison formatter using authoritative item identity, rolled affixes, rarity cues, seed-stable appearance metadata, and readable stat deltas.
- Changed files/folders: `client/features/inventory/item_generator_presenter.gd`, `tests/unit/inventory/item_generator_presenter_test.gd`, `tests/runtime/item_generator_presenter_smoke.gd`, and `tests/test_runner.gd`.
- Tests: focused runtime smoke, repository test runner, and `git diff --check` were executed.
- Limitations: no server, protocol, balance, inventory authority, or live scene wiring changed; browser visual QA remains follow-up work.

## 0.1.99 — Runtime regression audit and verification queue

- Scope: audited common player-visible MVP failure modes and added focused tasks for authoritative loot removal, pickup state reconciliation, atomic equip rejection, legacy HUD removal, live inventory/equipment presenter wiring, responsive UI regression evidence, runtime asset import validation, and an end-to-end bug-bash matrix.
- Changed files/folders: `docs/AGENT_TASK_BOARD.md`, `docs/ASSET_TASKS.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay implementation was changed in this audit.
- Verified findings: the live client still has a legacy `pickup_result` handling branch beside the protocol's `loot_pickup_result`; successful pickup inventory sync is broadcast away from the picker; loot removal is not represented by a dedicated broadcast message; equip validation and combat-loadout mutation are separate operations; existing item presenters are not fully wired into the visible inventory/equipment panels; and the HUD retains legacy labels alongside newer panels.
- Next execution rule: agents must claim the focused task matching the failure, add a reproducer/regression test first, preserve other agents' changes, and update the English release log with the fix result.

## 0.1.100 — Time-based enemy spawn cadence

- Scope: fixed the enemy director spawning additional enemies every process interval after reaching its intended population, which caused an excessive opening wave and uncontrolled growth.
- Changed files/folders: `server/features/director/spawn_director.gd`, `tests/integration/director/director_integration_test.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Behavior: the arena keeps its single starter enemy, waits 10 seconds before the first timed wave, and increases the desired population every 20 seconds with player-count scaling.
- Tests: the director integration test now covers the startup delay, first timed wave, and no repeated spawn after reaching the desired population; `./scripts/test.sh` and `git diff --check` are required.

## 0.1.102 — Responsive HUD geometry smoke

- Scope: added deterministic desktop layout checks for the live HUD, inventory, and equipment panel geometry at 1280x720 and 1920x1080.
- Changed files/folders: `tests/runtime/responsive_ui_regression_smoke.gd`, `docs/UI_RESPONSIVE_REGRESSION.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: responsive UI smoke and `git diff --check` passed.
- Limitations: this is headless geometry evidence; browser screenshots for all required gameplay states remain a manual release-gate step.

## 0.1.103 — Production art review matrix

- Scope: converted the existing visual direction into a measurable nine-subject review fixture for players, enemies, weapons, pickups, and bosses at gameplay-camera scale.
- Changed files/folders: `docs/ASSET_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Review criteria: each subject now records a stable ID, screen-height target, semantic palette/material roles, required state cue, fallback path, color-disabled readability check, and runtime approval boundary.
- Limitations: this is documentation and review evidence only; no runtime art, gameplay, protocol, hitbox, or server files changed.

## 0.1.104 — Legacy inventory HUD deduplication

- Scope: hid the obsolete text-only inventory HUD label now that the live inventory widget owns inventory presentation, while preserving the existing authoritative update path for compatibility.
- Changed files/folders: `client/features/arena/hud_shell.gd`, `tests/runtime/hud_shell_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: HUD shell smoke, `./scripts/test.sh`, and `git diff --check` are required for this presentation-only change.
- Limitations: other legacy labels remain until their corresponding live widgets are available; no server, protocol, inventory authority, or gameplay behavior changed.

## 0.1.105 — Four-player bounded soak harness

- Scope: added a repeatable bounded-soak command and runtime fixture covering four players, the 120-enemy cap, replay-entry bounds, and a 64-update budget.
- Changed files/folders: `scripts/four_player_soak.sh`, `tests/runtime/four_player_soak_smoke.gd`, `docs/FOUR_PLAYER_SOAK.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: deterministic unit/integration suite, four-player budget smoke, and `git diff --check` pass.
- Limitations: live two-client/combat soak is opt-in and still requires a usable local WebSocket/browser environment; browser FPS profiling remains a release-gate step.

## 0.1.106 — Character 3D import contract

- Scope: expanded the authored character pipeline with explicit `.glb` coordinate/root/scale/socket/material/animation import requirements and a complete 4/8-direction `AnimatedSprite2D` fallback contract.
- Changed files/folders: `assets/characters/IMPORT_CONTRACT.md`, `tests/unit/assets/character_import_contract_test.sh`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: character import contract test, `./scripts/test.sh`, and `git diff --check` pass.
- Limitations: no `.glb` asset was imported or made runtime-authoritative; procedural character visuals remain the safe fallback pending clean-import and browser evidence.

## 0.1.101 — Live inventory item inspection

- Scope: wired live inventory selection to the authoritative generated-item presentation contract, exposing readable identity, rarity symbol, appearance material/silhouette and seed, condition, and skill cues while preserving equip requests.
- Changed files/folders: `client/features/inventory/inventory_panel.gd`, `tests/runtime/live_inventory_integration_smoke.gd`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: live inventory integration smoke, `./scripts/test.sh`, and `git diff --check` passed; the repository retains the pre-existing creator polish typed-array diagnostic.
- Limitations: no server, protocol, inventory authority, or balance behavior changed; browser responsive-layout QA and richer icon art remain follow-up work.

## 0.1.102 — Repeatable MVP bug-bash matrix

- Scope: added one deterministic entry point for the full unit/integration suite, with an explicit opt-in mode for existing client-scene, two-client, combat, and movement live smokes.
- Changed files/folders: `scripts/mvp_bug_bash_matrix.sh`, `docs/MVP_BUG_BASH_MATRIX.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no gameplay or network contract changed.
- Tests: `./scripts/mvp_bug_bash_matrix.sh` passes its deterministic mode with `All tests passed`; `git diff --check` passes.
- Limitations: live smoke execution is skipped by default and requires `RUN_LIVE_SMOKES=1`, a local Godot binary, and a usable server/browser environment.

## 0.1.103 — Measurable authored-art review gates

- Scope: converted the concept direction into objective camera-readability, proportion, palette/contrast, material/lighting, detail-density, runtime-safety, thumbnail, and rejection criteria.
- Changed files/folders: `docs/VISUAL_DIRECTION.md`, `docs/ASSET_TASKS.md`, `docs/AGENT_TASK_BOARD.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime art, gameplay, protocol, hitbox, or server file changed.
- Tests: documentation-only change; `git diff --check` passes. Runtime suite was not changed or required.
- Limitations: this defines review gates and evidence format only; it does not approve concept PNGs or deliver authored runtime assets.
[0.1.110] Authoritative terminal event rewards

- Completed director events now claim their reward exactly once at the server boundary.
- Reward XP is granted through the shared progression service, broadcast through progression state, and persisted for connected accounts.
- Repeated completion attempts remain rejected and cannot duplicate XP.
[0.1.111] Sword and staff combat smoke coverage

- The combat integration test now verifies staff damage and default skill resolution alongside sword attacks.
- The WebSocket combat smoke alternates sword and staff attacks and requires a staff result before accepting the terminal kill reward.
- The smoke continues to require one authoritative XP reward and generated loot on defeat.

# Release history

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

## 0.1.51 — Character creator UI

- Scope: added a standalone client character creator panel with validated name entry, class selection, cosmetic selection, preview, and profile confirmation.
- Changed files/folders: `client/features/creator/` and `tests/runtime/creator_scene_smoke.gd`; updated `docs/TASK_STATUS.md`.
- Tests: creator scene smoke passes and `./scripts/test.sh` passes.
- Limitations: the panel is client-side presentation only; profile persistence, account wiring, server-side save/load, authored cosmetic art, and browser verification remain out of scope.

## 0.1.53 — Persistent progression state

- Scope: added server-authoritative persistence and restoration for account XP, level, and selected upgrades, with saves after progression changes and reconnect-safe restore ordering.
- Changed files/folders: `server/features/progression/`, `server/features/movement/`, `tests/integration/progression/progression_service_integration_test.gd`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` passes, including progression snapshot round-trip and selected-upgrade restoration coverage.
- Limitations: pending upgrade offers are intentionally regenerated/cleared on restore; inventory, creator profile, and browser/runtime verification remain separate follow-up scopes.

## 0.1.54 — HTTPS/WSS deployment guidance

- Scope: documented the provider-neutral HTTPS/WSS reverse-proxy boundary, production secrets/state requirements, operational checks, and matched client/server rollback guidance.
- Changed files/folders: `docs/HTTPS_DEPLOYMENT.md`, `server/README.md`, and `scripts/https_config_check.sh`; updated `docs/TASK_STATUS.md`.
- Tests: development and complete production-shaped configuration checks pass, invalid production configuration is rejected, `bash -n` passes, and `./scripts/ci_validate.sh --static` passes.
- Limitations: the check is local and non-destructive; it does not provision TLS, contact a hosting provider, perform a browser handshake, or replace deployment-specific security review.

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

## 0.1.57 — Authoritative new-session reset

- Scope: added an explicit server session entry point that validates the account/profile boundary, resets progression and selected upgrades, preserves the chosen cosmetic, and starts the player alive.
- Changed files/folders: `server/features/session/new_session_service.gd`, `tests/integration/session/new_session_reset_integration_test.gd`, `tests/test_runner.gd`, and `docs/TASK_STATUS.md`.
- Tests: `./scripts/test.sh` completes with all assertions passing, including valid, invalid-account, invalid-profile, and authoritative snapshot coverage.
- Limitations: runtime browser/live-network verification remains unavailable; the test runner still reports expected diagnostics from concurrent loot changes and missing `user://` log rotation in this environment.

## 0.1.62 — Quiet corrupted persistence fallback

- Scope: changed persistence JSON decoding to use a structured parser result so intentionally corrupted snapshots fail closed without emitting an unstructured parse error.
- Changed files/folders: `server/features/persistence/persistence_service.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: the persistence integration test passes and valid account/session round-trips remain intact; the full runner reaches persistence successfully.
- Limitations: the full runner remains blocked by an unrelated concurrent loot TTL assertion, while expected network JSON and Godot user-log diagnostics are handled by separate queued tasks.

## 0.1.64 — Authored forest environment sources

- Scope: added a cohesive original SVG source pack for the MVP forest floor, trees, bushes, rocks, destructible fence visuals, and shrine/portal props, with import and collision/readability guidance.
- Changed files/folders: `assets/environment/`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions; asset files are presentation-only and do not alter world rules or map bounds.
- Limitations: assets remain `MVP_APPROVED_PENDING_ART_REVIEW`; the existing procedural 3D forest remains the runtime fallback until scene import and browser verification are completed.

## 0.1.67 — Authored player character roster

- Scope: added original fox, boar, deer, and badger SVG character silhouettes aligned with the shared species palette and documented the idle/walk/attack/hurt/downed/dead procedural fallback contract.
- Changed files/folders: `assets/characters/`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: assets remain `MVP_APPROVED_PENDING_ART_REVIEW`; procedural Godot character meshes and animations remain the active runtime implementation until authored model import and browser verification.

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

## 0.1.72 — Effect HUD snapshot presenter

- Scope: added deterministic client formatting for authoritative status stacks/durations, rune and relic slots, and elemental reaction history.
- Changed files/folders: `client/features/effects/effect_hud_presenter.gd`, `tests/unit/effects/effect_hud_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`.
- Tests: `./scripts/test.sh` passes all unit and integration assertions.
- Limitations: this increment is an isolated presenter; wiring into the shared arena HUD and live browser verification remain outside this task because that HUD is concurrently owned.

## 0.1.73 — Authored asset art review

- Scope: added a repository asset policy and reviewed authored SVG sources and generated concept sheets with explicit approval, review-needed, and fallback-only states.
- Changed files/folders: `docs/ASSET_POLICY.md`, `docs/ASSET_REGISTRY.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime or gameplay files changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass; the review also checked SVG dimensions/viewBoxes and visually inspected both concept sheets.
- Limitations: SVG approval covers source retention only; Godot import, top-down readability, animation/hitbox alignment, browser verification, and generated-concept publication-rights review remain required before runtime or commercial use.

## 0.1.75 — MVP visual direction bible

- Scope: defined the desktop-first visual language for the forest arena, including semantic palette tokens, silhouette/material rules, typography hierarchy, UI feedback treatment, and a readability checklist.
- Changed files/folders: `docs/VISUAL_DIRECTION.md`, `docs/TASK_STATUS.md`, and `releases.md`; no runtime, gameplay, network, or asset source files changed.
- Tests: `git diff --check` passes; the direction document was reviewed against the existing asset policy and concept references.
- Limitations: this is a documentation reference only; generated concept sheets remain `CONCEPT_REVIEW`, and implementation plus browser visual QA remain follow-up tasks.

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

## 0.1.79 — Character stats sheet presenter

- Scope: added a read-only client presenter for authoritative level, XP, class, weapon, skill, resolved stats, active effects, and separate base/upgrade/item contributions.
- Changed files/folders: `client/features/progression/character_stats_presenter.gd`, `tests/unit/progression/character_stats_presenter_test.gd`, `tests/test_runner.gd`, `docs/TASK_STATUS.md`, and `releases.md`; no stat formulas, progression authority, or protocol behavior changed.
- Tests: `git diff --check` and `./scripts/test.sh` pass, including missing-field fallback and contribution-separation coverage.
- Limitations: this increment is an isolated presenter; live character-sheet wiring, update highlighting, and browser visual QA remain follow-up work.

## 0.1.81 — Creator presentation polish

- Scope: added a presentation-only creator polish contract for deterministic preview copy, selected/available choice states, actionable validation, confirmation labels, and keyboard focus order.
- Changed files/folders: client/features/creator/creator_polish_presenter.gd, tests/unit/creator/creator_polish_presenter_test.gd, tests/test_runner.gd, docs/TASK_STATUS.md, and releases.md; creator rules, profile persistence, and server confirmation remain unchanged.
- Tests: git diff --check passes; the focused test is registered in the full Godot runner but could not be executed because the local Godot binary is unavailable.
- Limitations: the presenter is not yet wired into the live creator scene, authored cosmetic art and browser visual QA remain follow-up work, and no server/client authority was changed.

## 0.1.84 — Accessibility readability contract

- Scope: added a presentation-only accessibility contract for WCAG-style contrast checks, minimum text scaling, explicit state symbols/patterns, rarity labels, and a manual desktop/browser readability checklist.
- Changed files/folders: client/ui/accessibility_presenter.gd, tests/unit/ui/accessibility_presenter_test.gd, tests/test_runner.gd, docs/ACCESSIBILITY_CHECKLIST.md, docs/TASK_STATUS.md, and releases.md; no gameplay, protocol, or server authority changed.
- Tests: git diff --check passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: live panel wiring, reduced-motion settings, color-vision simulation, and browser visual evidence remain follow-up work.

## 0.1.85 — Local settings presentation contract

- Scope: added a presentation-only local settings contract for audio volume, effects intensity, text scale, high contrast, reduced motion, labels, and normalized summaries.
- Changed files/folders: client/features/settings/settings_presenter.gd, tests/unit/settings/settings_presenter_test.gd, tests/test_runner.gd, docs/TASK_STATUS.md, and releases.md; no server/account state, protocol, or gameplay behavior changed.
- Tests: git diff --check passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: pause-scene wiring, persistence across reload, input settings, and browser visual QA remain follow-up work.

## 0.1.86 — Keyboard and mouse controls contract

- Scope: added a presentation-only controls/rebind contract with deterministic desktop defaults, readable action rows, duplicate-binding rejection, and safe unknown-action feedback.
- Changed files/folders: client/features/settings/keybinds_presenter.gd, tests/unit/settings/keybinds_presenter_test.gd, tests/test_runner.gd, docs/TASK_STATUS.md, and releases.md; no actual input-map, gameplay, server, or account state changed.
- Tests: git diff --check passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: live rebind UI, input-map mutation, persistence across reload, and browser visual QA remain follow-up work.

## 0.1.87 — Audio feedback cue contract

- Scope: added a presentation-only registry for combat, loot, revive, reward/event, and forest ambience cue slots with authoritative-trigger metadata and safe silent or HUD fallbacks.
- Changed files/folders: client/features/audio/audio_feedback_presenter.gd, tests/unit/audio/audio_feedback_presenter_test.gd, tests/test_runner.gd, docs/TASK_STATUS.md, and releases.md; no audio files, gameplay timing, protocol, or server authority changed.
- Tests: git diff --check passes; the focused test is registered in the full Godot runner, but Godot runtime execution is unavailable because the local binary is not installed.
- Limitations: approved audio sourcing/import, live playback wiring, volume integration, and browser QA remain follow-up work.

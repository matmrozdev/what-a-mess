# Agent task board

This is the shared queue for parallel agents. The board prevents duplicate work and makes hand-offs explicit.

## Status values

- `READY`: available to claim.
- `CLAIMED`: reserved by one agent; do not touch without permission.
- `IN_PROGRESS`: implementation is actively underway.
- `BLOCKED`: needs a decision, dependency, or external access.
- `DONE`: implemented, tested, documented, and committed.

When claiming work, update the row in the same change that starts implementation. Include the owner and date. When finishing, add the commit hash and a short result. If the task scope changes, update the paths before editing them.

## Queue

| ID | Status | Task | Scope | Owner / claimed | Result / commit |
|---|---|---|---|---|---|
| T05-PAYLOAD | DONE | Validate skill and weapon attack payloads server-side | `shared/features/combat/`, `shared/features/network/protocol.gd`, `server/features/combat/`, `server/features/movement/`, focused tests | Codex / 2026-12-15 | `0.1.42`; full test runner passes |
| T05-REWARD-HUD | DONE | Deliver authoritative kill reward and XP state to the HUD | `client/features/arena/`, `client/features/progression/`, protocol/UI tests | Codex / 2026-12-15 | Pending commit; unit runner and presentation smoke pass |
| T06-RECONNECT | DONE | Add temporary-disconnect player protection and reconnect grace behavior | `server/features/session/`, `server/features/movement/`, protocol/tests | Codex / 2026-12-15 | Pending commit; full test runner passes |
| T08-T09-LOOT | DONE | Integrate inventory and loot runtime flows | `server/features/loot/`, runtime message handling, integration tests | Codex / 2026-12-15 | Pending commit; full runner and client presentation smoke pass |
| T09-INVENTORY-UI | DONE | Add client inventory panel, item slots, capacity, and pickup feedback | `client/features/inventory/`, `client/features/arena/arena.gd`, `client/features/arena/arena.tscn`, `tests/runtime/client_inventory_smoke.gd` | Codex / current thread / 2026-12-15 | `88726e1`; client inventory panel, loot insertion, and pickup feedback smoke pass |
| T07-UPGRADE-FLOW | DONE | Complete level-up offer selection feedback and rejected-choice UX | `client/features/arena/`, `client/features/progression/`, protocol/UI tests | Codex / current thread / 2026-12-15 | Pending commit; full runner and client presentation smoke pass |
| T06-ACCOUNT-PROVISIONING | DONE | Define secure invite-account provisioning and local seed data workflow | `server/features/session/invite_account_provisioner.gd`, `server/main.gd`, `server/README.md`, provisioning tests | Codex / current thread / 2026-12-15 | `5a61c28`; full Godot test runner passes; production secret storage and WSS remain |
| T06-PERSISTENCE | DONE | Add restart-safe account/session persistence boundary | `server/features/persistence/`, `tests/unit/persistence/`, `tests/integration/persistence/`, `docs/TASK_STATUS.md`, `releases.md` | Codex / current thread / 2026-12-15 | `e26ef63`; full Godot test runner passes; runtime session wiring and production storage policy remain |
| T02-BROWSER-SMOKE | DONE | Automate two-browser handshake, movement, attack, and disconnect smoke coverage | `scripts/`, `tests/runtime/`, CI documentation | Codex / current thread / 2026-12-15 | Pending commit; two-client live WebSocket smoke passes outside sandbox |
| T03-MOVEMENT-RECONCILIATION | READY | Add client snapshot smoothing and reconnect position reconciliation | `client/features/movement/`, movement tests | Unclaimed | — |
| T10-COMBAT-EFFECTS | DONE | Connect status, rune, relic, and elemental reaction rules to combat runtime | `server/features/combat/`, `server/features/effects/`, `tests/integration/effects/effects_integration_test.gd`, `docs/TASK_STATUS.md`, `releases.md` | Codex / current thread / 2026-12-15 | Pending commit; runtime status/reaction/loadout integration and tests pass |
| T12-BOSS-SCALING | DONE | Add player-count boss scaling and director event rewards | `shared/features/scaling/`, `server/features/director/`, `tests/unit/scaling/`, `tests/integration/director/`, `docs/TASK_STATUS.md`, `releases.md` | Codex / current thread / 2026-12-15 | `453d576`; full Godot test runner passes; runtime reward delivery remains a follow-up |
| T13-PRESENTATION | DONE | Complete richer enemy scene presentation without changing server authority | `client/features/enemies/enemy_view.gd`, `tests/runtime/client_presentation_smoke.gd` | Codex / current thread / 2026-12-15 | `5a61c28`; family silhouettes, variant scale cues, HP bars, and presentation smoke pass |
| T13-AUTHORED-ASSETS | READY | Replace procedural placeholders with approved authored assets | `assets/`, client visual resources, asset registry | Unclaimed | Coordinate with the asset policy and do not modify gameplay/server code; split work into the focused asset tasks below |
| T13-FOREST-MAP | DONE | Add a playable forest environment slice with destructible-fence rules | `client/features/forest/`, `client/features/arena/arena.tscn`, `shared/features/world/`, `tests/unit/world/`, asset/docs entries | Codex / current thread / 2026-12-15 | `baecbcf`; forest rules and standalone presentation smoke pass |
| T14-CREATOR-UI | DONE | Add character creator UI and cosmetic selection flow | `client/features/creator/`, `tests/runtime/creator_scene_smoke.gd` | Codex / current thread / 2026-12-15 | `f57d09b`; creator scene smoke and full Godot runner pass; persistence, account wiring, authored cosmetic art, and browser verification remain |
| T01-CI-QUALITY | DONE | Add CI checks for formatting, tests, export, and accidental generated files | `.github/workflows/validate.yml`, `scripts/ci_validate.sh`, `docs/CI.md` | Codex / current thread / 2026-12-15 | `acc3b56`; static checks, Godot tests, and Web export validation pass |
| T01-OBSERVABILITY | DONE | Add structured server event logging for joins, combat, rewards, and disconnects | `server/features/observability/`, `tests/unit/observability/`, `tests/integration/observability/`, `docs/TASK_STATUS.md`, `releases.md` | Codex / current thread / 2026-12-15 | Full Godot test runner passes; local commit follows; no runtime wiring or protocol changes |
| T05-BALANCE | DONE | Establish documented MVP combat/reward balance fixtures for a two-hour run | `docs/MVP_BALANCE_FIXTURES.md`, `shared/features/scaling/balance_fixtures.gd`, `tests/unit/scaling/balance_fixture_test.gd` | Codex / current thread / 2026-12-15 | `e3fc317`; deterministic fixture, documentation, and smoke test pass |
| T12-PERFORMANCE | DONE | Profile enemy update cadence and enforce runtime entity budgets | `server/features/enemies/`, performance tests/docs | Codex / current thread / 2026-12-15 | Local commit created; full test runner passes; 120 active-enemy cap and deterministic 64-update cadence budget |
| T15-RELEASE-CHECKLIST | READY | Prepare local MVP release checklist and manual test matrix | `docs/`, `scripts/`, release documentation | Unclaimed | — |
| T12-PRESENTATION | READY | Complete richer enemy scene presentation without changing server authority | `client/features/enemies/`, client scene tests | Unclaimed | — |
| T13-AUTHORED-ASSETS | READY | Replace procedural placeholders with approved authored assets | `assets/`, client visual resources, asset registry | Unclaimed | — |

## Claim template

Copy this before taking a task:

```text
Task: <ID>
Status: CLAIMED -> IN_PROGRESS
Owner: <agent/thread>
Date: YYYY-MM-DD
Files/directories: <exact scope>
Dependencies checked: <task IDs or none>
```

## Handoff template

At completion, record:

```text
Task: <ID>
Status: DONE (or BLOCKED)
Commit: <hash or —>
Tests: <commands and result>
Notes: <runtime limitations or follow-up>
```

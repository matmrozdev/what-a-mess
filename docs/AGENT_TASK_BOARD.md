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
| T05-REWARD-HUD | READY | Deliver authoritative kill reward and XP state to the HUD | `client/features/hud/`, `client/features/progression/`, protocol/UI tests | Unclaimed | — |
| T06-RECONNECT | READY | Add temporary-disconnect player protection and reconnect grace behavior | `server/features/session/`, `server/features/movement/`, protocol/tests | Unclaimed | — |
| T08-T09-LOOT | READY | Integrate inventory and loot runtime flows | `server/features/inventory/`, `server/features/loot/`, runtime message handling, integration tests | Unclaimed | — |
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

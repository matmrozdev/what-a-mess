# MVP release checklist

Use this checklist before handing a local MVP build to a reviewer. The automated checks are repeatable and non-destructive; the browser and live-network rows require a socket-capable environment.

Latest local evidence snapshot: [MVP_RELEASE_EVIDENCE.md](MVP_RELEASE_EVIDENCE.md).

## Automated gate

- [ ] `./scripts/mvp_release_check.sh` passes.
- [ ] `./scripts/ci_validate.sh --static` passes.
- [ ] `./scripts/test.sh` passes with no unexpected assertion failures.
- [ ] Use `./scripts/test.sh` for isolated temporary Godot logs; direct Godot invocation uses the normal user-data location.
- [ ] Web export passes with `./scripts/export_web.sh` on the release machine.
- [ ] `git status --short` contains only intentionally reviewed changes.
- [ ] No `.env`, private key, generated `.uid`, or local build output is staged.

## Client presentation smoke

- [ ] `client_presentation_smoke.gd`: player attack visual, enemy hit/death, state update, and delayed despawn.
- [ ] `client_inventory_smoke.gd`: item slots, capacity, loot insertion, and pickup feedback.
- [ ] `creator_scene_smoke.gd`: species/class selection and cosmetic validation.
- [ ] `forest_map_smoke.gd`: forest placement and destructible fence behavior.
- [ ] `balance_fixture_smoke.gd`: deterministic two-hour balance projection.

## Manual browser matrix

Run with the server and Web export available:

| Check | Client A | Client B | Expected result |
|---|---|---|---|
| Handshake | connect with a valid local account | connect with a second valid account | both clients are accepted and receive stable peer IDs |
| Movement | move with WASD for 30 seconds | observe | snapshots keep both players visible and arena bounds hold |
| Combat | attack enemies repeatedly | observe | server results drive HP, hit/death presentation, XP, and loot |
| Upgrade | choose each offered option once | observe shared progression | accepted choice updates stats; stale/rejected choice shows feedback |
| Pickup | approach a spawned loot item and press `E` | observe | only the authoritative pickup updates inventory; duplicate pickup is rejected |
| Disconnect | close Client B | keep Client A active | Client B stops receiving simulation updates and reconnect grace is applied |
| Reconnect | reconnect Client B with the same account | observe | account state is restored without duplicate reward or item grants |

## Sign-off

- [ ] Test date and Godot version recorded.
- [ ] Known limitations and sandbox/browser restrictions recorded in the release notes.
- [ ] Task board status is updated only for the owned release-checklist scope.
- [ ] Local commit has a focused release-checklist scope; no push is performed by default.

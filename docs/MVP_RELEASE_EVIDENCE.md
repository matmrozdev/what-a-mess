# MVP release evidence

Evidence snapshot: 2026-12-15

## Automated evidence

- `./scripts/mvp_release_repro_check.sh`: PASS.
- The isolated gate ran `./scripts/ci_validate.sh --static`, the full Godot unit/integration runner, and the local client presentation, inventory, creator, forest, and balance fixture smokes.
- Godot: `4.8.stable.official.6b1d9928d`.
- The gate used an isolated working-tree snapshot, temporary build output, and temporary Godot user-data/log directories; the developer checkout was not modified by the gate.
- Live two-client smoke was not run because `RUN_LIVE_SMOKE=1` requires a socket-capable environment.

## Manual/browser evidence

The handshake, movement, combat, upgrade, pickup, disconnect, and reconnect rows in `docs/MVP_RELEASE_CHECKLIST.md` remain pending manual verification in two browser tabs. No browser claim is made from the headless smoke results.

## Sign-off limitations

- The working tree contains parallel-agent changes; the clean-tree and staging rows require final owner review.
- Browser/live-network verification and deployment-specific HTTPS/WSS checks remain outside this local evidence snapshot.

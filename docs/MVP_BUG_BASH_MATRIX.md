# MVP bug-bash matrix

`scripts/mvp_bug_bash_matrix.sh` provides one repeatable entry point for the MVP regression pass.

The default mode runs the deterministic Godot unit/integration suite and exits without starting services. Set `RUN_LIVE_SMOKES=1` to additionally run the existing client-scene, two-client, combat, and movement smoke scripts. Live mode requires the local Godot binary and a usable local WebSocket/browser environment.

The matrix covers the existing regression contracts for loot pickup/retry/expiry, equip validation, combat idempotency, enemy/director behavior, progression, reconnect/revive, and presentation smoke fixtures through the existing test and smoke scripts. It does not invent network payloads or alter gameplay authority.

# Four-player bounded soak

The repeatable entry point is `scripts/four_player_soak.sh`. It runs the deterministic unit/integration suite and a bounded runtime fixture for four players, 120 active enemies, 256 replay entries, and 64 server-update budget units.

`RUN_LIVE_SMOKES=1` additionally opts into the existing two-client and combat smoke scripts. The live branch requires a usable local WebSocket environment and is intentionally not run by default.

The fixture is a budget guard, not a replacement for browser profiling. A release candidate still needs a representative four-player browser capture at the 60 FPS target with no sustained drop below 45 FPS.

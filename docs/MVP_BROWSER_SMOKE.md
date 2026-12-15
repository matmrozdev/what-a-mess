# MVP browser smoke evidence

Evidence snapshot: 2026-12-15

## Local two-tab flow

- Served the current Web export from `http://127.0.0.1:8000/` with the local authoritative server at `ws://127.0.0.1:8080`.
- Opened two browser tabs against the same export; both reached `Connection: Connected` and received distinct player IDs (`1` and `2`).
- The second tab accepted a movement key and attack keypress; the first tab rendered the second player as a remote player in the shared arena.
- Browser console inspection returned no error or warning entries during the smoke.

## Limitations

- This is a local two-tab smoke, not a production HTTPS/WSS deployment check.
- The creator panel remains a standalone scene and is not routed from `client/main.tscn`; creator browser verification requires an explicitly assigned runtime-routing task.
- The live tabs were closed after evidence collection; no external data or accounts were used.

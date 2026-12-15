# Co za szpont

Cooperative arena-survival roguelite for 1–4 players, primarily targeting desktop browsers.

Implementation version: `0.1.27` — local two-browser Web workflow. See [releases.md](releases.md) for the release history.

## Project status

The project is at T14: character creator, classes, and HUD contract. Godot 4.8 and export templates are installed locally in `.tools/`; the Web export has been verified in two local browser tabs and the client renders remote players.

## Initial scope

- desktop keyboard and mouse;
- browser as the primary platform;
- Steam is a future option and outside the MVP;
- no Discord OAuth at launch;
- accounts are created by the owner for a closed group of friends;
- the server, not the client, controls access, rooms, RNG, combat, and loot;
- a public repository does not mean public access to the game server.

## MVP quality priorities

The playable MVP is judged by game feel as well as feature coverage. Stable performance is a cross-cutting release requirement:

1. authoritative correctness and recoverable multiplayer state;
2. stable desktop-browser frame pacing and responsive input;
3. readable combat, progression, loot, and recovery feedback;
4. visual polish and content breadth within the agreed MVP scope.

The performance target is 60 FPS on the reference desktop/browser setup during normal play, with no sustained drop below 45 FPS during a representative four-player encounter. Performance work must preserve server authority, cap presentation entities/effects, avoid per-frame allocation where practical, and include repeatable runtime/browser evidence.

## Structure

- `client/` — web client and presentation;
- `server/` — headless mode and authoritative simulation;
- `shared/` — versioned data and contracts shared by client and server;
- `docs/` — decisions and dependency records;
- `tests/unit/` — fast tests for individual domain rules;
- `tests/integration/` — tests covering cooperation between rules without external services.
- `docs/ROADMAP_1.0.md` — post-MVP 1.0 backlog split into parallel agent lanes.

Coding conventions are described in `docs/CODE_STYLE.md`. Run tests with the local Godot 4.8 binary:

```text
godot --headless --path . --script res://tests/test_runner.gd
```

Local Web export:

```text
./scripts/export_web.sh
```

Requires Godot 4.8 and export templates for the same version.

Run the local Web client and authoritative WebSocket server together:

```text
./scripts/dev_web.sh
```

Open `http://127.0.0.1:8000/` in two desktop browser tabs. The default WebSocket endpoint is `ws://127.0.0.1:8080`.

Run the headless server:

```text
godot --headless --path . --script res://server/main.gd
```

Local WebSocket handshake smoke test:

```text
./scripts/smoke_websocket.sh
```

Two-client scene presentation smoke test:

```text
./scripts/smoke_client_scene.sh
```

Server-authoritative combat smoke test:

```text
./scripts/smoke_combat.sh
```

## Next step

The next acceptance check is a real two-browser run of the Web export. Visual assets are currently concepts pending review.

The post-MVP 1.0 work is tracked in [docs/ROADMAP_1.0.md](docs/ROADMAP_1.0.md); it must not be treated as additional MVP scope.

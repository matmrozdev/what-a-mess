# Co za szpont

Cooperative arena-survival roguelite for 1–4 players, primarily targeting desktop browsers.

Implementation version: `0.1.26` — repository language standardization. See [releases.md](releases.md) for the release history.

## Project status

The project is at T14: character creator, classes, and HUD contract. Godot 4.8 and export templates are installed locally in `.tools/`; the Web export passes and the local client scene renders remote players.

## Initial scope

- desktop keyboard and mouse;
- browser as the primary platform;
- Steam is a future option and outside the MVP;
- no Discord OAuth at launch;
- accounts are created by the owner for a closed group of friends;
- the server, not the client, controls access, rooms, RNG, combat, and loot;
- a public repository does not mean public access to the game server.

## Structure

- `client/` — web client and presentation;
- `server/` — headless mode and authoritative simulation;
- `shared/` — versioned data and contracts shared by client and server;
- `docs/` — decisions and dependency records;
- `tests/unit/` — fast tests for individual domain rules;
- `tests/integration/` — tests covering cooperation between rules without external services.

Coding conventions are described in `docs/CODE_STYLE.md`. Run tests with the local Godot 4.8 binary:

```text
godot --headless --path . --script res://tests/test_runner.gd
```

Local Web export:

```text
./scripts/export_web.sh
```

Requires Godot 4.8 and export templates for the same version.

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

Handshake, two-client movement synchronization, remote-player presentation, and the local enemy cycle with HP, XP, and loot pass. Visual assets are currently concepts pending review.

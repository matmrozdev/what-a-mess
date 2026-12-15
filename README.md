# Co za szpont

Kooperacyjny roguelite arena survival dla 1–4 osób, uruchamiany przede wszystkim w przeglądarce desktopowej.

Wersja implementacyjna: `0.1.25` — kierunek wizualny assetów MVP. Historia wydań znajduje się w [releases.md](releases.md).

## Stan projektu

Projekt jest na etapie T14: kreator, klasy i kontrakt HUD. Godot 4.8 i export templates są zainstalowane lokalnie w `.tools/`; eksport web przechodzi, a lokalna scena klienta renderuje zdalnego gracza.

## Założenia startowe

- desktop, klawiatura i mysz;
- przeglądarka jako główna platforma;
- Steam jest opcją na przyszłość, poza MVP;
- brak Discord OAuth na start;
- konta są tworzone przez właściciela dla zamkniętej grupy znajomych;
- serwer, a nie klient, kontroluje dostęp, pokoje, RNG, walkę i loot;
- publiczne repozytorium nie oznacza publicznego dostępu do serwera.

## Struktura

- `client/` — klient webowy i prezentacja;
- `server/` — tryb headless i autorytatywna symulacja;
- `shared/` — wersjonowane dane i kontrakty współdzielone przez klienta i serwer;
- `docs/` — decyzje i rejestr zależności.
- `tests/unit/` — szybkie testy pojedynczych reguł domenowych;
- `tests/integration/` — testy współpracy kilku reguł bez usług zewnętrznych.

Konwencja kodu jest opisana w `docs/CODE_STYLE.md`. Testy uruchamia się lokalnym Godotem 4.8 poleceniem:

```text
godot --headless --path . --script res://tests/test_runner.gd
```

Lokalny eksport klienta webowego:

```text
./scripts/export_web.sh
```

Wymaga Godot 4.8 oraz export templates dla tej samej wersji.

Tryb serwera po zainstalowaniu Godot 4 uruchamia się poleceniem:

```text
godot --headless --path . --script res://server/main.gd
```

Smoke test lokalnego handshake'u WebSocket:

```text
./scripts/smoke_websocket.sh
```

Smoke test prezentacji dwóch klientów w scenie:

```text
./scripts/smoke_client_scene.sh
```

Smoke test ataku przez serwer:

```text
./scripts/smoke_combat.sh
```

## Następny krok

Godot 4.8 i export templates są przypięte lokalnie do pracy projektowej. Handshake, synchronizacja ruchu dwóch klientów, prezentacja zdalnego gracza i pełny lokalny cykl przeciwnika z HP, XP i lootem przechodzą; kierunek wizualny assetów jest zapisany jako koncept do review.

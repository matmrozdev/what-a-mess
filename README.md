# Co za szpont

Kooperacyjny roguelite arena survival dla 1–4 osób, uruchamiany przede wszystkim w przeglądarce desktopowej.

Wersja implementacyjna: `0.1.17` — walidacja Godot 4.8 i pełny test runner. Historia wydań znajduje się w [releases.md](releases.md).

## Stan projektu

Projekt jest na etapie T14: kreator, klasy i kontrakt HUD. Godot 4.8 jest zainstalowany lokalnie w `.tools/` i testy headless przechodzą; eksport web i test rzeczywistego transportu nadal oczekują weryfikacji.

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

Tryb serwera po zainstalowaniu Godot 4 uruchamia się poleceniem:

```text
godot --headless --path . --script res://server/main.gd
```

## Następny krok

Godot 4.8 jest przypięty lokalnie do pracy projektowej. Następny krok techniczny to doinstalowanie eksport templates, eksport web i test połączenia dwóch klientów.

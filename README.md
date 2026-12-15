# Co za szpont

Kooperacyjny roguelite arena survival dla 1–4 osób, uruchamiany przede wszystkim w przeglądarce desktopowej.

Wersja implementacyjna: `0.1.3` — arena i autorytatywna logika ruchu. Historia wydań znajduje się w [releases.md](releases.md).

## Stan projektu

Projekt jest na etapie T03: arena testowa i autorytatywna logika ruchu. Godot 4 nie jest jeszcze zainstalowany w środowisku, dlatego uruchomienie edytora i eksport nie zostały jeszcze zweryfikowane.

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

Konwencja kodu jest opisana w `docs/CODE_STYLE.md`. Testy uruchamia się po zainstalowaniu Godot 4 poleceniem:

```text
godot --headless --path . --script res://tests/test_runner.gd
```

Tryb serwera po zainstalowaniu Godot 4 uruchamia się poleceniem:

```text
godot --headless --path . --script res://server/main.gd
```

## Następny krok

Po zatwierdzeniu T00 należy wybrać konkretną wersję Godot 4, zainstalować ją poza repozytorium i zweryfikować import projektu, eksport web oraz uruchomienie headless.

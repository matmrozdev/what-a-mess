# Historia wydań

## Wersjonowanie

Projekt używa wersji `0.x` do czasu osiągnięcia MVP. Wersja `0.1` oznacza fundament techniczny i pierwszy testowalny szkielet, a nie gotową grę. Wersja `0.3` jest celem dla MVP z podstawową zawartością, multiplayerem, lootem, rozwojem i testami stabilności.

- `0.1.x` — fundament projektu, reguły domenowe, testy i struktura kodu.
- `0.2.x` — działający pionowy prototyp multiplayerowy.
- `0.3.x` — MVP z uzgodnionym zakresem grywalnej zawartości.

## [0.1.0] — Fundament projektu — 2026-12-15

Typ wpisu: `feature` / `chore`

Jeden spójny task/PR: przygotowanie repozytorium i zasad implementacji przed budową multiplayerowego prototypu.

### Zawartość

- utworzono minimalny projekt Godot 4 z klientem, serwerem i katalogiem `shared`;
- dodano strukturę feature-based dla reguł domenowych;
- dodano zasady clean code i rozdzielenia odpowiedzialności;
- dodano reguły tokenów, revive, reconnectu, skalowania drużyny i progresji;
- dodano limit poziomu 100 oraz początkowe reguły XP;
- dodano testy jednostkowe dla reguł sesji, skalowania i progresji;
- dodano test integracyjny łączący sesję, skalowanie i progresję;
- dodano wspólny test runner bez zewnętrznego frameworka;
- dodano `.gitignore` dla sekretów, plików Godota i artefaktów lokalnych;
- dodano minimalną walidację CI z ograniczonymi uprawnieniami;
- zapisano decyzje dotyczące desktopowej przeglądarki, kont zaproszeniowych i braku Discord OAuth na starcie.

### Weryfikacja

- statyczna kontrola wymaganej struktury: zaliczona;
- `git diff --check`: zaliczony;
- uruchomienie testów Godota: oczekuje na instalację i zatwierdzenie konkretnej wersji Godot 4.

### Poza zakresem

- transport klient–serwer;
- logowanie i baza kont;
- walka, lobby, loot i synchronizacja;
- eksport web zweryfikowany na rzeczywistym środowisku.

## [Unreleased]

Następny wpis powinien obejmować T02: minimalny handshake klient–serwer, tryb headless i pierwszy uruchamialny test integracyjny sieci.


# Status implementacji

| ID | Status | Dowód |
|---|---|---|
| T00 | IN_REVIEW | Decyzje zakresowe zapisane w `docs/DECISIONS.md`; oczekuje na potwierdzenie właściciela. |
| T01 | IN_PROGRESS | Utworzono projekt Godot 4, katalogi klient/serwer/shared, README, CI, `.gitignore`, konwencję kodu oraz testy jednostkowe/integracyjne. Import projektu, test runner i lokalny eksport web przechodzą na Godot 4.8; automatyczna publikacja pozostaje poza zakresem. |
| T02 | IN_PROGRESS | Dodano preset Web, skrypty eksportu/testów, headless server i ręczny adapter `TCPServer + WebSocketPeer`. Lokalny smoke test klient–serwer handshake przechodzi; dwa klienty, WSS i hosting pozostają do wykonania. |
| T03 | IN_PROGRESS | Dodano reguły ruchu, autorytatywny serwis pozycji, scenę areny 3D, kamerę, placeholder gracza, sterowanie WASD oraz wymianę intencji/snapshotów przez WebSocket. Klient renderuje zdalnych graczy z interpolacją, a test runtime potwierdza kolizję z podłogą; predykcja, pełna autorytatywna fizyka i test dwóch przeglądarek pozostają do wykonania. |
| T04 | IN_PROGRESS | Dodano resolver statystyk, obrażenia, cooldowny, wymagania i deterministyczne RNG wraz z testami jednostkowymi. Integracja z walką i przedmiotami oczekuje na kolejne zadania. |
| T05 | IN_PROGRESS | Dodano reguły podstawowego ataku miecza/kostura, serwerowy `CombatService`, wiadomości intencji/rezultatu i integrację walki z główną sesją WebSocket. Klient ma atak Space, placeholder przeciwnika, śmierć po redukcji HP oraz smoke test wspólnego XP i lootu; zasięg, animacje i pełny HUD nagród pozostają do wykonania. |
| T06 | IN_PROGRESS | Dodano allowlistę lobby, limit 4 osób, stabilne konta sesji, snapshot gracza i walidację reconnectu. Integracja z rzeczywistym połączeniem oczekuje na Godot 4. |
| T07 | IN_PROGRESS | Dodano wspólne XP, indywidualne poziomy, deterministyczne oferty ulepszeń i walidację wyboru gracza. Integracja z UI i runtime oczekują na Godot 4. |
| T08 | IN_PROGRESS | Dodano seedowany generator miecza/kostura, kompatybilne skille, rzadkości, affiksy i deterministyczne nazwy wraz z testami. Integracja z pełnym ekwipunkiem oczekuje na kolejne zadania. |
| T09 | IN_PROGRESS | Dodano reguły plecaka, prywatnego/publicznego lootu, TTL 60 s i atomowego podnoszenia w `InventoryService` wraz z testami. UI i runtime oczekują na Godot 4. |
| T10 | IN_PROGRESS | Dodano statusy z limitami stosów, reakcje żywiołów, pojedynczą runę i relikt wraz z testami. Integracja z efektami walki oczekuje na kolejne zadania. |
| T11 | DONE | Dodano stany powalenia, revive drużynowy, solo revive po 5 s, tokeny zależne od liczby graczy, regenerację tokena co 3 minuty, koniec sesji bez tokena i test reconnectu bez resetu stanu. Runtime UI pozostaje poza zakresem T11. |
| T12 | IN_PROGRESS | Dodano katalog rodzin i wariantów przeciwników, budżet zagrożenia, limit aktywnych jednostek i director wydarzeń wraz z testami. Integracja ze scenami i runtime oczekuje na Godot 4. |
| T13 | IN_PROGRESS | Dodano wspólny kontrakt riga i animacji, placeholder prezentacji zwierzęcia oraz deterministyczne rozmieszczenie lasu z testami. Modele, animacje runtime i weryfikacja scen oczekują na Godot 4. |
| T14 | IN_PROGRESS | Dodano reguły kreatora, trzy klasy, reset progresji nowej sesji, zachowanie kosmetyki i kontrakt danych HUD wraz z testami. UI i zapis trwały oczekują na Godot 4 oraz backend kont. |

## Blokery

- Trzeba zatwierdzić sposób bezpiecznego tworzenia kont zaproszeniowych.
- Trzeba uruchomić transport przez rzeczywisty eksport Web w dwóch przeglądarkach.

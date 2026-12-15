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

## [0.1.1] — Kontrakt handshake’u — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przygotowanie wersjonowanego kontraktu klient–serwer przed podłączeniem rzeczywistego transportu.

### Zawartość

- dodano wiadomość `hello` z wersją protokołu, wersją klienta i identyfikatorem żądania;
- dodano bezpieczne kodowanie/dekodowanie JSON z limitem rozmiaru wiadomości;
- dodano walidację zgodności protokołu i podstawowych pól handshake’u;
- dodano osobne adaptery bootstrapu klienta i serwisu serwera;
- dodano test jednostkowy protokołu oraz test integracyjny klient–serwis handshake’u.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane po commicie;
- test runner Godota: nieuruchomiony, ponieważ Godot 4 nie jest dostępny lokalnie.

### Poza zakresem

- rzeczywiste połączenie WebSocket/WSS;
- autoryzacja kont;
- reconnect i snapshot sesji.

## [0.1.2] — Adapter transportu WebSocket — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: podłączenie kontraktu handshake’u do transportu WebSocket po stronie klienta i serwera.

### Zawartość

- dodano stan połączenia jako osobny, prosty kontrakt domenowy;
- dodano klienta WebSocket wysyłającego handshake po otwarciu połączenia;
- dodano serwer WebSocket oparty o `WebSocketMultiplayerPeer`;
- dodano headless entrypoint serwera z portem konfigurowanym przez `CO_ZA_SZPONT_PORT`;
- odrzucone i niepoprawne wiadomości nie są przekazywane do logiki gry.

### Weryfikacja

- kontrola struktury i `git diff --check`: wykonana;
- uruchomienie Godot headless i test WebSocket dwóch klientów: oczekuje na dostępność Godot 4.

### Poza zakresem

- TLS/WSS w środowisku hostingowym;
- autoryzacja kont i allowlist;
- synchronizacja stanu gry.

## [0.1.3] — Arena i autorytatywny ruch — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przygotowanie pierwszej areny testowej oraz wspólnej logiki ruchu klienta i serwera.

### Zawartość

- dodano normalizację wejścia i odrzucanie niepoprawnych intencji ruchu;
- dodano limit prędkości i granice areny;
- dodano serwis serwerowy przechowujący autorytatywne pozycje graczy;
- dodano scenę 3D z podłożem, kamerą, światłem i placeholderem gracza;
- dodano sterowanie WASD dla lokalnego klienta;
- dodano testy jednostkowe reguł ruchu i integracyjne serwisu pozycji.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test runner Godota, import sceny i test dwóch klientów: oczekują na dostępność Godot 4.

### Poza zakresem

- synchronizacja pozycji przez WebSocket;
- predykcja/interpolacja ruchu;
- przeszkody i fizyczne kolizje areny.

## [0.1.4] — Synchronizacja ruchu — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przesyłanie intencji ruchu do serwera i snapshotów pozycji do klientów.

### Zawartość

- dodano wiadomości `movement_intent` i `position_snapshot`;
- klient wysyła intencje ruchu z lokalnym tickiem;
- serwer stosuje intencje przez autorytatywny `MovementService`;
- serwer odsyła snapshot pozycji po handshake’u;
- dodano headless `MovementServer` łączący transport i logikę ruchu;
- dodano test jednostkowy nowych wiadomości protokołu.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test dwóch klientów, import sceny i runtime Godot: oczekują na dostępność Godot 4.

### Poza zakresem

- interpolacja i predykcja po stronie klienta;
- autoryzacja kont;
- przeszkody i kolizje areny.

## [0.1.5] — Reguły statystyk i walki — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przygotowanie testowalnych reguł domenowych dla statystyk, obrażeń, cooldownów, wymagań i losowania.

### Zawartość

- dodano `StatResolver` dla wartości bazowych, płaskich bonusów i bonusów procentowych;
- dodano mitigację obrażeń, minimalne obrażenia i wynik zastosowania obrażeń;
- dodano cooldowny z limitem redukcji i minimalnym czasem;
- dodano sprawdzanie wymagań statystyk;
- dodano deterministyczne RNG oparte o seed i indeks sekwencji;
- dodano testy jednostkowe wszystkich powyższych reguł.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test runner Godota: oczekuje na dostępność Godot 4.

### Poza zakresem

- konkretne klasy, bronie i skille;
- statusy, żywioły i efekty;
- sieciowe rozstrzyganie walki.

## [0.1.6] — Podstawowy atak i CombatService — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie serwerowego rozstrzygania podstawowego ataku miecza i kostura przeciwko jednemu wrogowi.

### Zawartość

- dodano bazowe obrażenia i cooldowny dla miecza oraz kostura;
- dodano walidację gotowości ataku;
- dodano `CombatService` z rejestrowaniem graczy i wrogów;
- serwer oblicza obrażenia, stosuje odporność i aktualizuje HP wroga;
- dodano testy jednostkowe ataku i integracyjne serwisu walki.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test runner Godota: oczekuje na dostępność Godot 4.

### Poza zakresem

- automatyczny tick ataku w kliencie;
- animacje, pociski i efekty wizualne;
- wiele typów wrogów.

## [0.1.7] — Intencja ataku przez protokół — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: podłączenie podstawowego ataku do wiadomości klient–serwer przy zachowaniu autorytatywnego rozstrzygania.

### Zawartość

- dodano wiadomości `attack_intent` i `attack_result`;
- klient może wysłać cel oraz rodzinę broni;
- serwer używa własnych statystyk gracza i własnego czasu do walidacji ataku;
- dodano `CombatServer` z jednym wrogiem testowym;
- dodano test protokołu intencji i rezultatu ataku.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test klient–serwer i runtime Godot: oczekują na dostępność Godot 4.

### Poza zakresem

- automatyczny wybór najbliższego celu;
- pociski, animacje i efekty;
- trwałe statystyki konta.

## [0.1.8] — Lobby i reconnect — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przygotowanie zamkniętego lobby dla allowlisty oraz odtwarzania stanu gracza po reconnectcie.

### Zawartość

- dodano limit lobby do 4 graczy;
- dodano kontrolę allowlisty kont bez wymagania kodu pokoju;
- dodano stan sesji z trwałym `account_id` gracza;
- dodano snapshot z sesją, kontem i stanem gracza;
- dodano walidację zgodności sesji i konta przy reconnectcie;
- dodano testy jednostkowe lobby i integracyjny test snapshot/reconnect.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test reconnectu przez rzeczywisty WebSocket: oczekuje na dostępność Godot 4.

### Poza zakresem

- trwała baza kont;
- hashowanie haseł i panel administracyjny;
- restart serwera i trwałe checkpointy.

## [0.1.9] — Wspólne XP i indywidualne awanse — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie wspólnego doświadczenia z indywidualnymi poziomami i ofertami ulepszeń.

### Zawartość

- dodano wspólny licznik XP sesji;
- każdy gracz otrzymuje własny poziom i własne oferty;
- oferty są deterministyczne względem sesji, konta i poziomu;
- serwer przyjmuje wyłącznie wybór znajdujący się w aktualnej ofercie;
- ponowne otwarcie lub reconnect nie regeneruje ofert;
- dodano testy jednostkowe i integracyjne progresji.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test runner Godota: oczekuje na dostępność Godot 4.

### Poza zakresem

- UI okna awansu;
- zapis metaprogressu;
- trwałe konto i ekonomia.

## [0.1.10] — Generator broni i affiksów — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie deterministycznego generatora podstawowych broni z kompatybilnymi skillami i affiksami.

### Zawartość

- dodano generator mieczy i kosturów;
- dodano kompatybilne pule podstawowych skilli;
- dodano liczbę affiksów zależną od rzadkości;
- dodano deterministyczne ID i seed instancji;
- dodano statyczne nazwy zależne od rodziny i podstawowego skilla;
- dodano testy jednostkowe i integracyjne generatora.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test wielu seedów przez Godot: oczekuje na dostępność Godot 4.

### Poza zakresem

- pełny plecak i pickup;
- wymagania przedmiotów w UI;
- finalne modele, animacje i VFX.

## [0.1.11] — Plecak i atomowy pickup — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie serwerowego plecaka oraz bezpiecznego podnoszenia prywatnego i publicznego lootu.

### Zawartość

- dodano limit plecaka 24–60 miejsc;
- dodano prywatny loot dla właściciela i publiczny loot po wyrzuceniu;
- dodano TTL 60 sekund;
- dodano atomowe podnoszenie przez usunięcie przedmiotu ze świata dopiero po zaakceptowaniu;
- dodano ochronę przed duplikacją, obcym podniesieniem i pełnym plecakiem;
- dodano testy jednostkowe reguł i integracyjne serwisu ekwipunku.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test wyścigu dwóch klientów: oczekuje na dostępność Godot 4.

### Poza zakresem

- UI plecaka;
- kolorowe oznaczenia i VFX lootu;
- trwała baza ekwipunku.

## [0.1.12] — Statusy, runy i reakcje — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie kontrolowanych efektów żywiołów, reakcji, run i reliktów.

### Zawartość

- dodano statusy z mocą, czasem trwania i limitem stosów;
- dodano usuwanie statusu po wygaśnięciu;
- dodano reakcje ogień+gaz, ogień+błyskawice i lód+uderzenie;
- dodano regułę jednej runy na broń;
- dodano regułę pojedynczego slotu reliktu;
- dodano testy jednostkowe i integracyjne efektów.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- testy reakcji przez Godot: oczekują na dostępność Godot 4.

### Poza zakresem

- pełny system efektów wizualnych;
- odporności bossów;
- trwałe kombinacje i łańcuchy proców.

## [0.1.13] — Powalenie, revive i tokeny — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie reguł śmierci, revive drużynowego, solo revive i wspólnych tokenów.

### Zawartość

- dodano stany alive, downed i spectator timeout;
- dodano tokeny bazowe zależne od liczby graczy;
- dodano revive przez sojusznika z kosztem jednego tokena;
- dodano solo auto-revive po 5 sekundach;
- revive przywraca 50% maksymalnego HP;
- dodano testy jednostkowe timeoutu i integracyjne usługi revive.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- testy śmierci i reconnectu przez Godot: oczekują na dostępność Godot 4.

### Poza zakresem

- UI powalenia i obserwatora;
- efekty wizualne revive;
- pełny warunek końca sesji dla wielu graczy.

## [0.1.14] — Director spawnu i wydarzenia — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie katalogu przeciwników, limitowanego budżetu zagrożenia i reguł wydarzeń.

### Zawartość

- dodano cztery rodziny przeciwników i warianty katalogowe;
- dodano bazowe HP, obrażenia i threat dla wariantów;
- dodano `SpawnDirector` z czasowym budżetem i limitem 120 aktywnych jednostek;
- dodano skalowanie budżetu względem liczby graczy;
- dodano pięć typów wydarzeń i ich cele;
- dodano `EventDirector` z sukcesem, porażką i timeoutem;
- dodano testy jednostkowe i integracyjne directorów.

### Weryfikacja

- kontrola struktury i `git diff --check`: oczekiwane przed commitem;
- test długiej sesji i sceny przeciwników: oczekuje na dostępność Godot 4.

### Poza zakresem

- modele, animacje i AI przeciwników;
- finalne krzywe trudności;
- nagrody wydarzeń.

## [0.1.17] — Walidacja Godot 4.8 i test runner — 2026-12-15

Typ wpisu: `fix`

Jeden spójny task/PR: uruchomienie projektu na Godot 4.8, naprawa błędów typowania ujawnionych przez silnik i utrwalenie lokalnego workflow testowego.

### Zawartość

- dodano lokalne narzędzie Godot 4.8 do `.tools/`, ignorowane przez Git;
- naprawiono jawne typowanie wymagane przez Godot 4.8;
- poprawiono test ruchu zgodnie z limitem autorytatywnego ticka 0,25 s;
- dodano ignorowanie generowanych plików `.uid`;
- potwierdzono import projektu i przejście pełnego test runnera.

### Weryfikacja

- import Godot 4.8: `IMPORT_STATUS=0`;
- test runner Godot 4.8: `TEST_STATUS=0`, wszystkie testy `PASS`;
- znane ostrzeżenia: komunikat parsera dla celowo niepoprawnego JSON oraz dwa wycieki obiektów przy zamykaniu procesu.

### Poza zakresem

- eksport web i export templates;
- test dwóch klientów przez WebSocket;
- naprawa ostrzeżeń z zamykania, jeśli nie wpływają na wynik testów.

## [0.1.16] — Kreator, klasy i kontrakt HUD — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: dodanie reguł wyboru postaci, klas i stanu sesji klienta.

### Zawartość

- dodano trzy klasy: fighter, ranger i mage;
- dodano walidację nazwy oraz tworzenie profilu kosmetycznego;
- nowa sesja resetuje poziom i XP, ale zachowuje kosmetykę;
- dodano deterministyczny snapshot danych potrzebnych HUD-owi;
- dodano testy jednostkowe i integracyjne kreatora.

### Weryfikacja

- `git diff --check`: wykonane przed commitem;
- testy Godota: oczekują na instalację Godot 4.

### Poza zakresem

- finalny formularz kreatora i HUD;
- trwały zapis kosmetyki w bazie;
- balans klas i kompletne skille runtime.

## [0.1.15] — Fundament oprawy zwierząt i lasu — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przygotowanie wspólnego kontraktu riga i animacji oraz deterministycznych placeholderów prezentacji.

### Zawartość

- dodano wymagane części wspólnego riga zwierzęcia;
- dodano wspólną listę animacji, w tym `downed` i `dead`;
- dodano klientowy kontrakt placeholdera zwierzęcia z walidacją animacji;
- dodano deterministyczny generator pozycji drzew dla placeholdera lasu;
- dodano testy jednostkowe i integracyjne kontraktu oprawy;
- nie dodano zewnętrznych assetów bez potwierdzonej licencji.

### Weryfikacja

- `git diff --check`: wykonane przed commitem;
- testy Godota: oczekują na instalację Godot 4.

### Poza zakresem

- finalne modele, rig i animacje;
- podpięcie placeholderów do sceny areny;
- oświetlenie, materiały i efekty końcowej oprawy.

## [0.1.18] — Domknięcie T11 i regeneracja tokenów — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: domknięcie zasad tokenów, końca sesji i zachowania śmierci po reconnect.

### Zawartość

- dodano regenerację zużytych tokenów co 3 minuty do limitu drużyny;
- dodano jawny koniec sesji solo po wyczerpaniu tokena;
- dodano test zachowania stanu `downed` po reconnect;
- rozszerzono testy revive o regenerację i brak tokena.

### Weryfikacja

- Godot 4.8 import projektu: przechodzi;
- pełny test runner: przechodzi, wszystkie testy `PASS`.

### Poza zakresem

- UI powalenia, odliczania i końca sesji;
- efekty wizualne revive;
- balans nagród za regenerację tokenów.

## [0.1.19] — Eksport web i workflow Godot — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: przygotowanie powtarzalnego lokalnego eksportu klienta webowego w Godot 4.8.

### Zawartość

- dodano preset eksportu `Web`;
- dodano `scripts/export_web.sh` i `scripts/test.sh`;
- pobrano i podpięto lokalne export templates Godot 4.8;
- zweryfikowano wygenerowanie `index.html`, JavaScript, WASM i PCK;
- dopisano Godot 4.8 do rejestru zależności;
- build pozostaje ignorowany przez Git i nie trafia do repozytorium.

### Weryfikacja

- test runner Godot 4.8: `TEST_STATUS=0`;
- eksport web: zakończony sukcesem, pliki builda obecne;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- publikacja na GitHub Pages;
- połączenie eksportu web z serwerem WSS;
- test dwóch przeglądarek.

## [0.1.20] — Realny handshake klient–serwer — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: uruchomienie rzeczywistego lokalnego połączenia WebSocket klient–headless server.

### Zawartość

- zastąpiono `WebSocketMultiplayerPeer` ręcznym adapterem `TCPServer + WebSocketPeer`;
- serwer przyjmuje połączenia i obsługuje tekstowe ramki JSON;
- klient rozróżnia tekstowe i binarne ramki oraz raportuje odrzucenie handshake’u;
- dodano runtime smoke test uruchamiający osobno server i client;
- smoke test potwierdza `hello_accepted` z poprawnym request ID.

### Weryfikacja

- `./scripts/smoke_websocket.sh`: `WebSocket smoke handshake accepted`;
- testy domenowe Godot 4.8: przechodzą;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- autoryzacja kont i lobby;
- WSS/TLS;
- synchronizacja ruchu dwóch klientów.

## [0.1.21] — Smoke test synchronizacji dwóch klientów — 2026-12-15

Typ wpisu: `test`

Jeden spójny task/PR: dodanie powtarzalnego testu dwóch klientów WebSocket z autorytatywnym snapshotem ruchu.

### Zawartość

- dodano headless klienta smoke testu ruchu;
- dodano skrypt uruchamiający server i dwóch klientów równolegle;
- klient ruchomy wysyła intencje, a obserwator sprawdza przesunięcie peer’a;
- weryfikacja obejmuje oba procesy klienckie i serwerowy snapshot pozycji.

### Weryfikacja

- `./scripts/smoke_movement.sh`: `WebSocket movement synchronization accepted`;
- testy domenowe Godot 4.8: przechodzą;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- renderowanie zdalnych graczy w scenie klienta;
- interpolacja i predykcja;
- pełny test kolizji w dwóch przeglądarkach.

## [0.1.22] — Prezentacja zdalnych graczy i kolizje runtime — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: podłączenie snapshotów ruchu do sceny klienta oraz potwierdzenie podstawowej fizyki areny.

### Zawartość

- klient łączy się lokalnie z serwerem przez `CO_ZA_SZPONT_SERVER_URL` lub domyślny `ws://127.0.0.1:8080`;
- handshake przekazuje klientowi jego `peer_id`;
- scena tworzy zdalne widoki graczy i interpoluje ich pozycję między snapshotami;
- lokalny gracz wysyła intencje ruchu do serwera, a jego pozycja jest aktualizowana z snapshotów;
- dodano grawitację i test runtime kolizji gracza z podłogą;
- dodano `scripts/smoke_client_scene.sh` i test dwóch instancji sceny klienta.

### Weryfikacja

- `./scripts/test.sh`: wszystkie testy jednostkowe i integracyjne przechodzą;
- `tests/runtime/arena_physics_smoke.gd`: `Arena runtime collision accepted`;
- `./scripts/smoke_movement.sh`: `WebSocket movement synchronization accepted`;
- `./scripts/smoke_client_scene.sh`: `WebSocket client scene presentation accepted`;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- predykcja klienta i korekcja opóźnień;
- pełna autorytatywna fizyka przeszkód na serwerze;
- test dwóch rzeczywistych kart po eksporcie Web;
- hosting publiczny i WSS.

## [0.1.25] — Koncept kierunku wizualnego assetów — 2026-12-15

Typ wpisu: `asset`

Jeden spójny task/PR: przygotowanie i zarejestrowanie oryginalnego konceptu wizualnego dla bohatera i przeciwnika MVP.

### Zawartość

- dodano `assets/concepts/visual-direction-v0.1.png`;
- arkusz pokazuje oryginalnego dwunożnego bohatera z mieczem i przeciwnika w stylizowanym low-poly 3D;
- dodano małe widoki czytelności z kamery z góry;
- dodano [docs/ASSET_REGISTRY.md](docs/ASSET_REGISTRY.md) z narzędziem, datą, źródłem, statusem i promptem;
- asset pozostaje konceptem i nie jest jeszcze używany jako finalny model ani sprite runtime.

### Weryfikacja

- obraz obejrzany i sprawdzony pod kątem czytelności sylwetek, braku tekstu i watermarku;
- sprawdzono zgodność z polityką oryginalności projektu;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- produkcyjne modele 3D, rigging i animacje;
- automatyczne podłączenie obrazu do sceny gry;
- ostateczna akceptacja stylistyki przez właściciela projektu.

## [0.1.24] — Cykl przeciwnika, XP i loot — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: domknięcie pierwszego cyklu zabicia przeciwnika i przyznania nagrody w lokalnej sesji.

### Zawartość

- przeciwnik przechodzi w stan pokonany po zejściu HP do zera;
- serwer zabezpiecza nagrodę przed wielokrotnym przyznaniem za tego samego przeciwnika;
- zabicie daje wspólne `25 XP` wszystkim zarejestrowanym graczom sesji;
- generowany jest deterministyczny commonowy miecz jako loot;
- wynik ataku zawiera informację o XP, awansie i loocie;
- klient ukrywa pokonanego przeciwnika i przechowuje lokalny licznik XP;
- smoke test wykonuje cztery ataki z cooldownem i sprawdza śmierć, XP oraz loot.

### Weryfikacja

- `./scripts/test.sh`: wszystkie testy jednostkowe i integracyjne przechodzą;
- `./scripts/smoke_combat.sh`: `WebSocket combat integration accepted`;
- smoke test obejmuje cały cykl ataków, a nie tylko pojedynczy wynik obrażeń;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- walidacja zasięgu ataku;
- animacje i efekty obrażeń;
- UI XP/loot oraz podnoszenie przedmiotów;
- spawn wielu przeciwników z directorów.

## [0.1.23] — Pierwszy atak przez serwer — 2026-12-15

Typ wpisu: `feature`

Jeden spójny task/PR: integracja podstawowego ataku z lokalną sesją WebSocket.

### Zawartość

- obsługa `attack_intent` została dodana do głównego `MovementServer`, bez uruchamiania drugiego serwera na tym samym porcie;
- serwer rejestruje graczy i prostego przeciwnika oraz nalicza obrażenia przez `CombatService`;
- wynik ataku jest rozsyłany do połączonych klientów;
- klient wysyła atak mieczem klawiszem `Space` z ochroną przed wielokrotnym wysłaniem podczas przytrzymania;
- arena zawiera czerwony placeholder przeciwnika i ukrywa go po otrzymaniu wyniku z HP równym zero;
- dodano `scripts/smoke_combat.sh` i headless klienta testowego.

### Weryfikacja

- `./scripts/test.sh`: wszystkie testy jednostkowe i integracyjne przechodzą;
- `./scripts/smoke_combat.sh`: `WebSocket combat integration accepted`;
- `./scripts/smoke_movement.sh`: synchronizacja ruchu nadal przechodzi;
- `./scripts/smoke_client_scene.sh`: prezentacja zdalnego gracza nadal przechodzi;
- `git diff --check`: wykonane przed commitem.

### Poza zakresem

- sprawdzanie zasięgu ataku;
- animacje i efekty obrażeń;
- śmierć przeciwnika, XP, loot i skalowanie directorów.

## [Unreleased]

Następny wpis powinien obejmować test eksportu Web w dwóch przeglądarkach oraz integrację pierwszej walki z przeciwnikiem.

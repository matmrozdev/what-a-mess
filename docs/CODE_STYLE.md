# Konwencja kodu i struktury

## Struktura feature-based

Kod grupujemy według odpowiedzialności funkcjonalnej, nie według przypadkowego typu pliku:

```text
client/features/<feature>/
server/features/<feature>/
shared/features/<feature>/
tests/unit/<feature>/
tests/integration/<feature>/
```

Przykłady feature'ów: `session`, `combat`, `progression`, `loot`, `identity`.

Kod wspólny trafia do `shared/` tylko wtedy, gdy klient i serwer rzeczywiście korzystają z tej samej reguły lub kontraktu. Kod prezentacji pozostaje w `client/`, a kod autorytatywnej symulacji w `server/`.

## Odpowiedzialność

- Jedna klasa lub moduł ma jedną główną odpowiedzialność.
- Reguły domenowe nie zależą od scen, UI, transportu ani bazy danych.
- Serwer jest źródłem prawdy dla stanu sesji, RNG, walki, XP, lootu i uprawnień.
- Nie tworzymy „utils” jako worka na niezwiązane funkcje.
- Reużywamy kod, gdy eliminuje realną duplikację i zachowuje czytelny interfejs. Mała lokalna funkcja jest lepsza od przedwczesnej abstrakcji.
- Nazwy opisują domenę i efekt działania; unikamy skrótów oraz funkcji wykonujących kilka niepowiązanych operacji.

## Testy

- Test jednostkowy sprawdza jedną regułę bez sceny, sieci, czasu rzeczywistego i zewnętrznych usług.
- Test integracyjny sprawdza współpracę kilku modułów na deterministycznych danych.
- Każdy znaleziony bug powinien dostać test regresyjny, jeśli można go odtworzyć bez środowiska zewnętrznego.
- Testy uruchamiamy headless przez `tests/test_runner.gd`.
- Test nie może zależeć od kolejności uruchomienia ani od bieżącego czasu.
- Brak zainstalowanego Godota oznacza test niewykonany, a nie zaliczony.


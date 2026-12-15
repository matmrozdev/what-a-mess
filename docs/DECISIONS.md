# Decyzje projektowe przed T01

Status: propozycje przyjęte do pierwszego prototypu, wymagają potwierdzenia właściciela po uruchomieniu projektu.

## Zakres platformy

- Główna platforma: desktopowa przeglądarka.
- Sterowanie MVP: klawiatura i mysz.
- Mobile, gamepad i Steam: poza MVP.
- Sesja docelowo trwa około dwóch godzin.
- Maksymalny poziom: 100. Poziom 100 powinien być trudny do osiągnięcia w typowej sesji.

## Dostęp i konta

- Brak Discord OAuth na początku.
- Konta są wcześniej zakładane przez właściciela dla zaproszonych osób.
- Do bazy trafiają wyłącznie hashe haseł lub jednorazowe tokeny zaproszeń; hasła jawne nie są przechowywane.
- Publiczne repozytorium GitHub nie daje dostępu do serwera.
- Serwer odrzuca konta spoza allowlisty, nieaktywne konta i klientów bez poprawnego uwierzytelnienia.
- Pokoje mogą być widoczne dla uwierzytelnionych użytkowników bez kodu, ale dołączenie nadal kontroluje serwer: maksymalnie 4 osoby, poprawna wersja klienta i aktywna sesja.
- Właściciel pokoju może rozpocząć sesję i odrzucić nowe dołączenie. Publiczny internet nie dostaje anonimowego wejścia.

## Rozłączenie i reconnect

- Postać pozostaje w świecie podczas chwilowego rozłączenia.
- Symulacja trwa dalej; zdobyte doświadczenie i poziomy nie są anulowane.
- Po rozłączeniu postać dostaje czasową ochronę przed obrażeniami, początkowo 15 sekund, do strojenia testami.
- Reconnect przywraca ten sam snapshot bez resetu HP, cooldownów, ofert, ekwipunku ani tokenów.
- Serwer nie tworzy drugiej postaci i nie pozwala dołączyć do cudzej postaci.

## Powalenie, śmierć i tokeny

- Wspólny token jest przyznawany zależnie od liczby graczy: 1/2/3/4 graczy daje odpowiednio 1/2/3/4 tokeny bazowe, maksymalnie 4 na sesję przed dodatkowymi nagrodami.
- Token regeneruje się co 3 minuty aktywnej sesji, z limitem zależnym od liczby graczy.
- Wskrzeszający gracz zużywa token podczas interakcji. Operacja jest atomowa po stronie serwera.
- Wskrzeszenie gracza drużynowego przywraca 50% HP.
- W trybie solo śmierć zużywa token i po 5 sekundach następuje automatyczne wskrzeszenie. Bez tokena sesja się kończy.
- Liczba tokenów i skala zagrożenia zależą od liczby graczy, ale nigdy nie przekraczają limitów wydajności.

## Skalowanie drużyny

Poniższe wartości są parametrami startowymi, a nie balansem końcowym:

- budżet spawnu: `1 + 0,75 × (liczba_graczy - 1)`;
- HP zwykłych wrogów: `1 + 0,15 × (liczba_graczy - 1)`;
- HP bossów: `1 + 0,35 × (liczba_graczy - 1)`;
- doświadczenie za pojedynczego zwykłego wroga: dzielone przez mnożnik budżetu spawnu;
- wydarzenia otrzymują większą liczbę jednostek i/lub mocniejsze warianty, zamiast wyłącznie większych obrażeń;
- aktywne jednostki mają twardy limit; po jego osiągnięciu rośnie jakość zagrożenia, nie liczba obiektów.

## Zakres pierwszej walki

Pierwszy prototyp używa ograniczonego zestawu statystyk: STR, DEX, INT, VIT, HP, obrażenia fizyczne/magiczne, pancerz, szybkość ataku, cooldown, ruch, zasięg, liczba pocisków i krytyk. Pozostałe statystyki wchodzą dopiero po potwierdzeniu podstawowej pętli walki.

## Decyzje odłożone

- dokładna implementacja bazy i panelu tworzenia kont;
- hashowanie haseł i mechanizm resetu dostępu;
- wybór hostingu i domeny;
- końcowe krzywe XP, spawnu i bossów;
- formalna polityka prywatności oraz retencja danych;
- publiczna nazwa i weryfikacja znaków towarowych.


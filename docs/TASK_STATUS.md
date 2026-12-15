# Status implementacji

| ID | Status | Dowód |
|---|---|---|
| T00 | IN_REVIEW | Decyzje zakresowe zapisane w `docs/DECISIONS.md`; oczekuje na potwierdzenie właściciela. |
| T01 | IN_PROGRESS | Utworzono projekt Godot 4, katalogi klient/serwer/shared, README, CI, `.gitignore`, konwencję kodu oraz testy jednostkowe/integracyjne. Godot nie jest dostępny w środowisku, więc import i uruchomienie test runnera nie zostały jeszcze wykonane. |
| T02 | IN_PROGRESS | Dodano wersjonowany kontrakt wiadomości, walidację handshake’u oraz test jednostkowy i integracyjny. Transport WebSocket, eksport web i test dwóch przeglądarek oczekują na Godot 4. |

## Blokery

- Trzeba wybrać i zatwierdzić konkretną wersję Godot 4.
- Trzeba uruchomić import projektu oraz eksport web na środowisku z Godotem.
- Trzeba zatwierdzić sposób bezpiecznego tworzenia kont zaproszeniowych.
- Trzeba uruchomić handshake i transport na rzeczywistym Godot 4/Web export.

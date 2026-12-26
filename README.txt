STOCKLY V5.1 - GOTOWY PAKIET

PLIKI DO WDROZENIA
- index.html - aplikacja STOCKLY, wykresy, zarzadzanie zdjeciami, reset/usuwanie produktow i uklad desktop/mobile
- config.js - dotychczasowa konfiguracja Supabase, zachowana bez zmian
- sw.js - service worker z nowym identyfikatorem cache
- manifest.webmanifest - konfiguracja PWA
- icon.png - ikona aplikacji

WDROZENIE NA GITHUB PAGES
1. Przed aktualizacja zaloguj sie do STOCKLY i pobierz kopie JSON w sekcji Wiecej.
2. Rozpakuj ZIP.
3. W repozytorium https://github.com/marslll19/Stockly wgraj pliki z folderu STOCKLY_V5 do glownego katalogu.
4. Zastap index.html, sw.js, manifest.webmanifest i icon.png. config.js jest dolaczony bez zmian; mozesz go pozostawic, jesli juz jest w repozytorium.
5. Nie dodawaj ani nie uruchamiaj zadnego database.sql. Nie zmieniaj ustawien Supabase.
6. Zatwierdz Commit changes.
7. Otworz https://marslll19.github.io/Stockly/ na komputerze i telefonie.

FUNKCJE
- Wykres przychodu i zysku, sprzedaz miesieczna, platformy, kategorie A/B/C oraz marza.
- Filtry wykresow: 7, 30, 90 dni i caly okres.
- Zdjecia produktu: aparat/galeria, podglad, zmiana i usuwanie.
- Reset produktu: zeruje stan dostaw i usuwa sprzedaze oraz historie ruchow produktu; zachowuje karte i zdjecie.
- Usuwanie produktu: usuwa karte, dostawy, sprzedaze i historie ruchow.
- Responsywny uklad desktop/tablet/mobile.

TESTY
Pakiet przeszedl kontrole skladni JavaScript, walidacje struktury HTML, kontrole unikalnosci funkcji aplikacji i sprawdzenie obecnosci wymaganych zasobow. Test logowania i synchronizacji na koncie Supabase wymaga uruchomienia wdrozonej aplikacji w przegladarce z dostepem do internetu.

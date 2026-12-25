STOCKLY V4 FIX 2 - PAKIET NAPRAWCZY

WGRANIE NA GITHUB PAGES
1. Rozpakuj ZIP.
2. W repozytorium Stockly podmień index.html, config.js, sw.js, manifest.webmanifest i icon.png plikami z folderu STOCKLY_V4.
3. Zatwierdź Commit changes. Pliki muszą leżeć w głównym katalogu repozytorium, obok siebie.
4. Otwórz https://marslll19.github.io/Stockly/ w Safari i odśwież stronę. Jeśli nadal widzisz starą wersję, zamknij kartę i otwórz link ponownie.

KONFIGURACJA
config.js zawiera Project URL i publiczny Publishable key. Nie dodawaj service_role ani secret key.

BAZA
Nie uruchamiaj ponownie database.sql, jeśli wcześniej pojawił się komunikat Success i tabela stockly_workspaces została utworzona.

NAPRAWA
Ta wersja dodaje obsługę błędów i limit czasu dla logowania/rejestracji, aby zamiast wiecznego komunikatu pokazać konkretny błąd. Jeśli problem zostanie, przepisz dokładny komunikat z ekranu.

WAŻNE
Jeśli w Supabase Auth > Users nie ma konta, rejestracja nie została zakończona. Nie wysyłaj nikomu hasła ani klucza service_role.

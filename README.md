# AEROPORT — szkolny projekt bazy danych lotniska

## Uruchomienie (XAMPP, PHP i MySQL/MariaDB)

1. Rozpakuj ZIP. Skopiuj cały folder `lotnisko` do katalogu `htdocs` XAMPP (np. `C:\xampp\htdocs\lotnisko`).
2. W XAMPP Control Panel uruchom Apache i MySQL.
3. Otwórz http://localhost/phpmyadmin/ i wybierz Import. Wskaż plik `baza.sql`, a następnie wykonaj import. Powstanie baza `lotnisko` z 5 tabelami i danymi.
4. Otwórz http://localhost/lotnisko/ w przeglądarce.
5. Jeśli MySQL ma inne hasło, zmień ustawienia w `db.php`.

Na Linuksie z lokalnym Apache/PHP/MySQL można użyć tego samego projektu; ścieżka do katalogu WWW i dane logowania zależą od konfiguracji.

## Pliki projektu

| Plik | Zawartość |
|---|---|
| baza.sql | Zadania 1–10: tabele, relacje, przykładowe dane |
| zapytania.sql | Zadania 11–35: polecenia SQL w kolejności z polecenia |
| index.php | Strona w PHP, pobierająca dane z bazy |
| db.php | Połączenie PHP z MySQL |
| style.css | Styl i układ strony |
| README.md | Instrukcja i opis projektu |

## Jak wykonać wszystkie zadania

Po imporcie bazy otwórz bazę `lotnisko` w phpMyAdmin i kartę SQL. Kopiuj kolejno bloki z pliku `zapytania.sql`. Numerację znajdziesz w spisie zadań niżej; SQL nie zawiera komentarzy. Wyniki SELECT zostaną pokazane w phpMyAdmin.

Możesz także wykonać cały plik jednorazowo, ale do pokazania wyników na lekcji lepiej uruchamiać poszczególne zapytania osobno.

**Uwaga:** zadania 11, 12, 24, 25 i 32 zmieniają dane. Zadanie 34 usuwa widok utworzony w 21, więc zapytanie 23 wykonaj przed 34. Zadanie 33 usuwa tylko specjalną tabelę pomocniczą, a nie jedną z głównych tabel. Archiwum z zadania 22 pozostaje w bazie. Nie wykonuj ponownie całego pliku bez odtworzenia bazy, bo archiwum będzie już istniało.

Aby wrócić do danych startowych, usuń **wyłącznie testową bazę lotnisko** w phpMyAdmin (utracisz jej zmiany) i ponownie zaimportuj `baza.sql`.

## Model danych

Pasazerowie (1) — (N) Bilety

Loty (1) — (N) Bilety

Bilety (1) — (N) Bagaze

Bilety (1) — (0..1) Rezerwacje

| Tabela | Klucz główny | Klucz obcy | Rekordy początkowe |
|---|---|---|---:|
| Pasazerowie | id_pasazera | — | 7 |
| Loty | id_lotu | — | 7 |
| Bilety | id_biletu | id_pasazera, id_lotu | 8 |
| Bagaze | id_bagazu | id_biletu | 9 |
| Rezerwacje | id_rezerwacji | id_biletu | 7 |

### Normalizacja i unikatowość

* Każda tabela opisuje jeden rodzaj obiektu, a pola zawierają pojedyncze wartości (1NF).
* Dane zależą od klucza tabeli, np. imię i e-mail od ID pasażera (2NF).
* Dane pasażera, lotu, bagażu i rezerwacji nie są kopiowane do innych tabel; są powiązane kluczami obcymi (3NF).
* UNIQUE na e-mailu i numerze dokumentu uniemożliwia zapis dwóch pasażerów o tych samych identyfikatorach. Imię i nazwisko nie są unikatowe, ponieważ różne osoby mogą mieć takie same.
* Bilety mają unikatowe zestawienia pasażer + lot oraz lot + miejsce. Jeden pasażer może podróżować różnymi lotami.
* Rezerwacja dotyczy biletu, a przez bilet jest przypisana do pasażera i lotu. Nie przechowujemy drugi raz ID pasażera w rezerwacji.
* Bilet może nie mieć bagażu. Zadania 16 i 35 pokazują takie bilety dzięki LEFT JOIN i COUNT/COALESCE.
* Nazwy statusów zapisano bez polskich znaków dla wygody.
* Dane są fikcyjne. Adresy example.com oraz numery DEMO to przykładowe identyfikatory, nie prawdziwe dokumenty.

## Co robi strona

Strona pokazuje pięć tabel z danymi z MySQL, menu prowadzące do sekcji oraz formularz dodawania pasażerów. CSS jest celowo prosty, na poziomie INF.03. Formularz sprawdza dane, wykonuje przygotowane zapytanie INSERT i informuje o powtarzającym się e-mailu lub numerze dokumentu. Strona to lokalny panel demonstracyjny, bez logowania; nie wystawiaj jej publicznie ani nie wprowadzaj prawdziwych danych pasażerów.

## Jak wytłumaczyć projekt na lekcji

1. PRIMARY KEY jednoznacznie identyfikuje rekord.
2. FOREIGN KEY tworzy relację z rekordem w innej tabeli.
3. UNIQUE zapobiega duplikatom.
4. JOIN łączy informacje z różnych tabel, GROUP BY pozwala na podsumowania.
5. LEFT JOIN pozwala pokazać również rekordy bez relacji.
6. VIEW to zapisane zapytanie, a tabela archiwum to osobna kopia danych z chwili jej utworzenia.
7. PHP łączy się z MySQL przez mysqli; CSS odpowiada wyłącznie za wygląd.
8. Parametry w prepare/bind_param oddzielają dane z formularza od polecenia SQL.

## Przykładowe wyniki z danych startowych (przy wykonywaniu zadań po kolei)

* 14: LO101 (550 zł), LO202 (880 zł).
* 19: Maria Wisniewska, Jakub Lewandowski (LO404, 2600 zł).
* 22: jeden archiwalny bilet, LO606.
* 27: minimum 250 zł, maksimum 2600 zł.
* 28: 7 pasażerów.
* 35: bilet 1 ma 29,5 kg bagażu, bilet 8 ma 0 kg; po zadaniu 25 bilet 6 również ma 0 kg.

## Spis zadań SQL

### baza.sql

1. Tabela pasażerów. Dane identyfikacyjne są unikatowe.
2. Tabela lotów.
3. Tabela biletów (relacje z pasażerami i lotami).
4. Tabela bagaży: jeden bilet może mieć wiele bagaży.
5. Rezerwacja dotyczy jednego biletu.
6. Pasażerowie (fikcyjne dane).
7. Loty.
8. Bilety.
9. Bagaże. Bilet 8 celowo nie ma bagażu.
10. Rezerwacje.

### zapytania.sql

11. Aktualizacja adresu e-mail pasażera.
12. Zmiana ceny i portu docelowego lotu.
13. Imię rozpoczyna się na A lub nazwisko kończy się na ski.
14. Loty z Warszawy w przedziale od 300 do 1200 zł.
15. Bilety w klasie Biznes konkretnego pasażera (Anna, ID 1).
16. Liczba bagaży przypisanych do każdego biletu (także zero).
17. Średnia waga bagaży według lotu, od największej.
18. Loty według portu docelowego i ceny.
19. Pasażerowie najdroższego dostępnego lotu (podzapytanie).
20. Pasażerowie, bilety i numery lotów.
21. Widok opłaconych rezerwacji i danych pasażerów.
22. Archiwum biletów z zakończonych lotów przed 2026 rokiem.
23. Filtrowanie opłaconych rezerwacji z widoku.
24. Anulowanie rezerwacji w wybranym okresie.
25. Usunięcie bagaży ważących mniej niż 5 kg.
26. Szczegółowy raport z INNER JOIN.
27. Minimalna i maksymalna cena.
28. Liczba pasażerów.
29. Kategoria cenowa lotu za pomocą CASE.
30. Unikalne porty docelowe.
31. Pasażerowie mający rezerwację.
32. Usunięcie anulowanych rezerwacji.
33. Usunięcie tabeli pomocniczej (nie kasujemy archiwum).
34. Usunięcie widoku utworzonego w zadaniu 21.
35. Łączna waga bagaży (0 dla biletu bez bagażu).


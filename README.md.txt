Cel projektu
Projekt polega na zbudowaniu kompleksowego rozwiązania analitycznego opartego na rzeczywistych danych transakcyjnych brazylijskiego e-commerce Olist. Głównym celem jest zaprojektowanie wydajnej relacyjnej hurtowni danych oraz stworzenie analitycznego modelu semantycznego.

Technologie
Microsoft SQL Server 2022
T-SQL
Power BI - wkrótce

Architektura i proces ETL
Projekt realizowany jest zgodnie ze standardami inżynierii danych z wyraźnym podziałem na warstwę surową oraz zoptymalizowany model analityczny.

Faza Extract:
Proces rozpoczął się od zaimportowania dziewięciu plików CSV do bazy stagingowej. Zgodnie z zasadami tworzenia strefy lądowania dane zostały wczytane w sposób zunifikowany bez ingerencji w ich strukturę. Wszystkie kolumny otrzymały bezpieczny typ tekstowy z przyzwoleniem na wartości puste.

Faza Transform i Modelowanie:
Po załadowaniu danych surowych przeprowadzono analizę logiki biznesowej pod kątem docelowego modelu Star Schema. Wdrożono następujące założenia architektoniczne:

Całkowite odrzucenie tabeli z danymi geolokalizacyjnymi w celu uniknięcia sztucznego duplikowania rekordów klientów.

Denormalizacja danych produktowych poprzez złączenie tabeli produktów z tłumaczeniami angielskimi i utworzenie jednego czystego wymiaru.

Wyznaczenie tabeli z pozycjami zamówień jako centralnej tabeli faktów. Wymagało to przetransportowania identyfikatora klienta oraz daty zakupu z tabeli nagłówków w celu zachowania optymalnej relacji jeden do wielu.

Wykorzystanie oryginalnej tabeli nagłówków zamówień jako odrębnego wymiaru do analizy statusów logistycznych i odsetka zrealizowanych dostaw.

Obecny status projektu
Zakończono budowę fizycznego modelu danych na serwerze. Ostateczna struktura składa się z jednej potężnej tabeli faktów oraz czterech tabel wymiarów połączonych rygorystycznymi kluczami w klasycznym modelu gwiazdy.

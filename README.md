# Viesu grāmata

Vienkārša PHP + MySQL viesu grāmatas aplikācija — apmeklētāji var atstāt ziņu ar savu vārdu, un ierakstus var apskatīt, rediģēt vai dzēst.

## Funkcionalitāte

- Jaunu ierakstu pievienošana
- Visu ierakstu saraksta attēlošana
- Ieraksta rediģēšana
- Ieraksta dzēšana (ar apstiprinājumu)

## Faili

| Fails | Apraksts |
|---|---|
| `index.php` | Sākuma lapa — forma jaunam ierakstam un esošo ierakstu saraksts |
| `edit.php` | Esoša ieraksta rediģēšana pēc `id` |
| `delete.php` | Ieraksta dzēšana pēc `id` |
| `db.php` | Datubāzes savienojuma funkcija (`mysqli`) |
| `database.sql` | SQL skripts datubāzes un tabulu (`viesu_gramata`, `lietotaji`) izveidei, ietver arī testa lietotāju |
| `messages.php` | Lietotāja saskarnes paziņojumu teksti |
| `style.css` | Lapas stili |

## Prasības

- PHP 8.x ar `mysqli` paplašinājumu
- MySQL / MariaDB serveris
- Apache (vai cits PHP atbalstošs web serveris)


## Uzstādīšana

1. Novieto projekta mapi web servera mapē (piem., XAMPP gadījumā — `C:\xampp\htdocs\php`).
2. Importē shēmu (izveido datubāzi, tabulas un testa lietotāju):
   ```
   mysql -u root -p < database.sql
   ```
3. Failā `db.php` ievieto savu **reālo** lokālā MySQL/MariaDB `root` lietotāja paroli (nomaini `TAVA_PAROLE`). Pārējie parametri pēc noklusējuma: host `localhost`, lietotājs `root`, datubāze `viesu_gramata`. Nekad neiesūti reālo paroli Git repozitorijā.
4. Palaid Apache un MySQL (piem., ar XAMPP Control Panel).
5. Atver pārlūkā: `http://localhost/php/index.php`

## DB pieslēguma dati

| Parametrs | Vērtība |
|---|---|
| Host | `localhost` |
| Lietotājs | `root` |
| Parole | jāievada lokāli failā `db.php` (netiek glabāta repozitorijā) |
| Datubāze | `viesu_gramata` |

## Testa lietotājs

Pēc `database.sql` importēšanas pieejams testa konts ar lomu `admin` (redz arī admin paneli):

| Lietotājvārds | Parole |
|---|---|
| `admin` | `test1234` |

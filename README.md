# BE-opdracht 01 - Jamin Magazijn

Laravel MVC-applicatie voor het inzien van leverings- en allergeneninformatie.

## Vereisten

- PHP 8.2+
- Composer
- Node.js & npm
- MySQL (bijv. MAMP op poort 8889)

## Installatie

1. Installeer dependencies:
   ```bash
   composer install
   npm install && npm run build
   ```

2. Importeer de database:
   ```bash
   mysql -h 127.0.0.1 -P 8889 -u root -proot < database/createscripts/create_jamin_database.sql
   ```

3. Pas `.env` aan (standaard al ingesteld voor MAMP):
   ```
   DB_DATABASE=jamin
   DB_PORT=8889
   ```

4. Migreer Laravel-tabellen en seed login-gebruiker:
   ```bash
   php artisan migrate
   php artisan db:seed
   ```

5. Start de applicatie:
   ```bash
   php artisan serve
   ```

## Inloggen

- E-mail: `magazijn@jamin.nl`
- Wachtwoord: `password`

## Schermen

- **Overzicht Magazijn Jamin** – `/magazijn`
- **Levering Informatie** – via blauw vraagteken (?)
- **Overzicht Allergenen** – via rood kruis (X)

## Testscenario's

| Scenario | Product | Actie |
|----------|---------|-------|
| Levering succes | Mintnopjes | Klik op ? |
| Geen voorraad | Winegums | Klik op ? → redirect na 4 sec |
| Allergenen succes | Zoute Ruitjes | Klik op X |
| Geen allergenen | Cola Flesjes | Klik op X |

## Mappen voor inlevering

- `db/` – database-export
- `docs/` – specificatietabellen
- `vids/` – demo-video (max 60 sec)

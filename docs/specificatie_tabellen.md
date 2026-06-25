# Specificatie Tabellen - Jamin Magazijn

## Systeemvelden (op elke tabel)

| Veld | Type |
|------|------|
| IsActief | BIT |
| Opmerking | VARCHAR(250) |
| DatumAangemaakt | DATETIME(6) |
| DatumGewijzigd | DATETIME(6) |

## Product

| Kolom | Type | Sleutel |
|-------|------|---------|
| Id | INT UNSIGNED | PK |
| Naam | VARCHAR(100) | |
| Barcode | VARCHAR(20) | UNIQUE |

## Magazijn

| Kolom | Type | Sleutel |
|-------|------|---------|
| Id | INT UNSIGNED | PK |
| ProductId | INT UNSIGNED | FK → Product |
| VerpakkingsEenheid | DECIMAL(5,1) | |
| AantalAanwezig | INT UNSIGNED | NULL toegestaan |

## Allergeen

| Kolom | Type | Sleutel |
|-------|------|---------|
| Id | INT UNSIGNED | PK |
| Naam | VARCHAR(50) | |
| Omschrijving | VARCHAR(255) | |

## ProductPerAllergeen

| Kolom | Type | Sleutel |
|-------|------|---------|
| Id | INT UNSIGNED | PK |
| ProductId | INT UNSIGNED | FK → Product |
| AllergeenId | INT UNSIGNED | FK → Allergeen |

## Leverancier

| Kolom | Type | Sleutel |
|-------|------|---------|
| Id | INT UNSIGNED | PK |
| Naam | VARCHAR(100) | |
| ContactPersoon | VARCHAR(100) | |
| LeverancierNummer | VARCHAR(20) | |
| Mobiel | VARCHAR(20) | |

## ProductPerLeverancier

| Kolom | Type | Sleutel |
|-------|------|---------|
| Id | INT UNSIGNED | PK |
| LeverancierId | INT UNSIGNED | FK → Leverancier |
| ProductId | INT UNSIGNED | FK → Product |
| DatumLevering | DATE | |
| Aantal | INT UNSIGNED | |
| DatumEerstVolgendeLevering | DATE | NULL toegestaan |

## Relaties

- Magazijn.ProductId → Product.Id
- ProductPerAllergeen.ProductId → Product.Id
- ProductPerAllergeen.AllergeenId → Allergeen.Id
- ProductPerLeverancier.LeverancierId → Leverancier.Id
- ProductPerLeverancier.ProductId → Product.Id

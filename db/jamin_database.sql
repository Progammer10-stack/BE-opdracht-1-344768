/******************************************************************************
-- Doel : Maak de Jamin database aan met 6 tabellen inclusief systeemvelden.
******************************************************************************/

DROP DATABASE IF EXISTS jamin;
CREATE DATABASE jamin CHARACTER SET utf8mb4 COLLATE utf8mb4_unicode_ci;
USE jamin;

-- Systeemvelden op elke tabel:
-- IsActief BIT, Opmerking VARCHAR(250), DatumAangemaakt DATETIME(6), DatumGewijzigd DATETIME(6)

CREATE TABLE Product (
    Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    Naam VARCHAR(100) NOT NULL,
    Barcode VARCHAR(20) NOT NULL,
    IsActief BIT NOT NULL DEFAULT b'1',
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    DatumGewijzigd DATETIME(6) NULL,
    PRIMARY KEY (Id),
    UNIQUE KEY UK_Product_Barcode (Barcode)
) ENGINE=InnoDB;

CREATE TABLE Magazijn (
    Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ProductId INT UNSIGNED NOT NULL,
    VerpakkingsEenheid DECIMAL(5,1) NOT NULL,
    AantalAanwezig INT UNSIGNED NULL,
    IsActief BIT NOT NULL DEFAULT b'1',
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    DatumGewijzigd DATETIME(6) NULL,
    PRIMARY KEY (Id),
    CONSTRAINT FK_Magazijn_Product FOREIGN KEY (ProductId) REFERENCES Product (Id)
) ENGINE=InnoDB;

CREATE TABLE Allergeen (
    Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    Naam VARCHAR(50) NOT NULL,
    Omschrijving VARCHAR(255) NOT NULL,
    IsActief BIT NOT NULL DEFAULT b'1',
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    DatumGewijzigd DATETIME(6) NULL,
    PRIMARY KEY (Id)
) ENGINE=InnoDB;

CREATE TABLE ProductPerAllergeen (
    Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    ProductId INT UNSIGNED NOT NULL,
    AllergeenId INT UNSIGNED NOT NULL,
    IsActief BIT NOT NULL DEFAULT b'1',
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    DatumGewijzigd DATETIME(6) NULL,
    PRIMARY KEY (Id),
    CONSTRAINT FK_PPA_Product FOREIGN KEY (ProductId) REFERENCES Product (Id),
    CONSTRAINT FK_PPA_Allergeen FOREIGN KEY (AllergeenId) REFERENCES Allergeen (Id)
) ENGINE=InnoDB;

CREATE TABLE Leverancier (
    Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    Naam VARCHAR(100) NOT NULL,
    ContactPersoon VARCHAR(100) NOT NULL,
    LeverancierNummer VARCHAR(20) NOT NULL,
    Mobiel VARCHAR(20) NOT NULL,
    IsActief BIT NOT NULL DEFAULT b'1',
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    DatumGewijzigd DATETIME(6) NULL,
    PRIMARY KEY (Id)
) ENGINE=InnoDB;

CREATE TABLE ProductPerLeverancier (
    Id INT UNSIGNED NOT NULL AUTO_INCREMENT,
    LeverancierId INT UNSIGNED NOT NULL,
    ProductId INT UNSIGNED NOT NULL,
    DatumLevering DATE NOT NULL,
    Aantal INT UNSIGNED NOT NULL,
    DatumEerstVolgendeLevering DATE NULL,
    IsActief BIT NOT NULL DEFAULT b'1',
    Opmerking VARCHAR(250) NULL,
    DatumAangemaakt DATETIME(6) NOT NULL DEFAULT CURRENT_TIMESTAMP(6),
    DatumGewijzigd DATETIME(6) NULL,
    PRIMARY KEY (Id),
    CONSTRAINT FK_PPL_Leverancier FOREIGN KEY (LeverancierId) REFERENCES Leverancier (Id),
    CONSTRAINT FK_PPL_Product FOREIGN KEY (ProductId) REFERENCES Product (Id)
) ENGINE=InnoDB;

INSERT INTO Product (Naam, Barcode) VALUES
    ('Mintnopjes', '8719587231278'),
    ('Schoolkrijt', '8719587326713'),
    ('Honingdrop', '8719587327836'),
    ('Zure Beren', '8719587321441'),
    ('Cola Flesjes', '8719587321237'),
    ('Turtles', '8719587322245'),
    ('Witte Muizen', '8719587328256'),
    ('Reuzen Slangen', '8719587325641'),
    ('Zoute Rijen', '8719587322739'),
    ('Winegums', '8719587327527'),
    ('Drop Munten', '8719587322345'),
    ('Kruis Drop', '8719587322265'),
    ('Zoute Ruitjes', '8719587323256');

INSERT INTO Magazijn (ProductId, VerpakkingsEenheid, AantalAanwezig) VALUES
    (1, 5.0, 453),
    (2, 2.5, 400),
    (3, 5.0, 1),
    (4, 1.0, 800),
    (5, 3.0, 234),
    (6, 2.0, 345),
    (7, 1.0, 795),
    (8, 10.0, 233),
    (9, 2.5, 123),
    (10, 3.0, NULL),
    (11, 2.0, 367),
    (12, 1.0, 467),
    (13, 5.0, 20);

INSERT INTO Allergeen (Naam, Omschrijving) VALUES
    ('Gluten', 'Dit product bevat gluten'),
    ('Gelatine', 'Dit product bevat gelatine'),
    ('AZO-Kleurstof', 'Dit product bevat AZO-kleurstoffen'),
    ('Lactose', 'Dit product bevat lactose'),
    ('Soja', 'Dit product bevat soja');

INSERT INTO ProductPerAllergeen (ProductId, AllergeenId) VALUES
    (1, 2), (1, 1), (1, 3),
    (3, 4),
    (6, 5),
    (9, 2), (9, 5),
    (10, 2),
    (12, 4),
    (13, 1), (13, 4), (13, 5);

INSERT INTO Leverancier (Naam, ContactPersoon, LeverancierNummer, Mobiel) VALUES
    ('Venco', 'Bert van Linge', 'L1029384719', '06-28493827'),
    ('Astra Sweets', 'Jasper del Monte', 'L1029284315', '06-39398734'),
    ('Haribo', 'Sven Stalman', 'L1029324748', '06-24383291'),
    ('Basset', 'Joyce Stelterberg', 'L1023845773', '06-48293823'),
    ('De Bron', 'Remco Veenstra', 'L1023857736', '06-34291234');

INSERT INTO ProductPerLeverancier (LeverancierId, ProductId, DatumLevering, Aantal, DatumEerstVolgendeLevering) VALUES
    (1, 1, '2024-10-09', 23, '2024-10-16'),
    (1, 1, '2024-10-18', 21, '2024-10-25'),
    (1, 2, '2024-10-09', 12, '2024-10-16'),
    (1, 3, '2024-10-10', 11, '2024-10-17'),
    (2, 4, '2024-10-14', 16, '2024-10-21'),
    (2, 4, '2024-10-21', 23, '2024-10-28'),
    (2, 5, '2024-10-14', 45, '2024-10-21'),
    (2, 6, '2024-10-14', 30, '2024-10-21'),
    (3, 7, '2024-10-12', 12, '2024-10-19'),
    (3, 7, '2024-10-19', 23, '2024-10-26'),
    (3, 8, '2024-10-10', 12, '2024-10-17'),
    (3, 9, '2024-10-11', 1, '2024-10-18'),
    (4, 10, '2024-10-16', 24, '2023-04-30'),
    (5, 11, '2024-10-10', 47, '2024-10-17'),
    (5, 11, '2024-10-19', 60, '2024-10-26'),
    (5, 12, '2024-10-11', 45, NULL),
    (5, 13, '2024-10-12', 23, NULL);

DROP PROCEDURE IF EXISTS sp_GetMagazijnOverzicht;

DELIMITER $$

CREATE PROCEDURE sp_GetMagazijnOverzicht()
BEGIN
    SELECT PRD.Id AS ProductId
          ,PRD.Barcode
          ,PRD.Naam
          ,MAG.VerpakkingsEenheid
          ,MAG.AantalAanwezig
    FROM Magazijn AS MAG
    INNER JOIN Product AS PRD ON PRD.Id = MAG.ProductId
    WHERE MAG.IsActief = 1
      AND PRD.IsActief = 1
    ORDER BY PRD.Barcode ASC;
END$$

DELIMITER ;

DROP PROCEDURE IF EXISTS sp_GetLeveringInformatieByProductId;

DELIMITER $$

CREATE PROCEDURE sp_GetLeveringInformatieByProductId(
    IN p_product_id INT UNSIGNED
)
BEGIN
    SELECT LEV.Naam AS LeverancierNaam
          ,LEV.ContactPersoon
          ,LEV.LeverancierNummer
          ,LEV.Mobiel
          ,PRD.Naam AS ProductNaam
          ,MAG.AantalAanwezig
          ,PPL.DatumLevering
          ,PPL.Aantal
          ,PPL.DatumEerstVolgendeLevering
    FROM Product AS PRD
    INNER JOIN Magazijn AS MAG ON MAG.ProductId = PRD.Id
    LEFT JOIN ProductPerLeverancier AS PPL ON PPL.ProductId = PRD.Id AND PPL.IsActief = 1
    LEFT JOIN Leverancier AS LEV ON LEV.Id = PPL.LeverancierId AND LEV.IsActief = 1
    WHERE PRD.Id = p_product_id
      AND PRD.IsActief = 1
    ORDER BY PPL.DatumLevering ASC;
END$$

DELIMITER ;

DROP PROCEDURE IF EXISTS sp_GetAllergenenByProductId;

DELIMITER $$

CREATE PROCEDURE sp_GetAllergenenByProductId(
    IN p_product_id INT UNSIGNED
)
BEGIN
    SELECT PRD.Naam AS ProductNaam
          ,PRD.Barcode
          ,ALG.Naam
          ,ALG.Omschrijving
    FROM Product AS PRD
    LEFT JOIN ProductPerAllergeen AS PPA ON PPA.ProductId = PRD.Id AND PPA.IsActief = 1
    LEFT JOIN Allergeen AS ALG ON ALG.Id = PPA.AllergeenId AND ALG.IsActief = 1
    WHERE PRD.Id = p_product_id
      AND PRD.IsActief = 1
    ORDER BY ALG.Naam ASC;
END$$

DELIMITER ;

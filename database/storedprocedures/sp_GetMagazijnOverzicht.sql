USE jamin;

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

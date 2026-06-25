USE jamin;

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

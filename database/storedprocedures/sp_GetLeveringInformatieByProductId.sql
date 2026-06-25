USE jamin;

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

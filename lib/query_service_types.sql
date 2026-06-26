-- call GetProductServiceTypes()

SELECT
    TypeId,
    CONCAT(
            Type,
            CASE
                WHEN CombineAllowed = 1 THEN ' (Combinable)'
                ELSE ''
                END
    ) AS ServiceType
FROM
    ServiceTypes
WHERE
    TypeId > 0

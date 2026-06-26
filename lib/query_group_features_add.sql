call frAddProductGroupRelatedFeatures({{GroupID}}, {{ProductFeatures}});
/*
-- IF { {ProductFeatures}} IS NOT NULL THEN
INSERT INTO ServiceProductGroupFeatureMap(GroupID, FeatureID)
SELECT
    { {GroupID}},
    featureId
FROM JSON_TABLE({ {ProductFeatures}}, "$[*]" COLUMNS (
                featureId INT(11) PATH "$.featureId"
            )) AS relatedFeatures
-- END IF;
*/
call frGetProductGroupRelatedFeatures({{GroupID}});
/*
SELECT
  f.FeatureID,
  f.FeatureName
FROM
  ServiceProductGroupFeatureMap sgfm
JOIN
  Features f USING(FeatureID)
WHERE
  sgfm.GroupID = { { groupID }}
order by FeatureName*/
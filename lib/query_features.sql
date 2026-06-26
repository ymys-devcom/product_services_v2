call frGetProductFeatures();
/*
Select f.FeatureID, f.FeatureName from Features f JOIN FeatureAttributes fa USING(FeatureName) Where fa.IsValueList = 0
  order by FeatureName -- where FeatureName like "% 20 %" limit 100
*/
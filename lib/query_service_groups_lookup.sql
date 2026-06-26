call frGetServiceProductGroups();
/*
SELECT
  srg.GroupID,
  srg.ServiceGroup,
  Count(srig.RelatedItemID) as ItemsCount,
  Count(scm.CategoryID) as CategoryCount
FROM
  ServiceRelatedGroup srg
LEFT JOIN
  ServiceRelatedItemGroups srig ON (srg.GroupID = srig.RelatedItemsGroupID)
LEFT JOIN 
    ServiceProductGroupCategoryMap scm ON srg.GroupID = scm.GroupID
GROUP BY srg.GroupID 
ORDER BY srg.ServiceGroup
*/
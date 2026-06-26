call frGetServiceRelatedItems({{ServiceID}}); 

/* Select srg.*,count(srp.FakeID) as GroupRelatedProductsCount from ServiceRelatedProducts srp 
  JOIN ServiceRelatedGroup srg ON (srg.GroupID = srp.RelatedItemsGroupID) 
  Where srp.ServiceID = 241
group by GroupID
  order by ServiceGroup
*/
/*
SELECT
  srg.GroupID,
  srg.ServiceGroup as GroupName,
  Count(*) as ItemsCount,
  srgm.IsRequired,
  srgm.SortOrder,
  ct.CategoryID,
  IFNULL(ct.SEOTitle, ct.Name) as CategoryName
FROM
  ServiceRelatedGroupMap srgm
JOIN
  ServiceRelatedGroup srg USING(GroupID)
LEFT JOIN
  ServiceRelatedItemGroups srig ON (srig.RelatedItemsGroupID = srg.GroupID)
LEFT JOIN
  ServiceProductGroupCategoryMap spgcm ON (srg.GroupID = spgcm.GroupID AND srgm.ServiceID = spgcm.ServiceID)
LEFT JOIN
  CategoryTree ct USING(CategoryID)
WHERE
  srgm.ServiceID = { {ServiceID}}  
GROUP BY 
  srg.GroupID
ORDER BY srgm.SortOrder, GroupName 
*/
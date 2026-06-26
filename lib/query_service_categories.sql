call frGetProductCategories({{ BrandCode }});
/*
-- Select CategoryID, IFNULL(SEOTitle, Name) as CategoryName from CategoryTree Where ShowRank != -1

SELECT
  ct.CategoryID,
  IFNULL(ct.SEOTitle, ct.Name) as CategoryName
FROM
  CategoryTree ct
JOIN
  CategoriesChannels cc USING(CategoryID)
WHERE
  ct.ShowRank != -1 AND cc.ChannelID = 0
order by CategoryName 
*/
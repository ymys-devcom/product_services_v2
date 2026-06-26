call frGetServiceRelatedProducts({{ServiceID}}, {{ GroupID }})

/*Select sp.*, p.pyNumber, p.MPN, p.UPC, p.Name, p.Discontinued from ServiceRelatedProducts sp 
  join vw_products p on p.ItemID = sp.ServiceItemID and 
  (p.ItemTable = "SubModels" and sp.ServiceItemType = "G" or 
  p.ItemTable = "Accessories" and sp.ServiceItemType = "A" or 
  p.ItemTable = "Pellets" and sp.ServiceItemType = "P")
  Where sp.ServiceID = {{ServiceID}} and sp.RelatedItemsGroupID = {{ GroupID }}
  -- order by SortOrder
*/
/*  
Select srp.RelatedItemsGroupID as GroupID, CONCAT('PY-',sm.ModelID, '-', sm.SubModelID) as ProductSKU 
from ServiceRelatedProducts srp
  JOIN SubModels sm ON (sm.SubModelID = srp.ServiceItemID)
Where srp.ServiceID = {{ServiceID}} AND srp.RelatedItemsGroupID = {{ GroupID }}
*/
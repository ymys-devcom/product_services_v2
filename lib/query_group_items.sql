call frGetServiceGroupProducts({{ GroupID }})
/*Select CONCAT('PY-',RelatedItemType, '-', RelatedItemID) as ProductSKU, srg.ServiceGroup
from ServiceRelatedItemGroups sig 
  JOIN ServiceRelatedGroup srg ON (srg.GroupID = sig.RelatedItemsGroupID)
Where sig.RelatedItemsGroupID = {{ GroupID }}*/
call frGetServiceAttachedProducts({{ ServiceID }})
/*select sp.*, p.pyNumber, p.MPN, p.UPC, p.Name, p.Discontinued from ServiceProducts sp 
  join vw_products p on p.ItemID = sp.ItemID and p.ItemTable = sp.ItemTable
  where sp.ServiceID = {{ ServiceID }}
*/
/*SELECT
    sp.ItemID,
    sp.ItemTable,
    sp.Price,
    sp.IsMandatory,
    sp.FakeID,
    (CASE WHEN ItemTable = 'SubModels' THEN CONCAT('PY-',m.ModelID, '-',s.SubModelID)
          WHEN ItemTable = 'Accessories' THEN CONCAT('PY-A-', a.AccessoryID)
          ELSE CONCAT('PY-P-', p.PelletID) END) as ProductSKU,
    COALESCE(a.Description, p.Description, m.ProductPageName, m.Name) as ProductName
FROM
    ServiceProducts sp
        LEFT JOIN
    Pellets p ON (p.PelletID = sp.ItemID AND sp.ItemTable = 'Pellets' AND p.ShowPellet = 1)
        LEFT JOIN
    Accessories a ON (a.AccessoryID = sp.ItemID AND sp.ItemTable = 'Accessories' AND a.ShowAccessory = 1)
        LEFT JOIN
    SubModels s ON (s.SubModelID = sp.ItemID AND sp.ItemTable = 'SubModels' AND s.ShowSubModel = 1)
        LEFT JOIN
    Models m ON (s.ModelID = m.ModelID AND m.ShowModel = 1)
WHERE
    sp.ServiceID = { { serviceID }} HAVING ProductSKU IS NOT NULL
*/
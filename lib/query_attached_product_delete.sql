-- call frDeleteServiceAttachedProduct({{ServiceID}}, {{ItemID}}, {{ItemTable}})
--    IN in_ServiceID INT(4),
--    IN in_ItemID INT(4),
--    IN in_ItemTable VARCHAR(255),

DELETE FROM ServiceProducts
       WHERE ServiceID = {{ServiceID}} AND ItemID = {{ItemID}} AND ItemTable = {{ItemTable}}
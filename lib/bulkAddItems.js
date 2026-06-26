if (textAreaPYBulk.value.trim() == "") {
  return;
}

function closeAndReset() {
  currentItem.setValue(null);
  isServiceItemAdding.setValue(false);
  isRelatedItemAdding.setValue(false);
  isGroupItemAdding.setValue(false);
  textAreaPYBulk.clearValue();
  textItemPriceBulk.resetValue();
  isRequiredItemBulk.resetValue();
  modalAddItemBulk.hide();
}

async function processItem(item) {
  //console.log(task);

  await query_item_lookup.trigger({
    additionalScope: {
      pyNumber: item.py_number,
      itemID: null,
      itemTable: null
    },
    onSuccess: function (data) {
      const result = formatDataAsArray(data);
      if (result.length > 0 /*&& !(result[0].Discontinued == 1 || 
                                result[0].IsPublished == 0 || 
                                result[0].ShowSubModel == 0) */) {
        //console.log("source item:", item);
        //console.log("item found:", result[0]);
  
        if (isServiceItemAdding.value == true) {
          query_attached_product_add_update.trigger({
            additionalScope: {
              ServiceID: serviceID.value,
              itemID: result[0].ItemID,
              itemTable: result[0].ItemTable,
              price: item.price,
              isRequired: item.is_required
            },
            onSuccess: function (data) {
              //console.log("item.price = ", item.price);
              console.log({
              ServiceID: serviceID.value,
              itemID: result[0].ItemID,
              itemTable: result[0].ItemTable,
              price: item.price,
              isRequired: item.is_required
            });
                //query_additional_items.trigger();
                //closeAndReset();
            }
          });
        } else if (isRelatedItemAdding.value == true) {
          //if (currentServiceGroup.value != null) {
            //var sg = serviceGroupItems.value;
            const newItem = {
              ProductSKU: result[0].pyNumber,
              GroupID: currentGroupID.value, //selectItemsGroup.value, //currentServiceGroup.value.GroupID,
              ItemID: result[0].ItemID,
              ItemType: result[0].ItemType
            };
            if (sgItems.length > 0) {
              if (!sgItems.some(e => e.ProductSKU == result[0].pyNumber)) {
                sgItems.push(newItem);
              } else {
                itemsNotAdded.push({
                  item: item.py_number,
                  reason: "Item is already added to the list." 
                });
                //return;
              }
            } else {
              sgItems = [newItem];
            }
            //serviceGroupItems.setValue(sgItems);
          //}
        } else if (isGroupItemAdding.value == true) {
          //if (editGroup.value != null) {
            //const group = editGroup.value ?? {};
            if (result[0].ItemType == "G") {
              itemsNotAdded.push({
                item: item.py_number,
                reason: "A Submodel Item cannot be added to the list. Only Accessories and Pellets are allowed." //, or is not published. 
              });
              //utils.showNotification({title: "Item Adding", description: "A Submodel Item " + result[0].pyNumber + " cannot be added to the list. \nOnly Accessories and Pellets are allowed.", notificationType: "warning"  });
              //return;
            } else {
              console.log(item);
              const newItem = {
                ProductSKU: result[0].pyNumber,
                ServiceGroup: group.ServiceGroup,
                ItemID: result[0].ItemID,
                ItemType: result[0].ItemType,
                SortOrder: item.sort_order
              };
              console.log(newItem);

              if (group.Items) {
                if (!group.Items.some(e => e.ProductSKU == newItem.ProductSKU)) {
                  group.Items.push(newItem);
                } else {
                  itemsNotAdded.push({
                    item: item.py_number,
                    reason: "This Item is already added to the list." //, or is not published. 
                  });
                }
              } else {
                group.Items = [newItem];
              }
            }
            //editGroup.setValue(group);
          //}
        }
        
      } else {
        itemsNotAdded.push({
          item: item.py_number,
          reason: "This Item has not been found or is discontinued." //, or is not published. 
        });
        console.log("Item not found:", item.py_number);
      }
    },
    onFailure: function(error) {
      itemsNotAdded.push({
        item: item.py_number,
        reason: "Item lookup failed." 
      });
      console.log("Item lookup failed: ", error);
    }
  });
  
}

const itemsNotAdded = [];
var sgItems = serviceGroupItems.value ?? [];
const group = editGroup.value ?? {};

textItemNotFound.setHidden(true);
isLoading.setValue(true);

if (fileBulkAdd.parsedValue.length > 0) {
  for await (const t of fileBulkAdd.parsedValue[0]) {
    if (t.py_number != "") {
      await processItem({
        py_number: t.py_number,
        is_required: (t.is_required == null || t.is_required == "" || isNaN(t.is_required) ? 0 : parseInt(t.is_required)),
        price: (t.price == null || t.price == "" || isNaN(t.price) ? (service.value.DiscountPrice ?? service.value.Cost) : parseFloat(t.price)),
        sort_order: t.sort_order != null && !isNaN(t.sort_order) ? parseInt(t.sort_order) : 0
      })
    }
  }
} else {
  const itemsList = textAreaPYBulk.value.trim().split("\n");
  for await (const t of itemsList) {
    await processItem({
      py_number: t,
      is_required: isRequiredItemBulk.value,
      price: textItemPriceBulk.value,
      sort_order: 0}
    );
  }
}

if (isServiceItemAdding.value == true) {
  query_additional_items.trigger();
} else if (isRelatedItemAdding.value == true) {
  serviceGroupItems.setValue(sgItems);
} else if (isGroupItemAdding.value == true) {
  editGroup.setValue(group);
}
isLoading.setValue(false);

if (itemsNotAdded.length == 0) {
  closeAndReset();
} else {
  textItemsNotAdded.setValue("**Some Items were not added:**\n" + itemsNotAdded.map(i => "**" + i.item + "**: " + i.reason).join("\n"));
  textItemsNotAdded.setHidden(false);
  //textItemsNotAdded.scrollIntoView({block: "start", behavior: "auto"});
}


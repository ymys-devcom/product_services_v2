function closeAndReset() {
  currentItem.setValue(null);
  isServiceItemAdding.setValue(false);
  isRelatedItemAdding.setValue(false);
  isGroupItemAdding.setValue(false);
  textItemPY.clearValue();
  textItemID.clearValue();
  selectItemTable.resetValue();
  modalAddItem.hide();
}

//var success = false;
if (isServiceItemAdding.value == true && currentItem.value != null) {
  query_attached_product_add_update.trigger({
    additionalScope: {
      ServiceID: serviceID.value,
      itemID: currentItem.value.ItemID,
      itemTable: currentItem.value.ItemTable,
      price: textItemPrice.value,
      isRequired: isRequiredItem.value
    },
    onSuccess: function (data) {
      query_additional_items.trigger();
      closeAndReset();
    },
    onFailure: function (error) {
      console.log(error);
      //success = false;
      utils.showNotification({title: "Item Adding Failed", description: "Item " + textItemPY.value + " has failed to add to the Service.", notificationType: "error", duration: 10 });
    }
  });
  
} else {

  isLoading.setValue(true);
  query_item_lookup.trigger({
    additionalScope: {
      pyNumber: textItemPY.value,
      itemID: textItemID.value,
      itemTable: selectItemTable.value
    },
    onSuccess: function (data) {
      isLoading.setValue(false);
      const result = formatDataAsArray(data);
      if (result.length > 0 /*&& !(result[0].Discontinued == 1 || 
                                result[0].IsPublished == 0 || 
                                result[0].ShowSubModel == 0)*/ ) {
        console.log(result[0]);
        textItemNotFound.setHidden(true);
  
        if (isServiceItemAdding.value == true) {
          query_attached_product_add_update.trigger({
            additionalScope: {
              ServiceID: serviceID.value,
              itemID: result[0].ItemID,
              itemTable: selectItemTable.value,
              price: textItemPrice.value,
              isRequired: isRequiredItem.value
            },
            onSuccess: function (data) {
                query_additional_items.trigger();
                closeAndReset();
            }
          });
        } else if (isRelatedItemAdding.value == true) {
          //if (currentServiceGroup.value != null) {
            var sg = serviceGroupItems.value;
            const item = {
              ProductSKU: result[0].pyNumber,
              GroupID: currentGroupID.value, // selectItemsGroup.value, //currentServiceGroup.value.GroupID,
              ItemID: result[0].ItemID,
              ItemType: result[0].ItemType
            };
            if (sg.length > 0) {
              if (!sg.some(e => e.ProductSKU == result[0].pyNumber)) {
                sg.push(item);
              } else {
                utils.showNotification({title: "Item Adding", description: "Item " + result[0].pyNumber + " is already added to the list.", notificationType: "warning"  });
                return;
              }
            } else {
              sg = [item];
            }
            sg.IsEdited = true;
            serviceGroupItems.setValue(sg);
            closeAndReset();
          //}
        } else if (isGroupItemAdding.value == true) {
          //if (editGroup.value != null) {
          //console.log(result[0].ItemType)
            if (result[0].ItemType == "G") {
              textItemNotFound.setValue("A Submodel Item cannot be added to the list. Only Accessories and Pellets are allowed.");
              textItemNotFound.setHidden(false);
              //utils.showNotification({title: "Item Adding", description: "A Submodel Item " + textItemPY.value + " cannot be added to the list. \nOnly Accessories and Pellets are allowed.", notificationType: "warning"  });
              return;
            } else {
              const g = editGroup.value ?? {};
              const item = {
                ProductSKU: result[0].pyNumber,
                ServiceGroup: g.ServiceGroup,
                InternalGroupName: g.InternalGroupName,
                ItemID: result[0].ItemID,
                ItemType: result[0].ItemType,
                SortOrder: textGroupItemSortOrder.value
              };

              if (g.Items) {
                if (!g.Items.some(e => e.ProductSKU == result[0].pyNumber)) {
                  g.Items.push(item);
                } else {
                  textItemNotFound.setValue("Item " + result[0].pyNumber + " is already added to the list.");
                  textItemNotFound.setHidden(false);
                  return;
                }
              } else {
                g.Items = [item];
              }
              g.IsEdited = true;
              editGroup.setValue(g);
              closeAndReset();
            }
          //}
        }
        
      } else {
        textItemNotFound.setValue("This Item has not been found or is discontinued.");
        textItemNotFound.setHidden(false);
        //success = false;
      }
    },
    onFailure: function (error) {
      isLoading.setValue(false);
      console.log(error);
    }
  });

}


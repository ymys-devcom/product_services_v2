if (textAreaPYBulkGroups.value.trim() == "" || selectedGroupsList.selectedDataIndexes == undefined || selectedGroupsList.selectedDataIndexes.length == 0) {
  return;
}

async function delay(ms) {
  return new Promise(resolve => setTimeout(resolve, ms))
}

function closeAndReset() {
  //currentItem.setValue(null);
  //isGroupItemAdding.setValue(false);
  textAreaPYBulkGroups.clearValue();
  groupFilter.clearValue();
  selectedGroupsList.clearSelection();
  query_service_groups_lookup.trigger();
  modalBulkAddGroups.hide();
}

async function processItem(item) {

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
  
        if (result[0].ItemType == "G") {
          itemsNotAdded.push({
            item: item.py_number,
            reason: "A Submodel Item cannot be added to the list. Only Accessories and Pellets are allowed." //, or is not published. 
          });
          //utils.showNotification({title: "Item Adding", description: "A Submodel Item " + result[0].pyNumber + " cannot be added to the list. \nOnly Accessories and Pellets are allowed.", notificationType: "warning"  });
          //return;
        } else {
          const newItem = {
            ProductSKU: result[0].pyNumber,
            ServiceGroup: null, //group.ServiceGroup,
            InternalGroupName: null, //group.InternalGroupName,
            ItemID: result[0].ItemID,
            ItemType: result[0].ItemType,
            SortOrder: item.sort_order ?? 0
          };
          itemsToAdd.push(newItem);
          // console.log(newItem);
        }
        
      } else {
        itemsNotAdded.push({
          item: item.py_number,
          reason: "This Item has not been found or is discontinued." //, or is not published. 
        });
        //console.log("Item not found:", item.py_number);
      }
    },
    onFailure: function(error) {
      itemsNotAdded.push({
        item: item.py_number,
        reason: "Item lookup failed." 
      });
      //console.log("Item lookup failed: ", error);
    }
  });
  
}


async function processGroup(group, items) {

  await currentGroupID.setValue(group.GroupID);
  await query_group_items.trigger({
    onSuccess: function (data) {
      group.Items = formatDataAsArray(query_group_items.data);

      query_group_features.trigger({
        onSuccess: function (data) {
          group.Features = formatDataAsArray(query_group_features.data);

          // final processing
          const sourceMap = new Set(group.Items.map(item => item.ProductSKU));
          const toAdd = [];
          //const duplicates = [];
          
          items.forEach(item => {
            if (sourceMap.has(item.ProductSKU)) {
              //duplicates.push(item.ProductSKU);
              itemsNotAdded.push({
                item: item.ProductSKU,
                reason: "This Item is already added to the Group (" + group.ServiceGroup + ")." //, or is not published. 
              });
            } else {
              toAdd.push(item);
            }
          });
          
          if (group.Items) {
            group.Items = group.Items.concat(toAdd);
          } else {
            group.Items = toAdd;
          }
              
          /*console.log({
              groupID: group.GroupID,
              serviceGroup: group.ServiceGroup,
              internalGroupName: group.InternalGroupName,
              groupItems: group.Items != null && group.Items.length > 0 ? JSON.stringify(group.Items) : null, 
              groupFeatures: group.Features != null && group.Features.length > 0 ? JSON.stringify(group.Features) : null
            });*/
          
          query_group_add_update.trigger({
            additionalScope: {
              groupID: group.GroupID,
              serviceGroup: group.ServiceGroup,
              internalGroupName: group.InternalGroupName,
              groupItems: group.Items != null && group.Items.length > 0 ? JSON.stringify(group.Items) : null, 
              groupFeatures: group.Features != null && group.Features.length > 0 ? JSON.stringify(group.Features) : null
            },
            onSuccess: function (data) {
              return true
            },
            onFailure: function(error) {
              groupsNotUpdated.push({
                group: group.GroupID + " - " + group.ServiceGroup,
                reason: "Group Update failed. " + error.message 
              });
              //console.log("Group Update failed: ", error);
            }
          });
        }
      });
    }
  });
  
}


const itemsToAdd = [];
const itemsNotAdded = [];
const groupsNotUpdated = [];
//const group = editGroup.value ?? {};

textItemsNotAddedGroups.setHidden(true);
isLoading.setValue(true);

const itemsList = textAreaPYBulkGroups.value.trim().split("\n");
for await (const t of itemsList) {
  await processItem({
    py_number: t
  });
}

if (itemsToAdd.length > 0) {
  for await (const g of selectedGroupsList.selectedRows) {
    await processGroup(g, itemsToAdd);
  }
}

isLoading.setValue(false);

if (itemsToAdd.length > 0 && itemsNotAdded.length == 0 && groupsNotUpdated.length == 0) {
  utils.showNotification({title: "Items Added", description: itemsToAdd.length + " Items have been added to " + selectedGroupsList.selectedDataIndexes.length + " Groups", notificationType: "success"});
  closeAndReset();
} else {
  var message = "";
  if (itemsNotAdded.length > 0) {
    message += "**Items not added:**\n" + itemsNotAdded.map(i => "**" + i.item + "**: " + i.reason).join("\n") 
  }
  if (groupsNotUpdated.length > 0) {
    message += "\n**Group not updated:**\n" + groupsNotUpdated.map(i => "**" + i.group + "**: " + i.reason).join("\n")
  }
  await textItemsNotAddedGroups.setValue(message);
  await textItemsNotAddedGroups.setHidden(false);
  await delay(200);
  await textItemsNotAddedGroups.scrollIntoView();
  //textItemsNotAdded.scrollIntoView({block: "start", behavior: "auto"});
  query_service_groups_lookup.trigger();
}


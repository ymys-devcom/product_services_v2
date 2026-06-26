isLoading.setValue(true);

const g = editGroup.value;
g.ServiceGroup = textGroupName.value;
g.InternalGroupName = textInternalGroupName.value.trim() != "" ? textInternalGroupName.value : null;
await editGroup.setValue(g);

query_group_add_update.trigger({
  additionalScope: {
    groupID: editGroup.value.GroupID ?? null,
    serviceGroup: editGroup.value.ServiceGroup,
    internalGroupName: editGroup.value.InternalGroupName,
    groupItems: editGroup.value.Items != null && editGroup.value.Items.length > 0 ? JSON.stringify(editGroup.value.Items) : null, 
    groupFeatures: editGroup.value.Features != null && editGroup.value.Features.length > 0 ? JSON.stringify(editGroup.value.Features) : null
  },
  onSuccess: function(data) {
    //console.log(data);
    isLoading.setValue(false);

    editGroup.setValue(null);
    query_service_groups.trigger();
    query_group_items.trigger();
    query_group_features.trigger();
    query_service_groups_lookup.trigger();
    modalGroupDetails.hide();
  },
  onFailure: function (error) {
    console.log(error);
    isLoading.setValue(false);    
  }
});
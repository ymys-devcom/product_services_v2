query_group_delete.trigger({
  additionalScope: {
    groupID: currentGroupID.value/*,
    groupName: currentRow.ServiceGroup*/
  },
  onSuccess: function (data) {
    currentGroupID.setValue(null);
    modalDeleteGroupConfirm.hide();
    query_service_groups_lookup.trigger();
  }
});
query_assiciated_services_update.trigger({
  onSuccess: function(data) {
    //console.log(data);
    currentGroup.setValue(null);
    query_service_groups.trigger();
    query_service_groups_lookup.trigger();
    modalGroupServices.hide();
  }
});
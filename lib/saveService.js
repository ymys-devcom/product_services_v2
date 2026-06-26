isLoading.setValue(true);
if (serviceID.value == null) {
  query_service_add.trigger({
    onSuccess: function (data) {
      //console.log(data);
      isLoading.setValue(false);
      const newID = data.NewServiceID[0];
      if (newID > 0) {
        serviceID.setValue(newID);
      } 
    }
  });
} else {
  query_service_update.trigger();
}
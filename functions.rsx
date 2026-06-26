<GlobalFunctions>
  <SqlQueryUnified
    id="query_service_group_items"
    importedQueryInputs={{
      ordered: [
        { ServiceID: "{{ serviceID.value }}" },
        { GroupID: "{{ currentGroupID.value }}" },
      ],
    }}
    isImported={true}
    playgroundQueryName="service_group_related_items_get"
    playgroundQueryUuid="6e22b0c5-493c-4d81-b96d-adae689ac98f"
    query={include("./lib/query_service_group_items.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_group_delete"
    confirmationMessage={
      'Would you like to delete the product group **"{{ groupName }}"**?\nThis action cannot be undone.'
    }
    importedQueryInputs={{ map: { GroupID: "{{ groupID }}" } }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_group_delete"
    playgroundQueryUuid="7c5b081e-2142-483e-b007-7bfe8304fc09"
    query={include("./lib/query_group_delete.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.334.0"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_additional_items"
    importedQueryInputs={{ ordered: [{ ServiceID: "{{serviceID.value}}" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_additional_items_get"
    playgroundQueryUuid="80d03cad-2ea5-48f9-b8fd-13358e72c567"
    query={include("./lib/query_additional_items.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_service_groups"
    importedQueryInputs={{ ordered: [{ ServiceID: "{{serviceID.value}}" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_related_groups_get"
    playgroundQueryUuid="b42147b1-56c3-4f5b-a478-22aae1cc3ed0"
    query={include("./lib/query_service_groups.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_services"
    isImported={true}
    playgroundQueryName="product_services_get"
    playgroundQueryUuid="e3fd4e32-e860-4d46-a177-d6181eb46f9e"
    query={include("./lib/query_services.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_service_groups_lookup"
    isImported={true}
    playgroundQueryName="lookup_service_groups"
    playgroundQueryUuid="3397953b-f28b-46b2-9a53-8e81b956f64a"
    query={include("./lib/query_service_groups_lookup.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_features"
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="lookup_features_get"
    playgroundQueryUuid="e36e1ecd-5335-4851-a278-030e37d00ad5"
    query={include("./lib/query_features.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_item_lookup"
    importedQueryInputs={{
      ordered: [
        { PYNumber: "{{ pyNumber }}" },
        { ItemID: "{{ itemID }}" },
        { ItemTable: "{{ itemTable }}" },
      ],
    }}
    isImported={true}
    playgroundQueryName="lookup_item_by_id"
    playgroundQueryUuid="95dbbc99-4673-4205-9021-59b04d970d71"
    query={include("./lib/query_item_lookup.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    warningCodes={[]}
  />
  <State
    id="confirmMessage"
    value="You have unsaved changes. 
Save before closing?"
  />
  <State id="service" value="{{ query_service.data }}" />
  <State id="isLoading" value="false" />
  <State
    id="serviceID"
    _persistedValueGetter={null}
    _persistedValueSetter={null}
    persistedValueKey=""
    persistValue={false}
    value="{{ url.searchParams && url.searchParams.serviceID ? url.searchParams.serviceID : null  }}"
  />
  <State id="currentGroupID" value="null" />
  <State id="currentGroup" value="null" />
  <State id="currentItem" value="null" />
  <State id="editGroup" value="null" />
  <State id="isCategoryGroupAdding" value="false" />
  <State id="isGroupItemAdding" value="false" />
  <State id="isRelatedItemAdding" value="false" />
  <State id="isServiceItemAdding" value="false" />
  <JavascriptQuery
    id="updateGroupFeaturesFromDB"
    notificationDuration={4.5}
    query={include("./lib/updateGroupFeaturesFromDB.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="saveGroup"
    notificationDuration={4.5}
    query={include("./lib/saveGroup.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="bulkAddItems"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/bulkAddItems.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="saveItem"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/saveItem.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State
    id="serviceGroupItems"
    value="{{ formatDataAsArray(query_service_group_items.data)}}"
  />
  <SqlQueryUnified
    id="query_group_items"
    importedQueryInputs={{ map: { GroupID: "{{ currentGroupID.value }}" } }}
    isImported={true}
    playgroundQueryName="service_group_items_get"
    playgroundQueryUuid="46670efb-0045-4717-8424-3a82960d3a7a"
    query={include("./lib/query_group_items.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    showLatestVersionUpdatedWarning={true}
    warningCodes={[]}
  >
    <Event
      id="84646dd7"
      event="success"
      method="trigger"
      params={{}}
      pluginId="updateGroupItemsFromDB"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_group_features"
    importedQueryInputs={{ ordered: [{ GroupID: "{{ editGroupID }}" }] }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_group_features_get"
    playgroundQueryUuid="233a1977-9425-4f7f-9ced-55dbb8490aee"
    query={include("./lib/query_group_features.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="e5677ec4"
      event="success"
      method="trigger"
      params={{ ordered: [] }}
      pluginId="updateGroupFeaturesFromDB"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_group_features_add"
    importedQueryInputs={{
      GroupID: "{{ featuresList }}",
      ProductFeatures: "{{ groupID }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_group_features_add"
    playgroundQueryUuid="1836c1b8-5458-4003-8d5b-e1ccc030bee0"
    query={include("./lib/query_group_features_add.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_group_add_update"
    importedQueryInputs={{
      GroupID: "{{ groupID }}",
      GroupName: "{{ serviceGroup }}",
      InternalGroupName: "{{ internalGroupName }}",
      GroupItems: "{{ groupItems }}",
      GroupFeatures: "{{ groupFeatures }}",
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_group_add_update"
    playgroundQueryUuid="d61941b0-89d1-449d-bed9-de8394fea7e4"
    query={include("./lib/query_group_add_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showLatestVersionUpdatedWarning={true}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <SqlQueryUnified
    id="query_attached_product_add_update"
    importedQueryInputs={{
      ordered: [
        { ServiceID: "{{ serviceID.value }}" },
        { ItemID: "{{itemID}}" },
        { ItemTable: "{{itemTable}}" },
        { Price: "{{price}}" },
        { IsMandatory: "{{isRequired}}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_additional_item_add"
    playgroundQueryUuid="cf469691-225c-4517-9332-0ee8da5eb105"
    query={include("./lib/query_attached_product_add_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.114.13"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <JavascriptQuery
    id="updateGroupItemsFromDB"
    notificationDuration={4.5}
    query={include("./lib/updateGroupItemsFromDB.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="bulkAddItemsToGroups"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("./lib/bulkAddItemsToGroups.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="groupDeleteWarning" value="" />
  <JavascriptQuery
    id="deleteGroup"
    notificationDuration={4.5}
    query={include("./lib/deleteGroup.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <SqlQueryUnified
    id="query_assiciated_services"
    importedQueryInputs={{ map: { GroupID: "{{currentGroupID.value}}" } }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="service_group_related_services_get"
    playgroundQueryUuid="35a8b335-2ba7-441a-8a63-9bb8440dc4d0"
    query={include("./lib/query_assiciated_services.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.334.0"
    showSuccessToaster={false}
    warningCodes={[]}
  >
    <Event
      id="7cf494f8"
      event="success"
      method="trigger"
      params={{}}
      pluginId="setGroupServices"
      type="datasource"
      waitMs="0"
      waitType="debounce"
    />
  </SqlQueryUnified>
  <SqlQueryUnified
    id="query_assiciated_services_update"
    importedQueryInputs={{
      GroupID: "{{ currentGroup.value?.GroupID }}",
      Services:
        "{{ JSON.stringify(currentGroup.value?.AssociatedServicesList) }}",
    }}
    isImported={true}
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    playgroundQueryName="service_group_related_services_update"
    playgroundQueryUuid="442795f6-d37a-488c-8459-8436d3c4f1b5"
    query={include("./lib/query_assiciated_services_update.sql", "string")}
    resourceDisplayName="PYR_Database"
    resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
    retoolVersion="3.334.0"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    warningCodes={[]}
  />
  <JavascriptQuery
    id="saveGroupServices"
    query={include("./lib/saveGroupServices.js", "string")}
    resourceName="JavascriptQuery"
  />
  <JavascriptQuery
    id="setGroupServices"
    notificationDuration={4.5}
    query={include("./lib/setGroupServices.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
</GlobalFunctions>

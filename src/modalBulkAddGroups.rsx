<ModalFrame
  id="modalBulkAddGroups"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  isHiddenOnMobile={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text
      id="modalTitle7"
      value="### Bulk Add Items to Groups"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton8"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ map: { border: "transparent" } }}
      styleVariant="outline"
    >
      <Event
        id="63257c5d"
        event="click"
        method="setHidden"
        params={{ map: { hidden: true } }}
        pluginId="modalBulkAddGroups"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Include src="./container42.rsx" />
  </Body>
  <Footer>
    <Button
      id="buttonAddItem4"
      disabled={
        '{{ isLoading.value || textAreaPYBulkGroups.value.trim() == "" || selectedGroupsList.selectedDataIndexes.length == 0}}'
      }
      loaderPosition="left"
      loading="{{ isLoading.value}}"
      text="Add"
    >
      <Event
        id="1956975f"
        event="click"
        method="trigger"
        params={{
          ordered: [
            {
              options: {
                object: {
                  onSuccess: null,
                  onFailure: null,
                  additionalScope: null,
                },
              },
            },
          ],
        }}
        pluginId="bulkAddItemsToGroups"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button42"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="4b6d5a58"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalBulkAddGroups"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="f99789af"
    event="show"
    method="run"
    params={{
      map: {
        src: "fileBulkAddGroups.clearValue();\ntextAreaPYBulkGroups.clearValue();\ngroupFilter.clearValue();\nawait selectedGroupsList.clearSelection();\ntextItemsNotAddedGroups.setHidden(true);",
      },
    }}
    pluginId=""
    type="script"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>

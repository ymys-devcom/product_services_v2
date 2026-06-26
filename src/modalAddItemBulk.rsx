<ModalFrame
  id="modalAddItemBulk"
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
    <Text id="modalTitle5" value="### Bulk Add Items" verticalAlign="center" />
    <Button
      id="modalCloseButton6"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="81503526"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalAddItemBulk"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Include src="./container41.rsx" />
  </Body>
  <Footer>
    <Button
      id="buttonAddItem2"
      disabled={
        '{{ isLoading.value || textAreaPYBulk.value.trim() == "" || (isServiceItemAdding.value == true && textItemPriceBulk.value == null) }}'
      }
      loaderPosition="left"
      loading="{{isLoading.value}}"
      text={'{{ currentItem.value == null ? "Add" : "Save" }}'}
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
        pluginId="bulkAddItems"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button40"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="4b6d5a58"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalAddItemBulk"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="e3103176"
    event="hide"
    method="run"
    params={{
      ordered: [
        {
          src: "fileBulkAdd.clearValue();\ntextAreaPYBulk.clearValue();\ntextItemsNotAdded.setHidden(true);",
        },
      ],
    }}
    pluginId=""
    type="script"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>

<ModalFrame
  id="modalAddItem"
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
      id="modalTitle3"
      value={'### {{ currentItem.value == null ? "Add" : "Edit" }} Item'}
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton4"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="0d75b3da"
        enabled="false"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalAddItem"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="21b77607"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (!buttonAddItem.disabled && ( \n    currentItem.value == null || \n    currentItem.value.IsMandatory != isRequiredItem.value || \n    (isServiceItemAdding.value == true && currentItem.value.Price != textItemPrice.value))\n) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    saveItem.trigger();\n  };\n  globalThis.onCancelFn = () => {\n    modalAddItem.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalAddItem.hide();\n}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Select
      id="selectItemTable"
      disabled="{{ currentItem.value != null }}"
      emptyMessage="No options"
      hidden="{{ currentItem.value != null }}"
      hideLabel={true}
      itemMode="static"
      labelPosition="top"
      overlayMaxHeight={375}
      placeholder="Select an option"
      searchMode="disabled"
      showSelectionIndicator={true}
      value={
        '{{ isGroupItemAdding.value == true ? "Accessories" : "SubModels"}}'
      }
    >
      <Option
        id="a10dc"
        hidden="{{ isGroupItemAdding.value == true }}"
        value="SubModels"
      />
      <Option id="6fcdd" value="Accessories" />
      <Option id="17fd6" value="Pellets" />
      <Event
        id="0bed2147"
        event="change"
        method="setHidden"
        params={{ ordered: [] }}
        pluginId="textItemNotFound"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <TextInput
      id="textItemPY"
      disabled="{{ currentItem.value != null }}"
      hideLabel={false}
      label="PY #"
      labelWidth="80"
      labelWidthUnit="px"
      placeholder="PY #"
      showClear="{{ currentItem.value == null }}"
      value="{{ currentItem.value == null ? null : currentItem.value.ProductSKU ?? currentItem.value.pyNumber }}"
    >
      <Event
        id="f457fecf"
        enabled={'{{ textItemPY.value != "" }}'}
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: "textItemID.clearValue();\ntextItemNotFound.setHidden(true);",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <TextInput
      id="textItemID"
      disabled="{{ currentItem.value != null }}"
      hidden="{{ currentItem.value != null }}"
      label="or Item ID"
      labelAlign="right"
      labelWidth="70"
      labelWidthUnit="px"
      placeholder="Item ID"
      showClear={true}
    >
      <Event
        id="600e28a2"
        enabled="{{ textItemID.value != null }}"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: "textItemPY.clearValue();\ntextItemNotFound.setHidden(true);",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="bd8622df"
        event="submit"
        method="focus"
        params={{
          ordered: [
            { options: { object: { block: "nearest", behavior: "auto" } } },
          ],
        }}
        pluginId="selectItemTable"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Text
      id="textItemNotFound"
      hidden="true"
      style={{ ordered: [{ color: "danger" }] }}
      value="This Item has not been found or is discontinued."
      verticalAlign="center"
    />
    <Spacer id="spacer12" />
    <NumberInput
      id="textGroupItemSortOrder"
      currency="USD"
      hidden="{{ !isGroupItemAdding.value }}"
      inputValue={0}
      label="Sort Order"
      labelWidth="80"
      labelWidthUnit="px"
      min="0"
      placeholder="Enter value"
      required={true}
      showSeparators={true}
      value="{{ editGroup.value?.Items?.length > 0 ?Math.max(...editGroup.value?.Items?.map(x => x.SortOrder)) + 1 : 0}}"
    />
    <NumberInput
      id="textItemPrice"
      currency="USD"
      format="currency"
      hidden="{{ !isServiceItemAdding.value }}"
      inputValue={0}
      label="Price"
      labelAlign="right"
      labelWidth="2"
      labelWidthUnit="col"
      min="0"
      placeholder="Enter value"
      required={true}
      showClear={true}
      showSeparators={true}
      value="{{ currentItem.value != null ? currentItem.value.Price : (service.value.DiscountPrice ?? service.value.Cost) }}"
    />
    <SegmentedControl
      id="isRequiredItem"
      data=""
      deprecatedLabels={[]}
      disabled="false"
      disabledByIndex=""
      formDataKey=""
      hidden="{{ !isServiceItemAdding.value }}"
      iconByIndex=""
      iconPositionByIndex=""
      itemMode="static"
      label="Required"
      labels=""
      labelWidth="80"
      labelWidthUnit="px"
      marginType="normal"
      paddingType="spacious"
      style={{
        ordered: [
          { background: "surfacePrimary" },
          { border: "rgb(127, 37, 37)" },
          { indicatorBackground: "rgb(127, 37, 37)" },
          { labels: "rgb(0, 0, 0)" },
        ],
      }}
      value="{{ currentItem.value != null && currentItem.value.IsMandatory ? 1 : 0}}"
      values=""
    >
      <Option
        id="0c798"
        disabled={false}
        iconPosition="left"
        label="Yes"
        value="1"
      />
      <Option
        id="28aa9"
        disabled={false}
        iconPosition="left"
        label="No"
        value="0"
      />
    </SegmentedControl>
  </Body>
  <Footer>
    <Button
      id="buttonAddItem"
      disabled={
        '{{ isLoading.value || (textItemPY.value.trim() == "" && textItemID.value == "") || (isServiceItemAdding.value == true && textItemPrice.value == null) }}'
      }
      loaderPosition="left"
      loading="{{isLoading.value}}"
      text={'{{ currentItem.value == null ? "Add" : "Save" }}'}
    >
      <Event
        id="8aff2ac3"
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
        pluginId="saveItem"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button32"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="27465350"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalAddItem"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Link id="link12" hidden="" text="Bulk Add">
      <Event
        id="5da30de1"
        event="click"
        method="show"
        params={{ ordered: [] }}
        pluginId="modalAddItemBulk"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="8480017b"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalAddItem"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
  </Footer>
  <Event
    id="7a16ffc1"
    event="hide"
    method="setHidden"
    params={{ ordered: [] }}
    pluginId="textItemNotFound"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
  <Event
    id="2b856a5d"
    event="hide"
    method="resetValue"
    params={{ ordered: [] }}
    pluginId="textItemID"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>

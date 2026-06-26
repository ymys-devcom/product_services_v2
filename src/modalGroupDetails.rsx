<ModalFrame
  id="modalGroupDetails"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  isHiddenOnMobile={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
  size="medium"
>
  <Header>
    <Text
      id="title1"
      value={
        '### {{ isCategoryGroupAdding.value ? "Category" : "Item"}} Group: {{ editGroup.value == null ? "New" : editGroup.value.ServiceGroup }}'
      }
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton2"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="5df81caf"
        enabled="false"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalGroupDetails"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="1afdaedf"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (!buttonSaveGroup.disabled && ( \n  editGroup.value == null || \n  editGroup.value.IsEdited ||\n  editGroup.value.ServiceGroup != textGroupName.value || \n  editGroup.value.InternalGroupName != (textInternalGroupName.value.trim() == "" ? null : textInternalGroupName.value.trim())\n)) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    saveGroup.trigger();\n  };\n  globalThis.onCancelFn = () => {\n    modalGroupDetails.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalGroupDetails.hide();\n}',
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
    <TextInput
      id="textGroupName"
      label="Group Name"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      required={true}
      value="{{ editGroup.value != null ? editGroup.value.ServiceGroup : null }}"
    >
      <Event
        id="d78ed41a"
        event="blur"
        method="run"
        params={{
          ordered: [
            {
              src: "const g = editGroup.value ?? {};\ng.ServiceGroup = textGroupName.value;\ng.IsEdited = true;\neditGroup.setValue(g);",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Spacer id="spacer16" />
    <TextInput
      id="textInternalGroupName"
      label="Internal Group Name"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      showClear={true}
      value="{{ editGroup.value != null ? editGroup.value.InternalGroupName : null }}"
    >
      <Event
        id="87feecb3"
        event="blur"
        method="run"
        params={{
          ordered: [
            {
              src: "const g = editGroup.value ?? {};\ng.InternalGroupName = textInternalGroupName.value;\neditGroup.setValue(g);",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Spacer id="spacer13" />
    <Container
      id="containerRelatedIProducts2"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden={
        '{{ isCategoryGroupAdding.value /*segmentRelatedType2.value != "manual"*/ }}'
      }
      hoistFetching={true}
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      showHeader={true}
      style={{ ordered: [{ border: "surfacePrimary" }] }}
    >
      <Header>
        <TextInput
          id="textSearchGroupItemEdit"
          label=""
          labelPosition="top"
          placeholder="Quick Search"
        />
        <Text
          id="containerTitle40"
          value="#### Item List"
          verticalAlign="center"
        />
        <Button
          id="button26"
          hidden=""
          style={{ ordered: [] }}
          styleVariant="outline"
          text="Add"
        >
          <Event
            id="4853e71a"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: "currentItem.setValue(null);\nisServiceItemAdding.setValue(false);\nisGroupItemAdding.setValue(true);\nisRelatedItemAdding.setValue(false);\nmodalAddItem.show();",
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
      <View id="dd089" viewKey="View 1">
        <Table
          id="table21"
          actionsOverflowPosition={2}
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ editGroup.value != null ? editGroup.value.Items : [] }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          defaultSort={[{ object: { columnId: "112c4", direction: "asc" } }]}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          overflowType="pagination"
          primaryKeyColumnId="5de74"
          rowBackgroundColor={
            '{{ currentRow.Discontinued == 1 ? "#00000004" : "" }}'
          }
          rowHeight="small"
          rowSelection="none"
          searchTerm="{{ textSearchGroupItemEdit.value }}"
          showBorder={true}
          showFooter={true}
          showHeader={true}
          templatePageSize="10"
          toolbarPosition="bottom"
        >
          <Column
            id="112c4"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="SortOrder"
            label="Sort Order"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="5de74"
            alignment="left"
            editable="false"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            key="ProductSKU"
            label="PY #"
            placeholder="Enter value"
            position="center"
            size={227}
            summaryAggregationMode="none"
          >
            <Event
              id="15f3dc64"
              event="clickCell"
              method="openUrl"
              params={{
                ordered: [
                  {
                    url: '{{urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? "https://uat.pyrworkshop.com/" + item : "https://pyramydair.com/" + item}}',
                  },
                ],
              }}
              pluginId=""
              type="util"
              waitMs="0"
              waitType="debounce"
            />
          </Column>
          <Column
            id="c46f2"
            alignment="left"
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            key="ServiceGroup"
            label="Group"
            placeholder="Select option"
            position="center"
            size={100}
            summaryAggregationMode="none"
            valueOverride="{{ currentSourceRow.InternalGroupName ?? currentSourceRow.ServiceGroup }}"
          />
          <Column
            id="f2afd"
            alignment="center"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            hidden="true"
            placeholder="Enter value"
            position="right"
            referenceId="edit"
            size={73}
            summaryAggregationMode="none"
            valueOverride="edit"
          />
          <Column
            id="ab72b"
            alignment="center"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            placeholder="Enter value"
            position="right"
            referenceId="remove"
            size={79}
            valueOverride="remove"
          >
            <Event
              id="dc97c792"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "if (editGroup.value != null && editGroup.value.Items != null) {\n  const g = editGroup.value;\n  g.Items = g.Items.filter(f => f.ProductSKU != currentSourceRow.ProductSKU); //f.ItemID != currentSourceRow.ItemID\n  g.IsEdited = true;\n  editGroup.setValue(g);\n}",
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs={0}
              waitType="debounce"
            />
          </Column>
          <Column
            id="2035f"
            alignment="center"
            editableOptions={{ showStepper: true }}
            format="icon"
            formatOptions={{ icon: "bold/interface-arrows-button-up-double" }}
            groupAggregationMode="sum"
            hidden="true"
            key="ItemID"
            placeholder="Enter value"
            position="left"
            size={34}
            summaryAggregationMode="none"
          />
          <Action
            id="b4cdd"
            icon="bold/interface-arrows-button-up-double"
            label="Move Up"
          >
            <Event
              id="ed1999f4"
              event="clickAction"
              method="run"
              params={{
                map: {
                  src: "const id = currentRow.ItemID;\nconst arr = [...editGroup.value.Items].sort((a, b) => a.SortOrder - b.SortOrder);\nconst idx = arr.findIndex(x => x.ItemID === id);\n\nif (idx <= 0) return;\n\n// Swap positions\n[arr[idx], arr[idx - 1]] = [arr[idx - 1], arr[idx]];\n\n// Normalize SortOrder to 0-based contiguous\narr.forEach((item, i) => item.SortOrder = i);\n\nconst g = editGroup.value ?? {};\ng.Items = arr;\ng.IsEdited = true;\neditGroup.setValue(g);\n",
                },
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </Action>
          <Action
            id="88751"
            icon="bold/interface-arrows-button-down-double"
            label="Move Down"
          >
            <Event
              id="3eb52eb7"
              event="clickAction"
              method="run"
              params={{
                map: {
                  src: "const id = currentRow.ItemID;\nconst arr = [...editGroup.value.Items].sort((a, b) => a.SortOrder - b.SortOrder);\nconst idx = arr.findIndex(x => x.ItemID === id);\n\nif (idx === -1 || idx >= arr.length - 1) return;\n\n// Swap positions\n[arr[idx], arr[idx + 1]] = [arr[idx + 1], arr[idx]];\n\n// Normalize SortOrder to 0-based contiguous\narr.forEach((item, i) => item.SortOrder = i);\n\nconst g = editGroup.value ?? {};\ng.Items = arr;\ng.IsEdited = true;\neditGroup.setValue(g);\n",
                },
              }}
              pluginId=""
              type="script"
              waitMs="0"
              waitType="debounce"
            />
          </Action>
        </Table>
      </View>
    </Container>
    <Spacer id="spacer14" />
    <Container
      id="containerRelatedIProducts3"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden=""
      hoistFetching={true}
      margin="0"
      padding="0"
      showBody={true}
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle49"
          value="#### Feature(s) that Overrides Service Requirements"
          verticalAlign="center"
        />
        <Select
          id="selectGroupOverrideFeature"
          data="{{ query_features.data }}"
          emptyMessage="No options"
          hideLabel={true}
          label="Required Override Feature"
          labelPosition="top"
          labels="{{ item.FeatureName }}"
          overlayMaxHeight={375}
          placeholder="Select an option"
          showClear={true}
          showSelectionIndicator={true}
          values="{{ item.FeatureID }}"
        />
        <Button
          id="button33"
          disabled="{{ selectGroupOverrideFeature.value == null }}"
          style={{ ordered: [] }}
          styleVariant="outline"
          text="Add"
        >
          <Event
            id="fe171a9d"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: 'if (editGroup.value != null && editGroup.value.Features != null && editGroup.value.Features.some(e => e.FeatureID == selectGroupOverrideFeature.value)) {\n  utils.showNotification({title: "Feature Add", description:  selectGroupOverrideFeature.selectedLabel + " feature is already in the Group Features list.", notificationType: "info"});\n} else {\n  //if (editGroup.value != null && editGroup.value.Features != null) {\n    const g = editGroup.value ?? {};\n    if ( g.Features != null ) {\n      g.Features.push(selectGroupOverrideFeature.selectedItem);\n    } else {\n      g.Features = [selectGroupOverrideFeature.selectedItem];\n    }\n    g.IsEdited = true;\n    editGroup.setValue(g);\n    selectGroupOverrideFeature.clearValue();\n  //}\n/*  const param = {\n    groupID: editGroup.value.GroupID,\n    featuresList: JSON.stringify([{featureId: selectGroupOverrideFeature.value}])\n  }\n  console.log(param);\n  query_group_features_add.trigger({\n    additionalScope: param,\n    onSuccess: function(data) {\n      query_group_features.trigger();\n      selectGroupOverrideFeature.clearValue();\n    },\n    onFailure: function(error) {\n      utils.showNotification({title: "Feature Add", description: "Feature failed to add", notificationType: "error", duration: 10});\n    }\n  });\n*/\n}',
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
      <View id="dd089" viewKey="View 1">
        <Table
          id="table23"
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ editGroup.value != null ? editGroup.value.Features : [] }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          overflowType="pagination"
          primaryKeyColumnId="93c07"
          rowHeight="small"
          rowSelection="none"
          showBorder={true}
          showHeader={true}
          templatePageSize="10"
          toolbarPosition="bottom"
        >
          <Column
            id="93c07"
            alignment="right"
            editable={false}
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="FeatureID"
            label="Feature id"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="3bcd1"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            key="FeatureName"
            label="Feature"
            placeholder="Enter value"
            position="center"
            size={528.84375}
            summaryAggregationMode="none"
          />
          <Column
            id="ab72b"
            alignment="center"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            placeholder="Enter value"
            position="right"
            referenceId="remove"
            size={97.15625}
            valueOverride="remove"
          >
            <Event
              id="ee048d37"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "if (editGroup.value != null && editGroup.value.Features != null) {\n  const g = editGroup.value;\n  g.Features = g.Features.filter(f => f.FeatureID != currentSourceRow.FeatureID);\n  g.IsEdited = true;\n  editGroup.setValue(g);  \n}",
                  },
                ],
              }}
              pluginId=""
              type="script"
              waitMs={0}
              waitType="debounce"
            />
          </Column>
        </Table>
      </View>
    </Container>
    <Spacer id="spacer15" />
  </Body>
  <Footer>
    <Button
      id="buttonSaveGroup"
      disabled={'{{ isLoading.value || textGroupName.value.trim() == "" }}'}
      loaderPosition="left"
      loading="{{isLoading.value}}"
      text="Save"
    >
      <Event
        id="9491f420"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="saveGroup"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button28"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="c0d82376"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalGroupDetails"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="97f8953b"
    event="show"
    method="clearValue"
    params={{}}
    pluginId="selectGroupOverrideFeature"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>

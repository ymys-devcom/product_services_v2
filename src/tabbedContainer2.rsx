<Container
  id="tabbedContainer2"
  currentViewKey={
    '{{ segmentRequiresGroups.value == 0 /*["SubModels", "Accessories", "Pellets"].includes(segmentServiceType.value)*/ ? self.viewKeys[0] : self.viewKeys[1] }}'
  }
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hidden="{{ serviceID.value == null }}"
  overflowType="hidden"
  padding="12px"
  showBody={true}
  showHeader={true}
  style={{ ordered: [{ background: "canvas" }] }}
>
  <Header>
    <TextInput
      id="textSearchServicetem"
      hidden={'{{ tabs2.selectedItem.value != "Attached Items" }}'}
      label=""
      labelPosition="top"
      placeholder="Quick Search"
      showClear={true}
    />
    <Button
      id="button20"
      heightType="auto"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Add"
    >
      <Event
        id="8d69b24c"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: '//currentGroup.setValue(null);\n//modalRelatedItems.show();\nswitch (tabs2.selectedItem.value) {\n  case "Attached Items":\n    currentItem.setValue(null);\n    isServiceItemAdding.setValue(true);\n    isGroupItemAdding.setValue(false);\n    isRelatedItemAdding.setValue(false);\n    modalAddItem.show();\n    return;\n  case "Related Items":\n    editGroup.setValue(null);\n    currentGroupID.setValue(null);\n    currentServiceGroup.setValue(null);\n    modalRelatedItems.show();\n    return;\n  case "Details & Customer Input":\n    currentQuestion.setValue(null);\n    query_question_answers.trigger();\n    modalQuestion.show();\n    return;    \n} ',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Tabs
      id="tabs2"
      heightType="fixed"
      itemMode="static"
      navigateContainer={true}
      style={{
        ordered: [
          { selectedText: "primary" },
          { unselectedText: "rgba(10, 14, 20, 1)" },
        ],
      }}
      targetContainerId="tabbedContainer2"
      value="{{ self.values[0] }}"
    >
      <Option id="88981" value="Tab 1" />
      <Option id="04299" value="Tab 2" />
      <Option id="5bd74" value="Tab 3" />
    </Tabs>
  </Header>
  <View
    id="694b4"
    hidden={
      '{{ segmentRequiresGroups.value == 1 /*!["SubModels", "Accessories", "Pellets"].includes(segmentServiceType.value) */ }}'
    }
    icon={
      '{{ query_additional_items.data == null || query_additional_items.data.ItemID.length == 0 ? "/icon:bold/interface-geometric-circle-alternate" : "/icon:bold/interface-geometric-circle" }}'
    }
    iconPosition="left"
    label={
      'Products Attached to Service {{ query_additional_items.data == null || query_additional_items.data.ItemID.length == 0 ? "" : " (" + query_additional_items.data.ItemID.length + ")"}}'
    }
    viewKey="Attached Items"
  >
    <Table
      id="table14"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_additional_items.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "" }}
      defaultSort={[{ object: { columnId: "042b2", direction: "asc" } }]}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      margin="0"
      overflowType="pagination"
      primaryKeyColumnId="042b2"
      rowBackgroundColor={
        '{{ currentRow.Discontinued == 1 ? "#00000004" : "" }}'
      }
      rowHeight="small"
      rowSelection="none"
      searchTerm="{{ textSearchServicetem.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      style={{}}
      templatePageSize="20"
      toolbarPosition="bottom"
    >
      <Column
        id="22ac1"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ItemID"
        label="Item id"
        placeholder="Enter value"
        position="center"
        size={100}
      />
      <Column
        id="cb921"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="ItemTable"
        label="Item table"
        placeholder="Select option"
        position="center"
        size={100}
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="3c91d"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="FakeID"
        label="Fake id"
        placeholder="Enter value"
        position="center"
        size={100}
      />
      <Column
        id="042b2"
        alignment="left"
        editable="false"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="ProductSKU"
        label="PY Number"
        placeholder="Enter value"
        position="center"
        size={151}
        statusIndicatorOptions={{
          manualData: [
            {
              ordered: [
                { showWhen: "{{ currentRow.Discontinued == 1 }}" },
                { label: "" },
                { icon: "bold/interface-edit-view-off" },
                { tooltip: "Discontinued" },
              ],
            },
          ],
        }}
        summaryAggregationMode="none"
      >
        <Event
          id="d461e0d4"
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
        id="c4fc2"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="ProductName"
        label="Product name"
        placeholder="Enter value"
        position="center"
        size={522}
        summaryAggregationMode="none"
      />
      <Column
        id="03017"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="currency"
        formatOptions={{
          currency: "USD",
          currencySign: "standard",
          notation: "standard",
          showSeparators: true,
          currencyDisplay: "symbol",
        }}
        groupAggregationMode="sum"
        key="Price"
        label="Price"
        placeholder="Enter value"
        position="center"
        size={122}
        summaryAggregationMode="none"
      />
      <Column
        id="44407"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="Discontinued"
        label="Discontinued"
        placeholder="Enter value"
        position="center"
        size={100}
      />
      <Column
        id="b49b5"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="sum"
        key="IsMandatory"
        optionList={{
          manualData: [
            {
              ordered: [
                { value: "required" },
                { color: "{{ theme.primary }}" },
              ],
            },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride={'{{ item ? "required" : "" }}'}
      />
      <Column
        id="8be29"
        alignment="center"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="edit"
        size={97.84375}
        valueOverride="edit"
      >
        <Event
          id="43471a54"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: "currentItem.setValue(currentSourceRow);\nisServiceItemAdding.setValue(true);\nmodalAddItem.show();",
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="d48a0"
        alignment="right"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="remove"
        size={62.15625}
        valueOverride="remove"
      >
        <Event
          id="19a73701"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'query_attached_product_delete.trigger({\n  additionalScope: {\n    serviceID: serviceID.value,\n    itemID: currentSourceRow.ItemID,\n    itemTable: currentSourceRow.ItemTable\n  },\n  onSuccess: function (data) {\n    query_additional_items.trigger();\n  },\n  onFailure: function (error) {\n    console.log(error);\n    //success = false;\n    utils.showNotification({title: "Item Delete", description: "Item " + currentRow.ProductSKU + " has failed to delete.", notificationType: "error", duration: 10 });\n  }\n});\n',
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
  <View
    id="48305"
    hidden="{{ segmentRequiresGroups.value == 0 }}"
    icon={
      '{{  query_service_groups.data == null || query_service_groups.data.GroupID.length == 0  ? "/icon:bold/interface-geometric-circle-alternate" :  "/icon:bold/interface-geometric-circle" }}'
    }
    iconPosition="left"
    label={
      'Product Groups Attached to Service {{ query_service_groups.data == null || query_service_groups.data.GroupID.length == 0 ? "" : "(" + query_service_groups.data.GroupID.length + ")"}}'
    }
    viewKey="Related Items"
  >
    <Table
      id="table19"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_service_groups.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "" }}
      defaultSort={[{ object: { columnId: "c2cd8", direction: "asc" } }]}
      dynamicColumnProperties={{ formatByIndex: "auto" }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      groupedColumnConfig={{ expandByDefault: true }}
      heightType="auto"
      margin="0"
      overflowType="pagination"
      primaryKeyColumnId="95095"
      rowBackgroundColor=""
      rowHeight="small"
      rowSelection="none"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="20"
      toolbarPosition="bottom"
    >
      <Column
        id="95095"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="GroupID"
        label="Group id"
        placeholder="Enter value"
        position="center"
        size={68.734375}
      />
      <Column
        id="c2cd8"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="false"
        key="SortOrder"
        label="Sort Order"
        placeholder="Enter value"
        position="center"
        referenceId="sortOrder"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="cc706"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="GroupName"
        label="Group Name"
        placeholder="Enter value"
        position="center"
        size={229.640625}
        summaryAggregationMode="none"
      />
      <Column
        id="f5780"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ItemsCount"
        label="Items"
        placeholder="Enter value"
        position="center"
        size={113.375}
        summaryAggregationMode="none"
      />
      <Column
        id="8bc9a"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="CategoryID"
        label="Category id"
        placeholder="Enter value"
        position="center"
        size={86.328125}
        summaryAggregationMode="none"
      />
      <Column
        id="1e90b"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="InternalGroupName"
        label="Internal Group Name"
        placeholder="Enter value"
        position="center"
        size={193}
        summaryAggregationMode="none"
      />
      <Column
        id="41429"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="false"
        key="CategoryName"
        label="Category"
        placeholder="Enter value"
        position="center"
        size={172.015625}
        summaryAggregationMode="none"
      />
      <Column
        id="8f9c2"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="sum"
        key="IsRequired"
        optionList={{
          manualData: [
            {
              ordered: [
                { value: "required" },
                { color: "{{ theme.primary }}" },
              ],
            },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride={'{{ item ? "required" : "" }}'}
      />
      <Column
        id="8be29"
        alignment="center"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="edit"
        size={69.84375}
        valueOverride="edit"
      >
        <Event
          id="819f7754"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: "currentServiceGroup.setValue(currentSourceRow);\ncurrentGroupID.setValue(currentSourceRow.GroupID);\nmodalRelatedItems.show();",
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="d48a0"
        alignment="right"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="remove"
        size={75.15625}
        valueOverride="remove"
      >
        <Event
          id="8194cbd1"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: "query_service_group_delete.trigger({\n  additionalScope: {\n    serviceGroupID: currentRow.GroupID, \n    serviceGroupName: currentRow.GroupName\n  },\n  onSuccess: function (data) {\n    query_service_groups.trigger();\n  }\n});",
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
  <View
    id="417bc"
    icon={
      '{{ query_questions.data == null || query_questions.data.Id.length == 0 ? "/icon:bold/interface-geometric-circle-alternate" : "/icon:bold/interface-geometric-circle"  }}'
    }
    iconPosition="left"
    label={
      'Details & Customer Input  {{ query_questions.data == null || query_questions.data.Id.length == 0 ? "" : " (" + query_questions.data.Id.length + ")"}}'
    }
    viewKey="Details & Customer Input"
  >
    <Table
      id="table17"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_questions.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      defaultSort={[{ object: { columnId: "529d7", direction: "asc" } }]}
      emptyMessage="No rows found"
      enableSaveActions={true}
      heightType="auto"
      margin="0"
      primaryKeyColumnId="7d294"
      rowBackgroundColor=""
      rowHeight="small"
      rowSelection="none"
      showBorder={true}
      showHeader={true}
      toolbarPosition="bottom"
    >
      <Column
        id="7d294"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="Id"
        label="ID"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="04874"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ServiceId"
        label="Service ID"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="529d7"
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
        id="e1f63"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="Question"
        label="Question"
        placeholder="Enter value"
        position="center"
        size={291}
        summaryAggregationMode="none"
        valueOverride={
          '{{ item }}{{ currentSourceRow.RangeCount > 0 && currentSourceRow.UOM != null && currentSourceRow.UOM != "" ? " (" + currentSourceRow.UOM + ")" : "" }}'
        }
      />
      <Column
        id="38326"
        alignment="left"
        cellTooltipMode="overflow"
        format="multilineString"
        groupAggregationMode="none"
        hidden="true"
        key="Description"
        label="Description"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="f07d8"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="UOM"
        label="Uom"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="c5f7b"
        alignment="center"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        label="Type"
        optionList={{
          manualData: [
            { ordered: [{ value: "Custom" }] },
            { ordered: [{ value: "Range" }] },
            { ordered: [{ value: "List" }] },
          ],
        }}
        placeholder="Select option"
        position="center"
        referenceId="type"
        size={255}
        summaryAggregationMode="none"
        valueOverride={
          '{{currentSourceRow.ListCount > 0 ? "List" : (currentSourceRow.RangeCount > 0 ? "Range" : "Custom")}}'
        }
      />
      <Column
        id="c5af0"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="sum"
        key="IsRequired"
        optionList={{
          manualData: [
            {
              ordered: [
                { value: "required" },
                { color: "{{ theme.primary }}" },
              ],
            },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={115}
        summaryAggregationMode="none"
        valueOverride={'{{ item ? "required" : "" }}'}
      />
      <Column
        id="93fa4"
        alignment="center"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="edit"
        size={78}
        summaryAggregationMode="none"
        valueOverride="edit"
      >
        <Event
          id="0678d693"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: "currentQuestion.setValue(currentSourceRow);\nquery_question_answers.trigger();\nmodalQuestion.show();",
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="a64ca"
        alignment="right"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="remove"
        size={87}
        summaryAggregationMode="none"
        textColor="{{ theme.primary }}"
        valueOverride="remove"
      >
        <Event
          id="d9f12e54"
          event="clickCell"
          method="run"
          params={{
            ordered: [
              {
                src: 'query_question_delete.trigger({\n  additionalScope: {\n    questionID: currentSourceRow.Id,\n    question: currentSourceRow.Question\n  },\n  onSuccess: function (data) {\n    query_questions.trigger();\n  },\n  onFailure: function (error) {\n    console.log(error);\n    //success = false;\n    utils.showNotification({title: "Question Delete", description: "Question " + currentRow.Question + " has failed to delete.", notificationType: "error", duration: 10 });\n  }\n});\n',
              },
            ],
          }}
          pluginId=""
          type="script"
          waitMs={0}
          waitType="debounce"
        />
      </Column>
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="3c"
        icon="bold/interface-download-button-2"
        label="Download"
        type="custom"
      >
        <Event
          id="3e6a5950"
          event="clickToolbar"
          method="exportData"
          pluginId="table17"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="04684404"
          event="clickToolbar"
          method="refresh"
          pluginId="table17"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
    </Table>
  </View>
</Container>

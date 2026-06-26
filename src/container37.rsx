<Container
  id="container37"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hidden={'{{segmentRelatedTypeCategoryGroup.value== "category" }}'}
  padding="12px"
  showBody={true}
  showHeader={true}
  style={{ ordered: [{ background: "canvas" }] }}
>
  <Header>
    <Text
      id="containerTitle51"
      value="#### Group Items"
      verticalAlign="center"
    />
    <TextInput
      id="textSearchGroupItem"
      label=""
      labelPosition="top"
      margin="0"
      placeholder="Quick Search"
    />
    <Button
      id="button37"
      disabled="{{ selectItemsGroup.value == null }}"
      horizontalAlign="center"
      style={{
        ordered: [
          { background: "rgba(204, 0, 0, 0)" },
          { label: "primary" },
          { activeBackground: "rgba(204, 0, 0, 0.1)" },
          { hoverBackground: "rgba(204, 0, 0, 0.05)" },
        ],
      }}
      text="Edit"
    >
      <Event
        id="3f53e936"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'var group = selectItemsGroup.selectedItem;\ngroup.Items = formatDataAsArray(query_group_items.data);\neditGroup.setValue(group);\nquery_group_features.trigger({ \n  additionalScope: {editGroupID: group.GroupID }\n});\n//currentGroupID.setValue(selectItemsGroup.value);\nisCategoryGroupAdding.setValue(segmentRelatedTypeCategoryGroup.value == "category");\nmodalGroupDetails.show();',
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
  <View id="fa692" viewKey="View 1">
    <Container
      id="containerGroupCategory"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="true"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle52"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="fa692" viewKey="View 1">
        <Text
          id="text28"
          heightType="fixed"
          value="**Category**"
          verticalAlign="center"
        />
        <Select
          id="select3"
          allowCustomValue={true}
          disabled="true"
          emptyMessage="No options"
          hideLabel={true}
          itemMode="static"
          label="Category"
          overlayMaxHeight={375}
          showSelectionIndicator={true}
          style={{ ordered: [{ caption: "rgba(10, 14, 20, 1)" }] }}
          value="Category"
        />
      </View>
    </Container>
    <Table
      id="tableGroupItems"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_group_items.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
      defaultSort={[{ object: { columnId: "bd9e4", direction: "asc" } }]}
      emptyMessage="No rows found"
      enableSaveActions={true}
      groupByColumns={{}}
      heightType="auto"
      margin="0"
      overflowType="pagination"
      primaryKeyColumnId="97f17"
      rowHeight="small"
      rowSelection="none"
      searchTerm="{{ textSearchGroupItem.value }}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      templatePageSize="10"
      toolbarPosition="bottom"
    >
      <Column
        id="bd9e4"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="SortOrder"
        label="Sort Order"
        placeholder="Enter value"
        position="center"
        referenceId="sortOrder"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="97f17"
        alignment="left"
        editable="false"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="ProductSKU"
        label="PY #"
        placeholder="Enter value"
        position="center"
        size={271}
        summaryAggregationMode="none"
      >
        <Event
          id="641d5812"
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
        id="fb9cc"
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
    </Table>
  </View>
</Container>

<Container
  id="container42"
  _direction="vertical"
  _gap="8px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hoistFetching={true}
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
>
  <Header>
    <Text
      id="containerTitle61"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="f08b7" viewKey="View 1">
    <Container
      id="group1"
      _direction="vertical"
      _flexWrap={true}
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ map: { background: "rgba(255, 255, 255, 0)" } }}
    >
      <View id="00030" viewKey="View 1">
        <Link id="link13" text="Download a Template">
          <Event
            id="7f09ccd9"
            event="click"
            method="openUrl"
            params={{
              ordered: [
                {
                  url: "https://d1d7tvakwkepd8.cloudfront.net/items_bulk_add.csv",
                },
              ],
            }}
            pluginId=""
            type="util"
            waitMs="0"
            waitType="debounce"
          />
        </Link>
        <FileDropzone
          id="fileBulkAddGroups"
          _isUpgraded={true}
          accept={'["csv"]'}
          appendNewSelection={true}
          iconBefore="bold/programming-browser-search"
          label=""
          labelPosition="top"
          maxCount="1"
          maxSize="250mb"
          parseFiles={true}
          placeholder="Select or drag and drop"
        >
          <Event
            id="de37e59e"
            event="change"
            method="setHidden"
            params={{ ordered: [] }}
            pluginId="textItemsNotAdded"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </FileDropzone>
      </View>
    </Container>
    <Table
      id="selectedGroupsList"
      alwaysShowRowSelectionCheckboxes={true}
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_service_groups_lookup.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "" }}
      emptyMessage="No rows found"
      enableSaveActions={true}
      primaryKeyColumnId="bcce0"
      rowHeight="small"
      rowSelection="multiple"
      searchTerm="{{ groupFilter.value }}"
      showBorder={true}
      toolbarPosition="bottom"
    >
      <Column
        id="bcce0"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="GroupID"
        label="Group id"
        placeholder="Enter value"
        position="center"
        size={47}
        summaryAggregationMode="none"
      />
      <Column
        id="c93cf"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="ServiceGroup"
        label="Service group"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="5a892"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="InternalGroupName"
        label="Internal group name"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride="{{ item ?? currentSourceRow.ServiceGroup }}"
      />
      <Column
        id="30507"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ItemsCount"
        label="Items count"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="f64d0"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="CategoryCount"
        label="Category count"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="21fe0"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="AssociatedServices"
        label="Associated services"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
    </Table>
    <TextInput
      id="groupFilter"
      label={
        'Select Groups {{ selectedGroupsList.selectedDataIndexes == undefined || selectedGroupsList.selectedDataIndexes.length == 0 ? "" : "(" + selectedGroupsList.selectedDataIndexes.length + ")" }}'
      }
      labelPosition="top"
      placeholder="Group lookup"
    />
    <Text
      id="text40"
      horizontalAlign="center"
      value="**Or**"
      verticalAlign="center"
    />
    <TextArea
      id="textAreaPYBulkGroups"
      autoResize={true}
      disabled="{{ fileBulkAddGroups.value.length > 0 }}"
      label={
        'Enter PY Numbers ({{ textAreaPYBulkGroups.value.trim() == "" ? 0 : textAreaPYBulkGroups.value.split(/[\\n,;:|\\s]+/).length }})'
      }
      labelPosition="top"
      maxLines="20"
      minLines={2}
      placeholder="Enter value"
      value={
        '{{ fileBulkAddGroups.value.length > 0 ? fileBulkAddGroups.parsedValue[0].map(i => i.py_number).join("\\n") : ""}}'
      }
    />
    <Text
      id="textItemsNotAddedGroups"
      hidden="true"
      style={{ ordered: [{ color: "danger" }] }}
      verticalAlign="center"
    />
  </View>
</Container>

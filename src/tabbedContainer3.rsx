<Container
  id="tabbedContainer3"
  _direction="vertical"
  _gap="0px"
  _type="stack"
  currentViewKey="{{ self.viewKeys[0] }}"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  padding="12px"
  showBody={true}
  showHeader={true}
>
  <Header>
    <Container
      id="group2"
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
        <Tabs
          id="tabsServieOrGroup"
          heightType="fixed"
          itemMode="static"
          navigateContainer={true}
          targetContainerId="tabbedContainer3"
          value="{{ self.values[0] }}"
        >
          <Option id="00030" value="Tab 1" />
          <Option id="00031" value="Tab 2" />
          <Option id="00032" value="Tab 3" />
        </Tabs>
        <Button
          id="button44"
          hidden={'{{ tabsServieOrGroup.value == "Services" }}'}
          style={{}}
          styleVariant="outline"
          text="Bulk Add to Groups..."
        >
          <Event
            id="988415d8"
            event="click"
            method="show"
            params={{}}
            pluginId="modalBulkAddGroups"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Button id="button43" style={{}} text="Add">
          <Event
            id="2cf97d8d"
            enabled={'{{ tabsServieOrGroup.value == "Services" }}'}
            event="click"
            method="openPage"
            params={{
              options: {
                passDataWith: "urlParams",
                queryParams: [{ key: "serviceID", value: "null" }],
              },
              pageName: "serviceDetails",
            }}
            pluginId=""
            type="util"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="423a0cc3"
            enabled={'{{ tabsServieOrGroup.value == "Product Groups" }}'}
            event="click"
            method="run"
            params={{
              map: {
                src: "isCategoryGroupAdding.setValue(false);\neditGroup.setValue(null);\n//currentGroupID.setValue(null);\nmodalGroupDetails.show();",
              },
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
  </Header>
  <View id="00030" viewKey="Services">
    <TextInput
      id="quickSearch"
      _defaultValue=""
      _disclosedFields={{ array: ["iconBefore"] }}
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      marginType="normal"
      placeholder="Search"
      style={{ map: { background: "canvas" } }}
    />
    <Table
      id="queueTable"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_services.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "" }}
      defaultSort={[
        { object: { columnId: "dc561", direction: "desc" } },
        { object: { columnId: "9a7b0", direction: "asc" } },
      ]}
      dynamicColumnProperties={{ formatByIndex: "auto" }}
      groupByColumns={{}}
      heightType="auto"
      overflowType="pagination"
      primaryKeyColumnId="e7f74"
      rowHeight="large"
      searchMode="caseInsensitive"
      searchTerm="{{quickSearch.value}}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      style={{ border: "rgb(204, 204, 204)", borderRadius: "8px" }}
      templatePageSize="10"
    >
      <Column
        id="e7f74"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="ServiceID"
        label="#"
        placeholder="Enter value"
        position="center"
        size={47}
        summaryAggregationMode="none"
      />
      <Column
        id="45989"
        alignment="left"
        format="image"
        formatOptions={{
          showUnderline: "hover",
          underlineStyle: "solid",
          widthType: "fit",
        }}
        groupAggregationMode="none"
        key="SmallImage"
        label="Icon"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride={
          '{{ item == null || item == "" ? "https://pyramydair.com/images/acc/soon.png" :  ((urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? (currentSourceRow.BrandCode == 2 ? "https://uatcdn.airgundepot.com/ay/airgundepot/" : "https://uat.pyrworkshop.com/images/services/") : (currentSourceRow.BrandCode == 2 ? "https://cdn.airgundepot.com/ay/airgundepot/" : "https://pyramydair.com/images/services/")) + item) }}'
        }
      >
        <Event
          id="f1707156"
          enabled="false"
          event="clickCell"
          method="openApp"
          params={{
            ordered: [
              { uuid: "1cd179c6-2f1f-11f0-b202-97e9cf9f4ff9" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
                        {
                          ordered: [
                            { key: "serviceID" },
                            { value: "{{ currentSourceRow.ServiceID }}" },
                          ],
                        },
                      ],
                    },
                  ],
                },
              },
            ],
          }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
        <Event
          id="8c056c72"
          event="clickCell"
          method="openUrl"
          params={{ ordered: [{ url: "{{ item }}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="9a7b0"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="Name"
        label="Name"
        placeholder="Enter value"
        position="center"
        size={298.703125}
        summaryAggregationMode="none"
      >
        <Event
          id="9fdc0945"
          event="clickCell"
          method="openPage"
          params={{
            options: {
              passDataWith: "urlParams",
              queryParams: [
                { key: "serviceID", value: "{{ currentRow.ServiceID }}" },
              ],
              globalVariable: "serviceID",
              setInOrSetValue: "Set value",
              globalVariableValue: "{{ currentRow.ServiceID }}",
            },
            pageName: "serviceDetails",
          }}
          pluginId=""
          type="util"
          waitMs={0}
          waitType="debounce"
        />
      </Column>
      <Column
        id="f87a0"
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
        id="45907"
        alignment="left"
        editableOptions={{ allowCustomValue: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="ApplicableProducts"
        label="Applicable Products"
        optionList={{
          manualData: [
            {
              ordered: [
                { value: "All" },
                { label: "" },
                { color: "{{ theme.surfacePrimary }}" },
              ],
            },
            {
              ordered: [
                { value: "All SubModels" },
                { color: "rgba(41, 145, 255, 1)" },
              ],
            },
            {
              ordered: [
                { value: "Accessories" },
                { color: "rgba(255, 232, 200, 1)" },
              ],
            },
            {
              ordered: [
                { value: "SubModels" },
                { color: "rgba(212, 233, 255, 1)" },
              ],
            },
            {
              ordered: [
                { value: "All Accessories" },
                { color: "rgba(255, 196, 114, 1)" },
              ],
            },
            {
              ordered: [
                { value: "Pellets" },
                { color: "rgba(127, 127, 127, 1)" },
              ],
            },
          ],
          mode: "manual",
        }}
        placeholder="Select option"
        position="center"
        size={160.78125}
        summaryAggregationMode="none"
        valueOverride={'{{ item == null || item == "" ? "All" : item }}'}
      />
      <Column
        id="f7ae5"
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
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="a055d"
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
        key="Cost"
        label="Cost"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="92229"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ForAllStates"
        label="For all states"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="a4fd5"
        alignment="left"
        format="link"
        formatOptions={{ showUnderline: "hover" }}
        groupAggregationMode="none"
        hidden="true"
        key="LargeImage"
        label="Large image"
        position="center"
        size={100}
        summaryAggregationMode="none"
      >
        <Event
          id="37fb9292"
          event="clickCell"
          method="openUrl"
          params={{ ordered: [{ url: "{{ item }}" }] }}
          pluginId=""
          type="util"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="310b8"
        alignment="left"
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        hidden="true"
        key="LastChangeUser"
        label="Last change user"
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride="{{ _.startCase(item) }}"
      />
      <Column
        id="8bffe"
        alignment="left"
        format="datetime"
        groupAggregationMode="none"
        hidden="true"
        key="LastChangeDate"
        label="Last change date"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="da9f4"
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
        key="DiscountPrice"
        label="Discount Price"
        placeholder="Enter value"
        position="center"
        size={124}
        summaryAggregationMode="none"
      />
      <Column
        id="06972"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="RelatedProductsImperative"
        label="Related products imperative"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="695ec"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="isCouponAllowed"
        label="Is coupon allowed"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="03d0d"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ServicePlan"
        label="Service plan"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="1bc70"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="IsCommentAllowed"
        label="Is comment allowed"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="07ed8"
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
        id="ffcd1"
        alignment="left"
        editableOptions={{ showStepper: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="sum"
        key="BrandCode"
        label="Brand Code"
        optionList={{
          manualData: [
            { ordered: [{ value: "PYR" }, { color: "#363636" }] },
            { ordered: [{ value: "AGD" }, { color: "{{ theme.primary }}" }] },
            { ordered: [{ value: "AV" }, { color: "#006a51" }] },
          ],
        }}
        placeholder="Select option"
        position="center"
        size={100}
        summaryAggregationMode="none"
        valueOverride={'{{item == 0 ? "PYR" : (item == 1 ? "AV" : "AGD")}}'}
      />
      <Column
        id="8e4c4"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        key="Reference"
        label="SAGE Code"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="e8d60"
        alignment="left"
        format="string"
        groupAggregationMode="none"
        hidden="true"
        key="ServiceConfirmationDocument"
        label="Service confirmation document"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="bdab4"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ServiceHandlingTime"
        label="Service handling time"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="63bbb"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="IsGroundOnly"
        label="Is ground only"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="9c06f"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="IsExpertSetup"
        label="Is expert setup"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="36d43"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        hidden="true"
        key="ServiceTypeId"
        label="Service type ID"
        placeholder="Enter value"
        position="center"
        size={100}
        summaryAggregationMode="none"
      />
      <Column
        id="07cec"
        alignment="left"
        format="string"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="none"
        key="Type"
        label="Type"
        placeholder="Enter value"
        position="center"
        referenceId="column25"
        size={100}
        summaryAggregationMode="none"
      />
      <ToolbarButton
        id="1a"
        icon="bold/interface-text-formatting-filter-2"
        label="Filter"
        type="filter"
      />
      <ToolbarButton
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="0c3ddad0"
          event="clickToolbar"
          method="refresh"
          pluginId="queueTable"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
    </Table>
  </View>
  <View id="00031" viewKey="Product Groups">
    <TextInput
      id="quickSearchGroups"
      _defaultValue=""
      _disclosedFields={{ array: ["iconBefore"] }}
      iconBefore="bold/interface-search"
      label=""
      labelPosition="top"
      marginType="normal"
      placeholder="Search"
      style={{ map: { background: "canvas" } }}
    />
    <Table
      id="groupsTable"
      cellSelection="none"
      clearChangesetOnSave={true}
      data="{{ query_service_groups_lookup.data }}"
      defaultSelectedRow={{ mode: "index", indexType: "display", index: "" }}
      defaultSort={[
        { object: { columnId: "dc561", direction: "desc" } },
        { object: { columnId: "9a7b0", direction: "asc" } },
        { object: { columnId: "1423a", direction: "asc" } },
      ]}
      dynamicColumnProperties={{ formatByIndex: "auto" }}
      groupByColumns={{}}
      heightType="auto"
      overflowType="pagination"
      primaryKeyColumnId="72377"
      rowHeight="medium"
      rowSelection="none"
      searchTerm="{{quickSearchGroups.value}}"
      showBorder={true}
      showFooter={true}
      showHeader={true}
      style={{ border: "rgb(204, 204, 204)", borderRadius: "8px" }}
      templatePageSize="10"
    >
      <Column
        id="72377"
        alignment="right"
        editable={false}
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="GroupID"
        label="#"
        placeholder="Enter value"
        position="center"
        size={58}
        summaryAggregationMode="none"
      />
      <Column
        id="1423a"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="ServiceGroup"
        label="Service Group"
        placeholder="Enter value"
        position="center"
        size={234}
        summaryAggregationMode="none"
      >
        <Event
          id="3b7603ed"
          event="clickCell"
          method="run"
          params={{
            map: {
              src: "var group = currentSourceRow;\nawait editGroup.setValue(group);\n//currentServiceGroup.setValue(currentSourceRow);\nawait currentGroupID.setValue(currentSourceRow.GroupID);\nawait query_group_items.trigger();\nquery_group_features.trigger({ \n  additionalScope: {editGroupID: group.GroupID }\n});\n//currentGroupID.setValue(selectItemsGroup.value);\nisCategoryGroupAdding.setValue(currentSourceRow.CategoryCount > 0);\nmodalGroupDetails.show();",
            },
          }}
          pluginId=""
          type="script"
          waitMs={0}
          waitType="debounce"
        />
      </Column>
      <Column
        id="77ff3"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="string"
        groupAggregationMode="none"
        key="InternalGroupName"
        label="Internal Name"
        placeholder="Enter value"
        position="center"
        size={224}
        summaryAggregationMode="none"
      />
      <Column
        id="cf696"
        alignment="center"
        editableOptions={{ showStepper: true }}
        format="tag"
        formatOptions={{ automaticColors: true }}
        groupAggregationMode="sum"
        key="CategoryCount"
        label="Type"
        optionList={{ mode: "manual", manualData: [] }}
        placeholder="Select option"
        position="center"
        size={123}
        summaryAggregationMode="none"
        valueOverride={'{{ item > 0 ? "Category" : "Items" }}'}
      />
      <Column
        id="c90d1"
        alignment="left"
        editableOptions={{ spellCheck: false }}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        key="AssociatedServices"
        label="Associated services"
        placeholder="Enter value"
        position="center"
        size={331}
        statusIndicatorOptions={{
          manualData: [
            {
              showWhen: "true",
              label: "",
              icon: "bold/interface-edit-write-1",
            },
          ],
        }}
        summaryAggregationMode="none"
        valueOverride={'{{ item ?? "..." }}'}
      >
        <Event
          id="f84a1e45"
          event="clickCell"
          method="run"
          params={{
            map: {
              src: "currentGroup.setValue(currentSourceRow);\ncurrentGroupID.setValue(currentSourceRow.GroupID);\nmodalGroupServices.show();",
            },
          }}
          pluginId=""
          type="script"
          waitMs="0"
          waitType="debounce"
        />
      </Column>
      <Column
        id="24f39"
        alignment="right"
        editableOptions={{ showStepper: true }}
        format="decimal"
        formatOptions={{ showSeparators: true, notation: "standard" }}
        groupAggregationMode="sum"
        key="ItemsCount"
        label="Items"
        placeholder="Enter value"
        position="center"
        size={64.515625}
        summaryAggregationMode="none"
      />
      <Column
        id="fcfbf"
        alignment="center"
        editableOptions={{ spellCheck: false }}
        format="link"
        formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
        groupAggregationMode="none"
        placeholder="Enter value"
        position="right"
        referenceId="remove"
        size={81}
        summaryAggregationMode="none"
        valueOverride="delete"
      >
        <Event
          id="83e0d697"
          event="clickCell"
          method="run"
          params={{
            map: {
              src: 'if (currentSourceRow.AssociatedServices) {\n  groupDeleteWarning.setValue("Please remove the group from associated service(s) before deleting");\n  currentGroupID.setValue(null);\n} else {\n  groupDeleteWarning.setValue("Would you like to delete the product group: " + currentRow.ServiceGroup);\n  currentGroupID.setValue(currentRow.GroupID);\n}\nmodalDeleteGroupConfirm.show();\n',
            },
          }}
          pluginId=""
          type="script"
          waitMs="0"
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
        id="4d"
        icon="bold/interface-arrows-round-left"
        label="Refresh"
        type="custom"
      >
        <Event
          id="0c3ddad0"
          event="clickToolbar"
          method="refresh"
          pluginId="groupsTable"
          type="widget"
          waitMs="0"
          waitType="debounce"
        />
      </ToolbarButton>
    </Table>
  </View>
</Container>

<ModalFrame
  id="modalRelatedItems"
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
      id="modalTitle1"
      value={
        '### {{ currentServiceGroup.value == null ? "Add" : "Edit" }} Product Group for {{ textServiceName.value.trim() == "" ? "New Service" : textServiceName.value}}'
      }
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton1"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="c9ed06d1"
        enabled="false"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalRelatedItems"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="5550c5d6"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (!buttonSaveRelatedItems.disabled && ( \n  currentServiceGroup.value == null || \n  currentServiceGroup.value.IsEdited ||\n  currentServiceGroup.value.IsRequired != isRequiredIServiceGroup.value || \n  currentServiceGroup.value.SortOrder != textServiceGroupSortOrder.value || \n  currentServiceGroup.value.GroupID != selectItemsGroup.value || \n  currentServiceGroup.value.CategoryID != selectCategory.value \n)) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    query_service_group_add_update.trigger({\n      onSuccess: function (data) {\n        query_service_groups.trigger();\n        query_service_groups_lookup.trigger();\n        modalRelatedItems.hide();\n      }\n    });\n  };\n  globalThis.onCancelFn = () => {\n    modalRelatedItems.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalRelatedItems.hide();\n}',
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
    <SegmentedControl
      id="segmentRelatedTypeCategoryGroup"
      data=""
      deprecatedLabels={[]}
      disabled="{{currentServiceGroup.value != null}}"
      disabledByIndex=""
      formDataKey=""
      iconByIndex=""
      iconPositionByIndex=""
      itemMode="static"
      label="Related Type"
      labels=""
      labelWidth="150"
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
      value={
        '{{ (currentServiceGroup.value != null && currentServiceGroup.value.CategoryID > 0) /*|| (currentServiceGroup.value == null && selectItemsGroup.selectedItem != null && selectItemsGroup.selectedItem.CategoryCount > 0)*/ ? "category" : "manual" }}'
      }
      values=""
    >
      <Option
        id="0c798"
        disabled={false}
        iconPosition="left"
        label="Manual List"
        value="manual"
      />
      <Option
        id="28aa9"
        disabled={false}
        iconPosition="left"
        label="Category"
        value="category"
      />
      <Event
        id="e4b9ece0"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="selectItemsGroup"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="4154a515"
        event="change"
        method="setValue"
        params={{ ordered: [{ value: "null" }] }}
        pluginId="currentGroupID"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </SegmentedControl>
    <Spacer id="spacer18" />
    <Container
      id="container36"
      _gap="0px"
      _justify="space-between"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <Header>
        <Text
          id="containerTitle50"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="dd089" viewKey="View 1">
        <Button
          id="button34"
          heightType="auto"
          hidden="{{currentServiceGroup.value != null}}"
          style={{
            ordered: [{ border: "surfacePrimary" }, { label: "primary" }],
          }}
          styleVariant="outline"
          text="Add New Group"
        >
          <Event
            id="4d8ccc9d"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: 'isCategoryGroupAdding.setValue(segmentRelatedTypeCategoryGroup.value == "category");\neditGroup.setValue(null);\n//currentGroupID.setValue(null);\nmodalGroupDetails.show();',
                },
              ],
            }}
            pluginId=""
            type="script"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Select
          id="selectItemsGroup"
          data="{{ query_service_groups_lookup.data }}"
          disabled="{{currentServiceGroup.value != null}}"
          emptyMessage="No options"
          fallbackTextByIndex=""
          hiddenByIndex={
            '{{ (segmentRelatedTypeCategoryGroup.value == "category" && (item.CategoryCount == 0 && item.ItemsCount > 0)) || (segmentRelatedTypeCategoryGroup.value == "manual" && (item.CategoryCount > 0 && item.ItemsCount == 0) )}}'
          }
          hideLabel={false}
          iconByIndex={
            '{{ item.CategoryCount > 0 ? "/icon:bold/interface-setting-menu-2" : "/icon:bold/interface-text-formatting-list-bullets" }}'
          }
          label="Group"
          labels={
            '{{ item.InternalGroupName != null && item.InternalGroupName.trim() != "" ? item.InternalGroupName : item.ServiceGroup }}'
          }
          labelWidth="150"
          labelWidthUnit="px"
          overlayMaxHeight={375}
          placeholder="Select a Group"
          required={true}
          showClear="{{ currentServiceGroup.value == null }}"
          showSelectionIndicator={true}
          value="{{ currentServiceGroup.value != null ? currentServiceGroup.value.GroupID : null }}"
          values="{{ item.GroupID }}"
        >
          <Event
            id="d3de31bf"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "{{ selectItemsGroup.value }}" }] }}
            pluginId="currentGroupID"
            type="state"
            waitMs="0"
            waitType="debounce"
          />
        </Select>
      </View>
    </Container>
    <Spacer id="spacer17" />
    <Include src="./container37.rsx" />
    <Select
      id="selectCategory"
      data="{{ query_service_categories.data }}"
      emptyMessage="No options"
      hidden={'{{ segmentRelatedTypeCategoryGroup.value != "category" }}'}
      label="Category"
      labels="{{ item.CategoryName }}"
      labelWidth="150"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select an option"
      required={'{{ segmentRelatedTypeCategoryGroup.value == "category" }}'}
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentServiceGroup.value != null ? currentServiceGroup.value.CategoryID : null}}"
      values="{{ item.CategoryID }}"
    />
    <Spacer id="spacer24" />
    <Container
      id="containerRelatedIProducts4"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden=""
      hoistFetching={true}
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      showHeader={true}
      style={{ ordered: [{ border: "surfacePrimary" }] }}
    >
      <Header>
        <Text
          id="containerTitle53"
          heightType="fixed"
          value="#### Associated Product List"
          verticalAlign="center"
        />
        <TextInput
          id="textSearchServiceGroupItem"
          label=""
          labelPosition="top"
          placeholder="Quick Search"
          showClear={true}
        />
        <Button
          id="button35"
          hidden=""
          style={{ ordered: [] }}
          styleVariant="outline"
          text="Add"
        >
          <Event
            id="07243c01"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: "currentItem.setValue(null);\nisServiceItemAdding.setValue(false);\nisGroupItemAdding.setValue(false);\nisRelatedItemAdding.setValue(true);\nmodalAddItem.show();",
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
          id="table24"
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ serviceGroupItems.value }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          defaultSort={[{ object: { columnId: "7dd92", direction: "asc" } }]}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          overflowType="pagination"
          primaryKeyColumnId="7dd92"
          rowHeight="small"
          rowSelection="none"
          searchTerm="{{ textSearchServiceGroupItem.value }}"
          showBorder={true}
          showFooter={true}
          showHeader={true}
          templatePageSize="10"
          toolbarPosition="bottom"
        >
          <Column
            id="7dd92"
            alignment="left"
            editable={false}
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            key="ProductSKU"
            label="PY #"
            placeholder="Enter value"
            position="center"
            size={391}
            summaryAggregationMode="none"
          >
            <Event
              id="8251daac"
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
            id="345b9"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="GroupID"
            label="Group id"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="6762f"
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
            referenceId="ItemID"
            size={100}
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
            summaryAggregationMode="none"
            valueOverride="remove"
          >
            <Event
              id="1f7b3b9e"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "if (serviceGroupItems.value != null && serviceGroupItems.value.length > 0) {\n  let s = serviceGroupItems.value;\n  s = s.filter(i => i.ProductSKU != currentSourceRow.ProductSKU);\n  serviceGroupItems.setValue(s);\n}\nconst sg = currentServiceGroup.value;\nsg.IsEdited = true;\ncurrentServiceGroup.setValue(sg);\n",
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
    <Spacer id="spacer19" />
    <Container
      id="container38"
      _gap="0px"
      _justify="space-between"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <Header>
        <Text
          id="containerTitle54"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="dd089" viewKey="View 1">
        <NumberInput
          id="textServiceGroupSortOrder"
          allowNull={true}
          currency="USD"
          inputValue={0}
          label="Sort Order"
          min="0"
          placeholder="Enter value"
          showSeparators={true}
          value="{{ currentServiceGroup.value != null ? currentServiceGroup.value.SortOrder : null }}"
        />
        <SegmentedControl
          id="isRequiredIServiceGroup"
          data=""
          deprecatedLabels={[]}
          disabled="false"
          disabledByIndex=""
          formDataKey=""
          iconByIndex=""
          iconPositionByIndex=""
          itemMode="static"
          label="Required Question"
          labels=""
          labelWidth="150"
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
          value="{{ currentServiceGroup.value != null ? currentServiceGroup.value.IsRequired : 0 }}"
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
      </View>
    </Container>
  </Body>
  <Footer>
    <Button
      id="buttonSaveRelatedItems"
      disabled={
        '{{ selectItemsGroup.value == null || (segmentRelatedTypeCategoryGroup.value == "category" && selectCategory.value == null) }}'
      }
      text="Save"
    >
      <Event
        id="681bc6e5"
        enabled=""
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "query_service_group_add_update.trigger({\n  onSuccess: function (data) {\n    query_service_groups.trigger();\n    query_service_groups_lookup.trigger();\n    modalRelatedItems.hide();\n  }\n});",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button23"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="7083673e"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalRelatedItems"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>

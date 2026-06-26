<ModalFrame
  id="modalGroupServices"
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
      id="modalTitle9"
      value="### Associated Services"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton10"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ map: { border: "transparent" } }}
      styleVariant="outline"
    >
      <Event
        id="f99c4a49"
        event="click"
        method="run"
        params={{
          map: {
            src: 'if (/*!buttonSaveGroup.disabled &&*/ currentGroup.value?.IsEdited == true) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    saveGroupServices.trigger();\n  };\n  globalThis.onCancelFn = () => {\n    modalGroupServices.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalGroupServices.hide();\n}',
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Container
      id="group4"
      _align="center"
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
        <Text
          id="containerTitle63"
          hidden=""
          value={'##### {{currentGroup.value?.ServiceGroup ?? ""}}'}
          verticalAlign="center"
        />
        <Text
          id="containerTitle64"
          hidden=""
          style={{
            fontSize: "h6Font",
            fontWeight: "h6Font",
            fontFamily: "h6Font",
            color: "surfaceSecondaryBorder",
          }}
          value="Group:"
          verticalAlign="center"
        />
      </View>
    </Container>
    <Container
      id="containerAssociatedService"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden=""
      hoistFetching={true}
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      showHeader={true}
      style={{}}
    >
      <Header>
        <Container
          id="group5"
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
            <Multiselect
              id="selectServices"
              captionByIndex=""
              colorByIndex=""
              data="{{ query_services.data }}"
              disabledByIndex=""
              emptyMessage="No options"
              fallbackTextByIndex=""
              hiddenByIndex=""
              hideLabel={true}
              iconByIndex=""
              imageByIndex=""
              label="Required Override Feature"
              labelPosition="top"
              labels="[{{ item.ServiceID }}] {{ item.Name }}"
              maxLines=""
              minLines=""
              overlayMaxHeight={375}
              overlayMinWidth=""
              placeholder="Select Service(s) to add"
              showClear={true}
              showSelectionIndicator={true}
              tooltipByIndex=""
              value=""
              values="{{ item.ServiceID }}"
              wrapTags={true}
            />
            <Button
              id="button49"
              disabled="{{ selectServices.selectedItems.length == 0 }}"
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
                      src: 'if (currentGroup.value != null && selectServices.selectedItems.length > 0) {\n  //let isEdited = false;\n  let services = currentGroup.value.AssociatedServicesList ?? [];\n  selectServices.selectedItems.forEach(s => {\n    if (currentGroup.value.AssociatedServicesList.some(e => e.ServiceID == s.ServiceID)) {\n      utils.showNotification({title: "Sevice Add", description:  s.Name + " service is already in the associated list.", notificationType: "info"});\n    } else {\n      services.push({\n        ServiceID: s.ServiceID,\n        ServiceName: s.Name,\n        IsRequired: 0//false\n      });\n      //isEdited = true;\n    }\n  });\n  //if (currentGroup.value != null && currentGroup.value.AssociatedServicesList != null) {\n    const g = currentGroup.value ?? {};\n    //if ( g.AssociatedServicesList != null ) {\n    //  g.AssociatedServicesList = g.AssociatedServicesList.concat(services);\n    //} else {\n      g.AssociatedServicesList = services;\n    //}\n    g.IsEdited = true;\n    currentGroup.setValue(g);\n    selectServices.clearValue();\n  //}\n}',
                    },
                  ],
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
      <View id="dd089" viewKey="View 1">
        <Table
          id="table26"
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ currentGroup.value?.AssociatedServicesList }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          overflowType="pagination"
          primaryKeyColumnId="f5b45"
          rowHeight="small"
          rowSelection="none"
          showBorder={true}
          showHeader={true}
          style={{ headerBackground: "canvas" }}
          templatePageSize="10"
          toolbarPosition="bottom"
        >
          <Column
            id="ab72b"
            alignment="center"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            placeholder="Enter value"
            position="right"
            referenceId="remove"
            size={94.15625}
            valueOverride="unassign"
          >
            <Event
              id="ee048d37"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "if (currentGroup.value != null && currentGroup.value.AssociatedServicesList != null) {\n  const g = currentGroup.value;\n  g.AssociatedServicesList = g.AssociatedServicesList.filter(s => s.ServiceID != currentSourceRow.ServiceID);\n  g.IsEdited = true;\n  currentGroup.setValue(g);  \n}",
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
            id="f5b45"
            alignment="right"
            editable={false}
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="ServiceID"
            label="ID"
            placeholder="Enter value"
            position="center"
            size={63}
            summaryAggregationMode="none"
          />
          <Column
            id="b3a0f"
            alignment="left"
            editableOptions={{ spellCheck: false }}
            format="string"
            groupAggregationMode="none"
            key="ServiceName"
            label="Service Name"
            placeholder="Enter value"
            position="center"
            size={100.265625}
            summaryAggregationMode="none"
          />
          <Column
            id="a6b03"
            alignment="left"
            editableOptions={{ showStepper: true }}
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="sum"
            hidden="true"
            key="IsRequired"
            placeholder="Select option"
            position="center"
            size={100}
            summaryAggregationMode="none"
            valueOverride={'{{ item == 1 ? "required" : "" }}'}
          />
        </Table>
      </View>
    </Container>
  </Body>
  <Footer>
    <Button
      id="buttonSaveServices"
      disabled="{{ isLoading.value || !(currentGroup.value?.IsEdited ?? false) }}"
      loaderPosition="left"
      loading="{{ isLoading.value}}"
      text="Save"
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
        pluginId="saveGroupServices"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button48"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="4b6d5a58"
        event="click"
        method="run"
        params={{
          map: {
            src: 'if (/*!buttonSaveGroup.disabled &&*/ currentGroup.value?.IsEdited == true) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    saveGroupServices.trigger();\n  };\n  globalThis.onCancelFn = () => {\n    modalGroupServices.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalGroupServices.hide();\n}',
          },
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>

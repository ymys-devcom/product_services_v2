<ModalFrame
  id="modalQuestion"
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
      id="modalTitle2"
      value={
        '### {{ currentQuestion.value == null ? "New Service Question" : "Edit Question" }}'
      }
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton3"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="84a846a1"
        enabled="false"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalQuestion"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="24be0f04"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (!buttonSaveQuestion.disabled && ( \n  currentQuestion.value == null || \n  currentQuestion.value.IsEdited ||\n  currentQuestion.value.Question != textQuestionTtile.value ||\n  currentQuestion.value.Description != textHTMLQuestionHelpText.value ||\n  currentQuestion.value.IsRequired != isRequiredQuestion.value || \n  currentQuestion.value.SortOrder != textQuestionSortOrder.value\n)) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    saveQuestion.trigger();\n  };\n  globalThis.onCancelFn = () => {\n    modalQuestion.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalQuestion.hide();\n}',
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
    <Container
      id="container39"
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
          id="containerTitle56"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="dd089" viewKey="View 1">
        <TextInput
          id="textQuestionTtile"
          label="Question"
          labelWidth="150"
          labelWidthUnit="px"
          placeholder="Enter value"
          required={true}
          value="{{ currentQuestion.value != null ? currentQuestion.value.Question : null}}"
        />
      </View>
    </Container>
    <Spacer id="spacer28" />
    <Select
      id="selectQuestionType"
      emptyMessage="No options"
      itemMode="static"
      label="Type"
      labelWidth="150"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select an option"
      searchMode="disabled"
      showSelectionIndicator={true}
      value={
        '{{ (currentQuestion.value != null && currentQuestion.value.ListCount > 0) || (currentQuestionAnswers.value != null && currentQuestionAnswers.value.length > 0) ? "list" : \n  (currentQuestion.value != null && currentQuestion.value.RangeCount > 0 ? "range" :"custom") }}'
      }
    >
      <Option id="ba5e9" label="Range: Manual or Dynamic" value="range" />
      <Option id="48e22" label="List: Manual" value="list" />
      <Option id="ba212" label="Custom Input" value="custom" />
    </Select>
    <Spacer id="spacer29" />
    <Container
      id="containerQuestionManualList"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden={'{{ selectQuestionType.value != "list" }}'}
      hoistFetching={true}
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      showHeader={true}
      style={{ ordered: [] }}
    >
      <Header>
        <Text
          id="containerTitle57"
          value="#### List: Manual"
          verticalAlign="center"
        />
        <Button
          id="button38"
          style={{ ordered: [] }}
          styleVariant="outline"
          text="Add"
        >
          <Event
            id="eabced69"
            event="click"
            method="run"
            params={{
              ordered: [
                {
                  src: "currentAnswer.setValue(null);\nmodalQuestionAnswer.show();",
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
          id="table25"
          cellSelection="none"
          clearChangesetOnSave={true}
          data="{{ currentQuestionAnswers.value }}"
          defaultSelectedRow={{ mode: "index", indexType: "display", index: 0 }}
          emptyMessage="No rows found"
          enableSaveActions={true}
          groupByColumns={{}}
          heightType="auto"
          overflowType="pagination"
          primaryKeyColumnId="627cf"
          rowHeight="small"
          rowSelection="none"
          showBorder={true}
          showFooter={true}
          showHeader={true}
          templatePageSize="10"
          toolbarPosition="bottom"
        >
          <Column
            id="627cf"
            alignment="right"
            editable={false}
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="AnswerID"
            label="Answer id"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="234ca"
            alignment="left"
            format="string"
            groupAggregationMode="none"
            hidden="false"
            key="Answer"
            label="Answer"
            placeholder="Enter value"
            position="center"
            size={231.078125}
            summaryAggregationMode="none"
          />
          <Column
            id="0b846"
            alignment="left"
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="none"
            hidden="true"
            key="Question"
            label="Question"
            placeholder="Select option"
            position="center"
            size={100}
            summaryAggregationMode="none"
            valueOverride="{{ _.startCase(item) }}"
          />
          <Column
            id="65b81"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="ServiceID"
            label="Service id"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="30860"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="QuestionID"
            label="Question id"
            placeholder="Enter value"
            position="center"
            size={100}
            summaryAggregationMode="none"
          />
          <Column
            id="c3750"
            alignment="left"
            editableOptions={{ showStepper: true }}
            format="string"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            key="ServiceName"
            label="Connected Service"
            placeholder="Enter value"
            position="center"
            size={200.25}
            summaryAggregationMode="none"
          />
          <Column
            id="50213"
            alignment="left"
            editableOptions={{ showStepper: true }}
            format="tag"
            formatOptions={{ automaticColors: true }}
            groupAggregationMode="sum"
            key="ServicePrice"
            label="Price"
            optionList={{
              manualData: [
                {
                  ordered: [
                    { value: "Free" },
                    { color: "{{ theme.success }}" },
                  ],
                },
                {
                  ordered: [
                    { value: "Full Price" },
                    { color: "{{ theme.info }}" },
                  ],
                },
              ],
            }}
            placeholder="Select option"
            position="center"
            size={85.671875}
            summaryAggregationMode="none"
            valueOverride={
              '{{ currentSourceRow.ServiceID == null ? "" : (item == 0 ? "Free" : "Full Price")  }}'
            }
          />
          <Column
            id="c391b"
            alignment="right"
            editableOptions={{ showStepper: true }}
            format="decimal"
            formatOptions={{ showSeparators: true, notation: "standard" }}
            groupAggregationMode="sum"
            hidden="true"
            key="RelatedProductGroupID"
            label="Related product group id"
            placeholder="Enter value"
            position="center"
            size={169.859375}
            summaryAggregationMode="none"
          />
          <Column
            id="c3487"
            alignment="center"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            placeholder="Enter value"
            position="right"
            referenceId="edit"
            size={78.84375}
            summaryAggregationMode="none"
            valueOverride="edit"
          >
            <Event
              id="b8f316ce"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "currentAnswer.setValue(currentSourceRow);\nmodalQuestionAnswer.show();",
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
            id="ab72b"
            alignment="center"
            format="link"
            formatOptions={{ showUnderline: "hover", underlineStyle: "solid" }}
            groupAggregationMode="none"
            placeholder="Enter value"
            position="right"
            referenceId="remove"
            size={62.15625}
            summaryAggregationMode="none"
            valueOverride="remove"
          >
            <Event
              id="65d955ab"
              event="clickCell"
              method="run"
              params={{
                ordered: [
                  {
                    src: "var list = currentQuestionAnswers.value;\nconst index = list.findIndex(a => (currentRow.AnswerID > 0 && a.AnswerID == currentRow.AnswerID) || \n                                  (currentRow.AnswerID == null && a.AnswerID == null && a.Answer == currentRow.Answer));\n//const index = list.indexOf(currentSourceRow);\nif (index != -1) {\n  list.splice(index, 1);\n  console.log(list);\n}\ncurrentQuestionAnswers.setValue(list);\n\nconst q = currentQuestion.value;\nq.IsEdited = true;\ncurrentQuestion.setValue(q);\n\n",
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
    <Include src="./containerQuestionRange.rsx" />
    <Spacer id="spacer30" />
    <TextArea
      id="textQuestionHelpText"
      autoResize={true}
      hidden="true"
      label="Help Text"
      labelPosition="top"
      maxLines="10"
      minLines="2"
      placeholder="Enter value"
      value="{{ currentQuestion.value != null ? currentQuestion.value.Description : null }}"
    />
    <Container
      id="containerQuestionPreview"
      footerPadding="4px 12px"
      headerPadding="0"
      hidden="true"
      overflowType="hidden"
      padding="12px"
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <ToggleButton
          id="toggleQuestionPreview"
          iconPosition="right"
          style={{
            ordered: [
              { background: "canvas" },
              { hoverBackground: "canvas" },
              { activeBackground: "canvas" },
            ],
          }}
          text="{{ self.value ? 'Hide Preview' : 'Show Preview' }}"
          value="{{ containerQuestionPreview.showBody }}"
        >
          <Event
            id="0d78cd29"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="collapsibleToggleQuestionPreview"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="527e6340"
            event="change"
            method="setShowBody"
            params={{ ordered: [{ showBody: "{{self.value}}" }] }}
            pluginId="containerQuestionPreview"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </ToggleButton>
        <ToggleButton
          id="collapsibleToggleQuestionPreview"
          horizontalAlign="right"
          iconForFalse="bold/interface-arrows-button-down"
          iconForTrue="bold/interface-arrows-button-up"
          iconPosition="replace"
          styleVariant="outline"
          text="{{ self.value ? 'Hide' : 'Show' }}"
          value="{{ containerQuestionPreview.showBody }}"
        >
          <Event
            id="de848e9f"
            event="change"
            method="setShowBody"
            params={{ ordered: [{ showBody: "{{ self.value }}" }] }}
            pluginId="containerQuestionPreview"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
          <Event
            id="83e9e1ab"
            event="change"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="toggleQuestionPreview"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </ToggleButton>
      </Header>
      <View id="5da5b" viewKey="View 1">
        <Text
          id="text33"
          margin="0"
          value="{{ textQuestionHelpText.value }}"
          verticalAlign="center"
        />
      </View>
    </Container>
    <Container
      id="tabbedContainerDescription2"
      currentViewKey="{{ self.viewKeys[2] }}"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      overflowType="hidden"
      padding="12px"
      showBody={true}
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Tabs
          id="tabsQuestionHelpText"
          itemMode="static"
          navigateContainer={true}
          style={{ ordered: [{ selectedText: "primary" }] }}
          targetContainerId="tabbedContainerDescription2"
          value="{{ self.values[0] }}"
        >
          <Option id="dccf2" value="Tab 1" />
          <Option id="18c50" value="Tab 2" />
          <Option id="90063" value="Tab 3" />
        </Tabs>
      </Header>
      <View id="19e29" viewKey="Help Text">
        <TextEditor
          id="richTextQuestionHelpText"
          events={[
            {
              ordered: [
                { event: "change" },
                { type: "widget" },
                { method: "setValue" },
                { pluginId: "textHTMLQuestionHelpText" },
                { targetId: null },
                {
                  params: {
                    ordered: [
                      {
                        value:
                          '{{ self.value != "<p><br></p>" ? self.value : "" }}',
                      },
                    ],
                  },
                },
                { waitType: "debounce" },
                { waitMs: "0" },
                { id: "282f4de2" },
              ],
            },
          ]}
          margin="0"
          value={
            '{{ currentQuestion.value != null ? currentQuestion.value.Description : "" }}'
          }
        />
      </View>
      <View id="e5330" viewKey="HTML Source">
        <TextArea
          id="textHTMLQuestionHelpText"
          autoResize={true}
          hideLabel={true}
          label="Description"
          labelPosition="top"
          margin="0"
          maxLines="20"
          minLines=""
          placeholder="Enter value"
          showCharacterCount={true}
          value="{{ currentQuestion.value != null ? currentQuestion.value.Description : null }}"
        >
          <Event
            id="81edbebe"
            event="blur"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="richTextQuestionHelpText"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </TextArea>
      </View>
      <View
        id="a45e6"
        disabled={false}
        hidden={false}
        iconPosition="left"
        viewKey="Help Text Preview"
      >
        <Text
          id="text35"
          style={{ ordered: [] }}
          value="{{ textHTMLQuestionHelpText.value }}"
        />
      </View>
    </Container>
    <Spacer id="spacer31" />
    <Container
      id="container40"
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
          id="containerTitle59"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="dd089" viewKey="View 1">
        <NumberInput
          id="textQuestionSortOrder"
          allowNull={true}
          currency="USD"
          inputValue={0}
          label="Sort Order"
          min="0"
          placeholder="Enter value"
          showSeparators={true}
          value="{{ currentQuestion.value != null ? currentQuestion.value.SortOrder : null }}"
        />
        <SegmentedControl
          id="isRequiredQuestion"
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
          value="{{ currentQuestion.value != null ? currentQuestion.value.IsRequired : 0}}"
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
      id="buttonSaveQuestion"
      disabled={'{{ textQuestionTtile.value.trim() == "" }}'}
      text={'{{ currentQuestion.value == null ? "Add" : "Save" }}'}
    >
      <Event
        id="e0047b2b"
        enabled=""
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="saveQuestion"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button31"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="a90333ae"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalQuestion"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
  <Event
    id="e45f1a19"
    event="show"
    method="setShowBody"
    params={{ ordered: [{ showBody: "false" }] }}
    pluginId="containerQuestionPreview"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
  <Event
    id="2b4ecdf0"
    event="show"
    method="setValue"
    params={{
      ordered: [
        {
          value:
            "{{ tabsQuestionHelpText.values[( currentQuestion.value == null ? 0 : tabsQuestionHelpText.values.length - 1)]}}",
        },
      ],
    }}
    pluginId="tabsQuestionHelpText"
    type="widget"
    waitMs="0"
    waitType="debounce"
  />
</ModalFrame>

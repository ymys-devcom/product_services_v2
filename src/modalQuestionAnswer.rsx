<ModalFrame
  id="modalQuestionAnswer"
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
      id="modalTitle4"
      value="### Question Answer/Customer Input"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton5"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="3cec369c"
        enabled="false"
        event="click"
        method="setHidden"
        params={{ ordered: [{ hidden: true }] }}
        pluginId="modalQuestionAnswer"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="954cd8c3"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (!buttonSaveAnswer.disabled && ( \n  currentAnswer.value == null || \n  currentAnswer.value.Answer != textAnswer.value ||\n  currentAnswer.value.ServiceID != selectAnswerService.value ||\n  currentAnswer.value.RelatedProductGroupID != selectAnswerGroup.value || \n  currentAnswer.value.RelatedQuestionID != selectAnswerDependentQuestion.value ||\n  currentAnswer.value.ServicePrice != (selectAnswerService.value != null && segmentAnswerPrice.value == "Free" ? 0 : null)\n)) {\n  confirmMessage.setValue("You have unsaved changes. Save before closing?");\n  globalThis.onConfirmFn = () => {\n    saveAnswer.trigger();\n  };\n  globalThis.onCancelFn = () => {\n    modalQuestionAnswer.hide();\n  };\n  modalConfirm.show();\n} else { \n  modalQuestionAnswer.hide();\n}',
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
      id="textAnswer"
      label="Answer"
      placeholder="Enter value"
      required={true}
      value="{{currentAnswer.value != null ?currentAnswer.value.Answer : null}}"
    />
    <Spacer id="spacer20" />
    <Select
      id="selectAnswerService"
      captionByIndex="{{ item.Reference }}"
      data="{{ query_services2.data }}"
      emptyMessage="No options"
      fallbackTextByIndex="{{ item.Name }}"
      imageByIndex={
        '{{ item.SmallImage == null ? null : "https://pyramydair.com/images/services/" + item.SmallImage }}'
      }
      itemAdornmentShape="square"
      label="Connected Service"
      labels="{{ item.Name }}"
      overlayMaxHeight={375}
      placeholder="Select an option"
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentAnswer.value != null ? currentAnswer.value.ServiceID : null}}"
      values="{{ item.ServiceID }}"
    />
    <Spacer id="spacer26" />
    <Select
      id="selectAnswerGroup"
      captionByIndex=""
      data="{{ query_service_groups_lookup.data }}"
      emptyMessage="No options"
      fallbackTextByIndex=""
      imageByIndex=""
      itemAdornmentShape="square"
      label="Connected Group"
      labels="{{ item.InternalGroupName ?? item.ServiceGroup }}"
      overlayMaxHeight={375}
      placeholder="Select an option"
      required="{{  selectAnswerService.value != null}}"
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentAnswer.value != null ? currentAnswer.value.RelatedProductGroupID : null}}"
      values="{{ item.GroupID }}"
    />
    <Spacer id="spacer21" />
    <Select
      id="selectAnswerDependentQuestion"
      data="{{ query_all_questions.data }}"
      emptyMessage="No options"
      hiddenByIndex=""
      label="Show Question"
      labels="#{{ item.ServiceId }} : {{ item.ServiceName }} : {{ item.Question }}"
      overlayMaxHeight={375}
      placeholder="Select Question"
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentAnswer.value != null ? currentAnswer.value.RelatedQuestionID : null}}"
      values="{{ item.Id }}"
    />
    <Spacer id="spacer27" />
    <SegmentedControl
      id="segmentAnswerPrice"
      data=""
      deprecatedLabels={[]}
      disabled="{{ false /*(currentAnswer.value == null || (currentAnswer.value != null && (currentAnswer.value.ServicePrice ?? 0) == 0)) && (service.value.DiscountPrice ?? 0) == 0 */}}"
      disabledByIndex=""
      formDataKey=""
      hidden="{{ selectAnswerService.value == null }}"
      iconByIndex=""
      iconPositionByIndex=""
      itemMode="static"
      label="Price"
      labels=""
      labelWidth="33%"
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
        '{{ currentAnswer.value != null && currentAnswer.value.ServicePrice == 0 ? "Free" : "Full Price" }} '
      }
      values=""
    >
      <Option
        id="0c798"
        disabled={false}
        iconPosition="left"
        label="Full Price"
        value="Full Price"
      />
      <Option
        id="28aa9"
        disabled={false}
        iconPosition="left"
        label="Free"
        value="Free"
      />
    </SegmentedControl>
  </Body>
  <Footer>
    <Button
      id="buttonSaveAnswer"
      disabled={
        '{{ textAnswer.value.trim() == "" || selectAnswerService.value != null && selectAnswerGroup.value == null }}'
      }
      text={'{{ currentAnswer.value == null ? "Add" : "Save" }}'}
    >
      <Event
        id="89af2017"
        enabled="false"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: 'var isNewAnswer = false;\nvar answer = currentAnswer.value;\nif (answer == null) {\n  answer = {AnswerID: null};\n  isNewAnswer = true;\n}\n\nanswer.Answer = textAnswer.value;\nanswer.ServiceID = selectAnswerService.value;\nanswer.ServiceName = selectAnswerService.selectedLabel;\nanswer.RelatedProductGroupID = selectAnswerGroup.value;\nanswer.RelatedQuestionID = selectAnswerDependentQuestion.value;\nanswer.ServicePrice = selectAnswerService.value != null && segmentAnswerPrice.value == "Free" ? 0 : null /*service.value.DiscountPrice*/ ;\n\nif (currentQuestionAnswers.value.length > 0) {\n  const list = currentQuestionAnswers.value;\n  if (isNewAnswer) {\n    list.push(answer);\n  } else {\n    const index = list.findIndex(a => (answer.AnswerID > 0 && a.AnswerID == answer.AnswerID) || \n                                      (answer.AnswerID == null && a.AnswerID == null && a.Answer == answer.Answer));\n    if (index != -1) {\n      list[index] = answer;\n    }\n  }\n  currentQuestionAnswers.setValue(list);\n} else {\n  currentQuestionAnswers.setValue([answer]);  \n}\n\nmodalQuestionAnswer.hide();',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="0398955f"
        event="click"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="saveAnswer"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button36"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Cancel"
    >
      <Event
        id="29d71684"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalQuestionAnswer"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>

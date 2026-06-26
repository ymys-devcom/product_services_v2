<Container
  id="containerQuestionRange"
  _align="end"
  _gap="0px"
  _justify="space-between"
  footerPadding="4px 12px"
  headerPadding="0"
  hidden={'{{ selectQuestionType.value != "range" }}'}
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
  showHeader={true}
  style={{ ordered: [] }}
>
  <Header>
    <Text
      id="containerTitle58"
      value="#### Range: Manual or Dynamic"
      verticalAlign="center"
    />
  </Header>
  <View id="dd089" viewKey="View 1">
    <Spacer id="spacer34" />
    <TextInput
      id="textMinValue"
      label="Min Value"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ currentQuestion.value != null ? currentQuestion.value.MinRangeValue : null}}"
    >
      <Event
        id="73f3de64"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="selectMinValue"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Text
      id="text30"
      heightType="fixed"
      horizontalAlign="center"
      value="**or**"
      verticalAlign="center"
    />
    <Select
      id="selectMinValue"
      data="{{ query_features.data }}"
      emptyMessage="No options"
      hideLabel={true}
      labelPosition="top"
      labels="{{ item.FeatureName }}"
      overlayMaxHeight={375}
      placeholder="Select an option"
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentQuestion.value != null ? currentQuestion.value.MinRangeFeatureId : null }}"
      values="{{ item.FeatureID }}"
    >
      <Event
        id="c1a93d2f"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="textMinValue"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <Spacer id="spacer33" />
    <TextInput
      id="textMaxValue"
      label="Max Value"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ currentQuestion.value != null ? currentQuestion.value.MaxRangeValue : null}}"
    >
      <Event
        id="10a60097"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="selectMaxValue"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Text
      id="text31"
      heightType="fixed"
      horizontalAlign="center"
      value="**or**"
      verticalAlign="center"
    />
    <Select
      id="selectMaxValue"
      data="{{ query_features.data }}"
      emptyMessage="No options"
      hideLabel={true}
      labelPosition="top"
      labels="{{ item.FeatureName }}"
      overlayMaxHeight={375}
      placeholder="Select an option"
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentQuestion.value != null ? currentQuestion.value.MaxRangeFeatureId : null }}"
      values="{{ item.FeatureID }}"
    >
      <Event
        id="972e23fc"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="textMaxValue"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <Spacer id="spacer32" />
    <TextInput
      id="textIncrement"
      label="Increment"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Value (ex. 1, 0.5, 0.25)"
      value="{{ currentQuestion.value != null ? currentQuestion.value.IncrementValue : null}}"
    >
      <Event
        id="785c7764"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="selectIncrement"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </TextInput>
    <Text
      id="text32"
      heightType="fixed"
      horizontalAlign="center"
      value="**or**"
      verticalAlign="center"
    />
    <Select
      id="selectIncrement"
      data="{{ query_features.data }}"
      emptyMessage="No options"
      hideLabel={true}
      labelPosition="top"
      labels="{{ item.FeatureName }}"
      overlayMaxHeight={375}
      placeholder="Select a Feature"
      showClear={true}
      showSelectionIndicator={true}
      value="{{ currentQuestion.value != null ? currentQuestion.value.IncrementFeatureId : null }}"
      values="{{ item.FeatureID }}"
    >
      <Event
        id="df9a8016"
        event="change"
        method="clearValue"
        params={{ ordered: [] }}
        pluginId="textIncrement"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Select>
    <Spacer id="spacer36" />
    <TextInput
      id="textQuestionUOM"
      label="UOM"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ currentQuestion.value != null ? currentQuestion.value.UOM : null }}"
    />
  </View>
</Container>

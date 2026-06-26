<Container
  id="container14"
  _direction="vertical"
  _gap="16px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="4px 12px"
  hoistFetching={true}
  loading="{{ isLoading.value }}"
  padding="12px"
  showBody={true}
>
  <Header>
    <Text
      id="containerTitle14"
      value="#### New Service"
      verticalAlign="center"
    />
  </Header>
  <View id="e3b44" viewKey="View 1">
    <SegmentedControl
      id="segmentServiceType"
      itemMode="static"
      label="Applies to..."
      labelWidth="150"
      labelWidthUnit="px"
      paddingType="spacious"
      value={'{{ service.value.ApplicableProducts ?? "All"}}'}
    >
      <Option id="5eb92" value="All" />
      <Option id="b46e0" label="SubModels & Details" value="All SubModels" />
      <Option
        id="d9697"
        disabled={false}
        iconPosition="left"
        label="Accessories & Details"
        value="All Accessories"
      />
      <Option
        id="9baa4"
        disabled={false}
        iconPosition="left"
        value="SubModels"
      />
      <Option
        id="821f9"
        disabled={false}
        iconPosition="left"
        value="Accessories"
      />
      <Option id="471cd" disabled={false} iconPosition="left" value="Pellets" />
      <Event
        id="f21fcff2"
        enabled="false"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: "if (tabbedContainer2.currentViewIndex == 0) { tabbedContainer2.setCurrentViewIndex(tabbedContainer2.views.findIndex(v => !v.hidden))\n}",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </SegmentedControl>
    <RadioGroup
      id="radioBrand"
      disabled="{{ serviceID.value > 0 }}"
      groupLayout="wrap"
      itemMode="static"
      label="Brand"
      labelWidth="150"
      labelWidthUnit="px"
      value="{{ service.value.BrandCode ?? 0 }}"
    >
      <Option id="61c37" label="Pyramyd Air" value="0" />
      <Option id="48337" label="Airgun Depot" value="2" />
      <Option id="a20a0" label="Air Venturi" value="1" />
    </RadioGroup>
    <Container
      id="stack3"
      _gap="40px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <View id="30ca6" viewKey="View 1">
        <Include src="./containerSmallImage.rsx" />
        <Include src="./containerLargeImage.rsx" />
      </View>
    </Container>
    <Include src="./tabbedContainer2.rsx" />
    <TextInput
      id="textDocument"
      hidden="{{ true /* selectServiceType.selectedItem == null || selectServiceType.selectedItem.TypeId != 2*/ }}"
      label="Document"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Service Contract Document"
      showClear={true}
      value="{{ service.value.ServiceConfirmationDocument }}"
    />
    <Container
      id="containerRelatedIProducts5"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden={'{{ true /* segmentServiceType.value != "All SubModels" */}}'}
      padding="12px"
      showBody={true}
      showBorder={false}
      style={{
        ordered: [
          { border: "canvas" },
          { background: "rgba(255, 248, 248, 1)" },
        ],
      }}
    >
      <Header>
        <Text
          id="containerTitle55"
          hidden="true"
          value="**Feature that Hides Service**"
          verticalAlign="center"
        />
      </Header>
      <View id="dd089" viewKey="View 1">
        <Select
          id="selectOverrideFeature"
          data="{{ query_features.data }}"
          emptyMessage="No options"
          hideLabel={false}
          label="Feature that Hides Service"
          labels="{{ item.FeatureName }}"
          margin="0"
          overlayMaxHeight={375}
          placeholder="Select an option"
          showSelectionIndicator={true}
          values="{{ item.FeatureID }}"
        />
      </View>
    </Container>
    <CheckboxGroup
      id="checkboxGroupOptions"
      captionByIndex=""
      data=""
      disabledByIndex=""
      groupLayout="singleColumn"
      hiddenByIndex=""
      itemMode="static"
      keyByIndex=""
      label="Options"
      labelPosition="top"
      labels=""
      parentKeyByIndex=""
      tooltipByIndex=""
      value={
        '[{{ service.value.RelatedProductsImperative == 1 ? "RelatedProductsImperative" : null }},\n{{ service.value.isCouponAllowed == 1 ? "isCouponAllowed" : null }},\n{{ service.value.IsCommentAllowed == 1 ? "IsCommentAllowed" : null }}, \n{{ service.value.ServicePlan == 1 ? "ServicePlan" : null }}]'
      }
      values=""
    >
      <Option
        id="4aebc"
        disabled={false}
        hidden="true"
        label="Related Products Imperative - if checked Applies To...='All SubModels'"
        value="RelatedProductsImperative"
      />
      <Option
        id="4ae9e"
        disabled={false}
        hidden="true"
        label="Allow Coupon "
        value="isCouponAllowed"
      />
      <Option
        id="beba4"
        disabled={false}
        hidden={false}
        label="Allow Comments"
        value="IsCommentAllowed"
      />
      <Option
        id="94b1c"
        disabled={false}
        hidden="true"
        label="Service Plan"
        value="{{ service.value.ServicePlan }}"
      />
    </CheckboxGroup>
    <Select
      id="selectServiceType"
      data="{{ query_service_types.data }}"
      emptyMessage="No options"
      label="Service Type"
      labels="{{ item.ServiceType }}"
      labelWidth="150"
      labelWidthUnit="px"
      overlayMaxHeight={375}
      placeholder="Select an option"
      required={true}
      showClear={true}
      showSelectionIndicator={true}
      value="{{ service.value.ServiceTypeId ?? selectServiceType.values[0] }}"
      values="{{ item.TypeId }}"
    />
    <Container
      id="stack1"
      _align="center"
      _gap="8px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <View id="f2bdb" viewKey="View 1">
        <Text
          id="textDiscountWarning"
          hidden="true"
          style={{ ordered: [{ color: "danger" }] }}
          value="By updating the service price, you will be updating the price charged for all items that this service is sold with"
          verticalAlign="center"
        />
        <NumberInput
          id="textCost"
          allowNull={true}
          currency="USD"
          format="currency"
          inputValue={0}
          label="Cost"
          labelWidth="150"
          labelWidthUnit="px"
          placeholder="Enter value"
          showSeparators={true}
          value="{{ service.value.Cost }}"
        />
        <NumberInput
          id="textPrice"
          allowNull={true}
          currency="USD"
          format="currency"
          inputValue={0}
          label="Price"
          labelAlign="right"
          labelWidth="50"
          labelWidthUnit="px"
          placeholder="Enter value"
          showSeparators={true}
          value="{{ service.value.Price }}"
        >
          <Event
            id="c9d95ece"
            event="focus"
            method="setHidden"
            params={{ ordered: [{ hidden: false }] }}
            pluginId="textDiscountWarning"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </NumberInput>
        <NumberInput
          id="textDiscountPrice"
          allowNull={true}
          currency="USD"
          format="currency"
          inputValue={0}
          label="Discount Price"
          labelAlign="right"
          labelWidth="100"
          labelWidthUnit="px"
          placeholder="Enter value"
          showSeparators={true}
          value="{{ service.value.DiscountPrice }}"
        >
          <Event
            id="b7a9add9"
            event="focus"
            method="setHidden"
            params={{ ordered: [{ hidden: false }] }}
            pluginId="textDiscountWarning"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </NumberInput>
      </View>
    </Container>
    <TextInput
      id="textServiceName"
      label="Service Name"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      value="{{ service.value.Name }}"
    />
    <TextInput
      id="textReferenceCode"
      label="SAGE Code"
      labelWidth="150"
      labelWidthUnit="px"
      placeholder="Enter value"
      showClear={true}
      value="{{ service.value.Reference }}"
    />
    <Container
      id="stack2"
      _gap="16px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <View id="f2bdb" viewKey="View 1">
        <TextInput
          id="textAvailableStates"
          hidden="true"
          label="Available States"
          labelPosition="top"
          placeholder="Enter value"
          value="{{ service.value.ForAllStates }}"
        />
        <NumberInput
          id="textExtraShippingDays"
          currency="USD"
          inputValue={0}
          label="Extra Shipping Days"
          labelWidth="150"
          labelWidthUnit="px"
          min="0"
          placeholder="Enter value"
          showClear={true}
          showSeparators={true}
          value="{{ service.value.ServiceHandlingTime }}"
        />
        <NumberInput
          id="textSortOrder"
          allowNull={true}
          currency="USD"
          inputValue={0}
          label="Sort Order"
          labelWidth="70"
          labelWidthUnit="px"
          placeholder="Enter value"
          showClear={true}
          showSeparators={true}
          value="{{ service.value.SortOrder }}"
        />
      </View>
    </Container>
    <SegmentedControl
      id="segmentRequiresGroups"
      data=""
      deprecatedLabels={[]}
      disabled="false"
      disabledByIndex=""
      formDataKey=""
      hidden=""
      iconByIndex=""
      iconPositionByIndex=""
      itemMode="static"
      label="Requires Item Groups"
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
      value="{{ service.value != null && service.value.RelatedProductsImperative ? 1 : 0}}"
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
      <Event
        id="260cd014"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: "//if (tabbedContainer2.currentViewIndex == 0) { \n  tabbedContainer2.setCurrentViewIndex(tabbedContainer2.views.findIndex(v => !v.hidden))\n//}",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </SegmentedControl>
    <Container
      id="container22"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      hidden="true"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
    >
      <Header>
        <Text
          id="containerTitle31"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="e40c7" viewKey="View 1">
        <Container
          id="container23"
          footerPadding="4px 12px"
          headerPadding="0"
          margin="0"
          padding="0"
          showBody={true}
          showBorder={false}
          showHeader={true}
        >
          <Header>
            <Text
              id="containerTitle32"
              value="**Description**"
              verticalAlign="center"
            />
          </Header>
          <View id="e40c7" viewKey="View 1">
            <TextArea
              id="textDescription"
              autoResize={true}
              hideLabel={true}
              label="Description"
              labelPosition="top"
              maxLines="20"
              minLines=""
              placeholder="Enter value"
              showCharacterCount={true}
              value="{{ service.value.Description }}"
            />
          </View>
        </Container>
        <Container
          id="containerDescriptionPreview"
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
              id="toggleDescriptionPreview"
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
                id="3cb1ba34"
                event="change"
                method="setValue"
                params={{ ordered: [{ value: "{{ self.value }}" }] }}
                pluginId="collapsibleToggleDescriptionPreview"
                type="widget"
                waitMs="0"
                waitType="debounce"
              />
              <Event
                id="bf2e2e25"
                event="change"
                method="setShowBody"
                params={{ ordered: [{ showBody: "{{self.value}}" }] }}
                pluginId="containerDescriptionPreview"
                type="widget"
                waitMs="0"
                waitType="debounce"
              />
            </ToggleButton>
            <ToggleButton
              id="collapsibleToggleDescriptionPreview"
              horizontalAlign="right"
              iconForFalse="bold/interface-arrows-button-down"
              iconForTrue="bold/interface-arrows-button-up"
              iconPosition="replace"
              styleVariant="outline"
              text="{{ self.value ? 'Hide' : 'Show' }}"
              value="{{ containerQuestionPreview.showBody }}"
            >
              <Event
                id="4857bfc0"
                event="change"
                method="setShowBody"
                params={{ ordered: [{ showBody: "{{ self.value }}" }] }}
                pluginId="containerDescriptionPreview"
                type="widget"
                waitMs="0"
                waitType="debounce"
              />
              <Event
                id="2d251324"
                event="change"
                method="setValue"
                params={{ ordered: [{ value: "{{self.value}}" }] }}
                pluginId="toggleDescriptionPreview"
                type="widget"
                waitMs="0"
                waitType="debounce"
              />
            </ToggleButton>
          </Header>
          <View id="e40c7" viewKey="View 1">
            <Text
              id="text21"
              margin="0"
              style={{ ordered: [{ background: "canvas" }] }}
              value="{{ textDescription.value }}"
            />
          </View>
        </Container>
      </View>
    </Container>
    <Container
      id="tabbedContainerDescription"
      currentViewKey="{{ self.viewKeys[2] }}"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      overflowType="hidden"
      padding="12px"
      showBody={true}
      showHeader={true}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Tabs
          id="tabs3"
          itemMode="static"
          navigateContainer={true}
          style={{ ordered: [{ selectedText: "primary" }] }}
          targetContainerId="tabbedContainerDescription"
          value="{{ self.values[0] }}"
        >
          <Option id="dccf2" value="Tab 1" />
          <Option id="18c50" value="Tab 2" />
          <Option id="90063" value="Tab 3" />
        </Tabs>
      </Header>
      <View id="19e29" viewKey="Description">
        <TextEditor
          id="richTextDescription"
          events={[
            {
              ordered: [
                { event: "change" },
                { type: "widget" },
                { method: "setValue" },
                { pluginId: "textHTMLDescription" },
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
                { id: "996ade8a" },
              ],
            },
          ]}
          margin="0"
          value="{{ service.value.Description }}"
        />
      </View>
      <View id="e5330" viewKey="HTML Source">
        <TextArea
          id="textHTMLDescription"
          autoResize={true}
          hideLabel={true}
          label="Description"
          labelPosition="top"
          margin="0"
          maxLines="20"
          minLines=""
          placeholder="Enter value"
          showCharacterCount={true}
          value="{{ service.value.Description }}"
        >
          <Event
            id="7363ac99"
            event="blur"
            method="setValue"
            params={{ ordered: [{ value: "{{ self.value }}" }] }}
            pluginId="richTextDescription"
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
        viewKey="Description Preview"
      >
        <Text
          id="text34"
          style={{ ordered: [] }}
          value="{{ textHTMLDescription.value }}"
        />
      </View>
    </Container>
  </View>
</Container>

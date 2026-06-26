<Container
  id="container41"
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
      id="containerTitle60"
      value="#### Container title"
      verticalAlign="center"
    />
  </Header>
  <View id="f08b7" viewKey="View 1">
    <Link id="link11" text="Download a Template">
      <Event
        id="7f09ccd9"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            { url: "https://d1d7tvakwkepd8.cloudfront.net/items_bulk_add.csv" },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Link>
    <FileDropzone
      id="fileBulkAdd"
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
    <Text
      id="text36"
      horizontalAlign="center"
      value="**Or**"
      verticalAlign="center"
    />
    <Spacer id="spacer37" hidden="true" />
    <TextArea
      id="textAreaPYBulk"
      autoResize={true}
      disabled="{{ fileBulkAdd.value.length > 0 }}"
      label={
        'Enter PY Numbers ({{ textAreaPYBulk.value.trim() == "" ? 0 : textAreaPYBulk.value.split(/[\\n,;:|\\s]+/).length }})'
      }
      labelPosition="top"
      maxLines="20"
      minLines={2}
      placeholder="Enter value"
      value={
        '{{ fileBulkAdd.value.length > 0 ? fileBulkAdd.parsedValue[0].map(i => i.py_number).join("\\n") : ""}}'
      }
    />
    <Spacer id="spacer38" />
    <SegmentedControl
      id="isRequiredItemBulk"
      data=""
      deprecatedLabels={[]}
      disabled="{{ fileBulkAdd.value.length > 0 }}"
      disabledByIndex=""
      formDataKey=""
      hidden="{{ !isServiceItemAdding.value }}"
      iconByIndex=""
      iconPositionByIndex=""
      itemMode="static"
      label="Required"
      labels=""
      labelWidth="70"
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
        '{{ fileBulkAdd.value.length > 0 && fileBulkAdd.parsedValue[0][0].is_required != "" ? parseInt(fileBulkAdd.parsedValue[0][0].is_required) : 0}}'
      }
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
    <NumberInput
      id="textItemPriceBulk"
      currency="USD"
      disabled="{{ fileBulkAdd.value.length > 0 }}"
      format="currency"
      hidden="{{ !isServiceItemAdding.value }}"
      inputValue={0}
      label="Price"
      labelAlign="right"
      labelWidth="2"
      labelWidthUnit="col"
      min="0"
      placeholder="Enter value"
      required={true}
      showClear={true}
      showSeparators={true}
      value="{{ fileBulkAdd.value.length > 0 ? fileBulkAdd.parsedValue[0][0].price : (service.value.DiscountPrice ?? service.value.Cost) }}"
    />
    <Text
      id="textItemsNotAdded"
      hidden="true"
      style={{ ordered: [{ color: "danger" }] }}
      verticalAlign="center"
    />
  </View>
</Container>

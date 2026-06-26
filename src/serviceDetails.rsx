<Screen
  id="serviceDetails"
  _customShortcuts={[]}
  _hashParams={[]}
  _order={0}
  _searchParams={[
    { key: "serviceID", value: "{{ serviceID.value }}" },
    { key: "", value: "" },
  ]}
  browserTitle=""
  title="Service Details"
  urlSlug="service"
  uuid="29036747-f074-4db0-aa64-bdde219fcb91"
>
  <Folder id="Queries">
    <SqlQueryUnified
      id="query_service_add"
      importedQueryInputs={{
        ordered: [
          { LargeImage: "{{ tempLargeImage.value ?? null }}" },
          { ApplicableProducts: "{{ segmentServiceType.value }}" },
          { ServiceHandlingTime: "{{ textExtraShippingDays.value }}" },
          { DiscountPrice: "{{ textDiscountPrice.value }}" },
          { Price: "{{ textPrice.value }}" },
          { ServiceTypeId: "{{ selectServiceType.value }}" },
          { Name: "{{ textServiceName.value }}" },
          { Reference: "{{ textReferenceCode.value }}" },
          { Cost: "{{ textCost.value }}" },
          { SortOrder: "{{ textSortOrder.value }}" },
          {
            LastChangeUser:
              "{{ service.value.LastChangeUser ?? current_user.firstName }}",
          },
          {
            IsCommentAllowed:
              '{{ checkboxGroupOptions.value.includes("IsCommentAllowed") ? 1 : 0 }}',
          },
          { SmallImage: "{{ tempSmallImage.value ?? null }}" },
          { BrandCode: "{{ radioBrand.value }}" },
          {
            IsCouponAllowed:
              '{{ checkboxGroupOptions.value.includes("isCouponAllowed") ? 1 : 0 }}',
          },
          { ForAllStates: "{{ textAvailableStates.value }}" },
          {
            RelatedProductsImperative:
              '{{ segmentRequiresGroups.value /*checkboxGroupOptions.value.includes("RelatedProductsImperative") ? 1 : 0*/ }}',
          },
          { Description: "{{ textHTMLDescription.value }}" },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_service_add"
      playgroundQueryUuid="5667a00a-484b-4aee-851a-59479d28873e"
      query={include("../lib/query_service_add.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      warningCodes={[]}
    >
      <Event
        id="c470696f"
        event="success"
        method="setValue"
        params={{ ordered: [{ value: "false" }] }}
        pluginId="isLoading"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="60f7de00"
        event="success"
        method="setHidden"
        params={{ ordered: [] }}
        pluginId="textDiscountWarning"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="64e54259"
        event="failure"
        method="setValue"
        params={{ ordered: [{ value: "false" }] }}
        pluginId="isLoading"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </SqlQueryUnified>
    <SqlQueryUnified
      id="query_service_group_add_update"
      importedQueryInputs={{
        ordered: [
          { GroupID: "{{ selectItemsGroup.value }}" },
          { ServiceID: "{{ serviceID.value }}" },
          {
            CategoryID:
              '{{ segmentRelatedTypeCategoryGroup.value === "manual" ? null : selectCategory.value }}',
          },
          { SortOrder: "{{ textServiceGroupSortOrder.value }}" },
          { IsRequired: "{{ isRequiredIServiceGroup.value }}" },
          {
            RelatedProducts:
              "{{ JSON.stringify(serviceGroupItems.value) ?? []}}",
          },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_related_group_add_update"
      playgroundQueryUuid="47069290-3050-4f5e-aa2b-737a8449c6b4"
      query={include("../lib/query_service_group_add_update.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_question_add_update"
      importedQueryInputs={{
        ordered: [
          { QuestionID: "{{ currentQuestion.value.Id }}" },
          { Question: "{{ currentQuestion.value.Question }}" },
          { IsRequired: "{{ currentQuestion.value.IsRequired }}" },
          {
            QuestionAnswers:
              "{{ currentQuestionAnswers.value != null && currentQuestionAnswers.value.length > 0 ? JSON.stringify(currentQuestionAnswers.value) : null }}",
          },
          { SortOrder: "{{ currentQuestion.value.SortOrder }}" },
          { ServiceID: "{{ serviceID.value }}" },
          { UOM: "{{ currentQuestion.value.UOM }}" },
          {
            QuestionAnswerRange:
              "{{JSON.stringify(currentQuestion.value.AnswersRange) ?? null }}",
          },
          { Description: "{{ currentQuestion.value.Description }}" },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_question_add_update"
      playgroundQueryUuid="2a67e1b1-2304-49b4-9aa6-fe03ba1bc171"
      query={include("../lib/query_question_add_update.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_service_update"
      importedQueryInputs={{
        ordered: [
          { LargeImage: "{{ tempLargeImage.value }}" },
          { ApplicableProducts: "{{ segmentServiceType.value }}" },
          { ServiceHandlingTime: "{{ textExtraShippingDays.value }}" },
          { DiscountPrice: "{{ textDiscountPrice.value }}" },
          { Price: "{{ textPrice.value }}" },
          { ServiceTypeId: "{{ selectServiceType.value }}" },
          { Name: "{{ textServiceName.value }}" },
          {
            Reference:
              '{{ textReferenceCode.value.trim() == "" ? null : textReferenceCode.value }}',
          },
          { Cost: "{{ textCost.value }}" },
          { SortOrder: "{{ textSortOrder.value }}" },
          { ServiceID: "{{ serviceID.value }}" },
          { LastChangeUser: "{{ service.value.LastChangeUser }}" },
          {
            IsCommentAllowed:
              '{{ checkboxGroupOptions.value.includes("IsCommentAllowed") ? 1 : 0 }}',
          },
          { SmallImage: "{{ tempSmallImage.value }}" },
          { BrandCode: "{{ radioBrand.value }}" },
          {
            IsCouponAllowed:
              '{{ checkboxGroupOptions.value.includes("isCouponAllowed") ? 1 : 0 }}',
          },
          { ForAllStates: "{{ textAvailableStates.value }}" },
          {
            RelatedProductsImperative:
              '{{ segmentRequiresGroups.value /*checkboxGroupOptions.value.includes("RelatedProductsImperative") ? 1 : 0 */}}',
          },
          { Description: "{{ textHTMLDescription.value }}" },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_service_update"
      playgroundQueryUuid="bf2e909a-327c-4cea-9fab-cc90136bfa8f"
      query={include("../lib/query_service_update.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      warningCodes={[]}
    >
      <Event
        id="37ef1398"
        event="success"
        method="setValue"
        params={{ ordered: [{ value: "false" }] }}
        pluginId="isLoading"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="be0160cb"
        event="success"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="query_service"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="0ac7812e"
        event="success"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="query_additional_items"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="fc789d7a"
        event="success"
        method="setHidden"
        params={{ ordered: [] }}
        pluginId="textDiscountWarning"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
      <Event
        id="d5da2379"
        event="failure"
        method="setValue"
        params={{ ordered: [{ value: "false" }] }}
        pluginId="isLoading"
        type="state"
        waitMs="0"
        waitType="debounce"
      />
    </SqlQueryUnified>
    <SqlQueryUnified
      id="query_service_group_delete"
      confirmationMessage={
        'Are you sure you want to un-attach the Group **"{{ serviceGroupName }}"**?\nThis action cannot be undone.'
      }
      importedQueryInputs={{
        ServiceID: "{{ serviceID.value }}",
        GroupID: "{{ serviceGroupID }}",
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_related_group_delete"
      playgroundQueryUuid="6991a871-643c-4f2e-8c24-4e58e030a050"
      query={include("../lib/query_service_group_delete.sql", "string")}
      requireConfirmation={true}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showFailureToaster={false}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_question_delete"
      confirmationMessage={
        'Are you sure you want to delete the question **"{{ question }}"**?\nThis action cannot be undone.'
      }
      importedQueryInputs={{
        ordered: [{ ServiceQuestionID: "{{ questionID }}" }],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_question_delete"
      playgroundQueryUuid="52ef8d44-b583-40ea-b21e-8433574ad917"
      query={include("../lib/query_question_delete.sql", "string")}
      requireConfirmation={true}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_question_answers"
      importedQueryInputs={{
        ordered: [
          {
            QuestionID:
              "{{ currentQuestion.value == null || currentQuestion.value.Id == null ? -1 : currentQuestion.value.Id }}",
          },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_question_answers_get"
      playgroundQueryUuid="322a2fa8-fe6d-4f38-8dd7-b1f1367a9ee0"
      query={include("../lib/query_question_answers.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_questions"
      importedQueryInputs={{
        ordered: [{ ServiceID: "{{ serviceID.value }}" }],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_questions_get"
      playgroundQueryUuid="266729e0-cecd-4cee-85bb-9c267a3fe07f"
      query={include("../lib/query_questions.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_all_questions"
      importedQueryInputs={{ ordered: [{ ServiceID: "null" }] }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_questions_get"
      playgroundQueryUuid="266729e0-cecd-4cee-85bb-9c267a3fe07f"
      query={include("../lib/query_all_questions.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_service_types"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_types_get"
      playgroundQueryUuid="e8768f44-8197-467a-ad2e-35059b012155"
      query={include("../lib/query_service_types.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_services2"
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_services_get"
      playgroundQueryUuid="e3fd4e32-e860-4d46-a177-d6181eb46f9e"
      query={include("../lib/query_services2.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_service_categories"
      importedQueryInputs={{
        ordered: [{ BrandCode: "{{ radioBrand.value }}" }],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="lookup_service_categories"
      playgroundQueryUuid="813266cd-d047-4568-bcb1-c13c222118df"
      query={include("../lib/query_service_categories.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      warningCodes={[]}
    />
    <SqlQueryUnified
      id="query_service"
      importedQueryInputs={{
        ordered: [{ ServiceID: "{{ serviceID.value }}" }],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="product_service_get"
      playgroundQueryUuid="33d4f310-a812-4c3a-9040-346203c8e0b3"
      query={include("../lib/query_service.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      showLatestVersionUpdatedWarning={true}
      showSuccessToaster={false}
      warningCodes={[]}
    >
      <Event
        id="61201fd1"
        event="success"
        method="trigger"
        params={{ ordered: [] }}
        pluginId="initServiceFromDB"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </SqlQueryUnified>
    <SqlQueryUnified
      id="query_attached_product_delete"
      importedQueryInputs={{
        ordered: [
          { ServiceID: "{{ serviceID }}" },
          { ItemID: "{{ itemID }}" },
          { ItemTable: "{{ itemTable }}" },
        ],
      }}
      isImported={true}
      notificationDuration={4.5}
      playgroundQueryName="service_additional_items_delete"
      playgroundQueryUuid="c67d07c0-fc90-4d80-87f9-ffc5e9cb9e0e"
      query={include("../lib/query_attached_product_delete.sql", "string")}
      resourceDisplayName="PYR_Database"
      resourceName="de9b6446-d10a-4c0a-a662-d5ab043e6883"
      retoolVersion="3.114.13"
      runWhenModelUpdates={false}
      showSuccessToaster={false}
      warningCodes={[]}
    />
  </Folder>
  <State id="onCancelFn" value="null" />
  <State id="currentServiceGroup" value="null" />
  <JavascriptQuery
    id="saveQuestion"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("../lib/saveQuestion.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <S3Query
    id="query_image_upload_pyr_aws"
    actionType="upload"
    resourceDisplayName="S3 or UATCDN"
    resourceName="6af8b819-3510-41b6-8603-ed96c8aae73e"
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    uploadData="{{ base64Data }}"
    uploadFileName="images/services/{{ fileName }}"
    uploadFileType="binary"
  />
  <RESTQuery
    id="query_image_upload_pyr"
    body={
      '[{"key":"imageFile","value":"{{ file }}","operation":"binary"},{"key":"targetDirectory","value":"{{ subfolder }}","operation":"text"},{"key":"brandCode","value":"{{ brandCode }}","operation":"text"}]'
    }
    bodyType="form-data"
    importedQueryInputs={{
      ordered: [
        { file: "{{ file }}" },
        { subfolder: "{{ folder }}" },
        { brandCode: "{{ brand }}" },
      ],
    }}
    isImported={true}
    notificationDuration={4.5}
    playgroundQueryName="pyr_image_upload"
    playgroundQueryUuid="667258d8-a4b1-4589-855e-4f2d99cf2f36"
    query="image-upload?"
    queryFailureConditions={'[{"condition":"","message":""}]'}
    resourceDisplayName="PYR API Global"
    resourceName="d4fb2736-2940-4638-a099-d72cbb67ecd9"
    runWhenModelUpdates={false}
    showFailureToaster={false}
    showLatestVersionUpdatedWarning={true}
    successMessage="Image uploaded"
    type="POST"
  />
  <State id="tempSmallImage" value="{{ service.value.SmallImage }}" />
  <JavascriptQuery
    id="submit_product"
    errorTransformer="// The variable 'data' allows you to reference the request's data in the transformer. 
// example: return data.find(element => element.isError)
return data.error"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("../lib/submit_product.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
    transformer="// Query results are available as the `data` variable
return data"
    workflowActionType={null}
    workflowBlockUuid={null}
    workflowRunId={null}
  />
  <State id="onConfirmFn" value="null" />
  <JavascriptQuery
    id="initServiceFromDB"
    notificationDuration={4.5}
    query={include("../lib/initServiceFromDB.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="tempLargeImage" value="{{ service.value.LargeImage }}" />
  <State
    id="currentQuestionAnswers"
    value="{{ formatDataAsArray(query_question_answers.data)}}"
  />
  <State id="currentAnswer" value="null" />
  <JavascriptQuery
    id="saveService"
    isMultiplayerEdited={false}
    notificationDuration={4.5}
    query={include("../lib/saveService.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <S3Query
    id="query_image_upload_agd_aws"
    actionType="upload"
    isMultiplayerEdited={false}
    maxKeys="10"
    resourceDisplayName="agd-cdn"
    resourceName="8aee592f-f2e2-4e68-ae99-28b1b1aecfdb"
    resourceTypeOverride=""
    runWhenModelUpdates={false}
    showSuccessToaster={false}
    uploadData="{{base64Data}}"
    uploadFileName="ay/airgundepot/{{fileName}}"
    uploadFileType="binary"
  />
  <JavascriptQuery
    id="saveAnswer"
    notificationDuration={4.5}
    query={include("../lib/saveAnswer.js", "string")}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <JavascriptQuery
    id="processBulkItems"
    notificationDuration={4.5}
    resourceName="JavascriptQuery"
    showSuccessToaster={false}
  />
  <State id="currentQuestion" value="null" />
  <Include src="./modalQuestion.rsx" />
  <Include src="./modalQuestionAnswer.rsx" />
  <Include src="./modalRelatedItems.rsx" />
  <Frame
    id="$main2"
    _disclosedFields={{ array: [] }}
    enableFullBleed={false}
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    style={{ ordered: [{ canvas: "rgb(251, 249, 249)" }] }}
    type="main"
  >
    <Module
      id="mainmenu2"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Breadcrumbs id="breadcrumbs1" itemMode="static" marginType="normal">
      <Option
        id="c9776"
        appTarget="f0bacc2e-30a5-11f0-817e-b73d5b28582f"
        itemType="page"
        label="Product Services"
        screenTargetId="list"
      >
        <Event
          id="2a27b038"
          event="click"
          method="openApp"
          params={{
            ordered: [
              { uuid: "cc50973a-58a9-11ef-9cb0-87e03f65eba2" },
              {
                options: {
                  ordered: [
                    {
                      queryParams: [
                        { ordered: [{ key: "_embed" }, { value: "true" }] },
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
      </Option>
      <Option
        id="b1007"
        appTarget="95d4727c-b0a5-11ef-ac92-47b7eb634059"
        itemType="custom"
        label="Service"
        screenTargetId="serviceDetails"
      />
    </Breadcrumbs>
    <Spacer id="spacer39" marginType="normal" />
    <Container
      id="group6"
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
          id="text1"
          marginType="normal"
          value={
            '## {{ serviceID.value > 0 ? service.value.Name : "New Service" }}'
          }
          verticalAlign="center"
        />
        <Button
          id="button21"
          disabled={
            '{{ isLoading.value || textServiceName.value.trim() == ""}}'
          }
          text="Save"
        >
          <Event
            id="2943c9dd"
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
            pluginId="saveService"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Text
          id="textMfrID"
          heightType="fill"
          marginType="normal"
          style={{
            fontSize: "h6Font",
            fontWeight: "h6Font",
            fontFamily: "h6Font",
            color: "surfaceSecondaryBorder",
          }}
          value={
            '{{ serviceID.value > 0 ? "> " + "PY-S-"+serviceID.value : "" }}'
          }
          verticalAlign="center"
        />
      </View>
    </Container>
    <Spacer id="spacer9" marginType="normal" />
    <Include src="./container14.rsx" />
    <Spacer id="spacer11" />
    <Button
      id="button39"
      disabled={'{{ isLoading.value || textServiceName.value.trim() == ""}}'}
      text="Save"
    >
      <Event
        id="a9a0a17c"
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
        pluginId="saveService"
        type="datasource"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Spacer id="spacer35" />
    <Container
      id="container16"
      _gap="0px"
      _type="stack"
      footerPadding="4px 12px"
      headerPadding="4px 12px"
      margin="0"
      padding="0"
      showBody={true}
      showBorder={false}
      style={{ ordered: [{ background: "canvas" }] }}
    >
      <Header>
        <Text
          id="containerTitle25"
          value="#### Container title"
          verticalAlign="center"
        />
      </Header>
      <View id="e40c7" viewKey="View 1">
        <Link
          id="link9"
          marginType="normal"
          text="Cancel and go Back"
          textSize="default"
        >
          <Event
            id="3ac5d466"
            event="click"
            method="openPage"
            params={{
              options: {
                passDataWith: "urlParams",
                queryParams: [{ key: "_embed", value: "true" }],
              },
              pageName: "list",
            }}
            pluginId=""
            type="util"
            waitMs="0"
            waitType="debounce"
          />
        </Link>
        <Text
          id="text18"
          horizontalAlign="right"
          style={{ ordered: [{ color: "surfaceSecondaryBorder" }] }}
          value={
            'Last Changed {{ service.value.LastChangeDate != null ? moment(service.value.LastChangeDate).format("M/D/YYYY h:mm A") : ""}} by {{ service.value.LastChangeUser }}'
          }
          verticalAlign="center"
        />
      </View>
    </Container>
  </Frame>
</Screen>

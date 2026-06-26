<Container
  id="containerSmallImage"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="0"
  hoistFetching={true}
  margin="0"
  padding="0"
  showBody={true}
  showBorder={false}
  showFooter="false"
  showHeader={true}
>
  <Header>
    <Text id="containerTitle29" value="**Icon**" verticalAlign="center" />
  </Header>
  <View id="e40c7" viewKey="View 1">
    <Image
      id="imageSmall"
      fit="contain"
      horizontalAlign="center"
      src={
        '{{ (tempSmallImage.value == null || tempSmallImage.value == "") ? "https://pyramydair.com/images/acc/soon.png" :  ((urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? (radioBrand.value == 2 ? "https://uatcdn.airgundepot.com/ay/airgundepot/" : "https://uat.pyrworkshop.com/images/services/") : (radioBrand.value == 2 ? "https://cdn.airgundepot.com/ay/airgundepot/" : "https://pyramydair.com/images/services/")) + tempSmallImage.value) }}'
      }
      style={{ ordered: [{ borderColor: "surfaceSecondaryBorder" }] }}
    >
      <Event
        id="1913cfa6"
        enabled="{{  service.value.SmallImage != null}}"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: '{{ (urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? (radioBrand.value == 2 ? "https://uatcdn.airgundepot.com/ay/airgundepot/" : "https://uat.pyrworkshop.com/images/services/") : (radioBrand.value == 2 ? "https://cdn.airgundepot.com/ay/airgundepot/" : "https://pyramydair.com/images/services/")) + tempSmallImage.value }}',
            },
          ],
        }}
        pluginId=""
        type="util"
        waitMs="0"
        waitType="debounce"
      />
    </Image>
    <FileDropzone
      id="fileSmallImage"
      _isUpgraded={true}
      accept="['jpg', 'jpeg,' 'png']"
      appendNewSelection={true}
      iconBefore="bold/programming-browser-search"
      label=""
      labelPosition="top"
      maxCount="1"
      maxSize="500kb"
      placeholder="Select or drag and drop"
    >
      <Event
        id="5780c60a"
        event="change"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (fileSmallImage.value.length == 0 || fileSmallImage.invalid) {\n  tempSmallImage.setValue(service.value.SmallImage);\n} else {\n  /*if (radioBrand.value == 2) {\n    query_image_upload_agd_aws.trigger({\n      additionalScope: {\n        fileName: fileSmallImage.value[0].name,\n        base64Data: fileSmallImage.value[0].base64Data\n      },\n      onSuccess: function (data) {\n        console.log(data);\n        tempSmallImage.setValue(fileSmallImage.value[0].name);\n      }\n    });    \n  } else {*/\n    query_image_upload_pyr.trigger({\n      additionalScope: {\n        file: fileSmallImage.value[0],\n        brand: radioBrand.value,\n        folder: radioBrand.value != 2 ? "/services" :  "/ay/airgundepot"\n        //fileName: fileSmallImage.value[0].name,\n        //base64Data: fileSmallImage.value[0].base64Data\n      },\n      onSuccess: function (data) {\n        console.log(data);\n        /*const s = service.value;\n        s.SmallImage = fileSmallImage.value[0].name;\n        service.setValue(s);*/\n        tempSmallImage.setValue(fileSmallImage.value[0].name);\n        if (radioBrand.value == 2) {\n          containerSmallImage.setShowFooter(true);\n        }\n      },\n      onFailure: function (error) {\n        utils.showNotification({title: "Image not uploaded", notificationType: "error"});\n      }\n    });\n  //}\n}',
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </FileDropzone>
  </View>
  <Footer>
    <ProgressCircle
      id="progressCircle1"
      horizontalAlign="center"
      indeterminate={true}
      value={60}
    />
    <Text
      id="text39"
      heightType="fixed"
      style={{ ordered: [{ color: "danger" }] }}
      value="**AGD images may take a few minutes to appear**"
      verticalAlign="center"
    />
  </Footer>
</Container>

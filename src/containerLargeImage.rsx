<Container
  id="containerLargeImage"
  _gap="0px"
  _type="stack"
  footerPadding="4px 12px"
  headerPadding="0"
  hoistFetching={true}
  margin="0"
  overflowType="hidden"
  padding="0"
  showBody={true}
  showBorder={false}
  showFooter="false"
  showHeader={true}
>
  <Header>
    <Text id="containerTitle28" value="**Banner**" verticalAlign="center" />
  </Header>
  <View id="e40c7" viewKey="View 1">
    <Image
      id="imageLarge"
      fit="contain"
      horizontalAlign="center"
      src={
        '{{ (tempLargeImage.value == null || tempLargeImage.value == "") ? "https://pyramydair.com/images/acc/soon.png" :  ((urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? (radioBrand.value == 2 ? "https://uatcdn.airgundepot.com/ay/airgundepot/" : "https://uat.pyrworkshop.com/images/services/") : (radioBrand.value == 2 ? "https://cdn.airgundepot.com/ay/airgundepot/" : "https://pyramydair.com/images/services/")) + tempLargeImage.value) }}'
      }
      style={{ ordered: [{ borderColor: "surfaceSecondaryBorder" }] }}
    >
      <Event
        id="deac1790"
        enabled="{{ tempLargeImage.value != null }}"
        event="click"
        method="openUrl"
        params={{
          ordered: [
            {
              url: '{{ (urlparams.href.startsWith("https://admin-uat.pyrworkshop.com") ? (radioBrand.value == 2 ? "https://uatcdn.airgundepot.com/ay/airgundepot/" : "https://uat.pyrworkshop.com/images/services/") : (radioBrand.value == 2 ? "https://cdn.airgundepot.com/ay/airgundepot/" : "https://pyramydair.com/images/services/")) + tempLargeImage.value }}',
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
      id="fileLargeImage"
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
        id="b79af1d1"
        event="parse"
        method="run"
        params={{
          ordered: [
            {
              src: 'if (fileLargeImage.value.length == 0 || fileLargeImage.invalid) {\n  tempLargeImage.setValue(service.value.LargeImage);\n} else {\n  /*if (radioBrand.value == 2) {\n    query_image_upload_agd_aws.trigger({\n      additionalScope: {\n        fileName: fileLargeImage.value[0].name,\n        base64Data: fileLargeImage.value[0].base64Data\n      },\n      onSuccess: function (data) {\n        console.log(data);\n        tempLargeImage.setValue(fileLargeImage.value[0].name);\n      }   \n    });\n  } else {*/\n    query_image_upload_pyr.trigger({\n      additionalScope: {\n        file: fileLargeImage.value[0],\n        brand: radioBrand.value,\n        folder: radioBrand.value != 2 ? "/services" :  "/ay/airgundepot"\n        //fileName: fileLargeImage.value[0].name,\n        //base64Data: fileLargeImage.value[0].base64Data\n      },\n      onSuccess: function (data) {\n        console.log(data);\n        /*const s = service.value;\n        s.LargeImage = fileLargeImage.value[0].name;\n        service.setValue(s);*/\n        imageLarge.setImageUrl("");\n        tempLargeImage.setValue(fileLargeImage.value[0].name);\n        if (radioBrand.value == 2) {\n          containerLargeImage.setShowFooter(true);\n        }  \n      },\n      onFailure: function (error) {\n        utils.showNotification({title: "Image not uploaded", notificationType: "error"});\n      }\n    });\n  //}\n}',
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
      id="progressCircle2"
      horizontalAlign="center"
      indeterminate={true}
      value={60}
    />
    <Text
      id="text38"
      heightType="fixed"
      style={{ ordered: [{ color: "danger" }] }}
      value="**AGD images may take a few minutes to appear**"
      verticalAlign="center"
    />
  </Footer>
</Container>

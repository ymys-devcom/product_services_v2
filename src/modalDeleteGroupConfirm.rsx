<ModalFrame
  id="modalDeleteGroupConfirm"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  overlayInteraction={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text id="modalTitle8" value="### Delete Group" verticalAlign="center" />
    <Button
      id="modalCloseButton9"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ map: { border: "transparent" } }}
      styleVariant="outline"
    >
      <Event
        id="2486b40e"
        event="click"
        method="setHidden"
        params={{ map: { hidden: true } }}
        pluginId="modalDeleteGroupConfirm"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="textDeleteConfirmation"
      style={{ map: { color: "danger" } }}
      value="**{{ groupDeleteWarning.value }}**"
      verticalAlign="center"
    />
  </Body>
  <Footer>
    <Container
      id="group3"
      _align="center"
      _flexWrap={true}
      _gap="0px"
      _justify="center"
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
        <Button
          id="button45"
          style={{}}
          styleVariant="outline"
          text={'{{ currentGroupID.value ? "No, cancel" : "Close" }}'}
        >
          <Event
            id="427c4324"
            event="click"
            method="hide"
            params={{}}
            pluginId="modalDeleteGroupConfirm"
            type="widget"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
        <Button
          id="button46"
          hidden="{{ !currentGroupID.value }}"
          text="Yes, delete"
        >
          <Event
            id="a66cb29b"
            event="click"
            method="trigger"
            params={{}}
            pluginId="deleteGroup"
            type="datasource"
            waitMs="0"
            waitType="debounce"
          />
        </Button>
      </View>
    </Container>
  </Footer>
</ModalFrame>

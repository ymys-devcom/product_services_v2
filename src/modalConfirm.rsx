<ModalFrame
  id="modalConfirm"
  footerPadding="8px 12px"
  headerPadding="8px 12px"
  hidden={true}
  hideOnEscape={true}
  isHiddenOnMobile={true}
  padding="8px 12px"
  showFooter={true}
  showHeader={true}
  showOverlay={true}
>
  <Header>
    <Text
      id="modalTitle6"
      value="### ⚠️ Unsaved changes"
      verticalAlign="center"
    />
    <Button
      id="modalCloseButton7"
      ariaLabel="Close"
      horizontalAlign="right"
      iconBefore="bold/interface-delete-1"
      style={{ ordered: [{ border: "transparent" }] }}
      styleVariant="outline"
    >
      <Event
        id="2c88d835"
        event="click"
        method="hide"
        params={{ ordered: [] }}
        pluginId="modalConfirm"
        type="widget"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Header>
  <Body>
    <Text
      id="text37"
      style={{ ordered: [{ color: "danger" }] }}
      value="**{{ confirmMessage.value }}**"
      verticalAlign="center"
    />
  </Body>
  <Footer>
    <Button
      id="buttonAddItem3"
      disabled=""
      iconBefore={
        '{{ isLoading.value ? "/icon:bold/interface-page-controller-loading-half" : "" }}'
      }
      text="Save & Close"
    >
      <Event
        id="98a4a15e"
        event="click"
        method="run"
        params={{
          ordered: [
            { src: "globalThis.onConfirmFn?.();\nmodalConfirm.hide();" },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
    <Button
      id="button41"
      style={{ ordered: [] }}
      styleVariant="outline"
      text="Discard"
    >
      <Event
        id="46caf04f"
        event="click"
        method="run"
        params={{
          ordered: [
            {
              src: "/*if (onCancelFn.value) {\n  await onCancelFn.value();\n}*/\nglobalThis.onCancelFn?.();\nmodalConfirm.hide();",
            },
          ],
        }}
        pluginId=""
        type="script"
        waitMs="0"
        waitType="debounce"
      />
    </Button>
  </Footer>
</ModalFrame>

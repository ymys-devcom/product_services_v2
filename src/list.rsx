<Screen
  id="list"
  _customShortcuts={[]}
  _hashParams={[]}
  _order={0}
  _searchParams={[]}
  browserTitle=""
  title="Product Services"
  urlSlug="list"
  uuid="b767e840-dd46-41c4-ab3b-f0ad122cee45"
>
  <AppStyles
    id="$migratedSinglePageAppStyles"
    css={include("../lib/$migratedSinglePageAppStyles.css", "string")}
  />
  <Frame
    id="$main"
    isHiddenOnDesktop={false}
    isHiddenOnMobile={false}
    padding="8px 12px"
    paddingType="normal"
    sticky={false}
    type="main"
  >
    <Module
      id="mainmenu1"
      margin="0"
      name="mainmenu"
      pageUuid="50d452ce-f68c-11ee-ac70-d7553e1d679c"
    />
    <Container
      id="container3"
      _direction="vertical"
      _gap="8px"
      _type="stack"
      footerPaddingType="normal"
      headerPadding="0"
      headerPaddingType="normal"
      hoistFetching={true}
      margin="0"
      marginType="normal"
      padding="0"
      paddingType="normal"
      showBody={true}
      showBorder={false}
      showHeader={true}
      style={{
        ordered: [
          { border: "canvas" },
          { background: "rgba(255, 255, 255, 0)" },
        ],
      }}
    >
      <Header>
        <Spacer id="spacer1" />
        <Text
          id="containerTitle3"
          _disclosedFields={{ array: ["color"] }}
          marginType="normal"
          style={{ ordered: [] }}
          value="### Product Services"
          verticalAlign="center"
        />
        <Spacer id="spacer2" />
      </Header>
      <View id="9da2e" viewKey="View 1">
        <Include src="./tabbedContainer3.rsx" />
      </View>
    </Container>
  </Frame>
</Screen>

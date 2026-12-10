# Carbon Theme Contract Flutter Library

**Carbon Theme Contract** defines the `CarbonThemeContract` interface, responsive/color/typography schemes, and semantic/component token contracts implemented by Carbon themes.

## Package Structure

- `lib/carbon_theme.dart`: InheritedWidget providing the active Carbon theme to descendants.
- `lib/carbon_theme_contract.dart`: Abstract contract implemented by all Carbon themes.
- `lib/theme/scheme/`: Color, responsive (grid/size/space), and typography schemes.
- `lib/theme/tokens/`: Semantic, material, and component token interfaces.
- `lib/config/`: Component configuration models (`CarbonThemeConfigModel`).

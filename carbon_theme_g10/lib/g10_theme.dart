//
// Software Name: Carbon Design System Flutter
// SPDX-License-Identifier: Apache-2.0
//

import 'package:carbon_global_raw_tokens/font_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme_contract.dart';
import 'package:carbon_theme_contract/carbon_tokens_provider.dart';
import 'package:carbon_theme_contract/theme/scheme/color/carbon_color_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_grid_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_size_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_space_scheme.dart';
import 'package:carbon_theme_contract/theme/scheme/typography/carbon_typography.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_components_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/material/carbon_material_color_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_border_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_color_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_elevation_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_font_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_grid_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_opacity_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_size_semantic_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_space_semantic_tokens.dart';
import 'package:carbon_theme_g10/components/g10_accordion_tokens.dart';
import 'package:carbon_theme_g10/components/g10_alertMessage_tokens.dart';
import 'package:carbon_theme_g10/components/g10_alert_tokens.dart';
import 'package:carbon_theme_g10/components/g10_badge_tokens.dart';
import 'package:carbon_theme_g10/components/g10_bar_tokens.dart';
import 'package:carbon_theme_g10/components/g10_bulletList_tokens.dart';
import 'package:carbon_theme_g10/components/g10_buttonMono_tokens.dart';
import 'package:carbon_theme_g10/components/g10_button_tokens.dart';
import 'package:carbon_theme_g10/components/g10_card_tokens.dart';
import 'package:carbon_theme_g10/components/g10_checkbox_tokens.dart';
import 'package:carbon_theme_g10/components/g10_chip_tokens.dart';
import 'package:carbon_theme_g10/components/g10_divider_tokens.dart';
import 'package:carbon_theme_g10/components/g10_icon_tokens.dart';
import 'package:carbon_theme_g10/components/g10_inputTag_tokens.dart';
import 'package:carbon_theme_g10/components/g10_linkMono_tokens.dart';
import 'package:carbon_theme_g10/components/g10_link_tokens.dart';
import 'package:carbon_theme_g10/components/g10_listItem_tokens.dart';
import 'package:carbon_theme_g10/components/g10_pinCodeInput_tokens.dart';
import 'package:carbon_theme_g10/components/g10_progressIndicatorMono_tokens.dart';
import 'package:carbon_theme_g10/components/g10_progressIndicator_tokens.dart';
import 'package:carbon_theme_g10/components/g10_radioButton_tokens.dart';
import 'package:carbon_theme_g10/components/g10_skeleton_tokens.dart';
import 'package:carbon_theme_g10/components/g10_switch_tokens.dart';
import 'package:carbon_theme_g10/components/g10_tag_tokens.dart';
import 'package:carbon_theme_g10/components/g10_textArea_tokens.dart';
import 'package:carbon_theme_g10/components/g10_textInput_tokens.dart';
import 'package:carbon_theme_g10/components/g10_typography_tokens.dart';
import 'package:carbon_theme_g10/g10_typography.dart';
import 'package:carbon_theme_g10/material/g10_material_color_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_border_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_color_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_elevation_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_font_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_grid_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_opacity_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_size_semantic_tokens.dart';
import 'package:carbon_theme_g10/semantic/g10_space_semantic_tokens.dart';
import 'package:material_ui/material_ui.dart';

typedef CarbonG10Theme = G10Theme;

/// Carbon Design System Gray 10 theme implementation.
class G10Theme implements CarbonThemeContract {
  final String? customFontFamily;

  G10Theme([this.customFontFamily]);

  @override
  String get name => 'Gray 10';

  @override
  CarbonMaterialColorTokens get materialColorTokens => const G10MaterialColorTokens();

  @override
  ThemeData get themeData => ThemeData(
        fontFamily: fontFamily,
        colorScheme: ColorScheme(
          brightness: Brightness.light,
          primary: materialColorTokens.primaryLight,
          onPrimary: materialColorTokens.onPrimaryLight,
          primaryContainer: materialColorTokens.primaryContainerLight,
          onPrimaryContainer: materialColorTokens.onPrimaryContainerLight,
          primaryFixed: materialColorTokens.primaryFixedLight,
          primaryFixedDim: materialColorTokens.primaryFixedDimLight,
          onPrimaryFixed: materialColorTokens.onPrimaryFixedLight,
          onPrimaryFixedVariant: materialColorTokens.onPrimaryFixedVariantLight,
          secondary: materialColorTokens.secondaryLight,
          onSecondary: materialColorTokens.onSecondaryLight,
          secondaryContainer: materialColorTokens.secondaryContainerLight,
          onSecondaryContainer: materialColorTokens.onSecondaryContainerLight,
          secondaryFixed: materialColorTokens.secondaryFixedLight,
          secondaryFixedDim: materialColorTokens.secondaryFixedDimLight,
          onSecondaryFixed: materialColorTokens.onSecondaryFixedLight,
          onSecondaryFixedVariant: materialColorTokens.onSecondaryFixedVariantLight,
          tertiary: materialColorTokens.tertiaryLight,
          onTertiary: materialColorTokens.onTertiaryLight,
          tertiaryContainer: materialColorTokens.tertiaryContainerLight,
          onTertiaryContainer: materialColorTokens.onTertiaryContainerLight,
          tertiaryFixed: materialColorTokens.tertiaryFixedLight,
          tertiaryFixedDim: materialColorTokens.tertiaryFixedDimLight,
          onTertiaryFixed: materialColorTokens.onTertiaryFixedLight,
          onTertiaryFixedVariant: materialColorTokens.onTertiaryFixedVariantLight,
          error: materialColorTokens.errorLight,
          onError: materialColorTokens.onErrorLight,
          errorContainer: materialColorTokens.errorContainerLight,
          onErrorContainer: materialColorTokens.onErrorContainerLight,
          surface: materialColorTokens.surfaceLight,
          onSurface: materialColorTokens.onSurfaceLight,
          surfaceDim: materialColorTokens.surfaceDimLight,
          surfaceBright: materialColorTokens.surfaceBrightLight,
          surfaceContainerLowest: materialColorTokens.surfContainerLowestLight,
          surfaceContainerLow: materialColorTokens.surfContainerLowLight,
          surfaceContainer: materialColorTokens.surfContainerLight,
          surfaceContainerHigh: materialColorTokens.surfContainerHighLight,
          surfaceContainerHighest: materialColorTokens.surfContainerHighestLight,
          onSurfaceVariant: materialColorTokens.onSurfaceVariantLight,
          outline: materialColorTokens.outlineLight,
          outlineVariant: materialColorTokens.outlineVariantLight,
          inverseSurface: materialColorTokens.inverseSurfaceLight,
          onInverseSurface: materialColorTokens.inverseOnSurfaceLight,
          inversePrimary: materialColorTokens.inversePrimaryLight,
          surfaceTint: materialColorTokens.surfaceTintLight,
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            fontSize: fontTokens.sizeBodyMediumMobile,
            fontWeight: fontTokens.weightBodyDefault,
            color: colorSemanticTokens.contentColorTokens.contentDefaultLight,
            fontFamily: fontFamily,
          ),
        ),
      );

  @override
  CarbonColorSemanticTokens get colorSemanticTokens => const G10ColorSemanticTokens();

  @override
  CarbonOpacitySemanticTokens get opacityTokens => G10OpacitySemanticTokens();

  @override
  CarbonBorderSemanticTokens get borderTokens => G10BorderSemanticTokens();

  @override
  CarbonElevationSemanticTokens get elevationTokens => G10ElevationSemanticTokens();

  @override
  CarbonSpaceSemanticTokens get spaceSemanticTokens => G10SpaceSemanticTokens();

  @override
  CarbonSizeSemanticTokens get sizeSemanticTokens => G10SizeSemanticTokens();

  @override
  CarbonGridSemanticTokens get gridSemanticTokens => G10GridSemanticTokens();

  @override
  CarbonFontSemanticTokens get fontTokens => G10FontSemanticTokens();

  @override
  String? get fontFamily => customFontFamily ?? FontRawTokens.fontFamilySans;

  @override
  String get packageName => 'carbon_theme_g10';

  @override
  CarbonColorScheme colorScheme(BuildContext context) {
    return CarbonColorScheme.fromContext(
      context: context,
      colorTokens: colorSemanticTokens,
    );
  }

  @override
  CarbonSpaceScheme spaceScheme(BuildContext context) {
    return CarbonSpaceScheme.fromContext(
      context: context,
      spaceTokens: spaceSemanticTokens,
    );
  }

  @override
  CarbonSizeScheme sizeScheme(BuildContext context) {
    return CarbonSizeScheme.fromContext(
      context: context,
      sizeTokens: sizeSemanticTokens,
    );
  }

  @override
  CarbonGridScheme gridScheme(BuildContext context) {
    return CarbonGridScheme.fromContext(
      context: context,
      gridTokens: gridSemanticTokens,
    );
  }

  @override
  CarbonTypography get typographyTokens => G10Typography();

  @override
  CarbonProvidersTokens providersTokens(BuildContext context) {
    return CarbonProvidersTokens(
      colorScheme: colorScheme(context),
      opacityTokens: opacityTokens,
      borderTokens: borderTokens,
      elevationTokens: elevationTokens,
      spaceTokens: spaceSemanticTokens,
      spaceScheme: spaceScheme(context),
      sizeTokens: sizeSemanticTokens,
      fontTokens: fontTokens,
    );
  }

  @override
  CarbonComponentsTokens componentsTokens(BuildContext context) {
    final providers = providersTokens(context);
    return CarbonComponentsTokens(
      accordion: G10AccordionTokens(providers),
      alert: G10AlertTokens(providers),
      alertMessage: G10AlertMessageTokens(providers),
      badge: G10BadgeTokens(providers),
      bar: G10BarTokens(providers),
      bulletList: G10BulletListTokens(providers),
      button: G10ButtonTokens(providers),
      buttonMono: G10ButtonMonoTokens(providers),
      card: G10CardTokens(providers),
      checkbox: G10CheckboxTokens(providers),
      chip: G10ChipTokens(providers),
      divider: G10DividerTokens(providers),
      icon: G10IconTokens(providers),
      inputTag: G10InputTagTokens(providers),
      link: G10LinkTokens(providers),
      linkMono: G10LinkMonoTokens(providers),
      controlListItem: G10ListItemTokens(providers),
      pinCodeInput: G10PinCodeInputTokens(providers),
      progressIndicator: G10ProgressIndicatorTokens(providers),
      progressIndicatorMono: G10ProgressIndicatorMonoTokens(providers),
      radioButton: G10RadioButtonTokens(providers),
      skeleton: G10SkeletonTokens(providers),
      switchButton: G10SwitchTokens(providers),
      tag: G10TagTokens(providers),
      textArea: G10TextAreaTokens(providers),
      textInput: G10TextInputTokens(providers),
      typography: G10TypographyTokens(providers),
    );
  }

  @override
  ThemeData get darkThemeData => ThemeData(
        fontFamily: fontFamily,
        colorScheme: ColorScheme(
          brightness: Brightness.dark,
          primary: materialColorTokens.primaryDark,
          onPrimary: materialColorTokens.onPrimaryDark,
          primaryContainer: materialColorTokens.primaryContainerDark,
          onPrimaryContainer: materialColorTokens.onPrimaryContainerDark,
          primaryFixed: materialColorTokens.primaryFixedDark,
          primaryFixedDim: materialColorTokens.primaryFixedDimDark,
          onPrimaryFixed: materialColorTokens.onPrimaryFixedDark,
          onPrimaryFixedVariant: materialColorTokens.onPrimaryFixedVariantDark,
          secondary: materialColorTokens.secondaryDark,
          onSecondary: materialColorTokens.onSecondaryDark,
          secondaryContainer: materialColorTokens.secondaryContainerDark,
          onSecondaryContainer: materialColorTokens.onSecondaryContainerDark,
          secondaryFixed: materialColorTokens.secondaryFixedDark,
          secondaryFixedDim: materialColorTokens.secondaryFixedDimDark,
          onSecondaryFixed: materialColorTokens.onSecondaryFixedDark,
          onSecondaryFixedVariant: materialColorTokens.onSecondaryFixedVariantDark,
          tertiary: materialColorTokens.tertiaryDark,
          onTertiary: materialColorTokens.onTertiaryDark,
          tertiaryContainer: materialColorTokens.tertiaryContainerDark,
          onTertiaryContainer: materialColorTokens.onTertiaryContainerDark,
          tertiaryFixed: materialColorTokens.tertiaryFixedDark,
          tertiaryFixedDim: materialColorTokens.tertiaryFixedDimDark,
          onTertiaryFixed: materialColorTokens.onTertiaryFixedDark,
          onTertiaryFixedVariant: materialColorTokens.onTertiaryFixedVariantDark,
          error: materialColorTokens.errorDark,
          onError: materialColorTokens.onErrorDark,
          errorContainer: materialColorTokens.errorContainerDark,
          onErrorContainer: materialColorTokens.onErrorContainerDark,
          surface: materialColorTokens.surfaceDark,
          onSurface: materialColorTokens.onSurfaceDark,
          surfaceDim: materialColorTokens.surfaceDimDark,
          surfaceBright: materialColorTokens.surfaceBrightDark,
          surfaceContainerLowest: materialColorTokens.surfContainerLowestDark,
          surfaceContainerLow: materialColorTokens.surfContainerLowDark,
          surfaceContainer: materialColorTokens.surfContainerDark,
          surfaceContainerHigh: materialColorTokens.surfContainerHighDark,
          surfaceContainerHighest: materialColorTokens.surfContainerHighestDark,
          onSurfaceVariant: materialColorTokens.onSurfaceVariantDark,
          outline: materialColorTokens.outlineDark,
          outlineVariant: materialColorTokens.outlineVariantDark,
          inverseSurface: materialColorTokens.inverseSurfaceDark,
          onInverseSurface: materialColorTokens.inverseOnSurfaceDark,
          inversePrimary: materialColorTokens.inversePrimaryDark,
          surfaceTint: materialColorTokens.surfaceTintDark,
        ),
        textTheme: TextTheme(
          bodyMedium: TextStyle(
            fontSize: fontTokens.sizeBodyMediumMobile,
            fontWeight: fontTokens.weightBodyDefault,
            color: colorSemanticTokens.contentColorTokens.contentDefaultDark,
            fontFamily: fontFamily,
          ),
        ),
      );
}

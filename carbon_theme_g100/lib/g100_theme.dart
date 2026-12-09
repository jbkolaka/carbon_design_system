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
import 'package:carbon_theme_g100/components/g100_accordion_tokens.dart';
import 'package:carbon_theme_g100/components/g100_alertMessage_tokens.dart';
import 'package:carbon_theme_g100/components/g100_alert_tokens.dart';
import 'package:carbon_theme_g100/components/g100_badge_tokens.dart';
import 'package:carbon_theme_g100/components/g100_bar_tokens.dart';
import 'package:carbon_theme_g100/components/g100_bulletList_tokens.dart';
import 'package:carbon_theme_g100/components/g100_buttonMono_tokens.dart';
import 'package:carbon_theme_g100/components/g100_button_tokens.dart';
import 'package:carbon_theme_g100/components/g100_card_tokens.dart';
import 'package:carbon_theme_g100/components/g100_checkbox_tokens.dart';
import 'package:carbon_theme_g100/components/g100_chip_tokens.dart';
import 'package:carbon_theme_g100/components/g100_divider_tokens.dart';
import 'package:carbon_theme_g100/components/g100_icon_tokens.dart';
import 'package:carbon_theme_g100/components/g100_inputTag_tokens.dart';
import 'package:carbon_theme_g100/components/g100_linkMono_tokens.dart';
import 'package:carbon_theme_g100/components/g100_link_tokens.dart';
import 'package:carbon_theme_g100/components/g100_listItem_tokens.dart';
import 'package:carbon_theme_g100/components/g100_pinCodeInput_tokens.dart';
import 'package:carbon_theme_g100/components/g100_progressIndicatorMono_tokens.dart';
import 'package:carbon_theme_g100/components/g100_progressIndicator_tokens.dart';
import 'package:carbon_theme_g100/components/g100_radioButton_tokens.dart';
import 'package:carbon_theme_g100/components/g100_skeleton_tokens.dart';
import 'package:carbon_theme_g100/components/g100_switch_tokens.dart';
import 'package:carbon_theme_g100/components/g100_tag_tokens.dart';
import 'package:carbon_theme_g100/components/g100_textArea_tokens.dart';
import 'package:carbon_theme_g100/components/g100_textInput_tokens.dart';
import 'package:carbon_theme_g100/components/g100_typography_tokens.dart';
import 'package:carbon_theme_g100/g100_typography.dart';
import 'package:carbon_theme_g100/material/g100_material_color_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_border_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_color_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_elevation_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_font_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_grid_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_opacity_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_size_semantic_tokens.dart';
import 'package:carbon_theme_g100/semantic/g100_space_semantic_tokens.dart';
import 'package:material_ui/material_ui.dart';

typedef CarbonG100Theme = G100Theme;

/// Carbon Design System Gray 100 theme implementation.
class G100Theme implements CarbonThemeContract {
  final String? customFontFamily;

  G100Theme([this.customFontFamily]);

  @override
  String get name => 'Gray 100';

  @override
  CarbonMaterialColorTokens get materialColorTokens => const G100MaterialColorTokens();

  @override
  ThemeData get themeData => ThemeData(
        fontFamily: fontFamily,
        colorScheme: ColorScheme(
          brightness: Brightness.dark,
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
  CarbonColorSemanticTokens get colorSemanticTokens => const G100ColorSemanticTokens();

  @override
  CarbonOpacitySemanticTokens get opacityTokens => G100OpacitySemanticTokens();

  @override
  CarbonBorderSemanticTokens get borderTokens => G100BorderSemanticTokens();

  @override
  CarbonElevationSemanticTokens get elevationTokens => G100ElevationSemanticTokens();

  @override
  CarbonSpaceSemanticTokens get spaceSemanticTokens => G100SpaceSemanticTokens();

  @override
  CarbonSizeSemanticTokens get sizeSemanticTokens => G100SizeSemanticTokens();

  @override
  CarbonGridSemanticTokens get gridSemanticTokens => G100GridSemanticTokens();

  @override
  CarbonFontSemanticTokens get fontTokens => G100FontSemanticTokens();

  @override
  String? get fontFamily => customFontFamily ?? FontRawTokens.fontFamilySans;

  @override
  String get packageName => 'carbon_theme_g100';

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
  CarbonTypography get typographyTokens => G100Typography();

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
      accordion: G100AccordionTokens(providers),
      alert: G100AlertTokens(providers),
      alertMessage: G100AlertMessageTokens(providers),
      badge: G100BadgeTokens(providers),
      bar: G100BarTokens(providers),
      bulletList: G100BulletListTokens(providers),
      button: G100ButtonTokens(providers),
      buttonMono: G100ButtonMonoTokens(providers),
      card: G100CardTokens(providers),
      checkbox: G100CheckboxTokens(providers),
      chip: G100ChipTokens(providers),
      divider: G100DividerTokens(providers),
      icon: G100IconTokens(providers),
      inputTag: G100InputTagTokens(providers),
      link: G100LinkTokens(providers),
      linkMono: G100LinkMonoTokens(providers),
      controlListItem: G100ListItemTokens(providers),
      pinCodeInput: G100PinCodeInputTokens(providers),
      progressIndicator: G100ProgressIndicatorTokens(providers),
      progressIndicatorMono: G100ProgressIndicatorMonoTokens(providers),
      radioButton: G100RadioButtonTokens(providers),
      skeleton: G100SkeletonTokens(providers),
      switchButton: G100SwitchTokens(providers),
      tag: G100TagTokens(providers),
      textArea: G100TextAreaTokens(providers),
      textInput: G100TextInputTokens(providers),
      typography: G100TypographyTokens(providers),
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

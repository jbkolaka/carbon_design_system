//
// Software Name: Carbon Design System Flutter
// SPDX-FileCopyrightText: Copyright (c) IBM Corp.
// SPDX-License-Identifier: Apache-2.0
//
// This software is distributed under the Apache-2.0 license,
// the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//

// Carbon v11 Gray 100 theme tokens
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_tokens_provider.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_aiLabel_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100AiLabelTokens extends CarbonAiLabelTokens {
  final CarbonProvidersTokens providersTokens;

  G100AiLabelTokens(this.providersTokens);

  @override
  Color get colorBgInline => providersTokens.colorScheme.layer01;
  @override
  Color get colorBorderInline => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorTextInline => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorIconInline => providersTokens.colorScheme.iconPrimary;
  @override
  Color get colorPillBg => providersTokens.colorScheme.isDarkTheme ? const Color(0xFF161616) : const Color(0xFFF4F4F4);
  @override
  Color get colorPillGradientStart => providersTokens.colorScheme.isDarkTheme ? const Color(0xFF0F62FE) : const Color(0xFF161616);
  @override
  Color get colorPillGradientEnd => providersTokens.colorScheme.isDarkTheme ? const Color(0xFF0062FF) : const Color(0xFF393939);
  @override
  Color get colorPillContent => providersTokens.colorScheme.isDarkTheme ? providersTokens.colorScheme.textPrimary : providersTokens.colorScheme.textInverse;
  @override
  Color get colorPanelBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorPanelBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get sizePanelMaxWidth => 320.0;
  @override
  double get borderRadius => providersTokens.borderTokens.radiusNone;
  @override
  double get spacePaddingCompactInline => DimensionRawTokens.spacing03;
  @override
  double get spacePaddingCompactBlock => DimensionRawTokens.spacing02;
  @override
  double get spacePaddingStandardInline => DimensionRawTokens.spacing04;
  @override
  double get spacePaddingStandardBlock => DimensionRawTokens.spacing03;
  @override
  double get spacePaddingPanel => DimensionRawTokens.spacing05;
  @override
  double get spaceColumnGap => DimensionRawTokens.spacing02;
  @override
  double get spaceRowGap => DimensionRawTokens.spacing04;
}

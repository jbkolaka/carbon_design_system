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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_contentSwitcher_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100ContentSwitcherTokens extends CarbonContentSwitcherTokens {
  final CarbonProvidersTokens providersTokens;

  G100ContentSwitcherTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorSelectedBg => providersTokens.colorScheme.bgInverseHigh;
  @override
  Color get colorHoverBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderStrong01;
  @override
  Color get colorText => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorSelectedText => providersTokens.colorScheme.textInverse;
  @override
  Color get colorDisabledText => providersTokens.colorScheme.textDisabled;
  @override
  double get sizeHeightSmall => DimensionRawTokens.spacing07;
  @override
  double get sizeHeightMedium => DimensionRawTokens.spacing08;
  @override
  double get sizeHeightLarge => DimensionRawTokens.spacing09;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get spacePaddingInline => DimensionRawTokens.spacing05;
  @override
  double get spaceIconGap => DimensionRawTokens.spacing03;
  @override
  double get borderWidth => providersTokens.borderTokens.widthDefault;
  @override
  double get borderRadius => providersTokens.borderTokens.radiusNone;
}

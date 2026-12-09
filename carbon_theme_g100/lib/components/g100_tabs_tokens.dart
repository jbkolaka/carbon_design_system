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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_tabs_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100TabsTokens extends CarbonTabsTokens {
  final CarbonProvidersTokens providersTokens;

  G100TabsTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.background;
  @override
  Color get colorTabHoverBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorSelectedBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorIndicator => providersTokens.colorScheme.borderInteractive;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorText => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorTextSelected => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorIcon => providersTokens.colorScheme.iconPrimary;
  @override
  double get sizeHeightSmall => DimensionRawTokens.spacing08;
  @override
  double get sizeHeightMedium => DimensionRawTokens.spacing09;
  @override
  double get sizeHeightLarge => DimensionRawTokens.spacing10;
  @override
  double get sizeIndicatorWidth => DimensionRawTokens.spacing01;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get spacePaddingInline => DimensionRawTokens.spacing05;
  @override
  double get spacePaddingBlock => DimensionRawTokens.spacing03;
  @override
  double get spaceIconGap => DimensionRawTokens.spacing03;
}

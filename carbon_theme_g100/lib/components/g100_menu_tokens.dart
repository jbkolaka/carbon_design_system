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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_menu_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100MenuTokens extends CarbonMenuTokens {
  final CarbonProvidersTokens providersTokens;

  G100MenuTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorItemHoverBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorItemActiveBg => providersTokens.colorScheme.actionSelected;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorDivider => providersTokens.colorScheme.borderSubtle00;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSecondary => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorTextDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorTextDanger => providersTokens.colorScheme.supportError;
  @override
  Color get colorIcon => providersTokens.colorScheme.iconPrimary;
  @override
  double get sizeItemHeightSmall => DimensionRawTokens.spacing07;
  @override
  double get sizeItemHeightMedium => DimensionRawTokens.spacing08;
  @override
  double get sizeItemHeightLarge => DimensionRawTokens.spacing09;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get spacePaddingInline => DimensionRawTokens.spacing05;
  @override
  double get borderRadius => providersTokens.borderTokens.radiusNone;
  @override
  double get elevation => providersTokens.elevationTokens.raised;
}

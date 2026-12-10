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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_containedList_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100ContainedListTokens extends CarbonContainedListTokens {
  final CarbonProvidersTokens providersTokens;

  G100ContainedListTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorHeaderBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSecondary => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorTextDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorRowHover => providersTokens.colorScheme.layer02;
  @override
  double get sizeHeaderHeight => DimensionRawTokens.spacing09;
  @override
  double get sizeItemSmall => DimensionRawTokens.spacing07;
  @override
  double get sizeItemMedium => DimensionRawTokens.spacing08;
  @override
  double get sizeItemLarge => DimensionRawTokens.spacing09;
  @override
  double get sizeItemXLarge => DimensionRawTokens.spacing10;
  @override
  double get spacePaddingInline => DimensionRawTokens.spacing05;
}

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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_dataTable_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100DataTableTokens extends CarbonDataTableTokens {
  final CarbonProvidersTokens providersTokens;

  G100DataTableTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorHeaderBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorRowHoverBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorRowSelectedBg => providersTokens.colorScheme.actionSelected;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSecondary => providersTokens.colorScheme.textSecondary;
  @override
  double get sizeHeaderHeight => DimensionRawTokens.spacing07;
  @override
  double get sizeRowHeight => DimensionRawTokens.spacing07;
  @override
  double get spaceCellPaddingInline => DimensionRawTokens.spacing05;
  @override
  double get borderWidth => providersTokens.borderTokens.widthDefault;
}

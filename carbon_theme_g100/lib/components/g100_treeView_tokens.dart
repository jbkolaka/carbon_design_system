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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_treeView_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100TreeViewTokens extends CarbonTreeViewTokens {
  final CarbonProvidersTokens providersTokens;

  G100TreeViewTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorRowHoverBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorRowSelectedBg => providersTokens.colorScheme.actionSelected;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSelected => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorIcon => providersTokens.colorScheme.iconPrimary;
  @override
  double get sizeRowSmall => DimensionRawTokens.spacing07;
  @override
  double get sizeRowMedium => DimensionRawTokens.spacing08;
  @override
  double get sizeRowLarge => DimensionRawTokens.spacing09;
  @override
  double get sizeDisclosure => DimensionRawTokens.spacing06;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get spaceRowPaddingInline => DimensionRawTokens.spacing03;
  @override
  double get spaceIndent => DimensionRawTokens.spacing05;
  @override
  double get spaceIconGap => DimensionRawTokens.spacing03;
}

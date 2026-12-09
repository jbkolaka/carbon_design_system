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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_uiShell_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100UiShellTokens extends CarbonUiShellTokens {
  final CarbonProvidersTokens providersTokens;

  G100UiShellTokens(this.providersTokens);

  @override
  Color get colorHeaderBg => providersTokens.colorScheme.bgInverseHigh;
  @override
  Color get colorHeaderBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorPanelBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorPanelBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSecondary => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorNavSelectedBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorNavHoverBg => providersTokens.colorScheme.layer02;
  @override
  Color get colorIcon => providersTokens.colorScheme.iconPrimary;
  @override
  double get sizeHeaderHeight => DimensionRawTokens.spacing09;
  @override
  double get sizePanelWidth => 256.0;
  @override
  double get sizeRailWidth => DimensionRawTokens.spacing09;
  @override
  double get sizeNarrowViewport => 672.0;
  @override
  double get sizeHeaderIcon => DimensionRawTokens.spacing06;
  @override
  double get spacePaddingInline => DimensionRawTokens.spacing05;
}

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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_tile_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100TileTokens extends CarbonTileTokens {
  final CarbonProvidersTokens providersTokens;

  G100TileTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorBgDisabled => providersTokens.colorScheme.layer01;
  @override
  Color get colorLabel => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorTitle => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorDescription => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorTextDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  double get spacePadding => DimensionRawTokens.spacing05;
  @override
  double get spaceGap => DimensionRawTokens.spacing03;
}

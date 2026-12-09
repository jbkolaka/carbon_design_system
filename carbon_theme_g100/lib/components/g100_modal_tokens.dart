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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_modal_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100ModalTokens extends CarbonModalTokens {
  final CarbonProvidersTokens providersTokens;

  G100ModalTokens(this.providersTokens);

  @override
  Color get colorBg => providersTokens.colorScheme.layer01;
  @override
  Color get colorOverlay => providersTokens.colorScheme.overlay;
  @override
  Color get colorBorder => providersTokens.colorScheme.borderSubtle01;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSecondary => providersTokens.colorScheme.textSecondary;
  @override
  Color get colorIcon => providersTokens.colorScheme.iconPrimary;
  @override
  double get spacePadding => DimensionRawTokens.spacing05;
  @override
  double get borderRadius => providersTokens.borderTokens.radiusNone;
  @override
  double get sizeWidthSmall => 448.0;
  @override
  double get sizeWidthMedium => 640.0;
  @override
  double get sizeWidthLarge => 800.0;
}

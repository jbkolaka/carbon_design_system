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
import 'package:carbon_theme_contract/theme/tokens/components/carbon_stepProgressIndicator_tokens.dart';
import 'package:material_ui/material_ui.dart';

class G100StepProgressIndicatorTokens extends CarbonStepProgressIndicatorTokens {
  final CarbonProvidersTokens providersTokens;

  G100StepProgressIndicatorTokens(this.providersTokens);

  @override
  Color get colorComplete => providersTokens.colorScheme.interactive;
  @override
  Color get colorCurrent => providersTokens.colorScheme.interactive;
  @override
  Color get colorIncomplete => providersTokens.colorScheme.borderStrong01;
  @override
  Color get colorInvalid => providersTokens.colorScheme.supportError;
  @override
  Color get colorDisabled => providersTokens.colorScheme.textDisabled;
  @override
  Color get colorText => providersTokens.colorScheme.textPrimary;
  @override
  Color get colorTextSecondary => providersTokens.colorScheme.textSecondary;
  @override
  double get sizeIcon => DimensionRawTokens.spacing05;
  @override
  double get sizeLineThickness => DimensionRawTokens.spacing01;
  @override
  double get spaceStepGap => DimensionRawTokens.spacing03;
}

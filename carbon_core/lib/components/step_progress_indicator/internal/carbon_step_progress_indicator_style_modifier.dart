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

/// @nodoc
library;

import 'package:carbon_core/components/step_progress_indicator/carbon_step_progress_indicator.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonStepProgressIndicator] and [CarbonProgressStep].
class CarbonStepProgressIndicatorStyleModifier {
  static Color getIconColor(
    BuildContext context, {
    required CarbonProgressStepState state,
    required bool disabled,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .stepProgressIndicator;
    if (disabled) return tokens.colorDisabled;
    return switch (state) {
      CarbonProgressStepState.complete => tokens.colorComplete,
      CarbonProgressStepState.current => tokens.colorCurrent,
      CarbonProgressStepState.invalid => tokens.colorInvalid,
      CarbonProgressStepState.incomplete => tokens.colorIncomplete,
    };
  }

  static Color getLabelColor(
    BuildContext context, {
    required CarbonProgressStepState state,
    required bool disabled,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .stepProgressIndicator;
    if (disabled) return tokens.colorDisabled;
    if (state == CarbonProgressStepState.invalid) return tokens.colorInvalid;
    return tokens.colorText;
  }

  static Color getSecondaryLabelColor(
    BuildContext context, {
    required CarbonProgressStepState state,
    required bool disabled,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .stepProgressIndicator;
    if (disabled) return tokens.colorDisabled;
    if (state == CarbonProgressStepState.invalid) return tokens.colorInvalid;
    return tokens.colorTextSecondary;
  }

  static Color getLineColor(
    BuildContext context, {
    required bool isActive,
    required bool disabled,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .stepProgressIndicator;
    if (disabled) return tokens.colorDisabled;
    return isActive ? tokens.colorComplete : tokens.colorIncomplete;
  }
}

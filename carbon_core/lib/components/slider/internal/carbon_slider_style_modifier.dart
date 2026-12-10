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

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonSlider].
class CarbonSliderStyleModifier {
  static Color getActiveColor(
    BuildContext context, {
    required bool disabled,
    required bool invalid,
    required bool warn,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).slider;
    final colors = theme.colorScheme(context);
    if (disabled) return tokens.colorThumbDisabled;
    if (invalid) return colors.supportError;
    if (warn) return colors.supportWarning;
    return tokens.colorActiveTrack;
  }

  static Color getInputBorderColor(
    BuildContext context, {
    required bool focused,
    required bool invalid,
    required bool warn,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).slider;
    final colors = theme.colorScheme(context);
    if (invalid) return colors.supportError;
    if (warn) return colors.supportWarning;
    if (focused) return colors.focus;
    return tokens.colorBorder;
  }
}

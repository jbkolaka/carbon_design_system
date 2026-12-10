/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 * //
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 * //
 * // Software description: Flutter library of reusable graphical components
 * //
 */

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonNavigationBarBackgroundColorModifier {
  final BuildContext context;

  CarbonNavigationBarBackgroundColorModifier(this.context);

  /// Returns the navigation bar background color based on translucency and the current theme (light/dark).
  Color getBackgroundColor(bool isTranslucent) {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    if (isTranslucent) {
      return barTheme.colorBgTranslucent;
    } else {
      return barTheme.colorBgOpaque;
    }
  }
}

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

import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonNavigationBarBorderModifier {
  final BuildContext context;

  CarbonNavigationBarBorderModifier(this.context);

  /// Returns the top border applied to the navigation bar (color/width derived from theme border tokens).
  Border getBorderNavigationBar() {
    final theme = CarbonTheme.of(context);
    return Border(
      top: BorderSide(
        color: theme.colorScheme(context).borderMinimal,
        width: 1,
      ),
    );
  }

  /// Returns an [ImageFilter] blur applied behind the navigation bar (sigma values derived from bar tokens).
  ImageFilter getBlurNavigationBar() {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    return ImageFilter.blur(
      sigmaX: barTheme.effectBgBlur.toDouble(),
      sigmaY: barTheme.effectBgBlur.toDouble(),
    );
  }
}

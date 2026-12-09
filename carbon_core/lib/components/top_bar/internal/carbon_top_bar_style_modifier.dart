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

import 'dart:ui';

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply the right style(background, border, blur) associated to the theme mode
class CarbonTopBarStyleModifier {
  final BuildContext context;

  CarbonTopBarStyleModifier(this.context);

  /// Returns the background color of the navigation bar depending on translucency and theme.
  Color getBackgroundColor(bool isTranslucent) {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    if (isTranslucent) {
      return barTheme.colorBgTranslucent;
    } else {
      return barTheme.colorBgOpaque;
    }
  }

  /// Returns a Border applied to the bottom of the top app bar.
  /// The BorderSide's color and width are derived from the current theme's border tokens.
  Border getBorder() {
    final theme = CarbonTheme.of(context);
    return Border(
      bottom: BorderSide(
        color: theme.colorScheme(context).borderMinimal,
        width: 1,
      ),
    );
  }

  /// Returns an ImageFilter that applies a background blur for the top app bar.
  ImageFilter getBlurEffect() {
    final barTheme = CarbonTheme.of(context).componentsTokens(context).bar;
    return ImageFilter.blur(
      sigmaX: barTheme.effectBgBlur.toDouble(),
      sigmaY: barTheme.effectBgBlur.toDouble(),
    );
  }
}

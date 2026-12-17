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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonTagControlBorderModifier {
  final BuildContext context;

  CarbonTagControlBorderModifier(this.context);

  /// Static method to get the border radius for a tag based on the border parameter.
  /// Returns a [BorderRadius] object with the appropriate radius value.
  static BorderRadius getBorderRadius(
    BuildContext context,
    bool roundedCorners,
  ) {
    final tag = CarbonTheme.of(context).componentsTokens(context).tag;
    switch (roundedCorners) {
      case true:
        return BorderRadius.circular(tag.borderRadius);
      case false:
        return BorderRadius.circular(
          CarbonTheme.of(context).borderTokens.radiusNone,
        );
    }
  }
}

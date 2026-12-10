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

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A utility class that provides text styling for the `CarbonToolbarTop` component.
///
/// This class centralizes the logic for determining the text style of actions
/// based on their enabled or disabled state.
class CarbonToolbarTopTextStyleModifier {
  final BuildContext context;

  CarbonToolbarTopTextStyleModifier(this.context);

  /// Returns the [TextStyle] for a text-based action in the toolbar.
  TextStyle getTextActionStyle(VoidCallback? onActionPressed, bool isPressed) {
    final enabledColorToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button
        .colorContentMinimalEnabled;
    final disabledColorToken = CarbonTheme.of(context)
        .componentsTokens(context)
        .button
        .colorContentMinimalDisabled;
    final pressedColor = CarbonTheme.of(context)
        .colorScheme(context)
        .actionPressed;

    return CarbonTheme.of(context).typographyTokens
        .typeLabelDefaultMedium(context)
        .copyWith(
          color: (onActionPressed != null && !isPressed)
              ? enabledColorToken
              : (onActionPressed != null && isPressed)
              ? pressedColor
              : disabledColorToken,
          fontSize:
              DimensionRawTokens.dimension200 +
              DimensionRawTokens.dimensionOutOfSystem25,
          letterSpacing: -0.43,
        );
  }
}

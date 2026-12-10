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
import 'package:carbon_core/components/tag/internal/carbon_tag_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonInputTagControlIconColorModifier {
  final BuildContext context;

  CarbonInputTagControlIconColorModifier(this.context);

  /// Returns the icon color based on input tag state
  Color? getIconColor(CarbonTagControlState state) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).inputTag;

    // Assuming selected icon color == tick color
    switch (state) {
      case CarbonTagControlState.enabled:
        return tagToken.colorContentEnabled;
      case CarbonTagControlState.disabled:
        return CarbonTheme.of(context).colorScheme(context).actionDisabled;
      case CarbonTagControlState.hovered:
        return tagToken.colorContentHover;
      case CarbonTagControlState.pressed:
        return tagToken.colorContentPressed;
      case CarbonTagControlState.focused:
        return tagToken.colorContentFocus;
    }
  }
}

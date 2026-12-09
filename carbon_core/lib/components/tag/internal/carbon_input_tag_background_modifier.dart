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
import 'package:carbon_core/components/tag/internal/carbon_tag_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Used to apply the right background color associated to the state
class CarbonInputTagControlBackgroundColorModifier {
  final BuildContext context;

  CarbonInputTagControlBackgroundColorModifier(this.context);

  Color? getBackgroundColor(CarbonTagControlState state) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).inputTag;

    switch (state) {
      case CarbonTagControlState.enabled:
        return tagToken.colorBgEnabled;
      case CarbonTagControlState.disabled:
        return null;
      case CarbonTagControlState.hovered:
        return tagToken.colorBgHover;
      case CarbonTagControlState.pressed:
        return tagToken.colorBgPressed;
      case CarbonTagControlState.focused:
        return tagToken.colorBgFocus;
    }
  }
}

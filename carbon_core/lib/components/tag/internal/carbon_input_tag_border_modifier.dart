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
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_control_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// A class that provides the border color for the CarbonInputTag based on its state
class CarbonInputTagControlBorderModifier {
  final BuildContext context;

  CarbonInputTagControlBorderModifier(this.context);

  /// Gets the borderSide based on the tag state
  Border? getBorder(CarbonTagControlState state) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).inputTag;

    switch (state) {
      case CarbonTagControlState.enabled:
        return CarbonBorder().borderAll(
          color: tagToken.colorBorderEnabled,
          width: tagToken.borderWidthDefault,
        );
      case CarbonTagControlState.disabled:
        return CarbonBorder().borderAll(
          color: CarbonTheme.of(context).colorScheme(context).actionDisabled,
          width: tagToken.borderWidthDefault,
        );
      case CarbonTagControlState.hovered:
        return CarbonBorder().borderAll(
          color: tagToken.colorBorderHover,
          width: tagToken.borderWidthDefaultInteraction,
        );
      case CarbonTagControlState.pressed:
        return CarbonBorder().borderAll(
          color: tagToken.colorBorderPressed,
          width: tagToken.borderWidthDefaultInteraction,
        );
      case CarbonTagControlState.focused:
        return CarbonBorder().borderAll(
          color: tagToken.colorBorderFocus,
          width: CarbonTheme.of(context).borderTokens.widthFocusInset,
        );
    }
  }
}

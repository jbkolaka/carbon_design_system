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
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_control_state.dart';
import 'package:carbon_core/components/tag/internal/carbon_tag_status_modifier.dart';
import 'package:carbon_core/components/tag/carbon_tag.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonTagStyleModifier {
  final BuildContext context;

  CarbonTagStyleModifier(this.context);

  /// Returns the text style based on tag state for tag text
  TextStyle buildTagTextStyle({
    required CarbonTagAppearance appearance,
    CarbonIconStatus? status,
    CarbonTagSize? size,
    bool isLoading = false,
    bool isEnabled = false,
  }) {
    return size == CarbonTagSize.defaultSize
        ? CarbonTheme.of(context).typographyTokens
              .typeLabelStrongMedium(context)
              .copyWith(
                color: CarbonTagStatusModifier(
                  context,
                ).getStatusTextColor(status, appearance, isLoading, isEnabled),
              )
        : CarbonTheme.of(context).typographyTokens
              .typeLabelModerateSmall(context)
              .copyWith(
                color: CarbonTagStatusModifier(
                  context,
                ).getStatusTextColor(status, appearance, isLoading, isEnabled),
              );
  }

  /// Returns the text color based on tag state for tag input
  Color? getTextColor(CarbonTagControlState state) {
    final tagToken = CarbonTheme.of(context).componentsTokens(context).inputTag;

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

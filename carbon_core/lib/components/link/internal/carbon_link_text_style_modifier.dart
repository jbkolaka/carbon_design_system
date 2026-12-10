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
import 'package:carbon_core/components/link/internal/carbon_link_control_state.dart';
import 'package:carbon_core/components/link/carbon_link.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

class CarbonLinkTextStyleModifier {
  final BuildContext context;

  CarbonLinkTextStyleModifier(this.context);

  /// Returns the text style based on the size of link
  TextStyle buildLinkTextStyle({required CarbonLinkSize size}) {
    return size == CarbonLinkSize.defaultSize
        ? CarbonTheme.of(context).typographyTokens.typeLabelStrongLarge(context)
        : CarbonTheme.of(context).typographyTokens
              .typeLabelStrongMedium(context);
  }

  /// Returns the text color based on link state
  TextDecoration? getTextDecorationStatus(
    CarbonLinkControlState state,
    bool isTextOnly,
  ) {
    if (isTextOnly) {
      return TextDecoration.underline;
    } else {
      switch (state) {
        case CarbonLinkControlState.enabled:
          return null;
        case CarbonLinkControlState.hovered:
        case CarbonLinkControlState.focused:
        case CarbonLinkControlState.pressed:
        case CarbonLinkControlState.disabled:
          return TextDecoration.underline;
      }
    }
  }
}

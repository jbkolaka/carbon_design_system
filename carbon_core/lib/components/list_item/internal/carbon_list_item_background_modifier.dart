/*
 * // Software Name: Carbon Design System Flutter
 * // SPDX-FileCopyrightText: Copyright (c) IBM Corp.
 * // SPDX-License-Identifier: Apache-2.0
 *
 * // This software is distributed under the Apache-2.0 license,
 * // the text of which is available at https://www.apache.org/licenses/LICENSE-2.0
 * // or see the "LICENSE" file for more details.
 *
 * // Software description: Flutter library of reusable graphical components
 *
 */

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_state.dart';
import 'package:carbon_core/components/list_item/internal/carbon_list_item_types.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Resolves the background color for [CarbonListItem] from its state and
/// [CarbonListItemDecoration].
class CarbonListItemBackgroundModifier {
  final BuildContext context;

  CarbonListItemBackgroundModifier(this.context);

  /// Resolves the background color from [state] and [decoration].
  Color getBackgroundColor(
    CarbonListItemControlState state,
    CarbonListItemDecoration decoration,
  ) {
    final colorScheme = CarbonTheme.of(context).colorScheme(context);

    final isBackground = decoration is CarbonListItemDecorationBackground;
    final showsInteractionBackground =
        decoration is CarbonListItemDecorationBackgroundOnInteraction ||
        decoration is CarbonListItemDecorationOutlined ||
        decoration is CarbonListItemDecorationOutlinedOnInteraction;
    final hasBackground = isBackground || showsInteractionBackground;

    if (!hasBackground) {
      return ColorRawTokens.transparent;
    }

    return switch (state) {
      // Persistent background uses the same base fill for enabled and disabled.
      CarbonListItemControlState.enabled ||
      CarbonListItemControlState.disabled =>
        isBackground
            ? colorScheme.actionSupportEnabled
            : ColorRawTokens.transparent,
      CarbonListItemControlState.hovered => colorScheme.actionSupportHover,
      CarbonListItemControlState.pressed => colorScheme.actionSupportPressed,
      CarbonListItemControlState.focused => colorScheme.actionSupportFocus,
    };
  }
}

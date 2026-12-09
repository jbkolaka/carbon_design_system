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
import 'package:carbon_core/components/list_item/internal/carbon_list_item_state.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Modifier class that resolves the color of an [CarbonListItem] navigation
/// indicator (chevron next, chevron previous, external link icon) based on
/// the item's current [CarbonListItemControlState].
///
/// When the item is disabled, callers render the indicator with
/// `contentDisabled` (as for any dimmed content); [indicatorColor] itself
/// maps [CarbonListItemControlState.disabled] to `actionDisabled` as a
/// fallback for state-driven callers.
///
/// Example usage:
/// ```dart
/// final color = CarbonListItemIndicatorModifier(context)
///     .indicatorColor(listItemState);
/// ```
class CarbonListItemIndicatorModifier {
  CarbonListItemIndicatorModifier(this.context);

  final BuildContext context;

  /// Resolves the indicator color for the given [state].
  ///
  /// - [CarbonListItemControlState.enabled]  → `colorChevronEnabled` from link tokens
  /// - [CarbonListItemControlState.hovered]  → `actionHover` from color scheme
  /// - [CarbonListItemControlState.pressed]  → `actionPressed` from color scheme
  /// - [CarbonListItemControlState.focused]  → `actionFocus` from color scheme
  /// - [CarbonListItemControlState.disabled] → `actionDisabled` from color scheme
  Color indicatorColor(CarbonListItemControlState state) {
    final colorScheme = CarbonTheme.of(context).colorScheme(context);
    final linkTokens = CarbonTheme.of(context).componentsTokens(context).link;
    return switch (state) {
      CarbonListItemControlState.enabled => linkTokens.colorChevronEnabled,
      CarbonListItemControlState.hovered => colorScheme.actionHover,
      CarbonListItemControlState.pressed => colorScheme.actionPressed,
      CarbonListItemControlState.focused => colorScheme.actionFocus,
      CarbonListItemControlState.disabled => colorScheme.actionDisabled,
    };
  }
}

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
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Resolves foreground (text / icon) colors for [CarbonListItem] based on its
/// current [CarbonListItemControlState].
///
/// Two color roles are exposed:
/// - [contentColor] — used for the primary label, extra label and overline.
/// - [mutedColor]   — used for secondary text (overline, description).
///
/// When the item is [CarbonListItemControlState.disabled], **both** roles return
/// `contentDisabled` so every piece of content appears uniformly dimmed.
class CarbonListItemForegroundModifier {
  CarbonListItemForegroundModifier(this.context);

  final BuildContext context;

  /// Primary foreground color (label, extra label).
  /// Returns [contentDisabled] when the item is disabled.
  Color contentColor(bool enable) {
    final colorScheme = CarbonTheme.of(context).colorScheme(context);
    return enable ? colorScheme.contentDefault : colorScheme.contentDisabled;
  }

  /// Muted foreground color (overline, description).
  /// Returns [contentDisabled] when the item is disabled.
  Color mutedColor(bool enable) {
    final colorScheme = CarbonTheme.of(context).colorScheme(context);
    return enable ? colorScheme.contentMuted : colorScheme.contentDisabled;
  }
}

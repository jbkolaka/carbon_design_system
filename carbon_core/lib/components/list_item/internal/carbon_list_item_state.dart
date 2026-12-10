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

/// Represents the interaction state of an [CarbonListItem] or [CarbonSmallListItem].
///
/// Exposed to custom content builders (`labelContent`, `belowTextContent`,
/// `bottomContent`, leading/trailing `Content` slots) so they can adapt their
/// appearance to the current interaction state.
enum CarbonListItemControlState {
  /// Default interactive state.
  enabled,

  /// A pointer is hovering over the item.
  hovered,

  /// The item is being pressed.
  pressed,

  /// The item is disabled (`enable = false`).
  disabled,

  /// The item has keyboard focus.
  focused,
}

/// A class that determines the current state of an [CarbonListItem].
class CarbonListItemControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isFocused;

  CarbonListItemControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isFocused = false,
  });

  /// Determines the current material state of the control.
  CarbonListItemControlState determineControlState() {
    if (!enabled) return CarbonListItemControlState.disabled;
    if (isPressed) return CarbonListItemControlState.pressed;
    if (isHovered) return CarbonListItemControlState.hovered;
    if (isFocused) return CarbonListItemControlState.focused;
    return CarbonListItemControlState.enabled;
  }
}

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

/// Enum representing the state of the Navigation Bar control.
enum CarbonNavigationBarControlState {
  enabled,
  hovered,
  pressed,
  focused,
}

/// Determines the current [CarbonNavigationBarControlState] from interaction inputs.
class CarbonNavigationBarControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isFocused;

  CarbonNavigationBarControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isFocused = false,
  });

  /// Determines the current control state with the following priority:
  /// pressed > hovered > focused > enabled.
  CarbonNavigationBarControlState determineControlState() {
    if (isPressed) return CarbonNavigationBarControlState.pressed;
    if (isHovered) return CarbonNavigationBarControlState.hovered;
    if (isFocused) return CarbonNavigationBarControlState.focused;
    return CarbonNavigationBarControlState.enabled;
  }
}

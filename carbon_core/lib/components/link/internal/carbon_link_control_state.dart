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

/// Enum representing the state of the Link control.
enum CarbonLinkControlState { enabled, hovered, pressed, disabled, focused }

/// A class that determines the state of the CarbonLink
class CarbonLinkControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isFocused;

  CarbonLinkControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isFocused = false,
  });

  /// Determines the current material state of the control.
  CarbonLinkControlState determineControlState() {
    if (!enabled) return CarbonLinkControlState.disabled;
    if (isPressed) return CarbonLinkControlState.pressed;
    if (isHovered) return CarbonLinkControlState.hovered;
    if (isFocused) return CarbonLinkControlState.focused;
    return CarbonLinkControlState.enabled;
  }
}

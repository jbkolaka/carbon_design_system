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

/// Enum representing the state of the tag control.
enum CarbonTagControlState {
  enabled,
  hovered,
  pressed,
  disabled,
  focused,
}

/// A class that determines the state of the CarbonTag
class CarbonTagControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isFocused;

  CarbonTagControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isFocused = false,
  });

  /// Determines the current material state of the control.
  CarbonTagControlState determineControlState() {
    if (!enabled) return CarbonTagControlState.disabled;
    if (isPressed) return CarbonTagControlState.pressed;
    if (isHovered) return CarbonTagControlState.hovered;
    if (isFocused) return CarbonTagControlState.focused;
    return CarbonTagControlState.enabled;
  }
}

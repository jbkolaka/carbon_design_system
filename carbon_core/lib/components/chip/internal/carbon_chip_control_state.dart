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

/// Enum representing the state of the chip input control.
enum CarbonChipControlState {
  enabled,
  hovered,
  pressed,
  disabled,
  focused,
}

/// A class that determines the state of the CarbonChip
class CarbonChipControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isFocused;

  CarbonChipControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isFocused = false,
  });

  /// Determines the current material state of the control.
  CarbonChipControlState determineControlState() {
    if (!enabled) return CarbonChipControlState.disabled;
    if (isPressed) return CarbonChipControlState.pressed;
    if (isHovered) return CarbonChipControlState.hovered;
    if (isFocused) return CarbonChipControlState.focused;
    return CarbonChipControlState.enabled;
  }
}

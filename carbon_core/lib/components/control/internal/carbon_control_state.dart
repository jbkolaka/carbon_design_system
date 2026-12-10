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

/// Enum representing the state of the control.
enum CarbonControlState {
  enabled,
  hovered,
  pressed,
  disabled,
  focused,
  readOnly,
}

/// A class that determines the state of the CarbonCheckbox/CarbonRadioButton/CarbonSwitch.
class CarbonControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isReadOnly;
  final bool isFocused;

  CarbonControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isReadOnly = false,
    this.isFocused = false,
  });

  /// Determines the current material state of the control.
  CarbonControlState determineControlState() {
    if (!enabled) return CarbonControlState.disabled;
    if (isPressed) return CarbonControlState.pressed;
    if (isHovered) return CarbonControlState.hovered;
    if (isFocused) return CarbonControlState.focused;
    if (isReadOnly) return CarbonControlState.readOnly;
    return CarbonControlState.enabled;
  }
}

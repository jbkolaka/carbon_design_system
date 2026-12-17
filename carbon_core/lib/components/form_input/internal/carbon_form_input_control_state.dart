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

/// @nodoc
library;

/// Enum representing the state of the control.
enum CarbonFormFieldsControlState {
  enabled,
  hovered,
  pressed,
  disabled,
  focused,
  readOnly,
  loading,
}

/// A class that determines the state of the CarbonTextInput.
class CarbonFormFieldsControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isReadOnly;
  final bool isFocused;
  final bool isLoading;

  CarbonFormFieldsControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isReadOnly = false,
    this.isFocused = false,
    this.isLoading = false,
  });

  /// Determines the current material state of the control.
  CarbonFormFieldsControlState determineControlState() {
    if (!enabled) return CarbonFormFieldsControlState.disabled;
    if (isPressed) return CarbonFormFieldsControlState.pressed;
    if (isHovered) return CarbonFormFieldsControlState.hovered;
    if (isFocused) return CarbonFormFieldsControlState.focused;
    if (isReadOnly) return CarbonFormFieldsControlState.readOnly;
    if (isLoading) return CarbonFormFieldsControlState.loading;
    return CarbonFormFieldsControlState.enabled;
  }
}

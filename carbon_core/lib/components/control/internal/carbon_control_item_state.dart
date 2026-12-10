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

/// Enum representing the state of the control item.
enum CarbonControlItemState {
  enabled,
  hovered,
  pressed,
  disabled,
  focused,
  readOnly,
}

/// A class that determines the state of the item.
class CarbonControlItemStateDeterminer {
  final bool enabled;
  final bool isPressed;
  final bool isHovered;
  final bool isReadOnly;

  CarbonControlItemStateDeterminer({
    required this.enabled,
    required this.isPressed,
    required this.isHovered,
    required this.isReadOnly,
  });

  /// Determines the current material state of the control item.
  CarbonControlItemState determineControlItemState() {
    if (!enabled) return CarbonControlItemState.disabled;
    if (isReadOnly) return CarbonControlItemState.readOnly;
    if (isPressed) return CarbonControlItemState.pressed;
    if (isHovered) return CarbonControlItemState.hovered;
    return CarbonControlItemState.enabled;
  }
}

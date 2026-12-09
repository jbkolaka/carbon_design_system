//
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

/// Enum representing the different possible states of an Carbon button.
enum CarbonButtonControlState {
  enabled, // The button is enabled and interactive.
  hovered, // The cursor is over the button.
  focused, // The button has keyboard focus (focus highlight).
  pressed, // The button is being pressed.
  disabled, // The button is disabled and non-interactive.
  loading,
}

/// This class used only for icon button.
/// Class that determines the current state of an Carbon button based on its properties.
class CarbonButtonControlStateDeterminer {
  final bool enabled;
  final bool isHovered;
  final bool isPressed;
  final bool isFocused;
  final bool isLoading;

  /// Constructor to initialize the button state.
  /// [enabled] is required, [isHovered] and [isPressed] default to false.
  CarbonButtonControlStateDeterminer({
    required this.enabled,
    this.isHovered = false,
    this.isPressed = false,
    this.isFocused = false,
    this.isLoading = false,
  });

  /// Method that determines the current state of the button based on its properties.
  /// Returns a value from the CarbonButtonControlState enum.
  CarbonButtonControlState determineControlState() {
    if (!enabled) return CarbonButtonControlState.disabled;
    if (isLoading) return CarbonButtonControlState.loading;
    if (isPressed) return CarbonButtonControlState.pressed;
    if (isFocused) return CarbonButtonControlState.focused;
    if (isHovered) return CarbonButtonControlState.hovered;
    return CarbonButtonControlState.enabled;
  }
}

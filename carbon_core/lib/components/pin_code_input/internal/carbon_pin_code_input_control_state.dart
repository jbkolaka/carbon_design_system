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

/// Enum representing the state of the control.
enum CarbonPinCodeInputControlState { hovered, focused, enabled }

/// A class that determines the state of the CarbonPinCodeInput.
class CarbonPinCodeInputControlStateDeterminer {
  final bool isHovered;
  final bool isFocused;
  final bool isEnabled;

  CarbonPinCodeInputControlStateDeterminer({
    this.isHovered = false,
    this.isFocused = false,
    this.isEnabled = true,
  });

  /// Determines the current material state of the control.
  CarbonPinCodeInputControlState determineControlState() {
    if (isHovered) return CarbonPinCodeInputControlState.hovered;
    if (isFocused) return CarbonPinCodeInputControlState.focused;
    return CarbonPinCodeInputControlState.enabled;
  }
}

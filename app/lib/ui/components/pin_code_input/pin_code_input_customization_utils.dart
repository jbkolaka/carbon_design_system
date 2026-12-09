//
// Software Name: OUDS Flutter
// SPDX-FileCopyrightText: Copyright (c) Orange SA
// SPDX-License-Identifier: MIT
//
// This software is distributed under the MIT license,
// the text of which is available at https://opensource.org/license/MIT/
// or see the "LICENSE" file for more details.
//
// Software description: Flutter library of reusable graphical components
//
import 'package:carbon_core/components/pin_code_input/carbon_pin_code_input.dart';
import 'package:carbon_flutter_demo/ui/components/pin_code_input/pin_code_input_customization.dart';
import 'package:carbon_flutter_demo/ui/components/pin_code_input/pin_code_input_enum.dart';

/// Utility class to map button customization options to corresponding PinCodeInput attributes.
///
/// This class provides static methods to convert customization enums into the appropriate
/// [PinCodeInput] properties.

class PinCodeInputCustomizationUtils {
  /// Maps the length enum to 'CarbonPinCodeInputLength'
  static CarbonPinCodeInputLength getLength(Object length) {
    switch (length) {
      case PinCodeLengthEnum.four:
        return CarbonPinCodeInputLength.four;
      case PinCodeLengthEnum.six:
        return CarbonPinCodeInputLength.six;
      default:
        return CarbonPinCodeInputLength.eight;
    }
  }

  /// Retrieves the helper text to display based on the current length.
  static String? getPinCodeHelperText(
    PinCodeInputCustomizationState customizationState,
  ) {
    final label = customizationState.pinCodeHelperText;
    return label.isEmpty ? null : label;
  }

  /// Retrieves the pin code placeholder text to display based on the current customization state.
  static String? getPinCodePlaceholderText(
    PinCodeInputCustomizationState customizationState,
  ) {
    final label = customizationState.pinCodePlaceholderText;
    return label.isEmpty ? null : label;
  }

  /// Retrieves the pin code error text to display based on the current customization state.
  static String? getPinCodeErrorText(
    PinCodeInputCustomizationState customizationState,
  ) {
    final label = customizationState.pinCodeErrorText;
    return label.isEmpty ? null : label;
  }

  /// Maps the demo keyboard-type enum to the public [CarbonPinCodeInputKeyboardType].
  static CarbonPinCodeInputKeyboardType getKeyboardType(
    PinCodeKeyboardTypeEnum value,
  ) {
    switch (value) {
      case PinCodeKeyboardTypeEnum.numeric:
        return CarbonPinCodeInputKeyboardType.numeric;
      case PinCodeKeyboardTypeEnum.alphanumeric:
        return CarbonPinCodeInputKeyboardType.alphanumeric;
    }
  }
}

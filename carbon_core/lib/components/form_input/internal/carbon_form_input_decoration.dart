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
/// {@category Text input}
/// {@category Phone number input}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/common/carbon_icon.dart';

/// Configuration for a trailing (suffix) icon button in a text input.
///
/// Provides properties to customize the icon, its tinting behavior, and the press callback.
///
/// Parameters:
/// - [icon]: An [CarbonIcon] to display
///   Note: Untinted icons must ensure sufficient contrast with the background for accessibility.
/// - [onPressed]: Callback invoked when the icon button is pressed. If `null`, the button is disabled.
class CarbonTextInputSuffixIconButton {
  /// An optional [CarbonIcon] to display
  final CarbonIcon icon;

  /// Callback invoked when the icon button is pressed.
  /// If `null`, tapping the suffix icon will have no effect.
  final VoidCallback? onPressed;

  const CarbonTextInputSuffixIconButton({required this.icon, this.onPressed});
}

/// A circular loading indicator displayed in the text input.
///
/// @param progress The loading progress, where 0.0 represents no progress and 1.0 represents full progress.
///   Values outside of this range are coerced into the range.
///   Set this value to `null` to display a circular indeterminate progress indicator.
class CarbonTextInputLoader {
  /// The progress value for determinate loading (0.0 to 1.0).
  /// If null, shows an indeterminate progress indicator.
  final double? progress;

  const CarbonTextInputLoader({this.progress});
}

/// Alias class for [CarbonFormInputDecoration].
///
/// This class provides a shorter and more convenient name, [CarbonInputDecoration],
/// which internally extends [CarbonFormInputDecoration]. It inherits all properties and behaviors,
/// allowing you to use [CarbonInputDecoration] as a drop-in replacement for [CarbonFormInputDecoration].
class CarbonInputDecoration extends CarbonFormInputDecoration {
  /// Creates an instance of [CarbonInputDecoration], which is an alias for [CarbonFormInputDecoration].
  ///
  /// All parameters are forwarded to the superclass [CarbonFormInputDecoration].
  ///
  /// [labelText], [helperText], etc., are optional and default to null.
  CarbonInputDecoration({
    super.labelText,
    super.helperText,
    super.hintText,
    super.suffixIcon,
    super.prefixIcon,
    super.prefix,
    super.hasPrefix,
    super.suffix,
    super.errorText,
    super.loader,
    super.outlined = false,
    super.constrainedMaxWidth = false,
  });
}

/// Configuration for decorating the [CarbonTextField] and [CarbonPhoneNumberInput] widgets.
///
/// Provides properties to customize labels, hints, icons, helper and error texts,
/// loading states, and styling.
///
/// Parameters:
///
/// - [labelText]: The main label text displayed above or inside the input field.
///
/// - [helperText]: Additional information displayed below the input, often used to guide or assist the user.
///   Supports strong text formatting using `**bold**`.
///   Hyperlinks are not supported in helper text. Use the dedicated helper link component instead.
///
/// - [hintText]: A short placeholder or hint shown inside the input when empty,
///   describing the expected input.
///
/// - [suffixIcon]: An [CarbonTextInputSuffixIconButton] displayed at the end of the input field,
///   commonly used for actions like clearing or toggling visibility.
///   Use [CarbonTextInputSuffixIconButton] with [CarbonTextInputSuffixIconButton.icon] (an [CarbonIcon])
///   to specify the icon and its tinting via [CarbonIcon.tinted] (default: true),
///   and [CarbonTextInputSuffixIconButton.onPressed] to handle press events.
///
/// - [prefixIcon]: An [CarbonIcon] displayed at the start of the input field,
///   typically to indicate the type or purpose of input.
///   Use [CarbonIcon.assetsName] to specify the icon and
///   [CarbonIcon.tinted] to control tinting (default: true).
///
/// - [prefix]: A string displayed before the user's input, usually static text or units.
///
/// - [suffix]: A string displayed after the user's input, often used for units or context.
///
/// - [errorText]: Text shown below the input indicating an error state or invalid input.
///   Supports strong text formatting using `**bold**`.
///
/// - [loader]: An [CarbonTextInputLoader] instance to display a loading indicator inside the input.
///   Use [CarbonTextInputLoader] with optional [progress] value (0.0 to 1.0) for determinate loading,
///   or without progress for indeterminate loading. Use `null` to disable the loader.
///
/// - [outlined]: A boolean that determines if the input uses an outlined style or not.
///
/// - [constrainedMaxWidth]: When `true`, the item width is constrained to a maximum value defined by the design system.
///   When `false`, no specific width constraint is applied, allowing the component to size itself or follow external modifiers.
///   Defaults to `false`.
///
class CarbonFormInputDecoration {
  final String? labelText;
  final String? helperText;
  final String? hintText;
  final CarbonTextInputSuffixIconButton? suffixIcon;
  final CarbonIcon? prefixIcon;
  final String? prefix;
  final bool hasPrefix;
  final String? suffix;
  final String? errorText;
  final CarbonTextInputLoader? loader;
  final bool? outlined;
  final bool constrainedMaxWidth;

  const CarbonFormInputDecoration({
    this.labelText,
    this.helperText,
    this.hintText,
    this.suffixIcon,
    this.prefixIcon,
    this.prefix,
    this.hasPrefix = false,
    this.suffix,
    this.errorText,
    this.loader,
    this.outlined = false,
    this.constrainedMaxWidth = false,
  });
}

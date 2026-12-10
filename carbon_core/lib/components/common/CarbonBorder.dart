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

import 'package:cupertino_ui/cupertino_ui.dart';

/// Returns [this] if it is not equal to 0.0, otherwise returns `null`.
extension DpExtension on double {
  double? takeUnlessHairline() {
    return this == 0.0 ? null : this;
  }
}

class CarbonBorder  {

  /// use:
  /// ```dart
  /// CarbonBorder().borderAll(width, color)
  /// ```
  /// instead of using
  /// ```dart
  /// Border.all()
  /// ```
  /// directly.
  ///
  /// Creates a uniform border with the specified width, color, and style.
  /// If the width matches the "Hairline" value (0.0), the function returns null,
  /// which can be used to avoid applying a border.
  ///
  /// - [width]: The width of the border. If this value is considered "Hairline," no border is created.
  /// - [color]: The color of the border.
  /// - [style]: The style of the border (default: BorderStyle.solid).
  /// - [strokeAlign]: Where the border is painted relative to the box's edge.
  ///   Defaults to [BorderSide.strokeAlignInside] to match Figma's "Inside" stroke
  ///   position, which is the alignment used across Carbon components.
  ///
  /// Returns an instance of [Border] if the width is not "Hairline"; otherwise, returns null.
  ///
  Border? borderAll({
    required double width,
    required Color color,
    BorderStyle? style,
    double strokeAlign = BorderSide.strokeAlignInside,
  }) {
    final widthNone = width.takeUnlessHairline();
    if (widthNone == null) return null;

    return Border.all(
      color: color,
      width: width,
      style: style ?? BorderStyle.solid,
      strokeAlign: strokeAlign,
    );
  }
}
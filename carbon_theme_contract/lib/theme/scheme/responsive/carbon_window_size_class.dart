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

import 'package:material_ui/material_ui.dart';

/// Defines the window width size classes for responsive design.
///
/// - [extraCompact]: For very small screens (e.g., small phones).
/// - [compact]: For standard mobile screens.
/// - [medium]: For tablets and large screens.
enum CarbonWindowWidthSizeClass { extraCompact, compact, medium }

/// Utility class for determining the current window width size class and
/// selecting responsive values based on the screen width.
///
/// This class provides helpers to:
/// - Get the current [CarbonWindowWidthSizeClass] from a [BuildContext].
/// - Select a value based on the size class (for 3 or 2 breakpoints).
///
/// Example usage:
/// ```dart
/// final sizeClass = CarbonWindowSizeClassUtil.of(context);
/// final value = CarbonWindowSizeClassUtil.select(
///   sizeClass: sizeClass,
///   extraCompact: 8.0,
///   compact: 12.0,
///   medium: 16.0,
/// );
/// ```
class CarbonWindowSizeClassUtil {
  /// Returns the [CarbonWindowWidthSizeClass] for the current screen width.
  ///
  /// - [extraCompact]: width < 390
  /// - [compact]: 390 <= width < 600
  /// - [defaultSize]: width >= 600
  static CarbonWindowWidthSizeClass of(BuildContext context) {
    final width = MediaQuery.of(context).size.width;
    if (width < 390) {
      return CarbonWindowWidthSizeClass.extraCompact;
    } else if (width < 600) {
      return CarbonWindowWidthSizeClass.compact;
    } else {
      return CarbonWindowWidthSizeClass.medium;
    }
  }

  /// Selects a value based on the [CarbonWindowWidthSizeClass].
  ///
  /// Example:
  /// ```dart
  /// final value = CarbonWindowSizeClassUtil.select(
  ///   sizeClass: sizeClass,
  ///   extraCompact: 8.0,
  ///   compact: 12.0,
  ///   medium: 16.0,
  /// );
  /// ```
  static T select<T>({
    required CarbonWindowWidthSizeClass sizeClass,
    required T extraCompact,
    required T compact,
    required T medium,
  }) {
    switch (sizeClass) {
      case CarbonWindowWidthSizeClass.extraCompact:
        return extraCompact;
      case CarbonWindowWidthSizeClass.compact:
        return compact;
      case CarbonWindowWidthSizeClass.medium:
        return medium;
    }
  }

  /// Selects a value for mobile/tablet breakpoints only.
  ///
  /// [mobile] is used for [extraCompact] and [compact], [tablet] for [defaultSize].
  ///
  /// Example:
  /// ```dart
  /// final value = CarbonWindowSizeClassUtil.selectMobileTablet(
  ///   sizeClass: sizeClass,
  ///   mobile: 12.0,
  ///   tablet: 20.0,
  /// );
  /// ```
  static T selectMobileTablet<T>({
    required CarbonWindowWidthSizeClass sizeClass,
    required T mobile,
    required T tablet,
  }) {
    switch (sizeClass) {
      case CarbonWindowWidthSizeClass.medium:
        return tablet;
      case CarbonWindowWidthSizeClass.extraCompact:
      case CarbonWindowWidthSizeClass.compact:
        return mobile;
    }
  }
}

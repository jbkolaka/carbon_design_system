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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/common/carbon_icon_status.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Resolves the indicator color from the active theme based on an [CarbonIconStatus].
class CarbonProgressIndicatorStatusModifier {
  final BuildContext context;

  /// Creates a status modifier bound to the given [context].
  CarbonProgressIndicatorStatusModifier(this.context);

  /// Returns the indicator color based on the progress indicator status.
  Color getStatusColor(CarbonIconStatus status) {
    final colorTheme = CarbonTheme.of(context).colorScheme(context);
    final onColoredSurface = CarbonTheme.isOnColoredSurfaceOf(context);

    if (onColoredSurface) {
      return colorTheme.contentDefault;
    }
    return switch (status) {
      Neutral() => colorTheme.contentDefault,
      Accent() => colorTheme.contentStatusAccent,
      Positive() => colorTheme.contentStatusPositive,
      Info() => colorTheme.contentStatusInfo,
      Warning() => colorTheme.contentStatusWarning,
      Negative() => colorTheme.contentStatusNegative,
    };
  }
}

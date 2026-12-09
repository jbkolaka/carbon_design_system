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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/theme/scheme/responsive/carbon_window_size_class.dart';
import 'package:carbon_theme_contract/theme/tokens/semantic/carbon_grid_semantic_tokens.dart';

/// Responsive grid token scheme for Carbon Flutter.
///
/// Provides dynamic access to all grid tokens depending on the current window width size class (extraCompact, compact, medium).
/// Use [CarbonGridScheme.fromContext] to get an instance, then access any grid token with the correct value for the device size.
///
class CarbonGridScheme {
  final CarbonGridSemanticTokens gridTokens;
  final CarbonWindowWidthSizeClass sizeClass;

  CarbonGridScheme._({required this.gridTokens, required this.sizeClass});

  /// Factory to create a responsive [CarbonGridScheme] from context and grid tokens.
  factory CarbonGridScheme.fromContext({
    required BuildContext context,
    required CarbonGridSemanticTokens gridTokens,
  }) {
    final sizeClass = CarbonWindowSizeClassUtil.of(context);
    return CarbonGridScheme._(
      gridTokens: gridTokens,
      sizeClass: sizeClass,
    );
  }

  /// Returns the gap depending on the window size class.
  int get minWidth => CarbonWindowSizeClassUtil.select(
        sizeClass: sizeClass,
        extraCompact: gridTokens.extraCompactMinWidth,
        compact: gridTokens.compactMinWidth,
        medium: gridTokens.mediumMinWidth,
      );

  int get maxWidth => CarbonWindowSizeClassUtil.select(
        sizeClass: sizeClass,
        extraCompact: gridTokens.extraCompactMaxWidth,
        compact: gridTokens.compactMaxWidth,
        medium: gridTokens.mediumMaxWidth,
      );

  double get margin => CarbonWindowSizeClassUtil.select(
        sizeClass: sizeClass,
        extraCompact: gridTokens.extraCompactMargin,
        compact: gridTokens.extraCompactMargin,
        medium: gridTokens.mediumMargin,
      );

  double get columnGap => CarbonWindowSizeClassUtil.select(
        sizeClass: sizeClass,
        extraCompact: gridTokens.extraCompactColumnGap,
        compact: gridTokens.compactColumnGap,
        medium: gridTokens.mediumColumnGap,
      );
}

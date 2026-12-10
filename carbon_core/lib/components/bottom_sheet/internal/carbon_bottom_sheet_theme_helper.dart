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

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Builds a [BottomSheetThemeData] from Carbon tokens so both modal and
/// persistent bottom sheets share the same visual configuration.
/// @nodoc
class CarbonBottomSheetThemeHelper {
  CarbonBottomSheetThemeHelper._();

  /// Creates a [BottomSheetThemeData] applying all Carbon design tokens.
  static BottomSheetThemeData buildThemeData(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final colorScheme = theme.colorScheme(context);
    final spaceScheme = theme.spaceScheme(context);

    return BottomSheetThemeData(
      backgroundColor: colorScheme.overlayModal,
      modalBackgroundColor: colorScheme.overlayModal,
      surfaceTintColor: ColorRawTokens.transparent,
      modalBarrierColor: colorScheme.alwaysBlack.withAlpha(
        (0.64 * 255).round(),
      ),
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(
          top: Radius.circular(spaceScheme.scaledExtraLarge),
        ),
      ),
      shadowColor: colorScheme.alwaysBlack,
      elevation: theme.elevationTokens.emphasized,
      modalElevation: theme.elevationTokens.emphasized,
      clipBehavior: Clip.antiAlias,
    );
  }
}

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
import 'package:carbon_core/components/bottom_sheet/internal/carbon_bottom_sheet_constants.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

/// Internal shared defaults for Carbon bottom sheet components.
/// @nodoc
class CarbonBottomSheetDefaults {
  CarbonBottomSheetDefaults._();

  /// The optional visual drag handle placed on top of a bottom sheet to
  /// indicate it may be dragged.
  ///
  /// Equivalent to `CarbonBottomSheetDefaults.DragHandle()` in the Carbon design system.
  ///
  /// The drag handle total height equals [CarbonBottomSheetConstants.sheetPeekHeight]
  /// (56 dp), matching the Android implementation where:
  /// `bottomPadding = SheetPeekHeight - topPadding - handleHeight`.
  ///
  /// [onTap] is triggered when the user activates the handle via accessibility
  /// (e.g. double-tap with TalkBack/VoiceOver, or keyboard Enter/Space).
  static Widget dragHandle(BuildContext context, {VoidCallback? onTap}) {
    final theme = CarbonTheme.of(context);
    final l10n = CarbonLocalizations.of(context);
    final a11yLabel = l10n?.core_bottomSheet_dragHandle_a11y ?? '';

    final double topPadding = theme.spaceScheme(context).fixedMedium;
    final double handleHeight = CarbonBottomSheetConstants.handleHeight;
    final double bottomPadding =
        (CarbonBottomSheetConstants.sheetPeekHeight - topPadding - handleHeight)
            .clamp(0.0, double.infinity);

    return Semantics(
      label: a11yLabel,
      button: true,
      container: true,
      hint: l10n?.core_bottomSheet_hint_a11y,
      child: Focus(
        // Makes the drag handle reachable via keyboard/switch navigation.
        autofocus: false,
        child: GestureDetector(
          onTap: onTap,
          behavior: HitTestBehavior.opaque,
          child: Center(
            child: Padding(
              padding: EdgeInsetsDirectional.only(
                top: topPadding,
                bottom: bottomPadding,
              ),
              child: Container(
                width: CarbonBottomSheetConstants.handleWidth,
                height: handleHeight,
                decoration: BoxDecoration(
                  color: Theme.of(context).colorScheme.onSurfaceVariant,
                  borderRadius: BorderRadius.circular(
                    CarbonBottomSheetConstants.handleRadius,
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

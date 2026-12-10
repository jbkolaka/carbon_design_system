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

import 'package:carbon_core/components/ai_label/carbon_ai_label.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonAiLabel].
class CarbonAiLabelStyleModifier {
  static double getFontSize(CarbonAiLabelSize size) {
    return switch (size) {
      CarbonAiLabelSize.xs => 11.0,
      CarbonAiLabelSize.sm => 12.0,
      CarbonAiLabelSize.md => 14.0,
      CarbonAiLabelSize.lg => 16.0,
      CarbonAiLabelSize.xl => 18.0,
    };
  }

  static EdgeInsets getButtonPadding(
    BuildContext context,
    CarbonAiLabelSize size,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).aiLabel;
    final compact =
        size == CarbonAiLabelSize.xs || size == CarbonAiLabelSize.sm;
    return compact
        ? EdgeInsets.symmetric(
            horizontal: tokens.spacePaddingCompactInline,
            vertical: tokens.spacePaddingCompactBlock,
          )
        : EdgeInsets.symmetric(
            horizontal: tokens.spacePaddingStandardInline,
            vertical: tokens.spacePaddingStandardBlock,
          );
  }

  static BoxDecoration getBadgeDecoration(
    BuildContext context,
    CarbonAiLabelKind kind,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).aiLabel;
    return BoxDecoration(
      color: kind == CarbonAiLabelKind.inline
          ? tokens.colorBgInline
          : tokens.colorPillBg,
      gradient: kind == CarbonAiLabelKind.standard
          ? LinearGradient(
              colors: [
                tokens.colorPillGradientStart,
                tokens.colorPillGradientEnd,
              ],
            )
          : null,
      border: kind == CarbonAiLabelKind.inline
          ? Border.all(color: tokens.colorBorderInline)
          : null,
      borderRadius: BorderRadius.circular(tokens.borderRadius),
    );
  }

  static Color getContentColor(
    BuildContext context,
    CarbonAiLabelKind kind,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).aiLabel;
    return kind == CarbonAiLabelKind.inline
        ? tokens.colorTextInline
        : tokens.colorPillContent;
  }
}

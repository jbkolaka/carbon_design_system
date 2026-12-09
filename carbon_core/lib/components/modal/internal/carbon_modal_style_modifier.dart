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

import 'package:carbon_core/components/modal/carbon_modal.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonModal].
class CarbonModalStyleModifier {
  static double getWidth(BuildContext context, CarbonModalSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).modal;
    return switch (size) {
      CarbonModalSize.small => tokens.sizeWidthSmall,
      CarbonModalSize.medium => tokens.sizeWidthMedium,
      CarbonModalSize.large => tokens.sizeWidthLarge,
    };
  }

  static Color getActionBackground(
    BuildContext context,
    CarbonModalActionKind kind, {
    required bool enabled,
  }) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    if (!enabled) return colors.actionDisabled;
    return switch (kind) {
      CarbonModalActionKind.primary => colors.actionEnabled,
      CarbonModalActionKind.secondary => colors.layer02,
      CarbonModalActionKind.danger => colors.actionNegativeEnabled,
    };
  }

  static Color getActionForeground(
    BuildContext context,
    CarbonModalActionKind kind, {
    required bool enabled,
  }) {
    final colors = CarbonTheme.of(context).colorScheme(context);
    if (!enabled) return colors.textDisabled;
    return switch (kind) {
      CarbonModalActionKind.primary => colors.textOnColor,
      CarbonModalActionKind.secondary => colors.textPrimary,
      CarbonModalActionKind.danger => colors.textOnColor,
    };
  }
}

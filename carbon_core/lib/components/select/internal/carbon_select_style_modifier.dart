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

import 'package:carbon_core/components/select/carbon_select.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonSelect].
class CarbonSelectStyleModifier {
  static double getFieldHeight(BuildContext context, CarbonSelectSize size) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).select;
    return switch (size) {
      CarbonSelectSize.small => tokens.sizeHeightSmall,
      CarbonSelectSize.medium => tokens.sizeHeightMedium,
      CarbonSelectSize.large => tokens.sizeHeightLarge,
    };
  }

  static double getFontSize(CarbonSelectSize size) => switch (size) {
    CarbonSelectSize.small => 12.0,
    CarbonSelectSize.medium => 14.0,
    CarbonSelectSize.large => 16.0,
  };

  static Border getFieldBorder(
    BuildContext context, {
    required bool disabled,
    required bool isFocused,
    required bool isOpen,
    required bool isInvalid,
    required bool isWarn,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).select;
    final colors = theme.colorScheme(context);
    if (disabled) {
      return Border(bottom: BorderSide(color: colors.borderMuted));
    }
    if (isInvalid) {
      return Border.all(color: tokens.colorBorderError, width: 2.0);
    }
    if (isWarn) {
      return Border.all(color: colors.supportWarning, width: 2.0);
    }
    if (isFocused || isOpen) {
      return Border.all(color: tokens.colorBorderFocus, width: 2.0);
    }
    return Border(bottom: BorderSide(color: tokens.colorBorder));
  }
}

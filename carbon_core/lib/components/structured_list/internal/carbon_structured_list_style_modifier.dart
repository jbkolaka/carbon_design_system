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

import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Style modifier for [CarbonStructuredList].
class CarbonStructuredListStyleModifier {
  static Color getRowBackgroundColor(
    BuildContext context, {
    required bool selected,
    required bool hovered,
    required bool disabled,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .structuredList;
    if (disabled) return tokens.colorBg;
    if (selected) return tokens.colorRowSelectedBg;
    if (hovered) return tokens.colorRowHoverBg;
    return tokens.colorBg;
  }

  static EdgeInsets getCellPadding(
    BuildContext context, {
    required bool isCondensed,
    required bool isFlush,
    required bool isFirst,
    required bool isLast,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .structuredList;
    final vertical = isCondensed
        ? tokens.spacePaddingCondensedBlock
        : tokens.spacePaddingStandardBlock;
    final left = (isFlush && isFirst) ? 0.0 : tokens.spaceCellPaddingInline;
    final right = (isFlush && isLast) ? 0.0 : tokens.spaceCellPaddingInline;
    return EdgeInsets.fromLTRB(left, vertical, right, vertical);
  }
}

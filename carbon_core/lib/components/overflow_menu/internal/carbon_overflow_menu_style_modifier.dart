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

import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:material_ui/material_ui.dart';

/// Controls open/close state of a [CarbonOverflowMenu].
class CarbonOverflowMenuController extends ChangeNotifier {
  bool _isOpen = false;

  bool get isOpen => _isOpen;

  void open() {
    if (_isOpen) return;
    _isOpen = true;
    notifyListeners();
  }

  void close() {
    if (!_isOpen) return;
    _isOpen = false;
    notifyListeners();
  }
}

/// Style modifier for [CarbonOverflowMenu], [CarbonOverflowMenuItem], and
/// [CarbonOverflowMenuButton].
class CarbonOverflowMenuStyleModifier {
  static final Duration animationDuration = motion.durationFast02;

  static Size getMenuItemSize(CarbonOverflowMenuSize size) {
    return switch (size) {
      CarbonOverflowMenuSize.regular => const Size(160, 48),
      CarbonOverflowMenuSize.medium => const Size(160, 40),
      CarbonOverflowMenuSize.small => const Size(160, 32),
    };
  }

  static Size getButtonSize(CarbonOverflowMenuSize size) {
    return switch (size) {
      CarbonOverflowMenuSize.regular => const Size(48, 48),
      CarbonOverflowMenuSize.medium => const Size(40, 40),
      CarbonOverflowMenuSize.small => const Size(32, 32),
    };
  }

  static EdgeInsets getItemPadding(CarbonOverflowMenuSize size) {
    return switch (size) {
      CarbonOverflowMenuSize.regular || CarbonOverflowMenuSize.medium =>
        const EdgeInsets.symmetric(horizontal: 16),
      CarbonOverflowMenuSize.small => const EdgeInsets.symmetric(
        horizontal: 13,
      ),
    };
  }

  static Color getMenuBackground(BuildContext context) {
    return CarbonTheme.of(context).componentsTokens(context).menu.colorBg;
  }

  static Color getDividerColor(BuildContext context) {
    return CarbonTheme.of(context).componentsTokens(context).menu.colorDivider;
  }

  static Color getItemBackground(
    BuildContext context, {
    required bool isDelete,
    required bool focused,
    required bool enabled,
  }) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    if (!enabled) return tokens.colorBg;
    if (isDelete && focused) return tokens.colorTextDanger;
    if (focused) return tokens.colorItemHoverBg;
    return tokens.colorBg;
  }

  static Color getItemForeground(
    BuildContext context, {
    required bool isDelete,
    required bool focused,
    required bool enabled,
  }) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).menu;
    if (!enabled) return tokens.colorTextDisabled;
    if (isDelete && focused) return theme.colorScheme(context).textOnColor;
    if (isDelete) return tokens.colorTextDanger;
    return tokens.colorText;
  }
}

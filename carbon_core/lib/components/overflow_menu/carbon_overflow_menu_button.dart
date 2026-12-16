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

/// {@category Overflow menu}
library;

import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu.dart';
import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu_item.dart';
import 'package:carbon_core/components/overflow_menu/internal/carbon_overflow_menu_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Ghost trigger button that opens/closes a [CarbonOverflowMenu].
class CarbonOverflowMenuButton extends StatefulWidget {
  CarbonOverflowMenuButton({
    super.key,
    required this.icon,
    required this.items,
    this.iconDescription,
    this.enabled = true,
    this.barrierDismissible = true,
    this.onClose,
    this.onOpen,
    this.menuOffset = Offset.zero,
    this.size = CarbonOverflowMenuSize.medium,
  }) : assert(items.isNotEmpty);

  final Widget icon;
  final List<CarbonOverflowMenuItem> items;
  final String? iconDescription;
  final bool enabled;
  final bool barrierDismissible;
  final VoidCallback? onClose;
  final VoidCallback? onOpen;
  final Offset menuOffset;
  final CarbonOverflowMenuSize size;

  @override
  State<CarbonOverflowMenuButton> createState() =>
      _CarbonOverflowMenuButtonState();
}

class _CarbonOverflowMenuButtonState extends State<CarbonOverflowMenuButton> {
  final _controller = CarbonOverflowMenuController();
  bool _focused = false;

  @override
  void initState() {
    super.initState();
    _controller.addListener(_handleMenuChange);
  }

  void _handleMenuChange() {
    if (mounted) {
      setState(() => _focused = _controller.isOpen);
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleMenuChange);
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).menu;
    final dimensions = CarbonOverflowMenuStyleModifier.getButtonSize(
      widget.size,
    );
    final bgColor = _focused
        ? tokens.colorItemHoverBg
        : theme.colorScheme(context).background;

    return IgnorePointer(
      ignoring: !widget.enabled,
      child: Semantics(
        button: true,
        enabled: widget.enabled,
        label: widget.iconDescription,
        child: GestureDetector(
          onTap: () =>
              _controller.isOpen ? _controller.close() : _controller.open(),
          onTapDown: (_) => setState(() => _focused = true),
          onTapCancel: () => setState(() => _focused = false),
          child: CarbonOverflowMenu(
            controller: _controller,
            barrierDismissible: widget.barrierDismissible,
            size: widget.size,
            onOpen: widget.onOpen,
            onClose: widget.onClose,
            menuOffset: widget.menuOffset,
            items: widget.items
                .map(
                  (item) => CarbonOverflowMenuItem(
                    key: item.key,
                    enabled: item.enabled,
                    hasDivider: item.hasDivider,
                    isDelete: item.isDelete,
                    onTap: () {
                      item.onTap?.call();
                      _controller.close();
                    },
                    child: item.child,
                  ),
                )
                .toList(),
            child: AnimatedContainer(
              height: dimensions.height,
              width: dimensions.width,
              alignment: Alignment.center,
              duration:
                  (MediaQuery.disableAnimationsOf(context) ||
                      View.of(context)
                          .platformDispatcher
                          .accessibilityFeatures
                          .reduceMotion)
                  ? Duration.zero
                  : CarbonOverflowMenuStyleModifier.animationDuration,
              curve: motion.motion(
                motion.EasingName.standard,
                motion.EasingMode.productive,
              ),
              decoration: BoxDecoration(
                color: bgColor,
                boxShadow: [
                  if (_controller.isOpen)
                    BoxShadow(
                      color: theme
                          .colorScheme(context)
                          .alwaysBlack
                          .withValues(alpha: 0.3),
                      blurRadius: 6,
                    ),
                ],
              ),
              child: widget.icon,
            ),
          ),
        ),
      ),
    );
  }
}

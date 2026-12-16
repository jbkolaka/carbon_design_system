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
import 'package:carbon_core/components/overflow_menu/internal/carbon_overflow_menu_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// An option inside a [CarbonOverflowMenu].
class CarbonOverflowMenuItem extends StatefulWidget {
  const CarbonOverflowMenuItem({
    super.key,
    required this.child,
    this.onTap,
    this.enabled = true,
    this.hasDivider = false,
    this.isDelete = false,
  });

  final Widget child;
  final VoidCallback? onTap;
  final bool enabled;
  final bool hasDivider;
  final bool isDelete;

  @override
  State<CarbonOverflowMenuItem> createState() => _CarbonOverflowMenuItemState();
}

class _CarbonOverflowMenuItemState extends State<CarbonOverflowMenuItem> {
  bool _focused = false;

  @override
  Widget build(BuildContext context) {
    final size =
        CarbonOverflowMenu.scopeOf(context)?.size ??
        CarbonOverflowMenuSize.medium;
    final dimensions = CarbonOverflowMenuStyleModifier.getMenuItemSize(size);
    final bgColor = CarbonOverflowMenuStyleModifier.getItemBackground(
      context,
      isDelete: widget.isDelete,
      focused: _focused,
      enabled: widget.enabled,
    );
    final fgColor = CarbonOverflowMenuStyleModifier.getItemForeground(
      context,
      isDelete: widget.isDelete,
      focused: _focused,
      enabled: widget.enabled,
    );

    return IgnorePointer(
      ignoring: !widget.enabled,
      child: GestureDetector(
        onTap: widget.enabled ? widget.onTap : null,
        onTapDown: (_) => setState(() => _focused = true),
        onTapUp: (_) => setState(() => _focused = false),
        onTapCancel: () => setState(() => _focused = false),
        child: AnimatedContainer(
          curve: motion.motion(
            motion.EasingName.standard,
            motion.EasingMode.productive,
          ),
          duration:
              (MediaQuery.disableAnimationsOf(context) ||
                  View.of(context)
                      .platformDispatcher
                      .accessibilityFeatures
                      .reduceMotion)
              ? Duration.zero
              : CarbonOverflowMenuStyleModifier.animationDuration,
          height: dimensions.height,
          width: dimensions.width,
          alignment: Alignment.centerLeft,
          padding: CarbonOverflowMenuStyleModifier.getItemPadding(size),
          decoration: BoxDecoration(
            color: bgColor,
            border: Border(
              bottom: widget.hasDivider
                  ? BorderSide(
                      color: CarbonOverflowMenuStyleModifier.getDividerColor(
                        context,
                      ),
                    )
                  : BorderSide.none,
            ),
          ),
          child: DefaultTextStyle.merge(
            style: CarbonTheme.of(context).typographyTokens
                .typeBodyDefaultMedium(context)
                .copyWith(color: fgColor),
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

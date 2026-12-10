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

/// {@category Content switcher}
library;

import 'package:carbon_core/components/content_switcher/internal/carbon_content_switcher_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// A selectable view in a [CarbonContentSwitcher].
class CarbonContentSwitcherOption {
  const CarbonContentSwitcherOption({
    required this.label,
    this.content,
    this.icon,
    this.enabled = true,
  });

  final String label;
  final Widget? icon;
  final Widget? content;
  final bool enabled;
}

/// Density variants for [CarbonContentSwitcher].
enum CarbonContentSwitcherSize { small, medium, large }

/// Carbon control for selecting one of several content views.
class CarbonContentSwitcher extends StatefulWidget {
  const CarbonContentSwitcher({
    super.key,
    required this.options,
    this.initialIndex = 0,
    this.size = CarbonContentSwitcherSize.medium,
    this.lowContrast = true,
    this.expand = true,
    this.showLabels = true,
    this.onSelectionChanged,
  });

  final List<CarbonContentSwitcherOption> options;
  final int initialIndex;
  final CarbonContentSwitcherSize size;
  final bool lowContrast;
  final bool expand;
  final bool showLabels;
  final ValueChanged<int>? onSelectionChanged;

  @override
  State<CarbonContentSwitcher> createState() => _CarbonContentSwitcherState();
}

class _CarbonContentSwitcherState extends State<CarbonContentSwitcher> {
  late int _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = _validIndex(widget.initialIndex);
  }

  @override
  void didUpdateWidget(covariant CarbonContentSwitcher oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (_selectedIndex >= widget.options.length ||
        (widget.options.isNotEmpty &&
            !widget.options[_selectedIndex].enabled)) {
      _selectedIndex = _validIndex(widget.initialIndex);
    }
  }

  int _validIndex(int index) {
    final options = widget.options;
    if (options.isEmpty) return 0;
    if (index >= 0 && index < options.length && options[index].enabled) {
      return index;
    }
    final firstEnabled = options.indexWhere((option) => option.enabled);
    return firstEnabled < 0 ? 0 : firstEnabled;
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).contentSwitcher;
    final space = theme.spaceScheme(context);
    final selectedIndex = _validIndex(_selectedIndex);
    final selectedContent = widget.options.isEmpty
        ? null
        : widget.options[selectedIndex].content;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.options.isNotEmpty)
          Focus(
            canRequestFocus: false,
            onKeyEvent: (node, event) => _handleKeyEvent(event),
            child: Semantics(
              container: true,
              label: 'Content switcher',
              child: Container(
                height: CarbonContentSwitcherStyleModifier.getHeight(
                  context,
                  widget.size,
                ),
                padding: EdgeInsets.all(space.fixedTwoExtraSmall),
                decoration: BoxDecoration(
                  color: widget.lowContrast
                      ? tokens.colorBg
                      : ColorRawTokens.transparent,
                  border: widget.lowContrast
                      ? null
                      : Border.all(
                          color: tokens.colorBorder,
                          width: tokens.borderWidth,
                        ),
                ),
                child: Row(
                  children: [
                    for (var index = 0; index < widget.options.length; index++)
                      if (widget.expand)
                        Expanded(child: _buildOption(context, index))
                      else
                        _buildOption(context, index),
                  ],
                ),
              ),
            ),
          ),
        if (selectedContent != null) ...[
          SizedBox(height: space.fixedMedium),
          selectedContent,
        ],
      ],
    );
  }

  Widget _buildOption(BuildContext context, int index) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).contentSwitcher;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final option = widget.options[index];
    final selected = index == _selectedIndex;
    final fgColor = CarbonContentSwitcherStyleModifier.getForegroundColor(
      context,
      enabled: option.enabled,
      selected: selected,
    );

    return Semantics(
      button: true,
      enabled: option.enabled,
      selected: selected,
      inMutuallyExclusiveGroup: true,
      label: option.label,
      child: InkWell(
        onTap: option.enabled ? () => _select(index) : null,
        borderRadius: BorderRadius.zero,
        focusColor: colors.focus,
        hoverColor: tokens.colorHoverBg,
        child: Container(
          height: double.infinity,
          padding: EdgeInsets.symmetric(
            horizontal: widget.expand
                ? space.fixedExtraSmall
                : tokens.spacePaddingInline,
          ),
          decoration: BoxDecoration(
            color: selected && widget.lowContrast
                ? tokens.colorSelectedBg
                : ColorRawTokens.transparent,
            border: selected && !widget.lowContrast
                ? Border.all(
                    color: tokens.colorBorder,
                    width: tokens.borderWidth,
                  )
                : null,
            borderRadius: BorderRadius.circular(tokens.borderRadius),
          ),
          alignment: Alignment.center,
          child: Row(
            mainAxisSize: MainAxisSize.min,
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              if (option.icon != null) ...[
                IconTheme(
                  data: IconThemeData(color: fgColor, size: tokens.sizeIcon),
                  child: option.icon!,
                ),
                if (widget.showLabels) SizedBox(width: tokens.spaceIconGap),
              ],
              if (widget.showLabels)
                Flexible(
                  child: Text(
                    option.label,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: theme.typographyTokens
                        .typeBodyDefaultMedium(context)
                        .copyWith(
                          color: fgColor,
                          fontWeight: selected
                              ? FontWeight.w600
                              : FontWeight.w400,
                        ),
                  ),
                ),
            ],
          ),
        ),
      ),
    );
  }

  KeyEventResult _handleKeyEvent(KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final key = event.logicalKey;
    if (key != LogicalKeyboardKey.arrowLeft &&
        key != LogicalKeyboardKey.arrowRight) {
      return KeyEventResult.ignored;
    }

    final direction = key == LogicalKeyboardKey.arrowRight ? 1 : -1;
    final options = widget.options;
    for (var step = 1; step <= options.length; step++) {
      final index = (_selectedIndex + direction * step) % options.length;
      final wrappedIndex = (index + options.length) % options.length;
      if (options[wrappedIndex].enabled) {
        _select(wrappedIndex);
        break;
      }
    }
    return KeyEventResult.handled;
  }

  void _select(int index) {
    if (index == _selectedIndex || !widget.options[index].enabled) {
      return;
    }
    setState(() => _selectedIndex = index);
    widget.onSelectionChanged?.call(index);
  }
}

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

/// {@category Tabs}
library;

import 'package:carbon_core/components/tabs/internal/carbon_tabs_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Layout direction of [CarbonTabs].
enum CarbonTabsOrientation { horizontal, vertical }

/// Controls whether arrow-key navigation also selects a tab.
enum CarbonTabsActivationMode { automatic, manual }

/// Tab row density.
enum CarbonTabsSize { small, medium, large }

/// One tab and its associated panel inside [CarbonTabs].
class CarbonTabItem {
  const CarbonTabItem({
    required this.id,
    required this.label,
    required this.content,
    this.icon,
    this.disabled = false,
  });

  final String id;
  final String label;
  final Widget content;
  final Widget? icon;
  final bool disabled;
}

/// Accessible, theme-aware tabs with horizontal and vertical orientations.
class CarbonTabs extends StatefulWidget {
  const CarbonTabs({
    super.key,
    required this.tabs,
    this.label = 'Tabs',
    this.initialIndex = 0,
    this.orientation = CarbonTabsOrientation.horizontal,
    this.activationMode = CarbonTabsActivationMode.automatic,
    this.size = CarbonTabsSize.medium,
    this.fullWidth = false,
    this.contentPadding = EdgeInsets.zero,
    this.onChanged,
  });

  final List<CarbonTabItem> tabs;
  final String label;
  final int initialIndex;
  final CarbonTabsOrientation orientation;
  final CarbonTabsActivationMode activationMode;
  final CarbonTabsSize size;
  final bool fullWidth;
  final EdgeInsetsGeometry contentPadding;
  final ValueChanged<int>? onChanged;

  @override
  State<CarbonTabs> createState() => _CarbonTabsState();
}

class _CarbonTabsState extends State<CarbonTabs> {
  late final FocusNode _focusNode;
  late int _selectedIndex;
  late int _focusedIndex;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode(debugLabel: widget.label);
    _selectedIndex = _validIndex(widget.initialIndex);
    _focusedIndex = _selectedIndex;
  }

  @override
  void didUpdateWidget(covariant CarbonTabs oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.initialIndex != oldWidget.initialIndex) {
      _selectedIndex = _validIndex(widget.initialIndex);
      _focusedIndex = _selectedIndex;
    } else {
      _selectedIndex = _validIndex(_selectedIndex);
      _focusedIndex = _validIndex(_focusedIndex);
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.tabs.isEmpty) return const SizedBox.shrink();

    final tabList = _buildTabList(context);
    final panel = Semantics(
      container: true,
      explicitChildNodes: true,
      label: '${widget.tabs[_selectedIndex].label} panel',
      child: Padding(
        padding: widget.contentPadding,
        child: IndexedStack(
          index: _selectedIndex,
          children: [for (final tab in widget.tabs) tab.content],
        ),
      ),
    );

    if (widget.orientation == CarbonTabsOrientation.vertical) {
      return Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          SizedBox(width: 200, child: tabList),
          Expanded(child: panel),
        ],
      );
    }

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [tabList, panel],
    );
  }

  Widget _buildTabList(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).tabs;
    final horizontal = widget.orientation == CarbonTabsOrientation.horizontal;
    final tabs = [
      for (var index = 0; index < widget.tabs.length; index++)
        _buildTab(context, index),
    ];
    final tabRow = widget.fullWidth && horizontal
        ? Row(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [for (final tab in tabs) Expanded(child: tab)],
          )
        : horizontal
        ? Row(mainAxisSize: MainAxisSize.min, children: tabs)
        : Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: tabs,
          );
    final listContent = horizontal && !widget.fullWidth
        ? SingleChildScrollView(scrollDirection: Axis.horizontal, child: tabRow)
        : tabRow;

    return Semantics(
      container: true,
      explicitChildNodes: true,
      label: widget.label,
      child: Focus(
        focusNode: _focusNode,
        onFocusChange: (focused) {
          if (focused && _focusedIndex != _selectedIndex) {
            setState(() => _focusedIndex = _selectedIndex);
          }
        },
        onKeyEvent: _handleKeyEvent,
        child: DecoratedBox(
          decoration: BoxDecoration(
            color: tokens.colorBg,
            border: horizontal
                ? Border(bottom: BorderSide(color: tokens.colorBorder))
                : Border(right: BorderSide(color: tokens.colorBorder)),
          ),
          child: listContent,
        ),
      ),
    );
  }

  Widget _buildTab(BuildContext context, int index) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).tabs;
    final colors = theme.colorScheme(context);
    final tab = widget.tabs[index];
    final horizontal = widget.orientation == CarbonTabsOrientation.horizontal;
    final selected = index == _selectedIndex;
    final focused = _focusNode.hasFocus && index == _focusedIndex;
    final height = CarbonTabsStyleModifier.getTabHeight(context, widget.size);
    final fgColor = CarbonTabsStyleModifier.getTabTextColor(
      context,
      disabled: tab.disabled,
      selected: selected,
    );
    final borderColor = focused
        ? colors.focus
        : (selected ? tokens.colorIndicator : ColorRawTokens.transparent);
    final borderWidth = selected || focused ? tokens.sizeIndicatorWidth : 0.0;

    return Semantics(
      container: true,
      button: true,
      enabled: !tab.disabled,
      selected: selected,
      focused: focused,
      inMutuallyExclusiveGroup: true,
      label: tab.label,
      child: MouseRegion(
        cursor: tab.disabled
            ? SystemMouseCursors.forbidden
            : SystemMouseCursors.click,
        child: Material(
          color: ColorRawTokens.transparent,
          child: InkWell(
            canRequestFocus: false,
            onTap: tab.disabled
                ? null
                : () {
                    _focusNode.requestFocus();
                    _select(index);
                  },
            focusColor: colors.focus,
            hoverColor: tokens.colorTabHoverBg,
            child: Container(
              constraints: BoxConstraints(minHeight: height),
              padding: EdgeInsets.symmetric(
                horizontal: tokens.spacePaddingInline,
                vertical: tokens.spacePaddingBlock,
              ),
              decoration: BoxDecoration(
                border: horizontal
                    ? Border(
                        bottom: BorderSide(
                          color: borderColor,
                          width: borderWidth,
                        ),
                      )
                    : Border(
                        right: BorderSide(
                          color: borderColor,
                          width: borderWidth,
                        ),
                      ),
              ),
              child: Row(
                mainAxisSize: horizontal ? MainAxisSize.min : MainAxisSize.max,
                mainAxisAlignment: horizontal
                    ? MainAxisAlignment.center
                    : MainAxisAlignment.start,
                children: [
                  if (tab.icon != null) ...[
                    IconTheme(
                      data: IconThemeData(
                        size: tokens.sizeIcon,
                        color: fgColor,
                      ),
                      child: tab.icon!,
                    ),
                    SizedBox(width: tokens.spaceIconGap),
                  ],
                  Flexible(
                    child: Text(
                      tab.label,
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
        ),
      ),
    );
  }

  int _validIndex(int index) {
    final tabs = widget.tabs;
    if (tabs.isEmpty) return 0;
    if (index >= 0 && index < tabs.length && !tabs[index].disabled) {
      return index;
    }
    final firstEnabled = tabs.indexWhere((tab) => !tab.disabled);
    return firstEnabled < 0 ? 0 : firstEnabled;
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final horizontal = widget.orientation == CarbonTabsOrientation.horizontal;
    final key = event.logicalKey;
    final forwardKey = horizontal
        ? LogicalKeyboardKey.arrowRight
        : LogicalKeyboardKey.arrowDown;
    final backwardKey = horizontal
        ? LogicalKeyboardKey.arrowLeft
        : LogicalKeyboardKey.arrowUp;

    if (key == forwardKey || key == backwardKey) {
      _moveFocus(key == forwardKey ? 1 : -1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.home) {
      _focusEnabledIndex(0, 1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.end) {
      _focusEnabledIndex(widget.tabs.length - 1, -1);
      return KeyEventResult.handled;
    }
    if (key == LogicalKeyboardKey.enter || key == LogicalKeyboardKey.space) {
      _select(_focusedIndex);
      return KeyEventResult.handled;
    }
    return KeyEventResult.ignored;
  }

  void _moveFocus(int direction) {
    final tabs = widget.tabs;
    if (tabs.isEmpty) return;
    for (var step = 1; step <= tabs.length; step++) {
      final index = (_focusedIndex + direction * step) % tabs.length;
      final wrappedIndex = (index + tabs.length) % tabs.length;
      if (!tabs[wrappedIndex].disabled) {
        setState(() => _focusedIndex = wrappedIndex);
        if (widget.activationMode == CarbonTabsActivationMode.automatic) {
          _select(wrappedIndex);
        }
        break;
      }
    }
  }

  void _focusEnabledIndex(int start, int direction) {
    final tabs = widget.tabs;
    for (
      var index = start;
      index >= 0 && index < tabs.length;
      index += direction
    ) {
      if (!tabs[index].disabled) {
        setState(() => _focusedIndex = index);
        if (widget.activationMode == CarbonTabsActivationMode.automatic) {
          _select(index);
        }
        break;
      }
    }
  }

  void _select(int index) {
    if (index < 0 ||
        index >= widget.tabs.length ||
        widget.tabs[index].disabled) {
      return;
    }
    final selectionChanged = _selectedIndex != index;
    if (_focusedIndex == index && !selectionChanged) return;
    setState(() {
      _focusedIndex = index;
      _selectedIndex = index;
    });
    if (selectionChanged) widget.onChanged?.call(index);
  }
}

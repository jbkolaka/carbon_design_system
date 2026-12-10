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

/// {@category Structured list}
library;

import 'package:carbon_core/components/structured_list/internal/carbon_structured_list_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

class _CarbonStructuredListScope extends InheritedWidget {
  const _CarbonStructuredListScope({
    required this.selection,
    required this.isCondensed,
    required this.isFlush,
    required this.selectedIndex,
    required this.onSelect,
    required this.enabled,
    required super.child,
  });

  final bool selection;
  final bool isCondensed;
  final bool isFlush;
  final int? selectedIndex;
  final ValueChanged<int>? onSelect;
  final bool enabled;

  static _CarbonStructuredListScope? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_CarbonStructuredListScope>();
  }

  @override
  bool updateShouldNotify(covariant _CarbonStructuredListScope oldWidget) {
    return selection != oldWidget.selection ||
        isCondensed != oldWidget.isCondensed ||
        isFlush != oldWidget.isFlush ||
        selectedIndex != oldWidget.selectedIndex ||
        enabled != oldWidget.enabled;
  }
}

class _CarbonRowScope extends InheritedWidget {
  const _CarbonRowScope({
    required this.head,
    required this.index,
    required super.child,
  });

  final bool head;
  final int index;

  static _CarbonRowScope? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_CarbonRowScope>();
  }

  @override
  bool updateShouldNotify(covariant _CarbonRowScope oldWidget) =>
      head != oldWidget.head || index != oldWidget.index;
}

class _CarbonCellPositionScope extends InheritedWidget {
  const _CarbonCellPositionScope({
    required this.isFirst,
    required this.isLast,
    required super.child,
  });

  final bool isFirst;
  final bool isLast;

  static _CarbonCellPositionScope? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_CarbonCellPositionScope>();
  }

  @override
  bool updateShouldNotify(covariant _CarbonCellPositionScope oldWidget) =>
      isFirst != oldWidget.isFirst || isLast != oldWidget.isLast;
}

/// Organizes tabular information into a clean scanning layout with optional
/// row selection, condensed density, and flush alignment.
class CarbonStructuredList extends StatefulWidget {
  const CarbonStructuredList({
    super.key,
    this.selection = false,
    this.isCondensed = false,
    this.isFlush = false,
    this.selectedIndex,
    this.initialSelectedIndex,
    this.onSelectionChange,
    this.enabled = true,
    this.semanticsLabel,
    this.children = const [],
  });

  final bool selection;
  final bool isCondensed;
  final bool isFlush;
  final int? selectedIndex;
  final int? initialSelectedIndex;
  final ValueChanged<int>? onSelectionChange;
  final bool enabled;
  final String? semanticsLabel;
  final List<Widget> children;

  @override
  State<CarbonStructuredList> createState() => _CarbonStructuredListState();
}

class _CarbonStructuredListState extends State<CarbonStructuredList> {
  int? _selectedIndex;

  @override
  void initState() {
    super.initState();
    _selectedIndex = widget.selectedIndex ?? widget.initialSelectedIndex;
  }

  @override
  void didUpdateWidget(covariant CarbonStructuredList oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.selectedIndex != null) {
      _selectedIndex = widget.selectedIndex;
    }
  }

  void _handleSelect(int index) {
    if (widget.selectedIndex == null) {
      setState(() => _selectedIndex = index);
    }
    widget.onSelectionChange?.call(index);
  }

  @override
  Widget build(BuildContext context) {
    return Semantics(
      label: widget.semanticsLabel,
      child: _CarbonStructuredListScope(
        selection: widget.selection,
        isCondensed: widget.isCondensed,
        isFlush: widget.isFlush,
        selectedIndex: widget.selectedIndex ?? _selectedIndex,
        onSelect: _handleSelect,
        enabled: widget.enabled,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          mainAxisSize: MainAxisSize.min,
          children: widget.children,
        ),
      ),
    );
  }
}

/// Header section of a [CarbonStructuredList].
class CarbonStructuredListHead extends StatelessWidget {
  const CarbonStructuredListHead({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return _CarbonRowScope(
      head: true,
      index: -1,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        mainAxisSize: MainAxisSize.min,
        children: children,
      ),
    );
  }
}

/// Body section of a [CarbonStructuredList].
class CarbonStructuredListBody extends StatelessWidget {
  const CarbonStructuredListBody({super.key, required this.children});

  final List<Widget> children;

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        for (var i = 0; i < children.length; i++)
          _CarbonRowScope(head: false, index: i, child: children[i]),
      ],
    );
  }
}

/// A row within a [CarbonStructuredList].
class CarbonStructuredListRow extends StatefulWidget {
  const CarbonStructuredListRow({
    super.key,
    this.head = false,
    this.selection = false,
    this.selected = false,
    this.disabled = false,
    this.value,
    this.onTap,
    this.children = const [],
  });

  final bool head;
  final bool selection;
  final bool selected;
  final bool disabled;
  final dynamic value;
  final VoidCallback? onTap;
  final List<Widget> children;

  @override
  State<CarbonStructuredListRow> createState() =>
      _CarbonStructuredListRowState();
}

class _CarbonStructuredListRowState extends State<CarbonStructuredListRow> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).structuredList;
    final colors = theme.colorScheme(context);
    final listScope = _CarbonStructuredListScope.of(context);
    final rowScope = _CarbonRowScope.of(context);

    final isHead = widget.head || (rowScope?.head ?? false);
    final rowIndex = rowScope?.index ?? 0;
    final hasSelection = widget.selection || (listScope?.selection ?? false);
    final isEnabled = (listScope?.enabled ?? true) && !widget.disabled;
    final isSelected =
        widget.selected ||
        (hasSelection && !isHead && listScope?.selectedIndex == rowIndex);

    final bgColor = isHead
        ? tokens.colorBg
        : CarbonStructuredListStyleModifier.getRowBackgroundColor(
            context,
            selected: isSelected,
            hovered: _isHovered,
            disabled: !isEnabled,
          );
    final borderColor = isSelected
        ? colors.borderInteractive
        : tokens.colorBorder;

    final rowContent = Row(
      crossAxisAlignment: CrossAxisAlignment.center,
      children: [
        for (var i = 0; i < widget.children.length; i++)
          _CarbonCellPositionScope(
            isFirst: i == 0,
            isLast: i == widget.children.length - 1 && !hasSelection,
            child: widget.children[i],
          ),
        if (hasSelection)
          Container(
            width: 48.0,
            alignment: Alignment.center,
            child: isHead
                ? const SizedBox.shrink()
                : (isSelected
                      ? SvgPicture.asset(
                          'assets/icons/16/checkmark--filled.svg',
                          package: 'carbon_core',
                          width: tokens.sizeCheckIcon,
                          height: tokens.sizeCheckIcon,
                          colorFilter: ColorFilter.mode(
                            isEnabled
                                ? colors.interactive
                                : colors.textDisabled,
                            BlendMode.srcIn,
                          ),
                        )
                      : const SizedBox.shrink()),
          ),
      ],
    );

    final container = Container(
      decoration: BoxDecoration(
        color: bgColor,
        border: Border(
          bottom: BorderSide(
            color: borderColor,
            width: isHead || isSelected ? 2.0 : tokens.borderWidth,
          ),
        ),
      ),
      child: rowContent,
    );

    if (isHead || !hasSelection) return container;

    return MouseRegion(
      onEnter: isEnabled ? (_) => setState(() => _isHovered = true) : null,
      onExit: isEnabled ? (_) => setState(() => _isHovered = false) : null,
      cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
      child: GestureDetector(
        onTap: isEnabled
            ? () {
                widget.onTap?.call();
                listScope?.onSelect?.call(rowIndex);
              }
            : null,
        behavior: HitTestBehavior.opaque,
        child: container,
      ),
    );
  }
}

/// An individual cell within a [CarbonStructuredListRow].
class CarbonStructuredListCell extends StatelessWidget {
  const CarbonStructuredListCell({
    super.key,
    this.head = false,
    this.noWrap = false,
    this.flex = 1,
    this.width,
    this.alignment = Alignment.centerLeft,
    required this.child,
  });

  factory CarbonStructuredListCell.text(
    String text, {
    Key? key,
    bool head = false,
    bool noWrap = false,
    int flex = 1,
    double? width,
    AlignmentGeometry alignment = Alignment.centerLeft,
  }) {
    return CarbonStructuredListCell(
      key: key,
      head: head,
      noWrap: noWrap,
      flex: flex,
      width: width,
      alignment: alignment,
      child: Text(text),
    );
  }

  final bool head;
  final bool noWrap;
  final int flex;
  final double? width;
  final AlignmentGeometry alignment;
  final Widget child;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).structuredList;
    final listScope = _CarbonStructuredListScope.of(context);
    final rowScope = _CarbonRowScope.of(context);
    final posScope = _CarbonCellPositionScope.of(context);

    final isHead = head || (rowScope?.head ?? false);
    final padding = CarbonStructuredListStyleModifier.getCellPadding(
      context,
      isCondensed: listScope?.isCondensed ?? false,
      isFlush: listScope?.isFlush ?? false,
      isFirst: posScope?.isFirst ?? false,
      isLast: posScope?.isLast ?? false,
    );

    final textStyle =
        (isHead
                ? theme.typographyTokens.typeBodyStrongMedium(context)
                : theme.typographyTokens.typeBodyDefaultMedium(context))
            .copyWith(
              color: isHead ? tokens.colorText : tokens.colorTextSecondary,
            );

    final cellContent = Container(
      padding: padding,
      alignment: alignment,
      child: DefaultTextStyle(
        style: textStyle,
        maxLines: noWrap ? 1 : null,
        overflow: noWrap ? TextOverflow.ellipsis : TextOverflow.clip,
        child: child,
      ),
    );

    if (width != null) {
      return SizedBox(width: width, child: cellContent);
    }
    return Expanded(flex: flex, child: cellContent);
  }
}

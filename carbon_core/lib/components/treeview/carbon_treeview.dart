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

/// {@category Tree view}
library;

import 'package:carbon_core/components/treeview/internal/carbon_treeview_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/services.dart';
import 'package:material_ui/material_ui.dart';

/// Node selection behavior for [CarbonTreeView].
enum CarbonTreeViewSelectionMode { none, single, multiple }

/// Placement of the branch expand/collapse caret.
enum CarbonTreeViewDisclosurePosition { leading, trailing }

/// Node row density variants for [CarbonTreeView].
enum CarbonTreeViewSize { small, medium, large }

/// Trailing action rendered on a [CarbonTreeViewNode] row.
class CarbonTreeViewAction {
  const CarbonTreeViewAction({
    required this.label,
    required this.icon,
    this.onTap,
    this.disabled = false,
  });

  final String label;
  final Widget icon;
  final VoidCallback? onTap;
  final bool disabled;
}

/// A node rendered inside a [CarbonTreeView].
class CarbonTreeViewNode {
  const CarbonTreeViewNode({
    required this.id,
    required this.label,
    this.children = const <CarbonTreeViewNode>[],
    this.icon,
    this.actions = const <CarbonTreeViewAction>[],
    this.disabled = false,
    this.expandedByDefault = false,
  });

  final String id;
  final String label;
  final List<CarbonTreeViewNode> children;
  final Widget? icon;
  final List<CarbonTreeViewAction> actions;
  final bool disabled;
  final bool expandedByDefault;
}

/// Theme-aware, keyboard-navigable Carbon TreeView widget.
class CarbonTreeView extends StatefulWidget {
  const CarbonTreeView({
    super.key,
    this.nodes = const <CarbonTreeViewNode>[],
    this.label = 'Tree view',
    this.emptyText = 'No items available',
    this.selectionMode = CarbonTreeViewSelectionMode.single,
    this.initialSelectedIds = const <String>{},
    this.initialActiveId,
    this.initialExpandedIds = const <String>{},
    this.size = CarbonTreeViewSize.medium,
    this.maxHeight,
    this.showActionsOnHover = false,
    this.disclosurePosition = CarbonTreeViewDisclosurePosition.leading,
    this.onSelectionChanged,
    this.onActiveChanged,
    this.onExpandedChanged,
    this.onNodeActivate,
  });

  final List<CarbonTreeViewNode> nodes;
  final String label;
  final String emptyText;
  final CarbonTreeViewSelectionMode selectionMode;
  final Set<String> initialSelectedIds;
  final String? initialActiveId;
  final Set<String> initialExpandedIds;
  final CarbonTreeViewSize size;
  final double? maxHeight;
  final bool showActionsOnHover;
  final CarbonTreeViewDisclosurePosition disclosurePosition;
  final ValueChanged<Set<String>>? onSelectionChanged;
  final ValueChanged<String>? onActiveChanged;
  final ValueChanged<Set<String>>? onExpandedChanged;
  final ValueChanged<CarbonTreeViewNode>? onNodeActivate;

  @override
  State<CarbonTreeView> createState() => _CarbonTreeViewState();
}

class _CarbonTreeViewState extends State<CarbonTreeView> {
  late final FocusNode _focusNode;
  late Set<String> _expandedIds;
  late Set<String> _selectedIds;
  String? _activeId;
  String? _hoveredId;

  @override
  void initState() {
    super.initState();
    _focusNode = FocusNode(debugLabel: widget.label);
    _expandedIds = _defaultExpandedIds();
    _selectedIds = _normalizeSelectedIds(widget.initialSelectedIds);
    _activeId =
        _validActiveId(widget.initialActiveId) ??
        (_selectedIds.isNotEmpty ? _selectedIds.first : _firstEnabledId);
  }

  @override
  void didUpdateWidget(covariant CarbonTreeView oldWidget) {
    super.didUpdateWidget(oldWidget);
    _expandedIds = _expandedIds
      ..removeWhere((id) => !_isExpandable(id))
      ..addAll(_defaultExpandedIds());
    _selectedIds = _normalizeSelectedIds(_selectedIds);
    if (_activeId != null && !_isEnabled(_activeId!)) {
      _activeId = _firstEnabledId;
    }
  }

  @override
  void dispose() {
    _focusNode.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).treeView;
    final space = theme.spaceScheme(context);

    final children = widget.nodes.isEmpty
        ? [
            Padding(
              padding: EdgeInsets.all(space.fixedMedium),
              child: Text(
                widget.emptyText,
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(color: theme.colorScheme(context).textSecondary),
              ),
            ),
          ]
        : [for (final node in widget.nodes) _buildNode(context, node, 0)];

    Widget tree = Semantics(
      container: true,
      explicitChildNodes: true,
      label: widget.label,
      child: Focus(
        focusNode: _focusNode,
        onFocusChange: (_) => setState(() {}),
        onKeyEvent: _handleKeyEvent,
        child: DecoratedBox(
          decoration: BoxDecoration(color: tokens.colorBg),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            mainAxisSize: MainAxisSize.min,
            children: children,
          ),
        ),
      ),
    );

    if (widget.maxHeight != null) {
      tree = ConstrainedBox(
        constraints: BoxConstraints(maxHeight: widget.maxHeight!),
        child: SingleChildScrollView(child: tree),
      );
    }
    return tree;
  }

  Widget _buildNode(BuildContext context, CarbonTreeViewNode node, int depth) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).treeView;
    final hasChildren = node.children.isNotEmpty;
    final expanded = _expandedIds.contains(node.id);
    final active = _activeId == node.id;
    final selected = _selectedIds.contains(node.id);
    final hovered = _hoveredId == node.id;
    final rowHeight = CarbonTreeViewStyleModifier.getRowHeight(
      context,
      widget.size,
    );

    final disclosure = hasChildren
        ? _buildDisclosure(context, node, expanded, rowHeight)
        : SizedBox(width: tokens.sizeDisclosure);
    final trailingDisclosure =
        widget.disclosurePosition == CarbonTreeViewDisclosurePosition.trailing;

    final rowChildren = <Widget>[
      SizedBox(width: depth * tokens.spaceIndent),
      if (trailingDisclosure)
        SizedBox(width: tokens.sizeDisclosure)
      else
        disclosure,
      if (widget.selectionMode == CarbonTreeViewSelectionMode.multiple)
        _buildCheckbox(context, node, selected, rowHeight),
      if (node.icon != null) ...[
        IconTheme(
          data: IconThemeData(
            size: tokens.sizeIcon,
            color: node.disabled ? tokens.colorTextDisabled : tokens.colorIcon,
          ),
          child: node.icon!,
        ),
        SizedBox(width: tokens.spaceIconGap),
      ],
      Expanded(
        child: Text(
          node.label,
          overflow: TextOverflow.ellipsis,
          style: theme.typographyTokens
              .typeBodyDefaultMedium(context)
              .copyWith(
                color: node.disabled
                    ? tokens.colorTextDisabled
                    : tokens.colorText,
              ),
        ),
      ),
      if (node.actions.isNotEmpty)
        SizedBox(
          width:
              tokens.spaceIconGap + node.actions.length * tokens.sizeDisclosure,
          height: rowHeight,
          child: (!widget.showActionsOnHover || hovered)
              ? Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    SizedBox(width: tokens.spaceIconGap),
                    for (final action in node.actions)
                      _buildAction(context, node, action, rowHeight),
                  ],
                )
              : null,
        ),
      if (trailingDisclosure) disclosure,
    ];

    final row = Semantics(
      container: true,
      button: true,
      enabled: !node.disabled,
      selected: selected,
      focused: active && _focusNode.hasFocus,
      checked: widget.selectionMode == CarbonTreeViewSelectionMode.multiple
          ? selected
          : null,
      expanded: hasChildren ? expanded : null,
      label: node.label,
      child: MouseRegion(
        onEnter: (_) => setState(() => _hoveredId = node.id),
        onExit: (_) => setState(() {
          if (_hoveredId == node.id) _hoveredId = null;
        }),
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: node.disabled
              ? null
              : () {
                  _focusNode.requestFocus();
                  _activate(node);
                },
          child: Container(
            constraints: BoxConstraints(minHeight: rowHeight),
            padding: EdgeInsets.only(
              left: tokens.spaceRowPaddingInline,
              right: tokens.spaceRowPaddingInline,
              top: theme.spaceScheme(context).paddingBlockTwoExtraSmall,
              bottom: theme.spaceScheme(context).paddingBlockTwoExtraSmall,
            ),
            decoration: BoxDecoration(
              color: active || selected
                  ? tokens.colorRowSelectedBg
                  : (hovered
                        ? tokens.colorRowHoverBg
                        : ColorRawTokens.transparent),
            ),
            child: Row(children: rowChildren),
          ),
        ),
      ),
    );

    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        row,
        if (hasChildren && expanded)
          for (final child in node.children)
            _buildNode(context, child, depth + 1),
      ],
    );
  }

  Widget _buildDisclosure(
    BuildContext context,
    CarbonTreeViewNode node,
    bool expanded,
    double rowHeight,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).treeView;
    return Semantics(
      button: true,
      label: expanded ? 'Collapse ${node.label}' : 'Expand ${node.label}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: node.disabled ? null : () => _toggleExpanded(node.id),
        child: SizedBox(
          width: tokens.sizeDisclosure,
          height: rowHeight,
          child: Icon(
            expanded ? Icons.keyboard_arrow_down : Icons.chevron_right,
            size: tokens.sizeIcon,
            color: node.disabled ? tokens.colorTextDisabled : tokens.colorIcon,
          ),
        ),
      ),
    );
  }

  Widget _buildCheckbox(
    BuildContext context,
    CarbonTreeViewNode node,
    bool checked,
    double rowHeight,
  ) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).treeView;
    final colors = theme.colorScheme(context);

    return Semantics(
      button: true,
      checked: checked,
      label: 'Select ${node.label}',
      child: GestureDetector(
        behavior: HitTestBehavior.opaque,
        onTap: node.disabled ? null : () => _toggleSelected(node),
        child: SizedBox(
          width: tokens.sizeDisclosure,
          height: rowHeight,
          child: Center(
            child: Container(
              width: 16,
              height: 16,
              decoration: BoxDecoration(
                color: checked
                    ? colors.actionEnabled
                    : ColorRawTokens.transparent,
                border: Border.all(
                  color: node.disabled
                      ? colors.borderMuted
                      : (checked
                            ? colors.actionEnabled
                            : colors.borderStrong01),
                ),
              ),
              child: checked
                  ? Icon(Icons.check, size: 12, color: colors.textOnColor)
                  : null,
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildAction(
    BuildContext context,
    CarbonTreeViewNode node,
    CarbonTreeViewAction action,
    double rowHeight,
  ) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).treeView;
    final enabled = !node.disabled && !action.disabled;

    return Tooltip(
      message: action.label,
      child: Semantics(
        button: true,
        enabled: enabled,
        label: action.label,
        child: GestureDetector(
          behavior: HitTestBehavior.opaque,
          onTap: enabled ? action.onTap : null,
          child: SizedBox(
            width: tokens.sizeDisclosure,
            height: rowHeight,
            child: Center(
              child: IconTheme(
                data: IconThemeData(
                  size: tokens.sizeIcon,
                  color: enabled ? tokens.colorIcon : tokens.colorTextDisabled,
                ),
                child: action.icon,
              ),
            ),
          ),
        ),
      ),
    );
  }

  KeyEventResult _handleKeyEvent(FocusNode node, KeyEvent event) {
    if (event is! KeyDownEvent) return KeyEventResult.ignored;
    final visible = _visibleNodes();
    if (visible.isEmpty) return KeyEventResult.ignored;
    final currentIndex = visible.indexWhere(
      (entry) => entry.node.id == _activeId,
    );
    final index = currentIndex < 0 ? 0 : currentIndex;
    final active = visible[index];

    switch (event.logicalKey) {
      case LogicalKeyboardKey.arrowDown:
        _moveActive(visible, index + 1, 1);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowUp:
        _moveActive(visible, index - 1, -1);
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowRight:
        if (active.node.children.isNotEmpty) {
          if (_expandedIds.contains(active.node.id)) {
            _setActive(
              active.node.children
                  .firstWhere(
                    (child) => !child.disabled,
                    orElse: () => active.node.children.first,
                  )
                  .id,
            );
          } else {
            _toggleExpanded(active.node.id);
          }
        }
        return KeyEventResult.handled;
      case LogicalKeyboardKey.arrowLeft:
        if (_expandedIds.contains(active.node.id)) {
          _toggleExpanded(active.node.id);
        } else if (active.parentId != null) {
          _setActive(active.parentId!);
        }
        return KeyEventResult.handled;
      case LogicalKeyboardKey.enter:
      case LogicalKeyboardKey.space:
        if (!active.node.disabled) _activate(active.node);
        return KeyEventResult.handled;
      default:
        return KeyEventResult.ignored;
    }
  }

  List<_VisibleTreeNode> _visibleNodes() {
    final visible = <_VisibleTreeNode>[];
    void visit(List<CarbonTreeViewNode> nodes, String? parentId) {
      for (final node in nodes) {
        visible.add(_VisibleTreeNode(node: node, parentId: parentId));
        if (_expandedIds.contains(node.id)) visit(node.children, node.id);
      }
    }

    visit(widget.nodes, null);
    return visible;
  }

  void _moveActive(List<_VisibleTreeNode> visible, int start, int direction) {
    for (
      var index = start;
      index >= 0 && index < visible.length;
      index += direction
    ) {
      if (!visible[index].node.disabled) {
        _setActive(visible[index].node.id);
        break;
      }
    }
  }

  void _activate(CarbonTreeViewNode node) {
    _setActive(node.id);
    if (widget.selectionMode != CarbonTreeViewSelectionMode.none) {
      _toggleSelected(node);
    }
    widget.onNodeActivate?.call(node);
  }

  void _setActive(String id) {
    if (_activeId == id || !_isEnabled(id)) return;
    setState(() => _activeId = id);
    widget.onActiveChanged?.call(id);
  }

  void _toggleSelected(CarbonTreeViewNode node) {
    if (node.disabled ||
        widget.selectionMode == CarbonTreeViewSelectionMode.none) {
      return;
    }
    final next = Set<String>.of(_selectedIds);
    if (widget.selectionMode == CarbonTreeViewSelectionMode.single) {
      next
        ..clear()
        ..add(node.id);
    } else if (next.contains(node.id)) {
      next.remove(node.id);
    } else {
      next.add(node.id);
    }
    if (next.length == _selectedIds.length && next.containsAll(_selectedIds)) {
      return;
    }
    setState(() => _selectedIds = next);
    widget.onSelectionChanged?.call(Set<String>.unmodifiable(next));
  }

  void _toggleExpanded(String id) {
    if (!_isExpandable(id)) return;
    final next = Set<String>.of(_expandedIds);
    if (!next.add(id)) next.remove(id);
    setState(() => _expandedIds = next);
    widget.onExpandedChanged?.call(Set<String>.unmodifiable(next));
  }

  Set<String> _defaultExpandedIds() {
    final ids = Set<String>.of(widget.initialExpandedIds);
    void visit(List<CarbonTreeViewNode> nodes) {
      for (final node in nodes) {
        if (node.expandedByDefault) ids.add(node.id);
        visit(node.children);
      }
    }

    visit(widget.nodes);
    return ids.where(_isExpandable).toSet();
  }

  Set<String> _normalizeSelectedIds(Set<String> ids) {
    final validIds = ids.where(_isEnabled).toSet();
    if (widget.selectionMode == CarbonTreeViewSelectionMode.single &&
        validIds.length > 1) {
      return <String>{validIds.first};
    }
    if (widget.selectionMode == CarbonTreeViewSelectionMode.none) {
      return <String>{};
    }
    return validIds;
  }

  String? _validActiveId(String? id) =>
      id != null && _isEnabled(id) ? id : null;

  String? get _firstEnabledId {
    for (final entry in _allNodes()) {
      if (!entry.disabled) return entry.id;
    }
    return null;
  }

  List<CarbonTreeViewNode> _allNodes() {
    final nodes = <CarbonTreeViewNode>[];
    void visit(List<CarbonTreeViewNode> entries) {
      for (final node in entries) {
        nodes.add(node);
        visit(node.children);
      }
    }

    visit(widget.nodes);
    return nodes;
  }

  bool _isEnabled(String id) =>
      _allNodes().any((node) => node.id == id && !node.disabled);

  bool _isExpandable(String id) =>
      _allNodes().any((node) => node.id == id && node.children.isNotEmpty);
}

class _VisibleTreeNode {
  const _VisibleTreeNode({required this.node, required this.parentId});

  final CarbonTreeViewNode node;
  final String? parentId;
}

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

/// {@category Dropdown}
library;

import 'package:carbon_core/components/dropdown/internal/carbon_dropdown_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Available sizes for [CarbonDropdown].
enum CarbonDropdownSize { small, medium, large }

/// Visual layout presentation of [CarbonDropdown] and its label.
enum CarbonDropdownType { defaultType, inline }

/// A selectable item in a [CarbonDropdown].
class CarbonDropdownItem<T> {
  const CarbonDropdownItem({
    required this.value,
    required this.label,
    this.disabled = false,
    this.icon,
  });

  final T value;
  final String label;
  final bool disabled;
  final Widget? icon;

  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      other is CarbonDropdownItem &&
          runtimeType == other.runtimeType &&
          value == other.value &&
          label == other.label;

  @override
  int get hashCode => Object.hash(value, label);
}

/// Carbon Dropdown supporting default and inline layouts, single-select
/// options, clearable selections, filterable search, and validation states.
class CarbonDropdown<T> extends StatefulWidget {
  const CarbonDropdown({
    super.key,
    required this.items,
    this.selectedItem,
    this.label,
    this.helperText,
    this.placeholder = 'Select an option',
    this.invalidText,
    this.warnText,
    this.size = CarbonDropdownSize.medium,
    this.type = CarbonDropdownType.defaultType,
    this.disabled = false,
    this.readOnly = false,
    this.isClearable = false,
    this.filterable = false,
    this.hideLabel = false,
    this.onChanged,
  });

  final List<CarbonDropdownItem<T>> items;
  final CarbonDropdownItem<T>? selectedItem;
  final String? label;
  final String? helperText;
  final String placeholder;
  final String? invalidText;
  final String? warnText;
  final CarbonDropdownSize size;
  final CarbonDropdownType type;
  final bool disabled;
  final bool readOnly;
  final bool isClearable;
  final bool filterable;
  final bool hideLabel;
  final ValueChanged<CarbonDropdownItem<T>?>? onChanged;

  bool get isInvalid => invalidText != null && invalidText!.isNotEmpty;
  bool get isWarn => !isInvalid && warnText != null && warnText!.isNotEmpty;

  @override
  State<CarbonDropdown<T>> createState() => _CarbonDropdownState<T>();
}

class _CarbonDropdownState<T> extends State<CarbonDropdown<T>> {
  final LayerLink _layerLink = LayerLink();
  final FocusNode _focusNode = FocusNode();
  final TextEditingController _searchController = TextEditingController();

  OverlayEntry? _overlayEntry;
  bool _isOpen = false;
  bool _isHovered = false;
  bool _isFocused = false;

  CarbonDropdownItem<T>? _selectedItem;
  String _filterText = '';

  @override
  void initState() {
    super.initState();
    _selectedItem = widget.selectedItem;
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant CarbonDropdown<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.selectedItem != widget.selectedItem) {
      _selectedItem = widget.selectedItem;
    }
  }

  @override
  void dispose() {
    _focusNode.removeListener(_handleFocusChange);
    _focusNode.dispose();
    _searchController.dispose();
    _overlayEntry?.remove();
    super.dispose();
  }

  void _handleFocusChange() {
    setState(() => _isFocused = _focusNode.hasFocus);
  }

  void _toggleDropdown() {
    if (widget.disabled || widget.readOnly) return;
    if (_isOpen) {
      _closeDropdown();
    } else {
      _openDropdown();
    }
  }

  void _openDropdown() {
    if (_overlayEntry != null || widget.disabled || widget.readOnly) return;

    _filterText = '';
    _searchController.clear();

    final renderBox = context.findRenderObject() as RenderBox?;
    final fieldWidth = renderBox?.size.width ?? 240.0;
    final fieldHeight = CarbonDropdownStyleModifier.getFieldHeight(
      context,
      widget.size,
    );

    _overlayEntry = OverlayEntry(
      builder: (ctx) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: _closeDropdown,
                behavior: HitTestBehavior.opaque,
                child: ColoredBox(color: ColorRawTokens.transparent),
              ),
            ),
            Positioned(
              width: fieldWidth,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, fieldHeight),
                child: _buildMenuOverlay(ctx),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isOpen = true);
    _focusNode.requestFocus();
  }

  void _closeDropdown() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() => _isOpen = false);
    }
  }

  void _selectItem(CarbonDropdownItem<T> item) {
    if (item.disabled) return;
    setState(() => _selectedItem = item);
    widget.onChanged?.call(item);
    _closeDropdown();
  }

  void _clearSelection() {
    setState(() => _selectedItem = null);
    widget.onChanged?.call(null);
  }

  List<CarbonDropdownItem<T>> get _filteredItems {
    if (!widget.filterable || _filterText.isEmpty) {
      return widget.items;
    }
    final q = _filterText.toLowerCase();
    return widget.items
        .where((it) => it.label.toLowerCase().contains(q))
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    if (widget.type == CarbonDropdownType.inline) {
      return _buildInlineLayout(context);
    }
    return _buildDefaultLayout(context);
  }

  Widget _buildDefaultLayout(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null &&
            widget.label!.isNotEmpty &&
            !widget.hideLabel) ...[
          Text(
            widget.label!,
            style: theme.typographyTokens
                .typeLabelDefaultSmall(context)
                .copyWith(
                  color: widget.disabled
                      ? colors.textDisabled
                      : colors.textSecondary,
                ),
          ),
          SizedBox(height: space.fixedTwoExtraSmall),
        ],
        if (widget.helperText != null &&
            widget.helperText!.isNotEmpty &&
            !widget.isInvalid &&
            !widget.isWarn) ...[
          Text(
            widget.helperText!,
            style: theme.typographyTokens
                .typeLabelDefaultSmall(context)
                .copyWith(
                  color: widget.disabled
                      ? colors.textDisabled
                      : colors.textHelper,
                ),
          ),
          SizedBox(height: space.fixedExtraSmall),
        ],
        CompositedTransformTarget(
          link: _layerLink,
          child: _buildField(context),
        ),
        _buildValidationMessage(context),
      ],
    );
  }

  Widget _buildInlineLayout(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.label != null &&
                widget.label!.isNotEmpty &&
                !widget.hideLabel) ...[
              Text(
                widget.label!,
                style: theme.typographyTokens
                    .typeLabelDefaultSmall(context)
                    .copyWith(
                      color: widget.disabled
                          ? colors.textDisabled
                          : colors.textSecondary,
                    ),
              ),
              SizedBox(width: space.fixedSmall),
            ],
            Expanded(
              child: CompositedTransformTarget(
                link: _layerLink,
                child: _buildField(context),
              ),
            ),
          ],
        ),
        _buildValidationMessage(context),
      ],
    );
  }

  Widget _buildField(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dropdown;
    final colors = theme.colorScheme(context);
    final height = CarbonDropdownStyleModifier.getFieldHeight(
      context,
      widget.size,
    );
    final fontSize = CarbonDropdownStyleModifier.getFontSize(widget.size);
    final bgColor = CarbonDropdownStyleModifier.getFieldBackground(
      context,
      disabled: widget.disabled,
      isHovered: _isHovered,
    );
    final border = CarbonDropdownStyleModifier.getFieldBorder(
      context,
      disabled: widget.disabled,
      isFocused: _isFocused,
      isOpen: _isOpen,
      isInvalid: widget.isInvalid,
      isWarn: widget.isWarn,
    );
    final hasSelection = _selectedItem != null;
    final textColor = widget.disabled
        ? tokens.colorTextDisabled
        : (hasSelection ? tokens.colorText : tokens.colorTextPlaceholder);

    return Focus(
      focusNode: _focusNode,
      onKeyEvent: (node, event) {
        if (event.logicalKey.keyLabel == 'Enter' ||
            event.logicalKey.keyLabel == ' ') {
          _toggleDropdown();
          return KeyEventResult.handled;
        } else if (event.logicalKey.keyLabel == 'Escape') {
          _closeDropdown();
          return KeyEventResult.handled;
        }
        return KeyEventResult.ignored;
      },
      child: MouseRegion(
        onEnter: (_) {
          if (!widget.disabled) setState(() => _isHovered = true);
        },
        onExit: (_) {
          if (!widget.disabled) setState(() => _isHovered = false);
        },
        cursor: widget.disabled
            ? SystemMouseCursors.forbidden
            : SystemMouseCursors.click,
        child: GestureDetector(
          onTap: _toggleDropdown,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: height,
            decoration: BoxDecoration(color: bgColor, border: border),
            padding: EdgeInsets.symmetric(
              horizontal: tokens.spacePaddingInline,
            ),
            child: Row(
              children: [
                if (hasSelection && _selectedItem!.icon != null) ...[
                  IconTheme(
                    data: IconThemeData(size: 16.0, color: textColor),
                    child: _selectedItem!.icon!,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: widget.filterable && _isOpen
                      ? TextField(
                          controller: _searchController,
                          autofocus: true,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: tokens.colorText,
                          ),
                          decoration: InputDecoration(
                            isDense: true,
                            contentPadding: EdgeInsets.zero,
                            border: InputBorder.none,
                            hintText: hasSelection
                                ? _selectedItem!.label
                                : widget.placeholder,
                            hintStyle: TextStyle(
                              fontSize: fontSize,
                              color: tokens.colorTextPlaceholder,
                            ),
                          ),
                          onChanged: (val) {
                            setState(() => _filterText = val);
                            _overlayEntry?.markNeedsBuild();
                          },
                        )
                      : Text(
                          hasSelection
                              ? _selectedItem!.label
                              : widget.placeholder,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: textColor,
                          ),
                          overflow: TextOverflow.ellipsis,
                        ),
                ),
                if (widget.isInvalid) ...[
                  Icon(Icons.error, size: 16, color: colors.supportError),
                  const SizedBox(width: 8),
                ] else if (widget.isWarn) ...[
                  Icon(Icons.warning, size: 16, color: colors.supportWarning),
                  const SizedBox(width: 8),
                ],
                if (widget.isClearable && hasSelection && !widget.disabled) ...[
                  GestureDetector(
                    onTap: _clearSelection,
                    behavior: HitTestBehavior.opaque,
                    child: Padding(
                      padding: const EdgeInsets.symmetric(horizontal: 4),
                      child: Icon(
                        Icons.close,
                        size: 14,
                        color: tokens.colorIcon,
                      ),
                    ),
                  ),
                  const SizedBox(width: 8),
                ],
                Icon(
                  _isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  size: 16,
                  color: widget.disabled
                      ? tokens.colorTextDisabled
                      : tokens.colorIcon,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildValidationMessage(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);

    if (widget.isInvalid) {
      return Padding(
        padding: EdgeInsets.only(top: space.fixedTwoExtraSmall),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline, size: 12, color: colors.supportError),
            const SizedBox(width: 4),
            Text(
              widget.invalidText!,
              style: theme.typographyTokens
                  .typeLabelDefaultSmall(context)
                  .copyWith(color: colors.supportError),
            ),
          ],
        ),
      );
    }
    if (widget.isWarn) {
      return Padding(
        padding: EdgeInsets.only(top: space.fixedTwoExtraSmall),
        child: Row(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(
              Icons.warning_amber_outlined,
              size: 12,
              color: colors.supportWarning,
            ),
            const SizedBox(width: 4),
            Text(
              widget.warnText!,
              style: theme.typographyTokens
                  .typeLabelDefaultSmall(context)
                  .copyWith(color: colors.supportWarning),
            ),
          ],
        ),
      );
    }
    return const SizedBox.shrink();
  }

  Widget _buildMenuOverlay(BuildContext overlayContext) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).dropdown;
    final colors = theme.colorScheme(context);
    final items = _filteredItems;
    final itemHeight = CarbonDropdownStyleModifier.getFieldHeight(
      context,
      widget.size,
    );

    return Material(
      color: ColorRawTokens.transparent,
      child: Container(
        constraints: const BoxConstraints(maxHeight: 240),
        decoration: BoxDecoration(
          color: tokens.colorMenuBg,
          border: Border.all(color: colors.borderSubtle01),
          boxShadow: [
            BoxShadow(
              color: colors.alwaysBlack.withValues(alpha: 0.16),
              offset: const Offset(0, 4),
              blurRadius: 10,
            ),
          ],
        ),
        child: items.isEmpty
            ? Container(
                height: itemHeight,
                padding: EdgeInsets.symmetric(
                  horizontal: tokens.spacePaddingInline,
                ),
                alignment: Alignment.centerLeft,
                child: Text(
                  'No options found',
                  style: TextStyle(
                    fontSize: CarbonDropdownStyleModifier.getFontSize(
                      widget.size,
                    ),
                    color: tokens.colorTextPlaceholder,
                  ),
                ),
              )
            : ListView.builder(
                padding: EdgeInsets.zero,
                shrinkWrap: true,
                itemCount: items.length,
                itemBuilder: (ctx, i) {
                  final item = items[i];
                  return _CarbonDropdownOptionWidget<T>(
                    item: item,
                    isSelected: _selectedItem == item,
                    size: widget.size,
                    onTap: () => _selectItem(item),
                  );
                },
              ),
      ),
    );
  }
}

class _CarbonDropdownOptionWidget<T> extends StatefulWidget {
  const _CarbonDropdownOptionWidget({
    required this.item,
    required this.isSelected,
    required this.size,
    required this.onTap,
  });

  final CarbonDropdownItem<T> item;
  final bool isSelected;
  final CarbonDropdownSize size;
  final VoidCallback onTap;

  @override
  State<_CarbonDropdownOptionWidget<T>> createState() =>
      _CarbonDropdownOptionWidgetState<T>();
}

class _CarbonDropdownOptionWidgetState<T>
    extends State<_CarbonDropdownOptionWidget<T>> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = CarbonTheme.of(context).componentsTokens(context).dropdown;
    final height = CarbonDropdownStyleModifier.getFieldHeight(
      context,
      widget.size,
    );
    final fontSize = CarbonDropdownStyleModifier.getFontSize(widget.size);

    var bgColor = ColorRawTokens.transparent;
    if (!widget.item.disabled) {
      if (_isHovered) {
        bgColor = tokens.colorBgHover;
      } else if (widget.isSelected) {
        bgColor = tokens.colorOptionSelectedBg.withValues(alpha: 0.6);
      }
    }

    final textColor = widget.item.disabled
        ? tokens.colorTextDisabled
        : tokens.colorText;

    return MouseRegion(
      onEnter: (_) {
        if (!widget.item.disabled) setState(() => _isHovered = true);
      },
      onExit: (_) {
        if (!widget.item.disabled) setState(() => _isHovered = false);
      },
      cursor: widget.item.disabled
          ? SystemMouseCursors.forbidden
          : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: widget.item.disabled ? null : widget.onTap,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: height,
          color: bgColor,
          padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
          child: Row(
            children: [
              if (widget.item.icon != null) ...[
                IconTheme(
                  data: IconThemeData(size: 16, color: textColor),
                  child: widget.item.icon!,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  widget.item.label,
                  style: (widget.isSelected
                          ? theme.typographyTokens.typeLabelStrongMedium(context)
                          : theme.typographyTokens.typeBodyDefaultMedium(context))
                      .copyWith(fontSize: fontSize, color: textColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.isSelected)
                Icon(Icons.check, size: 16, color: tokens.colorIcon),
            ],
          ),
        ),
      ),
    );
  }
}

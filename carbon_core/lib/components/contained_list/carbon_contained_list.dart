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

/// {@category Contained list}
library;

import 'package:carbon_core/components/contained_list/internal/carbon_contained_list_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Presentation kind of [CarbonContainedList].
enum CarbonContainedListKind { onPage, disclosed }

/// Size variant controlling item heights and typography.
enum CarbonContainedListSize { small, medium, large }

/// A single item entry in a [CarbonContainedList].
class CarbonContainedListItem {
  const CarbonContainedListItem({
    required this.label,
    this.description,
    this.icon,
    this.action,
    this.disabled = false,
    this.clickable = true,
    this.onTap,
    this.value,
  });

  final String label;
  final String? description;
  final Widget? icon;
  final Widget? action;
  final bool disabled;
  final bool clickable;
  final VoidCallback? onTap;
  final dynamic value;
}

/// Carbon Contained List widget with optional header, search filter, and
/// interactive rows.
class CarbonContainedList extends StatefulWidget {
  const CarbonContainedList({
    super.key,
    required this.items,
    this.label,
    this.action,
    this.kind = CarbonContainedListKind.onPage,
    this.size = CarbonContainedListSize.medium,
    this.isSearchable = false,
    this.searchPlaceholder = 'Search list',
    this.emptyText = 'No items found',
    this.maxHeight,
    this.onItemTap,
  });

  final List<CarbonContainedListItem> items;
  final String? label;
  final Widget? action;
  final CarbonContainedListKind kind;
  final CarbonContainedListSize size;
  final bool isSearchable;
  final String searchPlaceholder;
  final String emptyText;
  final double? maxHeight;
  final ValueChanged<CarbonContainedListItem>? onItemTap;

  @override
  State<CarbonContainedList> createState() => _CarbonContainedListState();
}

class _CarbonContainedListState extends State<CarbonContainedList> {
  final TextEditingController _searchController = TextEditingController();
  String _filterText = '';

  @override
  void dispose() {
    _searchController.dispose();
    super.dispose();
  }

  List<CarbonContainedListItem> get _filteredItems {
    if (!widget.isSearchable || _filterText.isEmpty) {
      return widget.items;
    }
    final q = _filterText.toLowerCase();
    return widget.items
        .where(
          (it) =>
              it.label.toLowerCase().contains(q) ||
              (it.description?.toLowerCase().contains(q) ?? false),
        )
        .toList();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .containedList;
    final bgColor = CarbonContainedListStyleModifier.getBackgroundColor(
      context,
      widget.kind,
    );
    final filtered = _filteredItems;

    Widget listContent = Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        if (widget.label != null ||
            widget.action != null ||
            widget.isSearchable)
          _buildHeader(context),
        if (filtered.isEmpty)
          _buildEmptyState(context)
        else
          ...List.generate(
            filtered.length,
            (i) => _CarbonContainedListItemWidget(
              item: filtered[i],
              size: widget.size,
              bgColor: bgColor,
              showDivider: i < filtered.length - 1,
              hasListOnTap: widget.onItemTap != null,
              onTap: () {
                filtered[i].onTap?.call();
                widget.onItemTap?.call(filtered[i]);
              },
            ),
          ),
      ],
    );

    if (widget.maxHeight != null) {
      listContent = SingleChildScrollView(child: listContent);
    }

    return Container(
      constraints: widget.maxHeight != null
          ? BoxConstraints(maxHeight: widget.maxHeight!)
          : null,
      decoration: BoxDecoration(
        color: bgColor,
        border: Border.all(color: tokens.colorBorder),
      ),
      child: listContent,
    );
  }

  Widget _buildHeader(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).containedList;
    final colors = theme.colorScheme(context);

    if (widget.isSearchable) {
      return Container(
        height: tokens.sizeHeaderHeight,
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: tokens.colorBorder)),
        ),
        padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
        child: Row(
          children: [
            Icon(Icons.search, size: 16, color: colors.iconPrimary),
            const SizedBox(width: 8),
            Expanded(
              child: TextField(
                controller: _searchController,
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(color: tokens.colorText),
                decoration: InputDecoration(
                  isDense: true,
                  contentPadding: EdgeInsets.zero,
                  border: InputBorder.none,
                  hintText: widget.searchPlaceholder,
                  hintStyle: theme.typographyTokens
                      .typeBodyDefaultMedium(context)
                      .copyWith(color: tokens.colorTextSecondary),
                ),
                onChanged: (val) => setState(() => _filterText = val),
              ),
            ),
            if (_filterText.isNotEmpty)
              GestureDetector(
                onTap: () {
                  _searchController.clear();
                  setState(() => _filterText = '');
                },
                behavior: HitTestBehavior.opaque,
                child: Padding(
                  padding: const EdgeInsets.symmetric(horizontal: 4),
                  child: Icon(Icons.close, size: 16, color: colors.iconPrimary),
                ),
              )
            else if (widget.action != null)
              widget.action!,
          ],
        ),
      );
    }

    return Container(
      height: tokens.sizeHeaderHeight,
      decoration: BoxDecoration(
        border: Border(bottom: BorderSide(color: tokens.colorBorder)),
      ),
      padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
      child: Row(
        children: [
          Expanded(
            child: Text(
              widget.label ?? '',
              style: theme.typographyTokens
                  .typeHeadingSmall(context)
                  .copyWith(color: tokens.colorText),
            ),
          ),
          if (widget.action != null) widget.action!,
        ],
      ),
    );
  }

  Widget _buildEmptyState(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).containedList;
    return Container(
      height: CarbonContainedListStyleModifier.getItemHeight(
        context,
        widget.size,
        hasDescription: false,
      ),
      padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
      alignment: Alignment.centerLeft,
      child: Text(
        widget.emptyText,
        style: theme.typographyTokens
            .typeBodyDefaultMedium(context)
            .copyWith(color: tokens.colorTextSecondary),
      ),
    );
  }
}

class _CarbonContainedListItemWidget extends StatefulWidget {
  const _CarbonContainedListItemWidget({
    required this.item,
    required this.size,
    required this.bgColor,
    required this.showDivider,
    required this.hasListOnTap,
    required this.onTap,
  });

  final CarbonContainedListItem item;
  final CarbonContainedListSize size;
  final Color bgColor;
  final bool showDivider;
  final bool hasListOnTap;
  final VoidCallback onTap;

  @override
  State<_CarbonContainedListItemWidget> createState() =>
      _CarbonContainedListItemWidgetState();
}

class _CarbonContainedListItemWidgetState
    extends State<_CarbonContainedListItemWidget> {
  bool _isHovered = false;
  bool _isPressed = false;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).containedList;
    final colors = theme.colorScheme(context);
    final item = widget.item;
    final isClickable =
        !item.disabled &&
        item.clickable &&
        (item.onTap != null || widget.hasListOnTap);
    final hasDescription =
        item.description != null && item.description!.isNotEmpty;
    final height = CarbonContainedListStyleModifier.getItemHeight(
      context,
      widget.size,
      hasDescription: hasDescription,
    );

    final rowBg = item.disabled
        ? widget.bgColor
        : (_isPressed
              ? colors.actionSelected
              : (_isHovered && isClickable
                    ? tokens.colorRowHover
                    : widget.bgColor));

    final labelColor = item.disabled
        ? tokens.colorTextDisabled
        : tokens.colorText;
    final descriptionColor = item.disabled
        ? tokens.colorTextDisabled
        : tokens.colorTextSecondary;

    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        MouseRegion(
          onEnter: (_) {
            if (isClickable) setState(() => _isHovered = true);
          },
          onExit: (_) {
            if (isClickable) setState(() => _isHovered = false);
          },
          cursor: isClickable
              ? SystemMouseCursors.click
              : (item.disabled
                    ? SystemMouseCursors.forbidden
                    : MouseCursor.defer),
          child: GestureDetector(
            onTapDown: isClickable
                ? (_) => setState(() => _isPressed = true)
                : null,
            onTapUp: isClickable
                ? (_) {
                    setState(() => _isPressed = false);
                    widget.onTap();
                  }
                : null,
            onTapCancel: isClickable
                ? () => setState(() => _isPressed = false)
                : null,
            behavior: HitTestBehavior.opaque,
            child: Container(
              height: height,
              color: rowBg,
              padding: EdgeInsets.symmetric(
                horizontal: tokens.spacePaddingInline,
              ),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.center,
                children: [
                  if (item.icon != null) ...[
                    IconTheme(
                      data: IconThemeData(
                        size: 20,
                        color: item.disabled
                            ? tokens.colorTextDisabled
                            : colors.iconPrimary,
                      ),
                      child: item.icon!,
                    ),
                    const SizedBox(width: 12),
                  ],
                  Expanded(
                    child: hasDescription
                        ? Column(
                            mainAxisAlignment: MainAxisAlignment.center,
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.label,
                                style: theme.typographyTokens
                                    .typeBodyDefaultMedium(context)
                                    .copyWith(color: labelColor),
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 2),
                              Text(
                                item.description!,
                                style: theme.typographyTokens
                                    .typeLabelDefaultSmall(context)
                                    .copyWith(color: descriptionColor),
                                overflow: TextOverflow.ellipsis,
                              ),
                            ],
                          )
                        : Text(
                            item.label,
                            style: theme.typographyTokens
                                .typeBodyDefaultMedium(context)
                                .copyWith(color: labelColor),
                            overflow: TextOverflow.ellipsis,
                          ),
                  ),
                  if (item.action != null) ...[
                    const SizedBox(width: 12),
                    item.action!,
                  ] else if (isClickable) ...[
                    Icon(
                      Icons.chevron_right,
                      size: 20,
                      color: item.disabled
                          ? tokens.colorTextDisabled
                          : colors.iconPrimary,
                    ),
                  ],
                ],
              ),
            ),
          ),
        ),
        if (widget.showDivider)
          Divider(height: 1, thickness: 1, color: tokens.colorBorder),
      ],
    );
  }
}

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

/// {@category Menu}
library;

import 'package:carbon_core/components/menu/internal/carbon_menu_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/search/carbon_search.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/scheduler.dart';
import 'package:material_ui/material_ui.dart';

/// Available sizes for [CarbonMenu].
enum CarbonMenuSize { small, medium, large }

/// Visual style / intent of a [CarbonMenuItem].
enum CarbonMenuItemKind { primary, danger }

/// Base class for entries rendered in a [CarbonMenu].
abstract class CarbonMenuEntry {
  const CarbonMenuEntry();
}

/// Standard clickable action entry in a [CarbonMenu].
class CarbonMenuItem extends CarbonMenuEntry {
  const CarbonMenuItem({
    required this.label,
    this.icon,
    this.shortcut,
    this.kind = CarbonMenuItemKind.primary,
    this.disabled = false,
    this.hasExternalIcon = false,
    this.onTap,
    this.value,
  });

  final String label;
  final Widget? icon;
  final String? shortcut;
  final CarbonMenuItemKind kind;
  final bool disabled;
  final bool hasExternalIcon;
  final VoidCallback? onTap;
  final dynamic value;
}

/// Selectable toggle/check entry in a [CarbonMenu].
class CarbonMenuSelectableItem extends CarbonMenuEntry {
  const CarbonMenuSelectableItem({
    required this.label,
    required this.selected,
    this.icon,
    this.shortcut,
    this.disabled = false,
    this.onChanged,
    this.value,
  });

  final String label;
  final bool selected;
  final Widget? icon;
  final String? shortcut;
  final bool disabled;
  final ValueChanged<bool>? onChanged;
  final dynamic value;
}

/// Horizontal divider separating groups of menu entries.
class CarbonMenuDivider extends CarbonMenuEntry {
  const CarbonMenuDivider();
}

/// Non-interactive helper text rendered inside a [CarbonMenu].
class CarbonMenuCaption extends CarbonMenuEntry {
  const CarbonMenuCaption({required this.text});

  final String text;
}

/// Entry that cascades into a nested submenu.
class CarbonSubmenu extends CarbonMenuEntry {
  const CarbonSubmenu({
    required this.label,
    required this.items,
    this.icon,
    this.disabled = false,
  });

  final String label;
  final List<CarbonMenuEntry> items;
  final Widget? icon;
  final bool disabled;
}

/// Carbon Design System Menu widget supporting inline display, positioned
/// context menus, submenus, selectable items, and optional search filtering.
class CarbonMenu extends StatefulWidget {
  const CarbonMenu({
    super.key,
    required this.items,
    this.size = CarbonMenuSize.medium,
    this.minWidth = 160.0,
    this.maxWidth = 320.0,
    this.elevation = 4.0,
    this.closeOnSelect = true,
    this.searchable = false,
    this.searchLabel = 'Search menu items',
    this.searchPlaceholder = 'Search...',
    this.onSelect,
  });

  final List<CarbonMenuEntry> items;
  final CarbonMenuSize size;
  final double minWidth;
  final double maxWidth;
  final double elevation;
  final bool closeOnSelect;
  final bool searchable;
  final String searchLabel;
  final String searchPlaceholder;
  final ValueChanged<dynamic>? onSelect;

  /// Shows a [CarbonMenu] as a floating popup anchored at [position].
  static Future<T?> showAtPosition<T>({
    required BuildContext context,
    required Offset position,
    required List<CarbonMenuEntry> items,
    CarbonMenuSize size = CarbonMenuSize.medium,
    double minWidth = 160.0,
    double maxWidth = 320.0,
    double elevation = 4.0,
    bool closeOnSelect = true,
    bool searchable = false,
    String searchLabel = 'Search menu items',
    String searchPlaceholder = 'Search...',
    ValueChanged<dynamic>? onSelect,
  }) {
    final overlay =
        Overlay.of(context).context.findRenderObject() as RenderBox?;
    final screenSize = overlay?.size ?? MediaQuery.sizeOf(context);
    final rect = RelativeRect.fromRect(
      Rect.fromLTWH(position.dx, position.dy, 0, 0),
      Offset.zero & screenSize,
    );

    return showMenu<T>(
      context: context,
      position: rect,
      elevation: elevation,
      color: ColorRawTokens.transparent,
      shadowColor: ColorRawTokens.transparent,
      surfaceTintColor: ColorRawTokens.transparent,
      shape: const RoundedRectangleBorder(),
      items: [
        _PopupCarbonMenuWrapper<T>(
          menu: CarbonMenu(
            items: items,
            size: size,
            minWidth: minWidth,
            maxWidth: maxWidth,
            elevation: elevation,
            closeOnSelect: closeOnSelect,
            searchable: searchable,
            searchLabel: searchLabel,
            searchPlaceholder: searchPlaceholder,
            onSelect: onSelect,
          ),
        ),
      ],
    );
  }

  @override
  State<CarbonMenu> createState() => _CarbonMenuState();
}

class _CarbonMenuState extends State<CarbonMenu> {
  String _query = '';

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).menu;
    final colors = theme.colorScheme(context);
    final visibleItems = _visibleItems();

    return Container(
      constraints: BoxConstraints(
        minWidth: widget.minWidth,
        maxWidth: widget.maxWidth,
      ),
      decoration: BoxDecoration(
        color: tokens.colorBg,
        border: Border.all(color: tokens.colorBorder),
        boxShadow: widget.elevation > 0
            ? [
                BoxShadow(
                  color: colors.alwaysBlack.withValues(alpha: 0.16),
                  offset: const Offset(0, 4),
                  blurRadius: 12,
                ),
              ]
            : null,
      ),
      child: IntrinsicWidth(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            if (widget.searchable)
              Padding(
                padding: const EdgeInsets.fromLTRB(8, 8, 8, 4),
                child: CarbonSearch(
                  size: CarbonSearchSize.small,
                  label: widget.searchLabel,
                  placeholder: widget.searchPlaceholder,
                  autoFocus: true,
                  onChange: (value) => setState(() => _query = value),
                ),
              ),
            if (visibleItems.isEmpty)
              Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: tokens.spacePaddingInline,
                  vertical: 8,
                ),
                child: Text(
                  'No results found',
                  style: TextStyle(
                    fontSize: CarbonMenuStyleModifier.getFontSize(widget.size),
                    color: tokens.colorTextSecondary,
                  ),
                ),
              )
            else
              for (final entry in visibleItems) _buildEntry(context, entry),
          ],
        ),
      ),
    );
  }

  List<CarbonMenuEntry> _visibleItems() {
    if (!widget.searchable || _query.trim().isEmpty) {
      return widget.items;
    }
    final query = _query.trim().toLowerCase();
    String labelOf(CarbonMenuEntry entry) => switch (entry) {
      CarbonMenuItem() => entry.label,
      CarbonMenuSelectableItem() => entry.label,
      CarbonSubmenu() => entry.label,
      CarbonMenuCaption() => entry.text,
      _ => '',
    };
    return widget.items
        .where((entry) => labelOf(entry).toLowerCase().contains(query))
        .toList();
  }

  Widget _buildEntry(BuildContext context, CarbonMenuEntry entry) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;

    if (entry is CarbonMenuDivider) {
      return Container(
        height: 1.0,
        margin: const EdgeInsets.symmetric(vertical: 4),
        color: tokens.colorDivider,
      );
    }
    if (entry is CarbonMenuCaption) {
      return Padding(
        padding: EdgeInsets.symmetric(
          horizontal: tokens.spacePaddingInline,
          vertical: 4,
        ),
        child: Text(
          entry.text,
          style: TextStyle(
            fontSize: CarbonMenuStyleModifier.getFontSize(widget.size) - 2,
            color: tokens.colorTextSecondary,
          ),
        ),
      );
    }
    if (entry is CarbonMenuItem) {
      return _CarbonMenuItemWidget(
        item: entry,
        size: widget.size,
        onSelect: (val) {
          widget.onSelect?.call(val);
          if (widget.closeOnSelect) {
            final nav = Navigator.maybeOf(context);
            if (nav != null && nav.canPop()) {
              nav.pop(val);
            }
          }
        },
      );
    }
    if (entry is CarbonMenuSelectableItem) {
      return _CarbonMenuSelectableItemWidget(
        item: entry,
        size: widget.size,
        onSelect: (val) => widget.onSelect?.call(val),
      );
    }
    if (entry is CarbonSubmenu) {
      return _CarbonSubmenuWidget(
        submenu: entry,
        size: widget.size,
        onChildSelect: (val) {
          widget.onSelect?.call(val);
          if (widget.closeOnSelect) {
            final nav = Navigator.maybeOf(context);
            if (nav != null && nav.canPop()) {
              nav.pop(val);
            }
          }
        },
      );
    }
    return const SizedBox.shrink();
  }
}

class _CarbonMenuItemWidget extends StatefulWidget {
  const _CarbonMenuItemWidget({
    required this.item,
    required this.size,
    required this.onSelect,
  });

  final CarbonMenuItem item;
  final CarbonMenuSize size;
  final ValueChanged<dynamic> onSelect;

  @override
  State<_CarbonMenuItemWidget> createState() => _CarbonMenuItemWidgetState();
}

class _CarbonMenuItemWidgetState extends State<_CarbonMenuItemWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    final isDanger = widget.item.kind == CarbonMenuItemKind.danger;
    final isDisabled = widget.item.disabled;

    final textColor = isDisabled
        ? tokens.colorTextDisabled
        : (isDanger ? tokens.colorTextDanger : tokens.colorText);
    final bgColor = (!isDisabled && _isHovered)
        ? (isDanger
              ? tokens.colorTextDanger.withValues(alpha: 0.12)
              : tokens.colorItemHoverBg)
        : ColorRawTokens.transparent;

    final height = CarbonMenuStyleModifier.getItemHeight(context, widget.size);
    final fontSize = CarbonMenuStyleModifier.getFontSize(widget.size);

    return MouseRegion(
      onEnter: (_) {
        if (!isDisabled) setState(() => _isHovered = true);
      },
      onExit: (_) {
        if (!isDisabled) setState(() => _isHovered = false);
      },
      cursor: isDisabled
          ? SystemMouseCursors.forbidden
          : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: isDisabled
            ? null
            : () {
                widget.item.onTap?.call();
                widget.onSelect(widget.item.value);
              },
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: height,
          color: bgColor,
          padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
          child: Row(
            children: [
              if (widget.item.icon != null) ...[
                IconTheme(
                  data: IconThemeData(size: tokens.sizeIcon, color: textColor),
                  child: widget.item.icon!,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  widget.item.label,
                  style: TextStyle(fontSize: fontSize, color: textColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.item.shortcut != null &&
                  widget.item.shortcut!.isNotEmpty) ...[
                const SizedBox(width: 12),
                Text(
                  widget.item.shortcut!,
                  style: TextStyle(
                    fontSize: fontSize - 2,
                    color: isDisabled
                        ? tokens.colorTextDisabled
                        : tokens.colorTextSecondary,
                  ),
                ),
              ],
              if (widget.item.hasExternalIcon) ...[
                const SizedBox(width: 12),
                Icon(
                  Icons.open_in_new,
                  size: tokens.sizeIcon,
                  color: textColor,
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CarbonMenuSelectableItemWidget extends StatefulWidget {
  const _CarbonMenuSelectableItemWidget({
    required this.item,
    required this.size,
    required this.onSelect,
  });

  final CarbonMenuSelectableItem item;
  final CarbonMenuSize size;
  final ValueChanged<dynamic> onSelect;

  @override
  State<_CarbonMenuSelectableItemWidget> createState() =>
      _CarbonMenuSelectableItemWidgetState();
}

class _CarbonMenuSelectableItemWidgetState
    extends State<_CarbonMenuSelectableItemWidget> {
  bool _isHovered = false;

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    final isDisabled = widget.item.disabled;
    final isSelected = widget.item.selected;
    final textColor = isDisabled ? tokens.colorTextDisabled : tokens.colorText;

    var bgColor = ColorRawTokens.transparent;
    if (!isDisabled) {
      if (_isHovered) {
        bgColor = tokens.colorItemHoverBg;
      } else if (isSelected) {
        bgColor = tokens.colorItemActiveBg.withValues(alpha: 0.4);
      }
    }

    final height = CarbonMenuStyleModifier.getItemHeight(context, widget.size);
    final fontSize = CarbonMenuStyleModifier.getFontSize(widget.size);

    return MouseRegion(
      onEnter: (_) {
        if (!isDisabled) setState(() => _isHovered = true);
      },
      onExit: (_) {
        if (!isDisabled) setState(() => _isHovered = false);
      },
      cursor: isDisabled
          ? SystemMouseCursors.forbidden
          : SystemMouseCursors.click,
      child: GestureDetector(
        onTap: isDisabled
            ? null
            : () {
                widget.item.onChanged?.call(!isSelected);
                widget.onSelect(widget.item.value);
              },
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: height,
          color: bgColor,
          padding: EdgeInsets.symmetric(horizontal: tokens.spacePaddingInline),
          child: Row(
            children: [
              SizedBox(
                width: tokens.sizeIcon,
                height: tokens.sizeIcon,
                child: isSelected
                    ? Icon(Icons.check, size: tokens.sizeIcon, color: textColor)
                    : null,
              ),
              const SizedBox(width: 8),
              if (widget.item.icon != null) ...[
                IconTheme(
                  data: IconThemeData(size: tokens.sizeIcon, color: textColor),
                  child: widget.item.icon!,
                ),
                const SizedBox(width: 8),
              ],
              Expanded(
                child: Text(
                  widget.item.label,
                  style: (isSelected
                          ? theme.typographyTokens.typeLabelModerateMedium(context)
                          : theme.typographyTokens.typeBodyDefaultMedium(context))
                      .copyWith(fontSize: fontSize, color: textColor),
                  overflow: TextOverflow.ellipsis,
                ),
              ),
              if (widget.item.shortcut != null &&
                  widget.item.shortcut!.isNotEmpty) ...[
                const SizedBox(width: 12),
                Text(
                  widget.item.shortcut!,
                  style: TextStyle(
                    fontSize: fontSize - 2,
                    color: isDisabled
                        ? tokens.colorTextDisabled
                        : tokens.colorTextSecondary,
                  ),
                ),
              ],
            ],
          ),
        ),
      ),
    );
  }
}

class _CarbonSubmenuWidget extends StatefulWidget {
  const _CarbonSubmenuWidget({
    required this.submenu,
    required this.size,
    required this.onChildSelect,
  });

  final CarbonSubmenu submenu;
  final CarbonMenuSize size;
  final ValueChanged<dynamic> onChildSelect;

  @override
  State<_CarbonSubmenuWidget> createState() => _CarbonSubmenuWidgetState();
}

class _CarbonSubmenuWidgetState extends State<_CarbonSubmenuWidget> {
  bool _isHovered = false;
  OverlayEntry? _overlayEntry;
  final LayerLink _layerLink = LayerLink();
  int _transitionVersion = 0;

  void _afterFrame(VoidCallback action) {
    if (!mounted) return;
    SchedulerBinding.instance.addPostFrameCallback((_) {
      if (mounted) action();
    });
    SchedulerBinding.instance.scheduleFrame();
  }

  void _setHovered(bool value) {
    if (_isHovered == value) return;
    _afterFrame(() {
      if (mounted && _isHovered != value) {
        setState(() => _isHovered = value);
      }
    });
  }

  void _showSubmenu() {
    if (_overlayEntry != null || widget.submenu.disabled || !mounted) return;
    final version = ++_transitionVersion;
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;

    _afterFrame(() {
      if (!mounted || version != _transitionVersion || _overlayEntry != null) {
        return;
      }
      final entry = OverlayEntry(
        builder: (ctx) {
          return Positioned(
            width: 200,
            child: CompositedTransformFollower(
              link: _layerLink,
              showWhenUnlinked: false,
              offset: const Offset(196, 0),
              child: Material(
                type: MaterialType.transparency,
                child: DefaultTextStyle(
                  style: TextStyle(
                    color: tokens.colorText,
                    fontSize: CarbonMenuStyleModifier.getFontSize(widget.size),
                  ),
                  child: MouseRegion(
                    onEnter: (_) {
                      _transitionVersion++;
                      _setHovered(true);
                    },
                    onExit: (_) => _scheduleHide(motion.durationFast02),
                    child: CarbonMenu(
                      items: widget.submenu.items,
                      size: widget.size,
                      onSelect: (val) {
                        _hideSubmenu();
                        widget.onChildSelect(val);
                      },
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
      _overlayEntry = entry;
      Overlay.of(context).insert(entry);
    });
  }

  void _hideSubmenu() {
    final version = ++_transitionVersion;
    _afterFrame(() {
      if (!mounted || version != _transitionVersion) return;
      final entry = _overlayEntry;
      _overlayEntry = null;
      if (entry != null && entry.mounted) {
        entry.remove();
      }
      if (_isHovered) {
        setState(() => _isHovered = false);
      }
    });
  }

  void _scheduleHide(Duration delay) {
    final version = ++_transitionVersion;
    Future.delayed(delay, () {
      if (!mounted || version != _transitionVersion) return;
      _hideSubmenu();
    });
  }

  @override
  void dispose() {
    _transitionVersion++;
    final entry = _overlayEntry;
    _overlayEntry = null;
    if (entry != null && entry.mounted) {
      entry.remove();
    }
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).menu;
    final isDisabled = widget.submenu.disabled;
    final textColor = isDisabled ? tokens.colorTextDisabled : tokens.colorText;
    final bgColor = (!isDisabled && _isHovered)
        ? tokens.colorItemHoverBg
        : ColorRawTokens.transparent;
    final height = CarbonMenuStyleModifier.getItemHeight(context, widget.size);
    final fontSize = CarbonMenuStyleModifier.getFontSize(widget.size);

    return CompositedTransformTarget(
      link: _layerLink,
      child: MouseRegion(
        onEnter: (_) {
          if (!isDisabled) {
            _setHovered(true);
            _showSubmenu();
          }
        },
        onExit: (_) {
          if (!isDisabled) {
            _setHovered(false);
            _scheduleHide(motion.durationFast02);
          }
        },
        cursor: isDisabled
            ? SystemMouseCursors.forbidden
            : SystemMouseCursors.click,
        child: GestureDetector(
          onTap: isDisabled ? null : _showSubmenu,
          behavior: HitTestBehavior.opaque,
          child: Container(
            height: height,
            color: bgColor,
            padding: EdgeInsets.symmetric(
              horizontal: tokens.spacePaddingInline,
            ),
            child: Row(
              children: [
                if (widget.submenu.icon != null) ...[
                  IconTheme(
                    data: IconThemeData(
                      size: tokens.sizeIcon,
                      color: textColor,
                    ),
                    child: widget.submenu.icon!,
                  ),
                  const SizedBox(width: 8),
                ],
                Expanded(
                  child: Text(
                    widget.submenu.label,
                    style: TextStyle(
                      fontSize: fontSize,
                      color: textColor,
                      decoration: TextDecoration.none,
                    ),
                    overflow: TextOverflow.ellipsis,
                  ),
                ),
                Icon(
                  Icons.chevron_right,
                  size: tokens.sizeIcon,
                  color: textColor,
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

/// Interactive wrapper anchoring a [CarbonMenu] to a trigger widget.
class CarbonMenuAnchor extends StatelessWidget {
  const CarbonMenuAnchor({
    super.key,
    required this.items,
    required this.builder,
    this.size = CarbonMenuSize.medium,
    this.minWidth = 160.0,
    this.maxWidth = 320.0,
    this.elevation = 4.0,
    this.closeOnSelect = true,
    this.searchable = false,
    this.onSelect,
  });

  final List<CarbonMenuEntry> items;
  final CarbonMenuSize size;
  final double minWidth;
  final double maxWidth;
  final double elevation;
  final bool closeOnSelect;
  final bool searchable;
  final ValueChanged<dynamic>? onSelect;
  final Widget Function(BuildContext context, VoidCallback openMenu) builder;

  void _open(BuildContext context) {
    final renderBox = context.findRenderObject() as RenderBox?;
    if (renderBox == null) return;
    final position = renderBox.localToGlobal(Offset(0, renderBox.size.height));
    CarbonMenu.showAtPosition(
      context: context,
      position: position,
      items: items,
      size: size,
      minWidth: minWidth,
      maxWidth: maxWidth,
      elevation: elevation,
      closeOnSelect: closeOnSelect,
      searchable: searchable,
      onSelect: onSelect,
    );
  }

  @override
  Widget build(BuildContext context) {
    return Builder(builder: (ctx) => builder(ctx, () => _open(ctx)));
  }
}

class _PopupCarbonMenuWrapper<T> extends PopupMenuEntry<T> {
  const _PopupCarbonMenuWrapper({required this.menu});

  final CarbonMenu menu;

  @override
  double get height => 10.0;

  @override
  bool represents(T? value) => false;

  @override
  State<_PopupCarbonMenuWrapper<T>> createState() =>
      _PopupCarbonMenuWrapperState<T>();
}

class _PopupCarbonMenuWrapperState<T>
    extends State<_PopupCarbonMenuWrapper<T>> {
  @override
  Widget build(BuildContext context) => widget.menu;
}

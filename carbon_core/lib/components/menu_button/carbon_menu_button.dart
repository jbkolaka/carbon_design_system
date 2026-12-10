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

/// {@category Menu button}
library;

import 'package:carbon_core/components/menu/carbon_menu.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/menu_button/internal/carbon_menu_button_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Visual hierarchy kind of [CarbonMenuButton].
enum CarbonMenuButtonKind { primary, secondary, tertiary, ghost }

/// Structural variant of [CarbonMenuButton].
enum CarbonMenuButtonVariant { standard, combo }

/// Carbon Menu Button supporting standard unified triggers and split combo buttons.
class CarbonMenuButton extends StatefulWidget {
  const CarbonMenuButton({
    super.key,
    required this.label,
    required this.items,
    this.kind = CarbonMenuButtonKind.primary,
    this.variant = CarbonMenuButtonVariant.standard,
    this.size = CarbonMenuSize.medium,
    this.disabled = false,
    this.icon,
    this.onPrimaryTap,
    this.onMenuOpen,
    this.onMenuClose,
    this.onSelect,
    this.menuWidth,
  });

  final String label;
  final List<CarbonMenuEntry> items;
  final CarbonMenuButtonKind kind;
  final CarbonMenuButtonVariant variant;
  final CarbonMenuSize size;
  final bool disabled;
  final Widget? icon;
  final VoidCallback? onPrimaryTap;
  final VoidCallback? onMenuOpen;
  final VoidCallback? onMenuClose;
  final ValueChanged<dynamic>? onSelect;
  final double? menuWidth;

  @override
  State<CarbonMenuButton> createState() => _CarbonMenuButtonState();
}

class _CarbonMenuButtonState extends State<CarbonMenuButton> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _isOpen = false;
  bool _isHovered = false;
  bool _isPrimaryHovered = false;

  void _toggleMenu() {
    if (widget.disabled) return;
    if (_isOpen) {
      _closeMenu();
    } else {
      _openMenu();
    }
  }

  void _openMenu() {
    if (_overlayEntry != null || widget.disabled) return;
    final renderBox = context.findRenderObject() as RenderBox?;
    final buttonWidth = renderBox?.size.width ?? 160.0;
    final buttonHeight = renderBox?.size.height ?? 40.0;
    final menuWidth = widget.menuWidth ?? buttonWidth;

    _overlayEntry = OverlayEntry(
      builder: (ctx) {
        return Stack(
          children: [
            Positioned.fill(
              child: GestureDetector(
                onTap: _closeMenu,
                behavior: HitTestBehavior.opaque,
                child: ColoredBox(color: ColorRawTokens.transparent),
              ),
            ),
            Positioned(
              width: menuWidth,
              child: CompositedTransformFollower(
                link: _layerLink,
                showWhenUnlinked: false,
                offset: Offset(0, buttonHeight),
                child: CarbonMenu(
                  items: widget.items,
                  size: widget.size,
                  elevation: 6.0,
                  minWidth: menuWidth,
                  onSelect: (val) {
                    _closeMenu();
                    widget.onSelect?.call(val);
                  },
                ),
              ),
            ),
          ],
        );
      },
    );

    Overlay.of(context).insert(_overlayEntry!);
    setState(() => _isOpen = true);
    widget.onMenuOpen?.call();
  }

  void _closeMenu() {
    _overlayEntry?.remove();
    _overlayEntry = null;
    if (mounted) {
      setState(() => _isOpen = false);
      widget.onMenuClose?.call();
    }
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final height = CarbonMenuButtonStyleModifier.getHeight(
      context,
      widget.size,
    );
    final border = CarbonMenuButtonStyleModifier.getBorder(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
    );

    return CompositedTransformTarget(
      link: _layerLink,
      child: widget.variant == CarbonMenuButtonVariant.combo
          ? _buildComboButton(context, height, border)
          : _buildStandardButton(context, height, border),
    );
  }

  Widget _buildStandardButton(
    BuildContext context,
    double height,
    Border? border,
  ) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    final bgColor = CarbonMenuButtonStyleModifier.getBackgroundColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
      isHovered: _isHovered,
      isOpen: _isOpen,
    );
    final contentColor = CarbonMenuButtonStyleModifier.getContentColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
      isOpen: _isOpen,
    );
    final fontSize = CarbonMenuButtonStyleModifier.getFontSize(widget.size);
    final padding = CarbonMenuButtonStyleModifier.getHorizontalPadding(
      context,
      widget.size,
    );

    return MouseRegion(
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
        onTap: _toggleMenu,
        behavior: HitTestBehavior.opaque,
        child: Container(
          height: height,
          padding: EdgeInsets.symmetric(horizontal: padding),
          decoration: BoxDecoration(color: bgColor, border: border),
          child: Row(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.center,
            children: [
              if (widget.icon != null) ...[
                IconTheme(
                  data: IconThemeData(size: 16.0, color: contentColor),
                  child: widget.icon!,
                ),
                SizedBox(width: space.fixedExtraSmall),
              ],
              Text(
                widget.label,
                style: TextStyle(fontSize: fontSize, color: contentColor),
              ),
              SizedBox(width: space.fixedMedium),
              Icon(
                _isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                size: 16.0,
                color: contentColor,
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _buildComboButton(
    BuildContext context,
    double height,
    Border? border,
  ) {
    final space = CarbonTheme.of(context).spaceScheme(context);
    final fontSize = CarbonMenuButtonStyleModifier.getFontSize(widget.size);
    final padding = CarbonMenuButtonStyleModifier.getHorizontalPadding(
      context,
      widget.size,
    );
    final primaryBgColor = CarbonMenuButtonStyleModifier.getBackgroundColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
      isHovered: _isPrimaryHovered,
      isOpen: false,
    );
    final primaryContentColor = CarbonMenuButtonStyleModifier.getContentColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
      isOpen: false,
    );
    final triggerBgColor = CarbonMenuButtonStyleModifier.getBackgroundColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
      isHovered: _isHovered,
      isOpen: _isOpen,
    );
    final triggerContentColor = CarbonMenuButtonStyleModifier.getContentColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
      isOpen: _isOpen,
    );
    final separatorColor = CarbonMenuButtonStyleModifier.getSeparatorColor(
      context,
      kind: widget.kind,
      disabled: widget.disabled,
    );

    return Container(
      height: height,
      decoration: BoxDecoration(border: border),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          MouseRegion(
            onEnter: (_) {
              if (!widget.disabled) setState(() => _isPrimaryHovered = true);
            },
            onExit: (_) {
              if (!widget.disabled) setState(() => _isPrimaryHovered = false);
            },
            cursor: widget.disabled
                ? SystemMouseCursors.forbidden
                : SystemMouseCursors.click,
            child: GestureDetector(
              onTap: widget.disabled ? null : widget.onPrimaryTap,
              behavior: HitTestBehavior.opaque,
              child: Container(
                color: primaryBgColor,
                padding: EdgeInsets.symmetric(horizontal: padding),
                alignment: Alignment.center,
                child: Row(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    if (widget.icon != null) ...[
                      IconTheme(
                        data: IconThemeData(
                          size: 16.0,
                          color: primaryContentColor,
                        ),
                        child: widget.icon!,
                      ),
                      SizedBox(width: space.fixedExtraSmall),
                    ],
                    Text(
                      widget.label,
                      style: TextStyle(
                        fontSize: fontSize,
                        color: primaryContentColor,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
          Container(width: 1.0, color: separatorColor),
          MouseRegion(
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
              onTap: _toggleMenu,
              behavior: HitTestBehavior.opaque,
              child: Container(
                width: height,
                color: triggerBgColor,
                alignment: Alignment.center,
                child: Icon(
                  _isOpen ? Icons.keyboard_arrow_up : Icons.keyboard_arrow_down,
                  size: 16.0,
                  color: triggerContentColor,
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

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

import 'package:carbon_core/components/overflow_menu/carbon_overflow_menu_item.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_core/components/overflow_menu/internal/carbon_overflow_menu_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

export 'package:carbon_core/components/overflow_menu/internal/carbon_overflow_menu_style_modifier.dart'
    show CarbonOverflowMenuController;

/// Direction in which the [CarbonOverflowMenu] opens.
enum CarbonOverflowMenuDirection { top, bottom }

/// Size variants for [CarbonOverflowMenu].
enum CarbonOverflowMenuSize { regular, small, medium }

/// Inherited configuration exposed to [CarbonOverflowMenuItem] children.
class CarbonOverflowMenuScope extends InheritedWidget {
  const CarbonOverflowMenuScope({
    super.key,
    required this.size,
    required super.child,
  });

  final CarbonOverflowMenuSize size;

  @override
  bool updateShouldNotify(covariant CarbonOverflowMenuScope oldWidget) =>
      oldWidget.size != size;
}

/// Overflow menu anchored to [child] that displays [items] in an overlay when
/// opened via [controller].
class CarbonOverflowMenu extends StatefulWidget {
  CarbonOverflowMenu({
    super.key,
    required this.controller,
    required this.items,
    required this.child,
    this.onOpen,
    this.onClose,
    this.barrierDismissible = true,
    this.menuOffset = Offset.zero,
    this.size = CarbonOverflowMenuSize.medium,
  }) : assert(items.isNotEmpty);

  final CarbonOverflowMenuController controller;
  final List<CarbonOverflowMenuItem> items;
  final Widget child;
  final VoidCallback? onOpen;
  final VoidCallback? onClose;
  final bool barrierDismissible;
  final Offset menuOffset;
  final CarbonOverflowMenuSize size;

  static CarbonOverflowMenuScope? scopeOf(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<CarbonOverflowMenuScope>();
  }

  @override
  State<CarbonOverflowMenu> createState() => _CarbonOverflowMenuState();
}

class _CarbonOverflowMenuState extends State<CarbonOverflowMenu>
    with TickerProviderStateMixin {
  final _menuKey = GlobalKey();

  late AnimationController _animationController;
  late Animation<double> _animation;
  CarbonOverflowMenuDirection _direction = CarbonOverflowMenuDirection.bottom;
  Offset _menuOffset = Offset.zero;
  OverlayEntry? _overlayEntry;

  Size get _menuItemDimension =>
      CarbonOverflowMenuStyleModifier.getMenuItemSize(widget.size);

  double get _menuWidth => _menuItemDimension.width;
  double get _menuHeight => _menuItemDimension.height * widget.items.length;

  @override
  void initState() {
    super.initState();
    _animationController = AnimationController(
      vsync: this,
      duration: CarbonOverflowMenuStyleModifier.animationDuration,
    );
    _animation = CurvedAnimation(
      parent: _animationController,
      curve: motion.motion(
        motion.EasingName.entrance,
        motion.EasingMode.expressive,
      ),
    );
    widget.controller.addListener(_onControllerChanged);
  }

  @override
  void didUpdateWidget(covariant CarbonOverflowMenu oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.controller != widget.controller) {
      oldWidget.controller.removeListener(_onControllerChanged);
      widget.controller.addListener(_onControllerChanged);
    }
  }

  @override
  void dispose() {
    widget.controller.removeListener(_onControllerChanged);
    _overlayEntry?.remove();
    _overlayEntry = null;
    _animationController.dispose();
    super.dispose();
  }

  void _onControllerChanged() {
    if (!mounted) return;
    if (widget.controller.isOpen) {
      _showOverlay();
    } else {
      _hideOverlay();
    }
  }

  void _showOverlay() {
    if (_overlayEntry != null || _menuKey.currentContext == null) return;
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    _menuOffset = _calculateMenuOffset();
    _overlayEntry = OverlayEntry(builder: (_) => _buildOverflowMenu());
    overlay.insert(_overlayEntry!);
    _animationController.forward();
    widget.onOpen?.call();
  }

  Future<void> _hideOverlay() async {
    if (_overlayEntry == null) return;
    await _animationController.reverse();
    _overlayEntry?.remove();
    _overlayEntry = null;
    widget.onClose?.call();
  }

  Offset _calculateMenuOffset() {
    final childContext = _menuKey.currentContext!;
    final renderBox = childContext.findRenderObject()! as RenderBox;
    final origin = renderBox.localToGlobal(Offset.zero);
    final childRect = origin & renderBox.size;
    final screenSize = MediaQuery.sizeOf(context);

    var dx = childRect.left;
    var dy = childRect.top;

    if (dx + _menuWidth > screenSize.width) {
      dx = dx + childRect.width - _menuWidth;
    }

    if ((dy + _menuHeight + childRect.height) > screenSize.height) {
      dy -= _menuHeight;
      _direction = CarbonOverflowMenuDirection.top;
    } else {
      dy += childRect.height;
      _direction = CarbonOverflowMenuDirection.bottom;
    }

    if (_direction == CarbonOverflowMenuDirection.bottom) {
      dx += widget.menuOffset.dx;
      dy += widget.menuOffset.dy;
    } else {
      dx -= widget.menuOffset.dx;
      dy -= widget.menuOffset.dy;
    }

    return Offset(dx, dy);
  }

  Widget _buildOverflowMenu() {
    final isBottom = _direction == CarbonOverflowMenuDirection.bottom;
    final theme = CarbonTheme.of(context);
    return CarbonOverflowMenuScope(
      size: widget.size,
      child: Stack(
        children: [
          if (widget.barrierDismissible)
            Positioned.fill(
              child: GestureDetector(
                behavior: HitTestBehavior.translucent,
                onVerticalDragStart: (_) => widget.controller.close(),
                onHorizontalDragStart: (_) => widget.controller.close(),
                onTap: widget.controller.close,
              ),
            ),
          Positioned(
            left: _menuOffset.dx,
            top: _menuOffset.dy,
            child: Material(
              color: ColorRawTokens.transparent,
              child: FadeTransition(
                opacity: _animation,
                child: ScaleTransition(
                  scale: Tween<double>(
                    begin: 0.96,
                    end: 1.0,
                  ).animate(_animation),
                  alignment: isBottom
                      ? Alignment.topLeft
                      : Alignment.bottomLeft,
                  child: Container(
                    width: _menuWidth,
                    height: _menuHeight,
                    decoration: BoxDecoration(
                      color: CarbonOverflowMenuStyleModifier.getMenuBackground(
                        context,
                      ),
                      boxShadow: [
                        BoxShadow(
                          offset: Offset(0, isBottom ? 6 : -6),
                          color: theme
                              .colorScheme(context)
                              .alwaysBlack
                              .withValues(alpha: 0.3),
                          blurRadius: 6,
                        ),
                      ],
                    ),
                    child: Column(
                      mainAxisSize: MainAxisSize.min,
                      children: widget.items,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return SizedBox(key: _menuKey, child: widget.child);
  }
}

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

/// {@category Popover}
library;

import 'package:carbon_core/components/popover/internal/carbon_popover_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter/rendering.dart';
import 'package:material_ui/material_ui.dart';

/// Placement positions for floating Carbon surfaces relative to their anchor.
enum CarbonPopoverAlignment {
  top,
  topStart,
  topEnd,
  bottom,
  bottomStart,
  bottomEnd,
  left,
  leftStart,
  leftEnd,
  right,
  rightStart,
  rightEnd,
}

/// Anchors a floating surface adjacent to a trigger widget with directional
/// alignment, caret indicators, high-contrast mode, and tap-outside closing.
class CarbonPopover extends StatefulWidget {
  const CarbonPopover({
    super.key,
    this.open = false,
    this.align = CarbonPopoverAlignment.bottom,
    this.caret = true,
    this.dropShadow = true,
    this.highContrast = false,
    this.autoAlign = true,
    this.closeOnTapOutside = true,
    this.hitTestable = true,
    this.offset = 4.0,
    this.onRequestClose,
    this.trigger,
    this.content,
    this.triggerBuilder,
  });

  final bool open;
  final CarbonPopoverAlignment align;
  final bool caret;
  final bool dropShadow;
  final bool highContrast;
  final bool autoAlign;
  final bool closeOnTapOutside;
  final bool hitTestable;
  final double offset;
  final VoidCallback? onRequestClose;
  final Widget? trigger;
  final Widget? content;
  final Widget Function(BuildContext context, VoidCallback toggle, bool isOpen)?
      triggerBuilder;

  @override
  State<CarbonPopover> createState() => _CarbonPopoverState();
}

class _CarbonPopoverState extends State<CarbonPopover> {
  final GlobalKey _triggerKey = GlobalKey();
  final GlobalKey _surfaceKey = GlobalKey();
  OverlayEntry? _overlayEntry;
  Offset _anchorPoint = Offset.zero;
  Offset _surfaceOffset = Offset.zero;
  bool _internalOpen = false;

  bool get _isOpen =>
      widget.triggerBuilder != null ? _internalOpen : widget.open;

  @override
  void initState() {
    super.initState();
    _internalOpen = widget.open;
    if (_isOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showOverlay());
    }
  }

  @override
  void didUpdateWidget(covariant CarbonPopover oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.open != oldWidget.open) {
      _internalOpen = widget.open;
      WidgetsBinding.instance.addPostFrameCallback((_) {
        if (!mounted) return;
        if (widget.open) {
          _showOverlay();
        } else {
          _hideOverlay();
        }
      });
    }
  }

  @override
  void dispose() {
    _hideOverlay();
    super.dispose();
  }

  void _toggle() {
    setState(() {
      _internalOpen = !_internalOpen;
    });
    if (_internalOpen) {
      _showOverlay();
    } else {
      _hideOverlay();
      widget.onRequestClose?.call();
    }
  }

  void _handleTapOutside() {
    if (widget.triggerBuilder != null) {
      setState(() {
        _internalOpen = false;
      });
    }
    _hideOverlay();
    widget.onRequestClose?.call();
  }

  void _handleOutsidePointerDown(PointerDownEvent event) {
    final surfaceContext = _surfaceKey.currentContext;
    if (surfaceContext != null) {
      final surface = surfaceContext.findRenderObject() as RenderBox?;
      if (surface != null &&
          surface.hitTest(
            BoxHitTestResult(),
            position: surface.globalToLocal(event.position),
          )) {
        return;
      }
    }
    _handleTapOutside();
  }

  void _showOverlay() {
    if (_overlayEntry != null || !mounted) return;
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    final tokens = CarbonTheme.of(context).componentsTokens(context).popover;
    final trigger = _triggerKey.currentContext?.findRenderObject();
    final triggerBox = trigger is RenderBox && trigger.hasSize ? trigger : null;
    final position = triggerBox?.localToGlobal(Offset.zero) ?? Offset.zero;
    final size = triggerBox?.size ?? Size.zero;

    _anchorPoint =
        _triggerAnchorPoint(widget.align, position, size) +
        CarbonPopoverStyleModifier.alignmentOffset(
          widget.align,
          widget.offset,
          caretHeight: tokens.sizeCaretHeight,
          hasCaret: widget.caret,
        );
    _surfaceOffset = _anchorPoint;

    _overlayEntry = OverlayEntry(builder: _buildOverlayContent);
    overlay.insert(_overlayEntry!);
    WidgetsBinding.instance.addPostFrameCallback((_) => _alignSurface());
  }

  void _alignSurface() {
    if (!mounted || _overlayEntry == null) return;
    final surface = _surfaceKey.currentContext?.findRenderObject();
    if (surface is! RenderBox || !surface.hasSize) return;

    final alignment = CarbonPopoverStyleModifier.followerAnchor(widget.align);
    var left = _anchorPoint.dx - (alignment.x + 1) * surface.size.width / 2;
    var top = _anchorPoint.dy - (alignment.y + 1) * surface.size.height / 2;

    if (widget.autoAlign) {
      final screen = MediaQuery.maybeSizeOf(context);
      if (screen != null) {
        final maxLeft = screen.width - surface.size.width - 8;
        final maxTop = screen.height - surface.size.height - 8;
        left = left.clamp(8.0, maxLeft < 8 ? 8.0 : maxLeft);
        top = top.clamp(8.0, maxTop < 8 ? 8.0 : maxTop);
      }
    }

    final next = Offset(left, top);
    if (next != _surfaceOffset) {
      _surfaceOffset = next;
      _overlayEntry?.markNeedsBuild();
    }
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
  }

  Offset _triggerAnchorPoint(
    CarbonPopoverAlignment align,
    Offset position,
    Size size,
  ) {
    return switch (align) {
      CarbonPopoverAlignment.top => Offset(
        position.dx + size.width / 2,
        position.dy,
      ),
      CarbonPopoverAlignment.topStart => position,
      CarbonPopoverAlignment.topEnd => Offset(
        position.dx + size.width,
        position.dy,
      ),
      CarbonPopoverAlignment.bottom => Offset(
        position.dx + size.width / 2,
        position.dy + size.height,
      ),
      CarbonPopoverAlignment.bottomStart => Offset(
        position.dx,
        position.dy + size.height,
      ),
      CarbonPopoverAlignment.bottomEnd => Offset(
        position.dx + size.width,
        position.dy + size.height,
      ),
      CarbonPopoverAlignment.left => Offset(
        position.dx,
        position.dy + size.height / 2,
      ),
      CarbonPopoverAlignment.leftStart => position,
      CarbonPopoverAlignment.leftEnd => Offset(
        position.dx,
        position.dy + size.height,
      ),
      CarbonPopoverAlignment.right => Offset(
        position.dx + size.width,
        position.dy + size.height / 2,
      ),
      CarbonPopoverAlignment.rightStart => Offset(
        position.dx + size.width,
        position.dy,
      ),
      CarbonPopoverAlignment.rightEnd => Offset(
        position.dx + size.width,
        position.dy + size.height,
      ),
    };
  }

  Widget _buildOverlayContent(BuildContext overlayContext) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).popover;
    final bgColor = CarbonPopoverStyleModifier.getBackgroundColor(
      context,
      highContrast: widget.highContrast,
    );
    final borderColor = CarbonPopoverStyleModifier.getBorderColor(
      context,
      highContrast: widget.highContrast,
    );
    final textColor = CarbonPopoverStyleModifier.getTextColor(
      context,
      highContrast: widget.highContrast,
    );

    final container = Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(tokens.borderRadius),
        border: Border.all(color: borderColor),
        boxShadow: widget.dropShadow
            ? CarbonPopoverStyleModifier.getDropShadow(context)
            : null,
      ),
      child: Padding(
        padding: EdgeInsets.all(tokens.spacePadding),
        child: widget.content ?? const SizedBox.shrink(),
      ),
    );

    final surfaceWidget = widget.caret
        ? CustomPaint(
            painter: CarbonPopoverCaretPainter(
              align: widget.align,
              backgroundColor: bgColor,
              borderColor: borderColor,
              caretWidth: tokens.sizeCaretWidth,
              caretHeight: tokens.sizeCaretHeight,
            ),
            child: container,
          )
        : container;

    return Stack(
      children: [
        if (widget.closeOnTapOutside)
          Positioned.fill(
            child: Listener(
              behavior: HitTestBehavior.translucent,
              onPointerDown: _handleOutsidePointerDown,
            ),
          ),
        Positioned(
          left: _surfaceOffset.dx,
          top: _surfaceOffset.dy,
          child: IgnorePointer(
            ignoring: !widget.hitTestable,
            child: ConstrainedBox(
              key: _surfaceKey,
              constraints: const BoxConstraints(maxWidth: 288),
              child: DefaultTextStyle(
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(color: textColor),
                child: Material(
                  type: MaterialType.transparency,
                  child: surfaceWidget,
                ),
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final triggerWidget = widget.triggerBuilder != null
        ? widget.triggerBuilder!(context, _toggle, _isOpen)
        : (widget.trigger ?? const SizedBox.shrink());
    return KeyedSubtree(key: _triggerKey, child: triggerWidget);
  }
}

/// Standard content container wrapper for [CarbonPopover] bodies.
class CarbonPopoverContent extends StatelessWidget {
  const CarbonPopoverContent({
    super.key,
    required this.child,
    this.padding,
  });

  final Widget child;
  final EdgeInsetsGeometry? padding;

  @override
  Widget build(BuildContext context) {
    final tokens = CarbonTheme.of(context).componentsTokens(context).popover;
    return Padding(
      padding: padding ?? EdgeInsets.all(tokens.spacePadding),
      child: child,
    );
  }
}

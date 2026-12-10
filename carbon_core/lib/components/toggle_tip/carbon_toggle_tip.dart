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

/// {@category Toggle tip}
library;

import 'package:carbon_core/components/popover/carbon_popover.dart';
import 'package:carbon_core/components/popover/internal/carbon_popover_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:material_ui/material_ui.dart';

/// Carbon ToggleTip providing additional contextual information on tap,
/// supporting rich interactive content and action controls.
class CarbonToggleTip extends StatefulWidget {
  const CarbonToggleTip({
    super.key,
    this.align = CarbonPopoverAlignment.bottom,
    this.defaultOpen = false,
    this.open,
    this.onOpenChange,
    this.label,
    this.buttonLabel = 'Show information',
    this.bodyText,
    this.trigger,
    this.content,
    this.actions,
    this.closeOnTapOutside = true,
    this.enabled = true,
  });

  final CarbonPopoverAlignment align;
  final bool defaultOpen;
  final bool? open;
  final ValueChanged<bool>? onOpenChange;
  final String? label;
  final String buttonLabel;
  final String? bodyText;
  final Widget? trigger;
  final Widget? content;
  final Widget? actions;
  final bool closeOnTapOutside;
  final bool enabled;

  @override
  State<CarbonToggleTip> createState() => _CarbonToggleTipState();
}

class _CarbonToggleTipState extends State<CarbonToggleTip> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  bool _internalOpen = false;

  bool get _isOpen => widget.open ?? _internalOpen;

  @override
  void initState() {
    super.initState();
    _internalOpen = widget.defaultOpen;
    if (_isOpen) {
      WidgetsBinding.instance.addPostFrameCallback((_) => _showOverlay());
    }
  }

  @override
  void didUpdateWidget(covariant CarbonToggleTip oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.open != null && widget.open != oldWidget.open) {
      if (widget.open!) {
        _showOverlay();
      } else {
        _hideOverlay();
      }
    }
  }

  @override
  void dispose() {
    _hideOverlay();
    super.dispose();
  }

  void _toggle() {
    final nextState = !_isOpen;
    if (widget.open == null) {
      setState(() => _internalOpen = nextState);
      if (nextState) {
        _showOverlay();
      } else {
        _hideOverlay();
      }
    }
    widget.onOpenChange?.call(nextState);
  }

  void _handleTapOutside() {
    if (widget.open == null) {
      setState(() => _internalOpen = false);
      _hideOverlay();
    }
    widget.onOpenChange?.call(false);
  }

  void _showOverlay() {
    if (_overlayEntry != null || !mounted) return;
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;
    _overlayEntry = OverlayEntry(builder: _buildOverlayContent);
    overlay.insert(_overlayEntry!);
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
  }

  Widget _buildOverlayContent(BuildContext overlayContext) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).popover;
    final bgColor = tokens.colorBgHighContrast;
    final borderColor = tokens.colorBgHighContrast;
    final textColor = tokens.colorTextHighContrast;

    final body =
        widget.content ??
        Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            if (widget.bodyText != null)
              Text(
                widget.bodyText!,
                style: theme.typographyTokens
                    .typeBodyDefaultMedium(context)
                    .copyWith(color: textColor),
              ),
            if (widget.actions != null) ...[
              SizedBox(height: tokens.spacePadding),
              widget.actions!,
            ],
          ],
        );

    final container = Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(tokens.borderRadius),
        border: Border.all(color: borderColor),
        boxShadow: CarbonPopoverStyleModifier.getDropShadow(context),
      ),
      padding: EdgeInsets.all(tokens.spacePadding),
      child: body,
    );

    return Stack(
      children: [
        if (widget.closeOnTapOutside)
          Positioned.fill(
            child: GestureDetector(
              behavior: HitTestBehavior.translucent,
              onTap: _handleTapOutside,
            ),
          ),
        CompositedTransformFollower(
          link: _layerLink,
          showWhenUnlinked: false,
          targetAnchor: CarbonPopoverStyleModifier.targetAnchor(widget.align),
          followerAnchor: CarbonPopoverStyleModifier.followerAnchor(
            widget.align,
          ),
          offset: CarbonPopoverStyleModifier.alignmentOffset(
            widget.align,
            tokens.spaceOffset,
            caretHeight: tokens.sizeCaretHeight,
            hasCaret: true,
          ),
          child: ConstrainedBox(
            constraints: const BoxConstraints(maxWidth: 288),
            child: Material(
              type: MaterialType.transparency,
              child: CustomPaint(
                painter: CarbonPopoverCaretPainter(
                  align: widget.align,
                  backgroundColor: bgColor,
                  borderColor: borderColor,
                  caretWidth: tokens.sizeCaretWidth,
                  caretHeight: tokens.sizeCaretHeight,
                ),
                child: container,
              ),
            ),
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final colors = theme.colorScheme(context);
    final tokens = theme.componentsTokens(context).popover;

    final iconColor = !widget.enabled
        ? colors.textDisabled
        : (_isOpen ? colors.interactive : tokens.colorIcon);

    final Widget buttonWidget = widget.trigger != null
        ? GestureDetector(
            onTap: widget.enabled ? _toggle : null,
            child: widget.trigger!,
          )
        : IconButton(
            padding: EdgeInsets.zero,
            constraints: const BoxConstraints.tightFor(width: 20, height: 20),
            icon: SvgPicture.asset(
              'assets/icons/16/information.svg',
              package: 'carbon_core',
              width: 16,
              height: 16,
              colorFilter: ColorFilter.mode(iconColor, BlendMode.srcIn),
            ),
            tooltip: widget.buttonLabel,
            onPressed: widget.enabled ? _toggle : null,
          );

    final anchor = CompositedTransformTarget(
      link: _layerLink,
      child: buttonWidget,
    );

    if (widget.label != null && widget.label!.isNotEmpty) {
      return Row(
        mainAxisSize: MainAxisSize.min,
        crossAxisAlignment: CrossAxisAlignment.center,
        children: [
          Text(
            widget.label!,
            style: theme.typographyTokens
                .typeLabelDefaultMedium(context)
                .copyWith(
                  color: widget.enabled
                      ? colors.textSecondary
                      : colors.textDisabled,
                ),
          ),
          const SizedBox(width: 6),
          anchor,
        ],
      );
    }

    return anchor;
  }
}

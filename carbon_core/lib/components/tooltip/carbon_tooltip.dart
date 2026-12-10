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

/// {@category Tooltip}
library;

import 'dart:async';

import 'package:carbon_core/components/popover/carbon_popover.dart';
import 'package:carbon_core/components/popover/internal/carbon_popover_style_modifier.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:material_ui/material_ui.dart';

/// Displays brief, contextual helper text when hovering or focusing on [child].
class CarbonTooltip extends StatefulWidget {
  const CarbonTooltip({
    super.key,
    required this.label,
    this.align = CarbonPopoverAlignment.bottom,
    this.enterDelay = motion.durationFast02,
    this.leaveDelay = motion.durationModerate02,
    this.autoAlign = true,
    this.closeOnActivation = true,
    this.highContrast = true,
    this.caret = true,
    this.offset,
    this.enabled = true,
    required this.child,
  });

  final String label;
  final CarbonPopoverAlignment align;
  final Duration enterDelay;
  final Duration leaveDelay;
  final bool autoAlign;
  final bool closeOnActivation;
  final bool highContrast;
  final bool caret;
  final double? offset;
  final bool enabled;
  final Widget child;

  @override
  State<CarbonTooltip> createState() => _CarbonTooltipState();
}

class _CarbonTooltipState extends State<CarbonTooltip> {
  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;
  Timer? _showTimer;
  Timer? _hideTimer;
  bool _isVisible = false;

  @override
  void dispose() {
    _showTimer?.cancel();
    _hideTimer?.cancel();
    _hideOverlay();
    super.dispose();
  }

  void _scheduleShow() {
    _hideTimer?.cancel();
    if (_isVisible) return;
    _showTimer?.cancel();
    _showTimer = Timer(widget.enterDelay, () {
      if (mounted) _showOverlay();
    });
  }

  void _scheduleHide() {
    _showTimer?.cancel();
    if (!_isVisible) return;
    _hideTimer?.cancel();
    _hideTimer = Timer(widget.leaveDelay, () {
      if (mounted) _hideOverlay();
    });
  }

  void _showOverlay() {
    if (_overlayEntry != null || !mounted) return;
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;
    _overlayEntry = OverlayEntry(builder: _buildOverlayContent);
    overlay.insert(_overlayEntry!);
    _isVisible = true;
  }

  void _hideOverlay() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
    _isVisible = false;
  }

  Widget _buildOverlayContent(BuildContext overlayContext) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).popover;
    final space = theme.spaceScheme(context);
    final bgColor = CarbonPopoverStyleModifier.getBackgroundColor(
      context,
      highContrast: widget.highContrast,
    );
    final textColor = CarbonPopoverStyleModifier.getTextColor(
      context,
      highContrast: widget.highContrast,
    );
    final borderColor = CarbonPopoverStyleModifier.getBorderColor(
      context,
      highContrast: widget.highContrast,
    );

    final container = Container(
      decoration: BoxDecoration(
        color: bgColor,
        borderRadius: BorderRadius.circular(tokens.borderRadius),
        border: Border.all(color: borderColor),
        boxShadow: CarbonPopoverStyleModifier.getDropShadow(context),
      ),
      padding: EdgeInsets.all(tokens.spacePadding),
      child: Text(
        widget.label,
        style: theme.typographyTokens
            .typeLabelDefaultSmall(context)
            .copyWith(color: textColor),
      ),
    );

    final surface = widget.caret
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

    return Positioned(
      left: 0,
      top: 0,
      child: CompositedTransformFollower(
        link: _layerLink,
        showWhenUnlinked: false,
        targetAnchor: CarbonPopoverStyleModifier.targetAnchor(widget.align),
        followerAnchor: CarbonPopoverStyleModifier.followerAnchor(widget.align),
        offset: CarbonPopoverStyleModifier.alignmentOffset(
          widget.align,
          widget.offset ?? tokens.spaceOffset,
          caretHeight: tokens.sizeCaretHeight,
          hasCaret: widget.caret,
        ),
        child: ConstrainedBox(
          constraints: const BoxConstraints(maxWidth: 288),
          child: Material(type: MaterialType.transparency, child: surface),
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    if (!widget.enabled || widget.label.isEmpty) {
      return widget.child;
    }

    return CompositedTransformTarget(
      link: _layerLink,
      child: MouseRegion(
        onEnter: (_) => _scheduleShow(),
        onExit: (_) => _scheduleHide(),
        child: Focus(
          onFocusChange: (hasFocus) {
            if (hasFocus) {
              _scheduleShow();
            } else {
              _scheduleHide();
            }
          },
          child: GestureDetector(
            onTap: widget.closeOnActivation
                ? () {
                    _showTimer?.cancel();
                    _hideOverlay();
                  }
                : null,
            behavior: HitTestBehavior.translucent,
            child: widget.child,
          ),
        ),
      ),
    );
  }
}

/// Underlines a definition term, revealing [definition] on hover or focus.
class CarbonDefinitionTooltip extends StatelessWidget {
  const CarbonDefinitionTooltip({
    super.key,
    required this.definition,
    required this.term,
    this.align = CarbonPopoverAlignment.bottom,
    this.openOnHover = true,
  });

  final String definition;
  final Widget term;
  final CarbonPopoverAlignment align;
  final bool openOnHover;

  @override
  Widget build(BuildContext context) {
    final borderColor = CarbonTheme.of(context)
        .colorScheme(context)
        .borderStrong01;
    return CarbonTooltip(
      label: definition,
      align: align,
      enabled: openOnHover,
      child: DecoratedBox(
        decoration: BoxDecoration(
          border: Border(bottom: BorderSide(color: borderColor)),
        ),
        child: term,
      ),
    );
  }
}

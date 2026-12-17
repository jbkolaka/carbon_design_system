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

/// {@category Select}
library;

import 'package:carbon_core/components/select/internal/carbon_select_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Density and height variants for [CarbonSelect].
enum CarbonSelectSize { small, medium, large }

/// An individual selectable option within [CarbonSelect].
class CarbonSelectItem<T> {
  const CarbonSelectItem({
    required this.value,
    required this.label,
    this.disabled = false,
  });

  final T value;
  final String label;
  final bool disabled;
}

/// Logical grouping of [CarbonSelectItem] choices under a category header.
class CarbonSelectItemGroup<T> {
  const CarbonSelectItemGroup({
    required this.label,
    required this.items,
    this.disabled = false,
  });

  final String label;
  final List<CarbonSelectItem<T>> items;
  final bool disabled;
}

/// Styled select field supporting helper text, error/warning validation,
/// inline layout, read-only, and disabled states.
class CarbonSelect<T> extends StatefulWidget {
  const CarbonSelect({
    super.key,
    required this.items,
    this.value,
    this.onChanged,
    this.label,
    this.helperText,
    this.invalidText,
    this.warnText,
    this.placeholder = 'Choose an option',
    this.size = CarbonSelectSize.medium,
    this.inline = false,
    this.hideLabel = false,
    this.invalid = false,
    this.warn = false,
    this.enabled = true,
    this.readOnly = false,
  });

  final List<CarbonSelectItem<T>> items;
  final T? value;
  final ValueChanged<T?>? onChanged;
  final String? label;
  final String? helperText;
  final String? invalidText;
  final String? warnText;
  final String placeholder;
  final CarbonSelectSize size;
  final bool inline;
  final bool hideLabel;
  final bool invalid;
  final bool warn;
  final bool enabled;
  final bool readOnly;

  @override
  State<CarbonSelect<T>> createState() => _CarbonSelectState<T>();
}

class _CarbonSelectState<T> extends State<CarbonSelect<T>> {
  bool _isOpen = false;
  bool _isHovered = false;
  bool _isFocused = false;
  T? _selectedValue;

  final LayerLink _layerLink = LayerLink();
  OverlayEntry? _overlayEntry;

  @override
  void initState() {
    super.initState();
    _selectedValue = widget.value;
  }

  @override
  void didUpdateWidget(covariant CarbonSelect<T> oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.value != oldWidget.value) {
      _selectedValue = widget.value;
    }
  }

  @override
  void dispose() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
    super.dispose();
  }

  String get _displayText {
    if (_selectedValue == null) return widget.placeholder;
    final match = widget.items
        .where((e) => e.value == _selectedValue)
        .firstOrNull;
    return match?.label ?? widget.placeholder;
  }

  bool get _isEnabled => widget.enabled && !widget.readOnly;

  void _toggleMenu() {
    if (_isOpen) {
      _closeMenu();
    } else {
      _openMenu();
    }
  }

  void _openMenu() {
    if (_overlayEntry != null) return;
    final overlay = Overlay.maybeOf(context);
    if (overlay == null) return;

    _overlayEntry = OverlayEntry(builder: _buildMenu);
    overlay.insert(_overlayEntry!);
    setState(() => _isOpen = true);
  }

  void _closeMenu() {
    _overlayEntry?.remove();
    _overlayEntry?.dispose();
    _overlayEntry = null;
    if (mounted) setState(() => _isOpen = false);
  }

  void _select(T? value) {
    _closeMenu();
    if (widget.value == null) {
      setState(() => _selectedValue = value);
    }
    widget.onChanged?.call(value);
  }

  Widget _buildMenu(BuildContext overlayContext) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).select;
    final colors = theme.colorScheme(context);
    final fieldH = CarbonSelectStyleModifier.getFieldHeight(
      context,
      widget.size,
    );
    final fontSize = CarbonSelectStyleModifier.getFontSize(widget.size);

    return Stack(
      children: [
        Positioned.fill(
          child: GestureDetector(
            behavior: HitTestBehavior.translucent,
            onTap: _closeMenu,
          ),
        ),
        CompositedTransformFollower(
          link: _layerLink,
          targetAnchor: Alignment.bottomLeft,
          followerAnchor: Alignment.topLeft,
          offset: const Offset(0, 2),
          showWhenUnlinked: false,
          child: Material(
            type: MaterialType.transparency,
            child: Container(
              constraints: const BoxConstraints(maxHeight: 240),
              decoration: BoxDecoration(
                color: colors.layer01,
                border: Border.all(color: colors.borderSubtle01),
                boxShadow: [
                  BoxShadow(
                    color: colors.alwaysBlack.withValues(alpha: 0.12),
                    offset: const Offset(0, 4),
                    blurRadius: 8.0,
                  ),
                ],
              ),
              child: ListView.builder(
                shrinkWrap: true,
                padding: EdgeInsets.zero,
                itemCount: widget.items.length,
                itemBuilder: (ctx, i) {
                  final item = widget.items[i];
                  final isSelected = item.value == _selectedValue;
                  final isDisabled = item.disabled;

                  return Material(
                    type: MaterialType.transparency,
                    child: InkWell(
                      onTap: isDisabled ? null : () => _select(item.value),
                      hoverColor: tokens.colorBgHover,
                      child: Container(
                        height: fieldH,
                        padding: EdgeInsets.symmetric(
                          horizontal: tokens.spacePaddingInline,
                        ),
                        decoration: isSelected
                            ? BoxDecoration(
                                color: colors.actionSelected,
                                border: Border(
                                  left: BorderSide(
                                    color: colors.borderInteractive,
                                    width: 2.0,
                                  ),
                                ),
                              )
                            : null,
                        alignment: Alignment.centerLeft,
                        child: Text(
                          item.label,
                          style: TextStyle(
                            fontSize: fontSize,
                            color: isDisabled
                                ? tokens.colorTextDisabled
                                : tokens.colorText,
                          ),
                          maxLines: 1,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),
                  );
                },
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
    final tokens = theme.componentsTokens(context).select;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final isEnabled = _isEnabled;
    final isVisualDisabled = !widget.enabled;

    final fieldH = CarbonSelectStyleModifier.getFieldHeight(
      context,
      widget.size,
    );
    final fontSize = CarbonSelectStyleModifier.getFontSize(widget.size);
    final hasValue = _selectedValue != null;

    final field = CompositedTransformTarget(
      link: _layerLink,
      child: MouseRegion(
        onEnter: isEnabled ? (_) => setState(() => _isHovered = true) : null,
        onExit: isEnabled ? (_) => setState(() => _isHovered = false) : null,
        cursor: isEnabled ? SystemMouseCursors.click : SystemMouseCursors.basic,
        child: Focus(
          onFocusChange: (v) => setState(() => _isFocused = v),
          child: GestureDetector(
            onTap: isEnabled ? _toggleMenu : null,
            behavior: HitTestBehavior.opaque,
            child: AnimatedContainer(
              duration:
                  (MediaQuery.disableAnimationsOf(context) ||
                      View.of(context)
                          .platformDispatcher
                          .accessibilityFeatures
                          .reduceMotion)
                  ? Duration.zero
                  : motion.durationFast01,
              curve: motion.motion(
                motion.EasingName.standard,
                motion.EasingMode.productive,
              ),
              height: fieldH,
              decoration: BoxDecoration(
                color: isVisualDisabled
                    ? tokens.colorBg.withValues(alpha: 0.5)
                    : (_isHovered ? tokens.colorBgHover : tokens.colorBg),
                border: CarbonSelectStyleModifier.getFieldBorder(
                  context,
                  disabled: isVisualDisabled,
                  isFocused: _isFocused,
                  isOpen: _isOpen,
                  isInvalid: widget.invalid,
                  isWarn: widget.warn,
                ),
              ),
              child: Padding(
                padding: EdgeInsets.symmetric(
                  horizontal: tokens.spacePaddingInline,
                ),
                child: Row(
                  crossAxisAlignment: CrossAxisAlignment.center,
                  children: [
                    Expanded(
                      child: Text(
                        _displayText,
                        style: TextStyle(
                          fontSize: fontSize,
                          color: isVisualDisabled
                              ? tokens.colorTextDisabled
                              : (hasValue
                                    ? tokens.colorText
                                    : tokens.colorTextPlaceholder),
                        ),
                        maxLines: 1,
                        overflow: TextOverflow.ellipsis,
                      ),
                    ),
                    AnimatedRotation(
                      turns: _isOpen ? 0.5 : 0.0,
                      duration: motion.durationModerate01,
                      child: Icon(
                        Icons.keyboard_arrow_down,
                        size: 16,
                        color: isVisualDisabled
                            ? tokens.colorTextDisabled
                            : tokens.colorIcon,
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ),
        ),
      ),
    );

    final statusMessage = widget.invalid
        ? widget.invalidText
        : (widget.warn ? widget.warnText : widget.helperText);
    final msgColor = widget.invalid
        ? colors.supportError
        : (widget.warn ? colors.supportWarning : colors.textHelper);

    Widget labelWidget = const SizedBox.shrink();
    if (!widget.hideLabel && widget.label != null && widget.label!.isNotEmpty) {
      labelWidget = Text(
        widget.label!,
        style: theme.typographyTokens
            .typeLabelDefaultSmall(context)
            .copyWith(
              color: isVisualDisabled
                  ? tokens.colorTextDisabled
                  : colors.textSecondary,
            ),
      );
    }

    Widget messageWidget = const SizedBox.shrink();
    if (statusMessage != null && statusMessage.isNotEmpty) {
      messageWidget = Padding(
        padding: EdgeInsets.only(top: space.fixedTwoExtraSmall),
        child: Text(
          statusMessage,
          style: theme.typographyTokens
              .typeLabelDefaultSmall(context)
              .copyWith(
                color: isVisualDisabled ? tokens.colorTextDisabled : msgColor,
              ),
        ),
      );
    }

    if (widget.inline) {
      return Semantics(
        label: widget.label,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (!widget.hideLabel &&
                widget.label != null &&
                widget.label!.isNotEmpty) ...[
              labelWidget,
              SizedBox(width: space.fixedSmall),
            ],
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                mainAxisSize: MainAxisSize.min,
                children: [field, messageWidget],
              ),
            ),
          ],
        ),
      );
    }

    return Semantics(
      label: widget.label,
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          if (!widget.hideLabel &&
              widget.label != null &&
              widget.label!.isNotEmpty) ...[
            labelWidget,
            SizedBox(height: space.fixedExtraSmall),
          ],
          field,
          messageWidget,
        ],
      ),
    );
  }
}

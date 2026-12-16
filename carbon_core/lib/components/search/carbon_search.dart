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

/// {@category Search}
library;

import 'package:carbon_core/components/search/internal/carbon_search_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Height variants for [CarbonSearch].
enum CarbonSearchSize { small, medium, large }

/// Single-line search input with leading search icon, dynamic clear button,
/// and optional expandable mode.
class CarbonSearch extends StatefulWidget {
  const CarbonSearch({
    super.key,
    this.label,
    this.placeholder = 'Search',
    this.size = CarbonSearchSize.medium,
    this.enabled = true,
    this.readOnly = false,
    this.autoFocus = false,
    this.value,
    this.controller,
    this.focusNode,
    this.closeButtonLabelText = 'Clear search input',
    this.isExpandable = false,
    this.expanded,
    this.defaultExpanded = false,
    this.defaultWidth,
    this.minWidth,
    this.onExpand,
    this.onChange,
    this.onSubmit,
    this.onClear,
  });

  final String? label;
  final String placeholder;
  final CarbonSearchSize size;
  final bool enabled;
  final bool readOnly;
  final bool autoFocus;
  final String? value;
  final TextEditingController? controller;
  final FocusNode? focusNode;
  final String closeButtonLabelText;
  final bool isExpandable;
  final bool? expanded;
  final bool defaultExpanded;
  final double? defaultWidth;
  final double? minWidth;
  final ValueChanged<bool>? onExpand;
  final ValueChanged<String>? onChange;
  final ValueChanged<String>? onSubmit;
  final VoidCallback? onClear;

  @override
  State<CarbonSearch> createState() => _CarbonSearchState();
}

class _CarbonSearchState extends State<CarbonSearch> {
  late TextEditingController _controller;
  late FocusNode _focusNode;
  bool _ownsController = false;
  bool _ownsFocusNode = false;

  bool _isFocused = false;
  bool _isHovered = false;
  bool _isClearHovered = false;
  bool _isExpanded = false;

  @override
  void initState() {
    super.initState();
    if (widget.controller != null) {
      _controller = widget.controller!;
    } else {
      _controller = TextEditingController(text: widget.value ?? '');
      _ownsController = true;
    }

    if (widget.focusNode != null) {
      _focusNode = widget.focusNode!;
    } else {
      _focusNode = FocusNode();
      _ownsFocusNode = true;
    }

    _isExpanded = widget.expanded ?? widget.defaultExpanded;
    _controller.addListener(_handleTextChange);
    _focusNode.addListener(_handleFocusChange);
  }

  @override
  void didUpdateWidget(covariant CarbonSearch oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (widget.controller != null && widget.controller != _controller) {
      if (_ownsController) {
        _controller.removeListener(_handleTextChange);
        _controller.dispose();
        _ownsController = false;
      }
      _controller = widget.controller!;
      _controller.addListener(_handleTextChange);
    } else if (widget.value != null && widget.value != _controller.text) {
      _controller.text = widget.value!;
    }
    if (widget.expanded != null) {
      _isExpanded = widget.expanded!;
    }
  }

  @override
  void dispose() {
    _controller.removeListener(_handleTextChange);
    _focusNode.removeListener(_handleFocusChange);
    if (_ownsController) _controller.dispose();
    if (_ownsFocusNode) _focusNode.dispose();
    super.dispose();
  }

  void _handleTextChange() {
    if (mounted) setState(() {});
  }

  void _handleFocusChange() {
    if (!mounted) return;
    setState(() => _isFocused = _focusNode.hasFocus);
    if (!_focusNode.hasFocus &&
        widget.isExpandable &&
        _controller.text.isEmpty &&
        widget.expanded == null) {
      setState(() => _isExpanded = false);
      widget.onExpand?.call(false);
    }
  }

  void _handleClear() {
    _controller.clear();
    widget.onChange?.call('');
    widget.onClear?.call();
    _focusNode.requestFocus();
  }

  void _toggleExpand() {
    final nextState = !_isExpanded;
    if (widget.expanded == null) {
      setState(() => _isExpanded = nextState);
    }
    widget.onExpand?.call(nextState);
    if (nextState) _focusNode.requestFocus();
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).search;
    final colors = theme.colorScheme(context);
    final space = theme.spaceScheme(context);
    final isEnabled = widget.enabled;
    final height = CarbonSearchStyleModifier.getHeight(context, widget.size);
    final iconSize = CarbonSearchStyleModifier.getSearchIconSize(widget.size);
    final fontSize = CarbonSearchStyleModifier.getFontSize(widget.size);
    final padding = CarbonSearchStyleModifier.getHorizontalPadding(
      context,
      widget.size,
    );
    final gap = CarbonSearchStyleModifier.getIconGap(context, widget.size);

    final isExpanded = !widget.isExpandable || _isExpanded;
    final minWidth = widget.minWidth ?? height;

    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;
    final searchField = AnimatedContainer(
      duration: reduceMotion ? Duration.zero : motion.durationModerate01,
      curve: motion.motion(
        motion.EasingName.standard,
        motion.EasingMode.productive,
      ),
      height: height,
      width: widget.isExpandable
          ? (isExpanded ? (widget.defaultWidth ?? 300.0) : minWidth)
          : widget.defaultWidth,
      decoration: BoxDecoration(
        color: CarbonSearchStyleModifier.getBackgroundColor(
          context,
          disabled: !isEnabled,
          hovered: _isHovered,
        ),
        border: CarbonSearchStyleModifier.getBorder(
          context,
          disabled: !isEnabled,
          focused: _isFocused,
        ),
      ),
      child: MouseRegion(
        onEnter: (_) => setState(() => _isHovered = true),
        onExit: (_) => setState(() => _isHovered = false),
        cursor: isEnabled ? SystemMouseCursors.text : SystemMouseCursors.basic,
        child: Row(
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            if (widget.isExpandable && !isExpanded)
              Expanded(
                child: IconButton(
                  padding: EdgeInsets.zero,
                  constraints: BoxConstraints.tightFor(
                    width: minWidth,
                    height: height,
                  ),
                  icon: Icon(
                    Icons.search,
                    size: iconSize,
                    color: isEnabled
                        ? tokens.colorIcon
                        : tokens.colorTextDisabled,
                  ),
                  tooltip: widget.label ?? widget.placeholder,
                  onPressed: isEnabled ? _toggleExpand : null,
                ),
              )
            else ...[
              Padding(
                padding: EdgeInsets.only(left: padding, right: gap),
                child: Icon(
                  Icons.search,
                  size: iconSize,
                  color: isEnabled
                      ? tokens.colorIcon
                      : tokens.colorTextDisabled,
                ),
              ),
              Expanded(
                child: TextField(
                  controller: _controller,
                  focusNode: _focusNode,
                  enabled: isEnabled,
                  readOnly: widget.readOnly,
                  autofocus: widget.autoFocus,
                  style: TextStyle(
                    fontSize: fontSize,
                    color: isEnabled
                        ? tokens.colorText
                        : tokens.colorTextDisabled,
                  ),
                  cursorColor: tokens.colorBorderFocus,
                  cursorWidth: 1.0,
                  decoration: InputDecoration(
                    hintText: widget.placeholder,
                    hintStyle: TextStyle(
                      fontSize: fontSize,
                      color: isEnabled
                          ? tokens.colorTextPlaceholder
                          : tokens.colorTextDisabled,
                    ),
                    border: InputBorder.none,
                    isDense: true,
                    contentPadding: EdgeInsets.zero,
                  ),
                  onChanged: (val) => widget.onChange?.call(val),
                  onSubmitted: (val) => widget.onSubmit?.call(val),
                ),
              ),
              if (_controller.text.isNotEmpty && isEnabled && !widget.readOnly)
                MouseRegion(
                  onEnter: (_) => setState(() => _isClearHovered = true),
                  onExit: (_) => setState(() => _isClearHovered = false),
                  child: IconButton(
                    padding: EdgeInsets.zero,
                    constraints: BoxConstraints.tightFor(
                      width: height,
                      height: height,
                    ),
                    icon: Icon(
                      Icons.close,
                      size: 16.0,
                      color: _isClearHovered
                          ? tokens.colorIcon
                          : colors.iconSecondary,
                    ),
                    tooltip: widget.closeButtonLabelText,
                    onPressed: _handleClear,
                  ),
                )
              else
                SizedBox(width: padding),
            ],
          ],
        ),
      ),
    );

    if (widget.label != null &&
        widget.label!.isNotEmpty &&
        !widget.isExpandable) {
      return Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: MainAxisSize.min,
        children: [
          Text(
            widget.label!,
            style: theme.typographyTokens
                .typeLabelDefaultSmall(context)
                .copyWith(
                  color: isEnabled
                      ? colors.textSecondary
                      : tokens.colorTextDisabled,
                ),
          ),
          SizedBox(height: space.fixedExtraSmall),
          searchField,
        ],
      );
    }

    return searchField;
  }
}

/// Convenience expandable variant of [CarbonSearch].
class CarbonExpandableSearch extends CarbonSearch {
  const CarbonExpandableSearch({
    super.key,
    super.label,
    super.placeholder,
    super.size,
    super.enabled,
    super.readOnly,
    super.autoFocus,
    super.value,
    super.controller,
    super.focusNode,
    super.closeButtonLabelText,
    super.expanded,
    super.defaultExpanded,
    super.defaultWidth = 300.0,
    super.minWidth,
    super.onExpand,
    super.onChange,
    super.onSubmit,
    super.onClear,
  }) : super(isExpandable: true);
}

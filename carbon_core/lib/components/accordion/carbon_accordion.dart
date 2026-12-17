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

/// {@category Accordion}
library;

import 'package:carbon_core/components/accordion/internal/carbon_accordion_style_modifier.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Side of the header on which the expansion chevron is shown.
enum CarbonAccordionIconPosition { leading, trailing }

/// Header and body sizing for [CarbonAccordion].
enum CarbonAccordionSize { small, medium, large }

/// Expansion event emitted by [CarbonAccordion].
class CarbonAccordionExpansion {
  const CarbonAccordionExpansion({
    required this.index,
    required this.isExpanded,
  });

  final int index;
  final bool isExpanded;
}

/// Content and initial state for one accordion item.
class CarbonAccordionItem {
  const CarbonAccordionItem({
    required this.title,
    required this.content,
    this.initiallyExpanded = false,
    this.disabled = false,
  });

  final String title;
  final Widget content;
  final bool initiallyExpanded;
  final bool disabled;
}

/// Carbon accordion supporting single or multiple expanded sections.
class CarbonAccordion extends StatefulWidget {
  const CarbonAccordion({
    super.key,
    required this.items,
    this.allowMultiple = false,
    this.disabled = false,
    this.ordered = false,
    this.flush = false,
    this.iconPosition = CarbonAccordionIconPosition.leading,
    this.size = CarbonAccordionSize.medium,
    this.onExpansionChanged,
  });

  final List<CarbonAccordionItem> items;
  final bool allowMultiple;
  final bool disabled;
  final bool ordered;
  final bool flush;
  final CarbonAccordionIconPosition iconPosition;
  final CarbonAccordionSize size;
  final ValueChanged<CarbonAccordionExpansion>? onExpansionChanged;

  @override
  State<CarbonAccordion> createState() => _CarbonAccordionState();
}

class _CarbonAccordionState extends State<CarbonAccordion> {
  late Set<int> _expandedItems = {
    for (var i = 0; i < widget.items.length; i++)
      if (widget.items[i].initiallyExpanded) i,
  };

  @override
  void didUpdateWidget(covariant CarbonAccordion oldWidget) {
    super.didUpdateWidget(oldWidget);
    if (oldWidget.items.length != widget.items.length) {
      _expandedItems = _expandedItems
          .where((index) => index < widget.items.length)
          .toSet();
    }
  }

  void _toggleItem(int index) {
    final item = widget.items[index];
    if (widget.disabled || item.disabled) return;

    final shouldExpand = !_expandedItems.contains(index);
    setState(() {
      if (shouldExpand) {
        if (!widget.allowMultiple) _expandedItems.clear();
        _expandedItems.add(index);
      } else {
        _expandedItems.remove(index);
      }
    });
    widget.onExpansionChanged?.call(
      CarbonAccordionExpansion(index: index, isExpanded: shouldExpand),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        for (var index = 0; index < widget.items.length; index++)
          _buildItem(context, index),
      ],
    );
  }

  Widget _buildItem(BuildContext context, int index) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).accordion;
    final item = widget.items[index];
    final expanded = _expandedItems.contains(index);
    final disabled = widget.disabled || item.disabled;
    final headerHeight = CarbonAccordionStyleModifier.getHeaderHeight(
      context,
      widget.size,
    );
    final borderColor = CarbonAccordionStyleModifier.getBorderColor(context);

    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;
    final duration = reduceMotion ? Duration.zero : motion.durationModerate01;
    final curve = motion.motion(
      motion.EasingName.entrance,
      motion.EasingMode.productive,
    );
    final chevron = AnimatedRotation(
      turns: expanded ? 0.5 : 0,
      duration: duration,
      curve: curve,
      child: Icon(
        Icons.keyboard_arrow_down,
        size: tokens.sizeIcon,
        color: CarbonAccordionStyleModifier.getIconColor(
          context,
          disabled: disabled,
        ),
      ),
    );
    final gap = SizedBox(width: tokens.spaceColumnGap);
    final title = Expanded(
      child: Text(
        widget.ordered ? '${index + 1}. ${item.title}' : item.title,
        style: theme.typographyTokens
            .typeBodyStrongMedium(context)
            .copyWith(
              color: CarbonAccordionStyleModifier.getTextColor(
                context,
                disabled: disabled,
              ),
            ),
      ),
    );

    return DecoratedBox(
      decoration: BoxDecoration(
        color: CarbonAccordionStyleModifier.getBackgroundColor(context),
        border: Border(
          top: BorderSide(color: borderColor),
          bottom: index == widget.items.length - 1
              ? BorderSide(color: borderColor)
              : BorderSide.none,
        ),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.stretch,
        children: [
          Semantics(
            button: true,
            expanded: expanded,
            enabled: !disabled,
            child: InkWell(
              onTap: disabled ? null : () => _toggleItem(index),
              child: SizedBox(
                height: headerHeight,
                child: Padding(
                  padding: CarbonAccordionStyleModifier.getHeaderPadding(
                    context,
                  ),
                  child: Row(
                    children:
                        widget.iconPosition ==
                            CarbonAccordionIconPosition.leading
                        ? [chevron, gap, title]
                        : [title, gap, chevron],
                  ),
                ),
              ),
            ),
          ),
          ClipRect(
            child: AnimatedSize(
              duration: duration,
              curve: curve,
              alignment: Alignment.topCenter,
              child: expanded
                  ? Padding(
                      padding: CarbonAccordionStyleModifier.getBodyPadding(
                        context,
                        widget.size,
                      ),
                      child: DefaultTextStyle(
                        style: theme.typographyTokens
                            .typeBodyDefaultMedium(context)
                            .copyWith(color: tokens.colorText),
                        child: item.content,
                      ),
                    )
                  : const SizedBox(width: double.infinity, height: 0),
            ),
          ),
        ],
      ),
    );
  }
}

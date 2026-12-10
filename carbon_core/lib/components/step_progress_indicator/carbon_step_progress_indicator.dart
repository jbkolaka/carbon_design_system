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

/// {@category Step progress indicator}
library;

import 'package:carbon_core/components/step_progress_indicator/internal/carbon_step_progress_indicator_style_modifier.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:material_ui/material_ui.dart';

/// Progress state of an individual step in [CarbonStepProgressIndicator].
enum CarbonProgressStepState { complete, current, incomplete, invalid }

class _CarbonStepProgressIndicatorScope extends InheritedWidget {
  const _CarbonStepProgressIndicatorScope({
    required this.currentIndex,
    required this.vertical,
    required this.spaceEqually,
    required this.enabled,
    required this.onChange,
    required super.child,
  });

  final int currentIndex;
  final bool vertical;
  final bool spaceEqually;
  final bool enabled;
  final ValueChanged<int>? onChange;

  static _CarbonStepProgressIndicatorScope? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<
          _CarbonStepProgressIndicatorScope
        >();
  }

  @override
  bool updateShouldNotify(
    covariant _CarbonStepProgressIndicatorScope oldWidget,
  ) {
    return currentIndex != oldWidget.currentIndex ||
        vertical != oldWidget.vertical ||
        spaceEqually != oldWidget.spaceEqually ||
        enabled != oldWidget.enabled;
  }
}

class _CarbonStepContext extends InheritedWidget {
  const _CarbonStepContext({
    required this.index,
    required this.isLast,
    required super.child,
  });

  final int index;
  final bool isLast;

  static _CarbonStepContext? of(BuildContext context) {
    return context.dependOnInheritedWidgetOfExactType<_CarbonStepContext>();
  }

  @override
  bool updateShouldNotify(covariant _CarbonStepContext oldWidget) =>
      index != oldWidget.index || isLast != oldWidget.isLast;
}

/// Linear, multi-step progress indicator presenting completed, current, and
/// upcoming steps.
class CarbonStepProgressIndicator extends StatelessWidget {
  const CarbonStepProgressIndicator({
    super.key,
    this.currentIndex = 0,
    this.vertical = false,
    this.spaceEqually = false,
    this.enabled = true,
    this.onChange,
    this.steps = const [],
  });

  final int currentIndex;
  final bool vertical;
  final bool spaceEqually;
  final bool enabled;
  final ValueChanged<int>? onChange;
  final List<Widget> steps;

  @override
  Widget build(BuildContext context) {
    if (vertical) {
      return _CarbonStepProgressIndicatorScope(
        currentIndex: currentIndex,
        vertical: true,
        spaceEqually: false,
        enabled: enabled,
        onChange: onChange,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          mainAxisSize: MainAxisSize.min,
          children: [
            for (var i = 0; i < steps.length; i++)
              _CarbonStepContext(
                index: i,
                isLast: i == steps.length - 1,
                child: steps[i],
              ),
          ],
        ),
      );
    }

    return _CarbonStepProgressIndicatorScope(
      currentIndex: currentIndex,
      vertical: false,
      spaceEqually: spaceEqually,
      enabled: enabled,
      onChange: onChange,
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.start,
        mainAxisSize: spaceEqually ? MainAxisSize.max : MainAxisSize.min,
        children: [
          for (var i = 0; i < steps.length; i++)
            if (spaceEqually)
              Expanded(
                child: _CarbonStepContext(
                  index: i,
                  isLast: i == steps.length - 1,
                  child: steps[i],
                ),
              )
            else
              _CarbonStepContext(
                index: i,
                isLast: i == steps.length - 1,
                child: steps[i],
              ),
        ],
      ),
    );
  }
}

/// An individual step inside a [CarbonStepProgressIndicator].
class CarbonProgressStep extends StatelessWidget {
  const CarbonProgressStep({
    super.key,
    required this.label,
    this.description,
    this.secondaryLabel,
    this.state,
    this.complete,
    this.current,
    this.invalid = false,
    this.disabled = false,
    this.onTap,
  });

  final String label;
  final String? description;
  final String? secondaryLabel;
  final CarbonProgressStepState? state;
  final bool? complete;
  final bool? current;
  final bool invalid;
  final bool disabled;
  final VoidCallback? onTap;

  Widget _buildStepIcon(
    BuildContext context, {
    required CarbonProgressStepState effectiveState,
    required bool isDisabled,
  }) {
    final tokens = CarbonTheme.of(context)
        .componentsTokens(context)
        .stepProgressIndicator;
    final iconColor = CarbonStepProgressIndicatorStyleModifier.getIconColor(
      context,
      state: effectiveState,
      disabled: isDisabled,
    );

    return switch (effectiveState) {
      CarbonProgressStepState.complete => Icon(
        Icons.check_circle_outline,
        size: tokens.sizeIcon,
        color: iconColor,
      ),
      CarbonProgressStepState.current => Container(
        width: tokens.sizeIcon,
        height: tokens.sizeIcon,
        alignment: Alignment.center,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: iconColor, width: 2.0),
        ),
        child: Container(
          width: 6.0,
          height: 6.0,
          decoration: BoxDecoration(shape: BoxShape.circle, color: iconColor),
        ),
      ),
      CarbonProgressStepState.invalid => Icon(
        Icons.warning_amber_rounded,
        size: tokens.sizeIcon,
        color: iconColor,
      ),
      CarbonProgressStepState.incomplete => Container(
        width: tokens.sizeIcon,
        height: tokens.sizeIcon,
        decoration: BoxDecoration(
          shape: BoxShape.circle,
          border: Border.all(color: iconColor),
        ),
      ),
    };
  }

  @override
  Widget build(BuildContext context) {
    final theme = CarbonTheme.of(context);
    final tokens = theme.componentsTokens(context).stepProgressIndicator;
    final space = theme.spaceScheme(context);
    final scope = _CarbonStepProgressIndicatorScope.of(context);
    final stepContext = _CarbonStepContext.of(context);

    final stepIndex = stepContext?.index ?? 0;
    final isLast = stepContext?.isLast ?? true;
    final currentIndex = scope?.currentIndex ?? 0;
    final isVertical = scope?.vertical ?? false;
    final isDisabled = !(scope?.enabled ?? true) || disabled;

    final effectiveState =
        state ??
        (invalid
            ? CarbonProgressStepState.invalid
            : (complete ?? (stepIndex < currentIndex))
            ? CarbonProgressStepState.complete
            : (current ?? (stepIndex == currentIndex))
            ? CarbonProgressStepState.current
            : CarbonProgressStepState.incomplete);

    final isLineActive = stepIndex < currentIndex;
    final lineColor = CarbonStepProgressIndicatorStyleModifier.getLineColor(
      context,
      isActive: isLineActive,
      disabled: isDisabled,
    );

    final iconWidget = _buildStepIcon(
      context,
      effectiveState: effectiveState,
      isDisabled: isDisabled,
    );

    final textContent = Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      mainAxisSize: MainAxisSize.min,
      children: [
        Text(
          label,
          style: theme.typographyTokens
              .typeBodyDefaultMedium(context)
              .copyWith(
                fontWeight: effectiveState == CarbonProgressStepState.current
                    ? FontWeight.w600
                    : FontWeight.w400,
                color: CarbonStepProgressIndicatorStyleModifier.getLabelColor(
                  context,
                  state: effectiveState,
                  disabled: isDisabled,
                ),
              ),
        ),
        if (secondaryLabel != null && secondaryLabel!.isNotEmpty) ...[
          const SizedBox(height: 2),
          Text(
            secondaryLabel!,
            style: theme.typographyTokens
                .typeLabelDefaultSmall(context)
                .copyWith(
                  color:
                      CarbonStepProgressIndicatorStyleModifier.getSecondaryLabelColor(
                        context,
                        state: effectiveState,
                        disabled: isDisabled,
                      ),
                ),
          ),
        ],
      ],
    );

    void handleTap() {
      if (isDisabled) return;
      onTap?.call();
      scope?.onChange?.call(stepIndex);
    }

    final isInteractive =
        !isDisabled && (onTap != null || scope?.onChange != null);

    if (isVertical) {
      return InkWell(
        onTap: isInteractive ? handleTap : null,
        mouseCursor: isInteractive
            ? SystemMouseCursors.click
            : SystemMouseCursors.basic,
        splashColor: ColorRawTokens.transparent,
        highlightColor: ColorRawTokens.transparent,
        child: IntrinsicHeight(
          child: Row(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Column(
                mainAxisSize: MainAxisSize.max,
                children: [
                  iconWidget,
                  if (!isLast)
                    Expanded(
                      child: Container(
                        width: tokens.sizeLineThickness,
                        color: lineColor,
                        margin: const EdgeInsets.symmetric(vertical: 4.0),
                      ),
                    ),
                ],
              ),
              SizedBox(width: tokens.spaceStepGap),
              Expanded(
                child: Padding(
                  padding: EdgeInsets.only(
                    bottom: isLast ? 0.0 : space.fixedMedium,
                  ),
                  child: textContent,
                ),
              ),
            ],
          ),
        ),
      );
    }

    final stepColumn = Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          height: tokens.sizeLineThickness,
          color: isLast ? ColorRawTokens.transparent : lineColor,
          margin: EdgeInsets.only(bottom: space.fixedExtraSmall),
        ),
        Row(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.center,
          children: [
            iconWidget,
            SizedBox(width: tokens.spaceStepGap),
            Flexible(child: textContent),
          ],
        ),
      ],
    );

    return InkWell(
      onTap: isInteractive ? handleTap : null,
      mouseCursor: isInteractive
          ? SystemMouseCursors.click
          : SystemMouseCursors.basic,
      splashColor: ColorRawTokens.transparent,
      highlightColor: ColorRawTokens.transparent,
      child: Container(
        constraints: const BoxConstraints(minWidth: 128),
        padding: EdgeInsets.only(right: space.fixedMedium),
        child: (scope?.spaceEqually ?? false)
            ? stepColumn
            : IntrinsicWidth(child: stepColumn),
      ),
    );
  }
}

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

/// {@category Switch}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/flutter_svg.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_tick_modifier.dart';
import 'package:carbon_core/components/control/internal/carbon_control_state.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/skeleton/carbon_skeleton_provider.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_global_raw_tokens/dimension_raw_tokens.dart';
import 'package:carbon_global_raw_tokens/motion_raw_tokens.dart' as motion;
import 'package:carbon_global_raw_tokens/opacity_raw_tokens.dart';
import 'package:carbon_theme_contract/theme/tokens/components/carbon_switch_tokens.dart';

///
/// [Carbon Switch Design Guidelines](https://r.orange.fr/r/S-carbon-doc-switch)
///
/// **Reference design version : 1.5.0**
///
/// Switch is a UI element that allows to toggle between two states, typically "On" and "Off",
/// and used to enable or disable features, options or settings. Switch that does not show icon or text,
/// provides greater flexibility when creating other components that require a Switch to be displayed.
///
/// The **standalone switch variant** can be used when the switch selector control is nested within another component and an alternative label is provided.
///
/// This widget displays a switch that is part of a group. It determines its selected state
/// by comparing its own [value] with the current [groupValue]. It also supports an error state
/// and notifies changes through [onChanged].
///
///  Parameters:
/// - [value]: The value represented by this switch. Used to determine selection.
/// - [onChanged]: Callback triggered when the user selects this switch.
/// If `null`, switch is disabled and non-interactive.
/// - [readOnly]: Controls the read only state of the switch. When `true` the switch is disabled.
/// - [skeleton]: Whether to display a skeleton in place of the switch.
///
/// ### You can use [CarbonSwitch] component in your project, customizing parameters as needed :
///
/// ```dart
///  CarbonSwitch(
///     value: true,
///     onChanged: (newValue) {
///           // Handle switch change state.
///       }
///     readOnly: false,
///     skeleton: true,
///   );
/// ```
///

class CarbonSwitch extends StatefulWidget {
  final bool value;
  final ValueChanged<bool>? onChanged;
  final bool readOnly;
  final bool skeleton;

  const CarbonSwitch({
    super.key,
    required this.value,
    this.onChanged,
    this.readOnly = false,
    this.skeleton = false,
  });

  @override
  State<CarbonSwitch> createState() => _CarbonSwitchState();
}

class _CarbonSwitchState extends State<CarbonSwitch> {
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;
  bool _isHighContrast = false;

  @override
  void didChangeDependencies() {
    super.didChangeDependencies();
    CarbonAccessibilityPlugin.isHighContrastEnabled(context).then((value) {
      if (mounted) {
        setState(() {
          _isHighContrast = value;
        });
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    // The InkWell and its semantics are outside the skeleton layout,
    // so they must also respond to the shared skeleton state.
    final isSkeletonVisible =
        widget.skeleton || CarbonSkeletonProvider.isEnabledOf(context);
    final interactionModelHover = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    final interactionModelFocused = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.focused,
    );
    final isHoveredInherited = interactionModelHover?.state.isHovered ?? false;
    final isPressedInherited =
        interactionModelPressed?.state.isPressed ?? false;
    final isFocused = interactionModelFocused?.state.isFocused ?? false;
    final bool isReadOnly = widget.readOnly;

    final switchStateDeterminer = CarbonControlStateDeterminer(
      enabled: widget.onChanged != null || isReadOnly,
      isPressed: (!isReadOnly) && (isPressedInherited || _isPressed),
      isHovered: (!isReadOnly) && (isHoveredInherited || _isHovered),
      isReadOnly: isReadOnly,
      isFocused: isFocused || _isFocused,
    );
    final switchState = switchStateDeterminer.determineControlState();
    final switchTickModifier = CarbonControlTickModifier(context);
    final switchButton = CarbonTheme.of(context)
        .componentsTokens(context)
        .switchButton;

    return MergeSemantics(
      child: Semantics(
        enabled: isSkeletonVisible ? null : widget.onChanged != null,
        toggled: isSkeletonVisible ? null : widget.value,
        button: isSkeletonVisible ? null : true,
        child: Material(
          color: ColorRawTokens.transparent,
          child: SizedBox(
            height: switchButton.sizeMinHeightInteractiveArea,
            child: InkWell(
              canRequestFocus: !isSkeletonVisible,
              onTap:
                  (!isSkeletonVisible &&
                      !isReadOnly &&
                      widget.onChanged != null)
                  ? () {
                      _isPressed = true;
                      // Added to improve visual rendering fluidity by allowing Flutter
                      // to complete the current frame before executing the state change logic.
                      SchedulerBinding.instance.addPostFrameCallback((_) {
                        widget.onChanged!(!widget.value);
                        _isPressed = false;
                      });
                    }
                  : null,
              splashFactory: NoSplash.splashFactory,
              highlightColor: ColorRawTokens.transparent,
              onHover: (hovering) {
                setState(() {
                  _isHovered = hovering;
                });
              },
              onHighlightChanged: (highlighted) {
                setState(() {
                  _isPressed = highlighted;
                });
              },
              onFocusChange: (focused) {
                setState(() {
                  _isFocused = focused;
                });
              },
              child: Align(
                alignment: Alignment.center,
                child: CarbonSkeletonLayout(
                  visible: widget.skeleton,
                  hasSecurityMargin: false,
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(
                      switchButton.borderRadiusTrack,
                    ),
                  ),
                  content: (context) => Container(
                    width: switchButton.sizeWidthTrack,
                    height: switchButton.sizeHeightTrack,
                    constraints: BoxConstraints(
                      minHeight: switchButton.sizeMinHeight,
                      minWidth: switchButton.sizeMinWidth,
                      maxHeight: switchButton.sizeMaxHeight,
                    ),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(
                        switchButton.borderRadiusTrack,
                      ),
                      color: switchTickModifier.getBackgroundSwitchColor(
                        switchState,
                        widget.value,
                        _isHighContrast,
                      ),
                    ),
                    child: _buildCursorIndicator(
                      context,
                      switchState,
                      isPressedInherited,
                      isHoveredInherited,
                      _isHighContrast,
                    ),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }

  Widget _buildCursorIndicator(
    BuildContext context,
    CarbonControlState switchState,
    bool isPressed,
    bool isHovered,
    bool isHighContrast,
  ) {
    final switchButton = CarbonTheme.of(context)
        .componentsTokens(context)
        .switchButton;
    final animationDuration = motion.durationModerate01;
    final curve = motion.motion(
      motion.EasingName.standard,
      motion.EasingMode.productive,
    );
    final reduceMotion =
        MediaQuery.disableAnimationsOf(context) ||
        View.of(context).platformDispatcher.accessibilityFeatures.reduceMotion;
    final duration = reduceMotion ? Duration.zero : animationDuration;
    final switchTickModifier = CarbonControlTickModifier(context);

    return AnimatedContainer(
      duration: duration,
      curve: curve,
      width: switchButton.sizeWidthTrack,
      height: switchButton.sizeHeightTrack,
      padding: widget.value
          ? EdgeInsets.all(switchButton.spacePaddingInlineSelected)
          : EdgeInsets.all(switchButton.spacePaddingInlineUnselected),
      child: AnimatedAlign(
        duration: duration,
        curve: curve,
        alignment: widget.value ? Alignment.centerRight : Alignment.centerLeft,
        child: AnimatedContainer(
          duration: duration,
          curve: curve,
          width: _getCursorSize(switchButton, isPressed, isHovered).width,
          height: _getCursorSize(switchButton, isPressed, isHovered).height,
          decoration: BoxDecoration(
            color: switchButton.colorCursor,
            borderRadius: BorderRadius.circular(
              switchButton.borderRadiusCursor,
            ),
            boxShadow: [
              BoxShadow(
                color: CarbonTheme.of(context)
                    .colorScheme(context)
                    .alwaysBlack
                    .withAlpha((OpacityRawTokens.opacity300 * 255).round()),
                offset: Offset(
                  DimensionRawTokens.dimension0,
                  DimensionRawTokens.dimensionOutOfSystem25,
                ),
                blurRadius: DimensionRawTokens.dimensionOutOfSystem50,
                spreadRadius: 0,
              ),
            ],
          ),
          child: widget.value && !isPressed && !_isPressed
              ? Align(
                  child: Opacity(
                    opacity: switchButton.opacityCheck,
                    child: SvgPicture.asset(
                      AppAssets.icons.componentSwitchChecked,
                      package: CarbonTheme.of(context).packageName,
                      fit: BoxFit.contain,
                      colorFilter: ColorFilter.mode(
                        switchTickModifier.getTickSwitchColor(
                          switchState,
                          false,
                          isHighContrast,
                        ),
                        BlendMode.srcIn,
                      ),
                    ),
                  ),
                )
              : null,
        ),
      ),
    );
  }

  Size _getCursorSize(
    CarbonSwitchTokens switchButton,
    bool isPressed,
    bool isHover,
  ) {
    final isActive = _isPressed || isPressed;

    final double width = widget.value
        ? (isActive
              ? switchButton.sizeWidthCursorSelectedPressed
              : switchButton.sizeWidthCursorSelected)
        : (isActive
              ? switchButton.sizeWidthCursorUnselectedPressed
              : switchButton.sizeWidthCursorUnselected);

    final double height = widget.value
        ? switchButton.sizeHeightCursorSelected
        : switchButton.sizeHeightCursorUnselected;

    return Size(width, height);
  }
}

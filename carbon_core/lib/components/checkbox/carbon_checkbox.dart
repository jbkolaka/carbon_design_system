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

/// {@category Checkbox}
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_global_raw_tokens/color_raw_tokens.dart';
import 'package:flutter/scheduler.dart';
import 'package:flutter_svg/svg.dart';
import 'package:carbon_accessibility_plugin/carbon_accessibility_plugin.dart';
import 'package:carbon_core/components/common/CarbonBorder.dart';
import 'package:carbon_core/components/control/internal/interaction/carbon_inherited_interaction_model.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_background_modifier.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_border_modifier.dart';
import 'package:carbon_core/components/control/internal/modifier/carbon_control_tick_modifier.dart';
import 'package:carbon_core/components/control/internal/carbon_control_state.dart';
import 'package:carbon_core/components/skeleton/internal/carbon_skeleton_layout.dart';
import 'package:carbon_core/components/utilities/app_assets.dart';
import 'package:carbon_core/l10n/gen/carbon_localizations.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';

enum ToggleableState { off, indeterminate, on }

///
/// [Carbon Checkbox design guidelines](https://r.orange.fr/r/S-carbon-doc-checkbox)
///
/// **Reference design version : 2.4.0**
///
/// Checkbox is a UI element that allows to select multiple options from a set of mutually non exclusive choices. Checkbox that does not show icon or text,
/// provides greater flexibility when creating other components that require a checkbox to be displayed.
///
/// This checkbox supports the indeterminate state: Checkboxes can have a parent-child relationship with other checkboxes. When the parent checkbox is checked,
/// all child checkboxes are checked. If a parent checkbox is unchecked, all child checkboxes are unchecked. If some, but not all, child checkboxes are checked,
/// the parent checkbox becomes an indeterminate checkbox.
///
/// The following parameters are available:
///
/// - [value]: Controls checked state of the checkbox.
/// - [onChanged]: Callback invoked on checkbox click. If `null`, then this is passive and relies entirely on a higher-level component to control
///   the checked state.
/// - [tristate]: If true, the checkboxes value can be true, false, or null. If false, only true and false states are managed.
/// - [isError]: Controls the error state of the checkbox.
/// - [skeleton]: Whether to display a skeleton in place of the checkbox.
///
/// ### You can use [CarbonCheckbox] component in your project, customizing parameters as needed :
///
/// **Enabled checkbox sample :**
///
/// The status of the checkbox before a user has interacted with it, or other content affects it.
///
///
/// ```dart
/// CarbonCheckbox(
///   value: isChecked,
///   onChanged: (bool? newValue) {
///      setState(() {
///         isCheckedFirst = newValue;
///       });
///     },
///   isError: false,
///   readOnly: false,
///   skeleton: true,
/// );
/// ```
///
class CarbonCheckbox extends StatefulWidget {
  final bool? value;
  final ValueChanged<bool?>? onChanged;
  final bool isError;
  final bool tristate;
  final bool readOnly;
  final bool skeleton;

  const CarbonCheckbox({
    super.key,
    required this.value,
    required this.onChanged,
    this.isError = false,
    this.tristate = false,
    this.readOnly = false,
    this.skeleton = false,
  });

  @override
  State<CarbonCheckbox> createState() => _CarbonCheckboxState();
}

class _CarbonCheckboxState extends State<CarbonCheckbox> {
  bool _isHovered = false;
  bool _isPressed = false;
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
    final interactionModelHover = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.hover,
    );
    final interactionModelPressed = CarbonInheritedInteractionModel.of(
      context,
      InteractionAspect.pressed,
    );
    final isHoveredInherited = interactionModelHover?.state.isHovered ?? false;
    final isPressedInherited =
        interactionModelPressed?.state.isPressed ?? false;
    final bool isReadOnly = widget.readOnly;

    final checkboxStateDeterminer = CarbonControlStateDeterminer(
      enabled: (widget.onChanged != null) || isReadOnly,
      isPressed: (!isReadOnly) && (isPressedInherited || _isPressed),
      isHovered: (!isReadOnly) && (isHoveredInherited || _isHovered),
      isReadOnly: isReadOnly,
    );

    final checkboxState = checkboxStateDeterminer.determineControlState();
    final checkboxBorderModifier = CarbonControlBorderModifier(context);
    final checkboxBackgroundModifier = CarbonControlBackgroundModifier(context);
    final checkboxTickModifier = CarbonControlTickModifier(context);
    final checkbox = CarbonTheme.of(context).componentsTokens(context).checkbox;
    final controlListItem = CarbonTheme.of(context)
        .componentsTokens(context)
        .controlListItem;
    final l10n = CarbonLocalizations.of(context);

    String? semanticValue = widget.value == true
        ? l10n?.core_checkbox_checked_a11y
        : widget.value == null
        ? l10n?.core_checkbox_indeterminate_a11y
        : l10n?.core_checkbox_unchecked_a11y;

    String toggleActionLabel = (widget.onChanged != null && !widget.readOnly)
        ? '${l10n?.core_checkbox_hint_a11y}'
        : '';

    return CarbonSkeletonLayout(
      visible: widget.skeleton,
      hasSecurityMargin: false,
      content: (context) => Semantics(
        enabled: widget.onChanged != null && !(widget.readOnly),
        value: '${l10n?.core_checkbox_trait_a11y}. $semanticValue',
        hint: widget.isError
            ? '${'${l10n!.core_common_error_a11y}, '}$toggleActionLabel'
            : toggleActionLabel,
        // onTap allows TalkBack to say "double tap to activate," so we need to do an exclude semantics here.
        excludeSemantics: true,
        child: Material(
          color: ColorRawTokens.transparent,
          child: SizedBox(
            width: checkbox.sizeMaxHeight,
            child: InkWell(
              onTap: (!isReadOnly && widget.onChanged != null)
                  ? () {
                      _isPressed = true;
                      SchedulerBinding.instance.addPostFrameCallback((_) {
                        bool? newValue;
                        if (widget.tristate) {
                          if (widget.value == true) {
                            newValue = null;
                          } else if (widget.value == null) {
                            newValue = false;
                          } else {
                            newValue = true;
                          }
                        } else {
                          newValue = !widget.value!;
                        }

                        widget.onChanged!(newValue);
                        _isPressed = false;
                      });
                    }
                  : null,
              splashColor: ColorRawTokens.transparent,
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
              child: Container(
                constraints: BoxConstraints(
                  maxHeight: checkbox.sizeMaxHeight,
                  minHeight: checkbox.sizeMinHeight,
                  minWidth: checkbox.sizeMinWidth,
                ),
                decoration: BoxDecoration(
                  color: _isPressed
                      ? checkboxBackgroundModifier.getBackgroundColor(
                          checkboxState,
                        )
                      : ColorRawTokens.transparent,
                  borderRadius: BorderRadius.circular(
                    checkboxBorderModifier.getBorderRadius(
                      controlListItem.borderRadiusItemOnly,
                    ),
                  ),
                ),
                child: Center(
                  child: ExcludeSemantics(
                    child: SizedBox(
                      width: checkbox.sizeIndicator,
                      height: checkbox.sizeIndicator,
                      child: ClipRRect(
                        borderRadius: BorderRadius.circular(
                          checkboxBorderModifier.getBorderRadius(
                            checkbox.borderRadius,
                          ),
                        ),
                        child: Stack(
                          fit: StackFit.expand,
                          children: [
                            DecoratedBox(
                              decoration: BoxDecoration(
                                border: CarbonBorder().borderAll(
                                  color: checkboxBorderModifier.getBorderColor(
                                    checkboxState,
                                    widget.isError,
                                    isCheckedOrIndeterminate(widget.value),
                                    _isHighContrast,
                                  ),
                                  width: checkboxBorderModifier.getBorderWidth(
                                    checkboxState,
                                    isCheckedOrIndeterminate(widget.value),
                                    checkbox,
                                  ),
                                ),
                                borderRadius: BorderRadius.circular(
                                  checkboxBorderModifier.getBorderRadius(
                                    checkbox.borderRadius,
                                  ),
                                ),
                              ),
                            ),
                            if (widget.value == true)
                              Center(
                                child: SvgPicture.asset(
                                  excludeFromSemantics: true,
                                  AppAssets.icons.componentCheckboxSelected,
                                  package: CarbonTheme.of(context).packageName,
                                  fit: BoxFit.contain,
                                  colorFilter: ColorFilter.mode(
                                    checkboxTickModifier.getTickColor(
                                      checkboxState,
                                      widget.isError,
                                      _isHighContrast,
                                    ),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              )
                            else if (widget.value == null)
                              Center(
                                child: SvgPicture.asset(
                                  excludeFromSemantics: true,
                                  AppAssets.icons.componentCheckboxUndetermined,
                                  package: CarbonTheme.of(context).packageName,
                                  fit: BoxFit.contain,
                                  colorFilter: ColorFilter.mode(
                                    checkboxTickModifier.getTickColor(
                                      checkboxState,
                                      widget.isError,
                                      _isHighContrast,
                                    ),
                                    BlendMode.srcIn,
                                  ),
                                ),
                              ),
                          ],
                        ),
                      ),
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

  bool isCheckedOrIndeterminate(bool? value) {
    return value == true || value == null; // Only check for true state
  }
}

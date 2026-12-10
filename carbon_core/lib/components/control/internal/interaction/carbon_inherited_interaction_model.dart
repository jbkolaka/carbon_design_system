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

/// @nodoc
library;

import 'package:material_ui/material_ui.dart';
import 'package:carbon_core/components/control/internal/controller/carbon_interaction_state_controller.dart';

enum InteractionAspect { hover, pressed, focused, readOnly }

/// A model for sharing interaction states between parent and child widgets
/// in the Carbon (Orange Unified Design System) framework.
///
/// This class extends [InheritedModel] to provide access to the interaction
/// states (hover and pressed) managed by the [CarbonInteractionStateController].
///
/// ## Usage
///
/// To use this model, wrap your widget tree with [CarbonInheritedInteractionModel]
/// and provide an instance of [CarbonInteractionStateController]. Child widgets can
/// then access the interaction states using the static `of` method.
///
/// Example:
/// ```dart
/// CarbonInheritedInteractionModel(
///   state: InteractionStateController(),
///   child: YourWidget(),
/// )
/// ```
///
/// Child widgets can access the interaction states as follows:
/// ```dart
/// final interactionModel = CarbonInheritedInteractionModel.of(context, InteractionAspect.hover);
/// if (interactionModel != null) {
///   // Access the hover state
///   bool isHovered = interactionModel.state.isHovered;
/// }
/// ```
///
/// ## Parameters
/// - `state`: An instance of [CarbonInteractionStateController] that holds the current
///   interaction states.
/// - `child`: The child widget that will have access to the interaction states.
///
/// ## Methods
/// - `of(BuildContext context, InteractionAspect aspect)`: A static method to
///   retrieve the nearest [CarbonInheritedInteractionModel] instance in the widget
///   tree for the specified interaction aspect.
///
/// ## Update Notifications
/// The model will notify its dependents when the interaction states change,
/// allowing for responsive UI updates based on user interactions.
class CarbonInheritedInteractionModel
    extends InheritedModel<InteractionAspect> {
  final CarbonInteractionStateController state;

  const CarbonInheritedInteractionModel({
    super.key,
    required this.state,
    required super.child,
  });

  static CarbonInheritedInteractionModel? of(
    BuildContext context,
    InteractionAspect aspect,
  ) {
    return InheritedModel.inheritFrom<CarbonInheritedInteractionModel>(
      context,
      aspect: aspect,
    );
  }

  @override
  bool updateShouldNotify(CarbonInheritedInteractionModel oldWidget) {
    return state != oldWidget.state;
  }

  @override
  bool updateShouldNotifyDependent(
    CarbonInheritedInteractionModel oldWidget,
    Set<InteractionAspect> aspects,
  ) {
    if (aspects.contains(InteractionAspect.hover) &&
        state.isHovered != oldWidget.state.isHovered) {
      return true;
    }
    if (aspects.contains(InteractionAspect.pressed) &&
        state.isPressed != oldWidget.state.isPressed) {
      return true;
    }
    if (aspects.contains(InteractionAspect.focused) &&
        state.isFocused != oldWidget.state.isFocused) {
      return true;
    }
    return false;
  }
}

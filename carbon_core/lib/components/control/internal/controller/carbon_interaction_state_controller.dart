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

///
/// The [CarbonInteractionStateController] class is a controller that manages the interaction states
/// of UI components in a Flutter application. It uses the GetX package for state management.
///
/// This controller is designed to allow a parent item to communicate interaction states to its child components.
/// It holds two observable properties:
/// - [isPressed]: Indicates whether a UI component is currently pressed.
/// - [isHovered]: Indicates whether a UI component is currently being hovered over.
///
/// The controller provides methods to update these states:
/// - [setPressed]: Updates the [isPressed] state.
/// - [setHovered]: Updates the [isHovered] state.
///
/// This class is useful for managing user interactions and providing visual feedback
/// in response to user actions, such as button presses or mouse hovers, enabling the parent
/// item to effectively inform its child components about the current interaction state.
class CarbonInteractionStateController extends ChangeNotifier {
  bool _isHovered = false;
  bool _isPressed = false;
  bool _isFocused = false;

  bool get isHovered => _isHovered;
  bool get isPressed => _isPressed;
  bool get isFocused => _isFocused;

  void setHovered(bool value) {
    if (_isHovered != value) {
      _isHovered = value;
      notifyListeners();
    }
  }

  void setPressed(bool value) {
    if (_isPressed != value) {
      _isPressed = value;
      notifyListeners();
    }
  }

  void setFocused(bool value) {
    if (_isFocused != value) {
      _isFocused = value;
      notifyListeners();
    }
  }
}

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

/// {@category Form}
library;

import 'package:carbon_core/components/form/internal/carbon_form_style_modifier.dart';
import 'package:material_ui/material_ui.dart';

/// Structural container style for [CarbonForm].
enum CarbonFormType { group, blank }

/// A form is a group of related input controls that allows users to provide
/// data or configure options.
class CarbonForm extends StatefulWidget {
  const CarbonForm({
    super.key,
    required this.children,
    this.enabled = true,
    this.action,
    this.type = CarbonFormType.blank,
    this.formKey,
  });

  final List<Widget> children;
  final bool enabled;
  final Widget? action;
  final CarbonFormType type;
  final GlobalKey<FormState>? formKey;

  static CarbonFormState? of(BuildContext context) {
    return context
        .dependOnInheritedWidgetOfExactType<_CarbonFormScope>()
        ?.state;
  }

  @override
  State<CarbonForm> createState() => CarbonFormState();
}

class CarbonFormState extends State<CarbonForm> {
  final GlobalKey<FormState> _internalFormKey = GlobalKey<FormState>();

  GlobalKey<FormState> get _effectiveKey => widget.formKey ?? _internalFormKey;

  CarbonFormType get type => widget.type;
  bool get enabled => widget.enabled;

  bool validate() {
    return _effectiveKey.currentState?.validate() ?? true;
  }

  void save() {
    _effectiveKey.currentState?.save();
  }

  void reset() {
    _effectiveKey.currentState?.reset();
  }

  @override
  Widget build(BuildContext context) {
    return IgnorePointer(
      ignoring: !widget.enabled,
      child: _CarbonFormScope(
        state: this,
        child: Form(
          key: _effectiveKey,
          child: Column(
            mainAxisSize: MainAxisSize.min,
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Container(
                color: CarbonFormStyleModifier.getBackgroundColor(
                  context,
                  widget.type,
                ),
                padding: CarbonFormStyleModifier.getPadding(
                  context,
                  widget.type,
                ),
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: widget.children,
                ),
              ),
              if (widget.action != null) widget.action!,
            ],
          ),
        ),
      ),
    );
  }
}

class _CarbonFormScope extends InheritedWidget {
  const _CarbonFormScope({required this.state, required super.child});

  final CarbonFormState state;

  @override
  bool updateShouldNotify(covariant _CarbonFormScope oldWidget) => true;
}

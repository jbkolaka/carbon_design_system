import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'date_picker_input.props.dart';
import 'date_picker_input.styles.dart';

export 'date_picker_input.props.dart';

/// Carbon DatePickerInput component.
///
/// Ported from Carbon React/Ember `DatePickerInput` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CDatePickerInput extends StatelessWidget {
  const CDatePickerInput({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'DatePickerInput',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

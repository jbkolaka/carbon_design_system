import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'time_picker.props.dart';
import 'time_picker.styles.dart';

export 'time_picker.props.dart';

/// Carbon TimePicker component.
///
/// Ported from Carbon React/Ember `TimePicker` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CTimePicker extends StatelessWidget {
  const CTimePicker({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'TimePicker',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

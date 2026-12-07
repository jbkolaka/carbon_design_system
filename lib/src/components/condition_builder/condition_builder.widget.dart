import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'condition_builder.props.dart';
import 'condition_builder.styles.dart';

export 'condition_builder.props.dart';

/// Carbon ConditionBuilder component.
///
/// Ported from Carbon React/Ember `ConditionBuilder` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CConditionBuilder extends StatelessWidget {
  const CConditionBuilder({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ConditionBuilder',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

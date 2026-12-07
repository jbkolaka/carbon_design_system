import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'switch.props.dart';
import 'switch.styles.dart';

export 'switch.props.dart';

/// Carbon Switch component.
///
/// Ported from Carbon React/Ember `Switch` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSwitch extends StatelessWidget {
  const CSwitch({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Switch',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

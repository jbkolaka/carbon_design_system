import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'class_prefix.props.dart';
import 'class_prefix.styles.dart';

export 'class_prefix.props.dart';

/// Carbon ClassPrefix component.
///
/// Ported from Carbon React/Ember `ClassPrefix` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CClassPrefix extends StatelessWidget {
  const CClassPrefix({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ClassPrefix',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

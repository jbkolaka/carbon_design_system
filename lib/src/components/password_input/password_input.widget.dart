import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'password_input.props.dart';
import 'password_input.styles.dart';

export 'password_input.props.dart';

/// Carbon PasswordInput component.
///
/// Ported from Carbon React/Ember `PasswordInput` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CPasswordInput extends StatelessWidget {
  const CPasswordInput({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'PasswordInput',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

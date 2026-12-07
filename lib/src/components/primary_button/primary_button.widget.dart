import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'primary_button.props.dart';
import 'primary_button.styles.dart';

export 'primary_button.props.dart';

/// Carbon PrimaryButton component.
///
/// Ported from Carbon React/Ember `PrimaryButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CPrimaryButton extends StatelessWidget {
  const CPrimaryButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'PrimaryButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

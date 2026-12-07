import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'danger_button.props.dart';
import 'danger_button.styles.dart';

export 'danger_button.props.dart';

/// Carbon DangerButton component.
///
/// Ported from Carbon React/Ember `DangerButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CDangerButton extends StatelessWidget {
  const CDangerButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'DangerButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'secondary_button.props.dart';
import 'secondary_button.styles.dart';

export 'secondary_button.props.dart';

/// Carbon SecondaryButton component.
///
/// Ported from Carbon React/Ember `SecondaryButton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSecondaryButton extends StatelessWidget {
  const CSecondaryButton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SecondaryButton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

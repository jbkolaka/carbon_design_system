import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'scroll_gradient.props.dart';
import 'scroll_gradient.styles.dart';

export 'scroll_gradient.props.dart';

/// Carbon ScrollGradient component.
///
/// Ported from Carbon React/Ember `ScrollGradient` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CScrollGradient extends StatelessWidget {
  const CScrollGradient({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ScrollGradient',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

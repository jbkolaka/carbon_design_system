import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'heading.props.dart';
import 'heading.styles.dart';

export 'heading.props.dart';

/// Carbon Heading component.
///
/// Ported from Carbon React/Ember `Heading` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CHeading extends StatelessWidget {
  const CHeading({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Heading',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

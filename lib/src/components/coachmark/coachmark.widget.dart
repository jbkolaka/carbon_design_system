import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'coachmark.props.dart';
import 'coachmark.styles.dart';

export 'coachmark.props.dart';

/// Carbon Coachmark component.
///
/// Ported from Carbon React/Ember `Coachmark` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CCoachmark extends StatelessWidget {
  const CCoachmark({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Coachmark',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

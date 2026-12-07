import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'action_set.props.dart';
import 'action_set.styles.dart';

export 'action_set.props.dart';

/// Carbon ActionSet component.
///
/// Ported from Carbon React/Ember `ActionSet` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CActionSet extends StatelessWidget {
  const CActionSet({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ActionSet',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

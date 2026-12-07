import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'badge_indicator.props.dart';
import 'badge_indicator.styles.dart';

export 'badge_indicator.props.dart';

/// Carbon BadgeIndicator component.
///
/// Ported from Carbon React/Ember `BadgeIndicator` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CBadgeIndicator extends StatelessWidget {
  const CBadgeIndicator({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'BadgeIndicator',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

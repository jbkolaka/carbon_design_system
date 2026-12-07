import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'feature_flags.props.dart';
import 'feature_flags.styles.dart';

export 'feature_flags.props.dart';

/// Carbon FeatureFlags component.
///
/// Ported from Carbon React/Ember `FeatureFlags` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFeatureFlags extends StatelessWidget {
  const CFeatureFlags({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FeatureFlags',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

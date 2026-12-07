import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'toggle_small.props.dart';
import 'toggle_small.styles.dart';

export 'toggle_small.props.dart';

/// Carbon ToggleSmall component.
///
/// Ported from Carbon React/Ember `ToggleSmall` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CToggleSmall extends StatelessWidget {
  const CToggleSmall({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ToggleSmall',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

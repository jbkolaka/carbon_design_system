import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'button_set.props.dart';
import 'button_set.styles.dart';

export 'button_set.props.dart';

/// Carbon ButtonSet component.
///
/// Ported from Carbon React/Ember `ButtonSet` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CButtonSet extends StatelessWidget {
  const CButtonSet({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ButtonSet',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

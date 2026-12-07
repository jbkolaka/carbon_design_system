import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'resizer.props.dart';
import 'resizer.styles.dart';

export 'resizer.props.dart';

/// Carbon Resizer component.
///
/// Ported from Carbon React/Ember `Resizer` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CResizer extends StatelessWidget {
  const CResizer({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Resizer',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'error_boundary.props.dart';
import 'error_boundary.styles.dart';

export 'error_boundary.props.dart';

/// Carbon ErrorBoundary component.
///
/// Ported from Carbon React/Ember `ErrorBoundary` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CErrorBoundary extends StatelessWidget {
  const CErrorBoundary({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ErrorBoundary',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

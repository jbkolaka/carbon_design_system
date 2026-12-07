import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'ai_skeleton.props.dart';
import 'ai_skeleton.styles.dart';

export 'ai_skeleton.props.dart';

/// Carbon AISkeleton component.
///
/// Ported from Carbon React/Ember `AISkeleton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CAISkeleton extends StatelessWidget {
  const CAISkeleton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'AISkeleton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'skeleton_placeholder.props.dart';
import 'skeleton_placeholder.styles.dart';

export 'skeleton_placeholder.props.dart';

/// Carbon SkeletonPlaceholder component.
///
/// Ported from Carbon React/Ember `SkeletonPlaceholder` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSkeletonPlaceholder extends StatelessWidget {
  const CSkeletonPlaceholder({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SkeletonPlaceholder',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

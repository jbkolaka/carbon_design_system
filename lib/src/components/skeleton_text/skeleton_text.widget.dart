import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'skeleton_text.props.dart';
import 'skeleton_text.styles.dart';

export 'skeleton_text.props.dart';

/// Carbon SkeletonText component.
///
/// Ported from Carbon React/Ember `SkeletonText` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSkeletonText extends StatelessWidget {
  const CSkeletonText({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SkeletonText',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

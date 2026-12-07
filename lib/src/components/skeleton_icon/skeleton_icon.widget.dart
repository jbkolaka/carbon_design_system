import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'skeleton_icon.props.dart';
import 'skeleton_icon.styles.dart';

export 'skeleton_icon.props.dart';

/// Carbon SkeletonIcon component.
///
/// Ported from Carbon React/Ember `SkeletonIcon` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CSkeletonIcon extends StatelessWidget {
  const CSkeletonIcon({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'SkeletonIcon',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

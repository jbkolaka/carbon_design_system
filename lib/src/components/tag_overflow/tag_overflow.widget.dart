import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'tag_overflow.props.dart';
import 'tag_overflow.styles.dart';

export 'tag_overflow.props.dart';

/// Carbon TagOverflow component.
///
/// Ported from Carbon React/Ember `TagOverflow` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CTagOverflow extends StatelessWidget {
  const CTagOverflow({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'TagOverflow',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

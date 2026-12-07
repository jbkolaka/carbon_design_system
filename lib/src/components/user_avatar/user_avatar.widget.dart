import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'user_avatar.props.dart';
import 'user_avatar.styles.dart';

export 'user_avatar.props.dart';

/// Carbon UserAvatar component.
///
/// Ported from Carbon React/Ember `UserAvatar` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CUserAvatar extends StatelessWidget {
  const CUserAvatar({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'UserAvatar',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

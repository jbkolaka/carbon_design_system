import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'notifications_panel.props.dart';
import 'notifications_panel.styles.dart';

export 'notifications_panel.props.dart';

/// Carbon NotificationsPanel component.
///
/// Ported from Carbon React/Ember `NotificationsPanel` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CNotificationsPanel extends StatelessWidget {
  const CNotificationsPanel({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'NotificationsPanel',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

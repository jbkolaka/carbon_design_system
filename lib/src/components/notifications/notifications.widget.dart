import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'notifications.props.dart';
import 'notifications.styles.dart';
export 'notifications.props.dart';

/// Carbon Notifications component.
///
/// Ported from Carbon React `Notifications` as a Flutter widget.
class CNotifications extends StatelessWidget {
  const CNotifications({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Notifications',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

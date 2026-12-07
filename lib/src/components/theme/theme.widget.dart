import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'theme.props.dart';
import 'theme.styles.dart';

export 'theme.props.dart';

/// Carbon Theme component.
///
/// Ported from Carbon React/Ember `Theme` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CTheme extends StatelessWidget {
  const CTheme({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Theme',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

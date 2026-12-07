import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'plex.props.dart';
import 'plex.styles.dart';

export 'plex.props.dart';

/// Carbon Plex component.
///
/// Ported from Carbon React/Ember `Plex` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CPlex extends StatelessWidget {
  const CPlex({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Plex',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

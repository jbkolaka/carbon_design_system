import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'guide_banner.props.dart';
import 'guide_banner.styles.dart';

export 'guide_banner.props.dart';

/// Carbon Guidebanner component.
///
/// Ported from Carbon React/Ember `Guidebanner` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CGuidebanner extends StatelessWidget {
  const CGuidebanner({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Guidebanner',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

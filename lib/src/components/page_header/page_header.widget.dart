import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'page_header.props.dart';
import 'page_header.styles.dart';

export 'page_header.props.dart';

/// Carbon PageHeader component.
///
/// Ported from Carbon React/Ember `PageHeader` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CPageHeader extends StatelessWidget {
  const CPageHeader({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'PageHeader',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

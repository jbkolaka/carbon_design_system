import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'page_header_deprecated.props.dart';
import 'page_header_deprecated.styles.dart';

export 'page_header_deprecated.props.dart';

/// Carbon PageHeaderDeprecated component.
///
/// Ported from Carbon React/Ember `PageHeaderDeprecated` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CPageHeaderDeprecated extends StatelessWidget {
  const CPageHeaderDeprecated({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'PageHeaderDeprecated',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

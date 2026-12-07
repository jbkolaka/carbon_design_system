import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'full_page_error.props.dart';
import 'full_page_error.styles.dart';

export 'full_page_error.props.dart';

/// Carbon FullPageError component.
///
/// Ported from Carbon React/Ember `FullPageError` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CFullPageError extends StatelessWidget {
  const CFullPageError({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'FullPageError',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

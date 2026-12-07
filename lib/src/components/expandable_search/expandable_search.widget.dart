import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'expandable_search.props.dart';
import 'expandable_search.styles.dart';

export 'expandable_search.props.dart';

/// Carbon ExpandableSearch component.
///
/// Ported from Carbon React/Ember `ExpandableSearch` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CExpandableSearch extends StatelessWidget {
  const CExpandableSearch({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'ExpandableSearch',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

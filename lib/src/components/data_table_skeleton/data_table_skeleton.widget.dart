import 'package:flutter/widgets.dart';

import '../../themes/theme.dart';
import 'data_table_skeleton.props.dart';
import 'data_table_skeleton.styles.dart';

export 'data_table_skeleton.props.dart';

/// Carbon DataTableSkeleton component.
///
/// Ported from Carbon React/Ember `DataTableSkeleton` as a Flutter widget.
/// API mirrors the source component where practical; see README for usage.
class CDataTableSkeleton extends StatelessWidget {
  const CDataTableSkeleton({super.key, this.child, this.label, this.disabled = false});

  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'DataTableSkeleton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? SizedBox.shrink(),
      ),
    );
  }
}

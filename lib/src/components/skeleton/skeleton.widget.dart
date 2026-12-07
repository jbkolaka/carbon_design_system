import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'skeleton.props.dart';
import 'skeleton.styles.dart';
export 'skeleton.props.dart';

/// Carbon Skeleton component.
///
/// Ported from Carbon React `Skeleton` as a Flutter widget.
class CSkeleton extends StatelessWidget {
  const CSkeleton({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'Skeleton',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

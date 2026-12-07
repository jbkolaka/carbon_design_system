import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'pagination_nav.props.dart';
import 'pagination_nav.styles.dart';
export 'pagination_nav.props.dart';

/// Carbon PaginationNav component.
///
/// Ported from Carbon React `PaginationNav` as a Flutter widget.
class CPaginationNav extends StatelessWidget {
  const CPaginationNav({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'PaginationNav',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

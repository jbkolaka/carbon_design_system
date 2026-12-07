import 'package:flutter/widgets.dart';
import '../../themes/theme.dart';
import 'unordered_list.props.dart';
import 'unordered_list.styles.dart';
export 'unordered_list.props.dart';

/// Carbon UnorderedList component.
///
/// Ported from Carbon React `UnorderedList` as a Flutter widget.
class CUnorderedList extends StatelessWidget {
  const CUnorderedList({super.key, this.child, this.label, this.disabled = false});
  final Widget? child;
  final String? label;
  final bool disabled;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    return Semantics(
      label: label ?? 'UnorderedList',
      enabled: !disabled,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: disabled ? tokens.textDisabled : tokens.textPrimary),
        child: child ?? const SizedBox.shrink(),
      ),
    );
  }
}

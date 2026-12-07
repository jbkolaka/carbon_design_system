import 'package:flutter/widgets.dart';

import '../../layout/index.dart' as layout;
import '../../themes/theme.dart';

export 'layout.props.dart';
export '../../layout/index.dart'
    show
        spacing01,
        spacing02,
        spacing03,
        spacing04,
        spacing05,
        spacing06,
        spacing07,
        spacing08,
        spacing09,
        spacing10,
        spacing11,
        spacing12,
        spacing13,
        miniUnits;

/// Carbon Layout component/helper widget.
///
/// Uses Carbon layout tokens from `lib/src/layout/` for spacing/sizing.
class CLayout extends StatelessWidget {
  const CLayout({
    super.key,
    this.child,
    this.padding,
    this.gap,
    this.direction = Axis.vertical,
    this.label,
  });

  final Widget? child;
  final EdgeInsetsGeometry? padding;
  final double? gap;
  final Axis direction;
  final String? label;

  @override
  Widget build(BuildContext context) {
    final tokens = context.tokens;
    final content = child ?? const SizedBox.shrink();
    final padded = Padding(
      padding: padding ?? const EdgeInsets.all(layout.spacing05),
      child: content,
    );
    return Semantics(
      label: label ?? 'Layout',
      child: DefaultTextStyle.merge(
        style: TextStyle(color: tokens.textPrimary),
        child: padded,
      ),
    );
  }
}

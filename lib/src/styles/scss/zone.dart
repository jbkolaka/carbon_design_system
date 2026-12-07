/// Dart port of `packages/styles/scss/_zone.scss`.
///
/// Zones map theme contexts (white/g10/g90/g100) to a subtree.
library;

import 'package:flutter/widgets.dart';
import '../../themes/app_theme.dart';

class CarbonZone extends StatelessWidget {
  const CarbonZone({super.key, required this.mode, required this.child});

  final AppThemeMode mode;
  final Widget child;

  static CarbonZone white({Key? key, required Widget child}) =>
      CarbonZone(key: key, mode: AppThemeMode.white, child: child);
  static CarbonZone g10({Key? key, required Widget child}) =>
      CarbonZone(key: key, mode: AppThemeMode.gray10, child: child);
  static CarbonZone g90({Key? key, required Widget child}) =>
      CarbonZone(key: key, mode: AppThemeMode.gray90, child: child);
  static CarbonZone g100({Key? key, required Widget child}) =>
      CarbonZone(key: key, mode: AppThemeMode.gray100, child: child);

  @override
  Widget build(BuildContext context) {
    final tokens = AppTheme.tokensFor(mode);
    return ColoredBox(
      color: tokens.background,
      child: DefaultTextStyle.merge(
        style: TextStyle(color: tokens.textPrimary),
        child: child,
      ),
    );
  }
}

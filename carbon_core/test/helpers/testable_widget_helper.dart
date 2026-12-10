import 'package:material_ui/material_ui.dart';
import 'package:carbon_theme_contract/carbon_theme.dart';
import 'package:carbon_theme_contract/carbon_theme_contract.dart';
import 'package:carbon_theme_white/white_theme.dart';

Widget testableWidget(Widget child, {CarbonThemeContract? theme}) {
  final resolvedTheme = theme ?? WhiteTheme();

  return MaterialApp(
    theme: resolvedTheme.themeData,
    darkTheme: resolvedTheme.darkThemeData,
    home: CarbonTheme(
      themeContract: resolvedTheme,
      themeMode: ThemeMode.light,
      onColoredSurface: false,
      child: Scaffold(body: child),
    ),
  );
}

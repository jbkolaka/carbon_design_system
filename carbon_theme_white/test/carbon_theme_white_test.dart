import 'package:carbon_theme_white/white_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('carbon_theme_white instantiates WhiteTheme', () {
    final theme = WhiteTheme();
    expect(theme.name, 'White');
    expect(theme.packageName, 'carbon_theme_white');
  });
}

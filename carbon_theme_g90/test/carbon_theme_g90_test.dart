import 'package:carbon_theme_g90/g90_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('carbon_theme_g90 instantiates G90Theme', () {
    final theme = G90Theme();
    expect(theme.name, 'Gray 90');
    expect(theme.packageName, 'carbon_theme_g90');
  });
}

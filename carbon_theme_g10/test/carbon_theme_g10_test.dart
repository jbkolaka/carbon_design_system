import 'package:carbon_theme_g10/g10_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('carbon_theme_g10 instantiates G10Theme', () {
    final theme = G10Theme();
    expect(theme.name, 'Gray 10');
    expect(theme.packageName, 'carbon_theme_g10');
  });
}

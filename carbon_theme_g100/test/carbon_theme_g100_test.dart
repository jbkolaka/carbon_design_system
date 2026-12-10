import 'package:carbon_theme_g100/g100_theme.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('carbon_theme_g100 instantiates G100Theme', () {
    final theme = G100Theme();
    expect(theme.name, 'Gray 100');
    expect(theme.packageName, 'carbon_theme_g100');
  });
}

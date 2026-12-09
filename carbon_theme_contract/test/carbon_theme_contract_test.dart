import 'package:carbon_theme_contract/carbon_tokens_version.dart';
import 'package:flutter_test/flutter_test.dart';

void main() {
  test('carbon_theme_contract exposes Carbon v11 versions', () {
    expect(CarbonTokensVersion.carbonCore, '11.0.0');
    expect(CarbonTokensVersion.whiteTheme, '11.0.0');
  });
}

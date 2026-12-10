import 'package:carbon_theme_contract/carbon_tokens_version.dart';

enum EnvironmentType { alpha, beta, prod }

class Environment {
  static Future<EnvironmentType> getCurrentEnvironment() async {
    const String flavor = String.fromEnvironment('FLAVOR');

    switch (flavor) {
      case 'alpha':
        return EnvironmentType.alpha;
      case 'beta':
        return EnvironmentType.beta;
      case 'prod':
      default:
        return EnvironmentType.prod;
    }
  }

  static String get carbonCore => CarbonTokensVersion.carbonCore;
  static String get whiteTheme => CarbonTokensVersion.whiteTheme;
  static String get g10Theme => CarbonTokensVersion.g10Theme;
  static String get g90Theme => CarbonTokensVersion.g90Theme;
  static String get g100Theme => CarbonTokensVersion.g100Theme;
}

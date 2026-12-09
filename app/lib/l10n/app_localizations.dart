import 'package:flutter/widgets.dart';
import 'package:carbon_flutter_demo/l10n/gen/carbon_flutter_app_localizations.dart';

export 'package:carbon_flutter_demo/l10n/gen/carbon_flutter_app_localizations.dart';

extension L10nExtension on BuildContext {
  AppLocalizations get l10n => AppLocalizations.of(this)!;
}

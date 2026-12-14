// SPDX-License-Identifier: GPL-3.0-only

import 'package:flutter/widgets.dart';

import 'app_localizations.dart';

export 'app_localizations.dart';

extension AppL10n on BuildContext {
  /// The app's texts in the language in use; English where nothing provides
  /// them (a widget under test without the localizations delegates).
  AppLocalizations get l10n =>
      AppLocalizations.of(this) ?? lookupAppLocalizations(const Locale('en'));
}

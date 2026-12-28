// SPDX-License-Identifier: GPL-3.0-only

import 'package:cupertino_ui/cupertino_ui.dart';
import 'package:material_ui/material_ui.dart';
import 'package:flutter_localizations/flutter_localizations.dart'
    show GlobalWidgetsLocalizations;

import 'l10n/l10n.dart';
import 'src/midi/midi_backend.dart';
import 'src/ui/app_theme.dart';
import 'src/ui/editor_settings.dart';
import 'src/telemetry.dart';
import 'src/ui/home_page.dart';

Future<void> main() async {
  WidgetsFlutterBinding.ensureInitialized();
  await Telemetry.startIfAllowed();
  await EditorSettings.loadZoom();
  await EditorSettings.loadLanguage();
  runApp(const PocketAmpApp());
}

class PocketAmpApp extends StatelessWidget {
  const PocketAmpApp({super.key, this.backend});

  /// Injected in tests and screenshots; the platform backend otherwise.
  final MidiBackend? backend;

  @override
  Widget build(BuildContext context) {
    return ValueListenableBuilder<String?>(
      valueListenable: EditorSettings.language,
      builder: (BuildContext context, String? code, _) => _app(code),
    );
  }

  Widget _app(String? language) {
    return MaterialApp(
      title: 'Pocket AMP Tools',
      // Null follows the system; a language it is not translated to falls
      // back to English.
      locale: language == null ? null : Locale(language),
      localizationsDelegates: const <LocalizationsDelegate<Object>>[
        AppLocalizations.delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
      ],
      supportedLocales: AppLocalizations.supportedLocales,
      debugShowCheckedModeBanner: false,
      theme: themeFrom(lightColors),
      darkTheme: themeFrom(darkColors),
      home: HomePage(backend: backend),
      // Past compact a floating snackbar spanning the window reads as a
      // banner; Material 3 keeps it to a readable width.
      builder: (BuildContext context, Widget? child) => AppZoom(
        child: Builder(
          builder: (BuildContext context) {
            if (MediaQuery.sizeOf(context).width < 600) {
              return child!;
            }
            final ThemeData t = Theme.of(context);
            return Theme(
              data: t.copyWith(
                snackBarTheme: t.snackBarTheme.copyWith(width: 560),
              ),
              child: child!,
            );
          },
        ),
      ),
    );
  }
}

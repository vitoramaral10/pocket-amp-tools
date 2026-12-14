import 'dart:async';

import 'package:flutter/foundation.dart';
import 'package:flutter/widgets.dart';
import 'package:flutter_localizations/flutter_localizations.dart';
import 'package:intl/intl.dart' as intl;

import 'app_localizations_en.dart';
import 'app_localizations_es.dart';
import 'app_localizations_pt.dart';

// ignore_for_file: type=lint

/// Callers can lookup localized strings with an instance of AppLocalizations
/// returned by `AppLocalizations.of(context)`.
///
/// Applications need to include `AppLocalizations.delegate()` in their app's
/// `localizationDelegates` list, and the locales they support in the app's
/// `supportedLocales` list. For example:
///
/// ```dart
/// import 'l10n/app_localizations.dart';
///
/// return MaterialApp(
///   localizationsDelegates: AppLocalizations.localizationsDelegates,
///   supportedLocales: AppLocalizations.supportedLocales,
///   home: MyApplicationHome(),
/// );
/// ```
///
/// ## Update pubspec.yaml
///
/// Please make sure to update your pubspec.yaml to include the following
/// packages:
///
/// ```yaml
/// dependencies:
///   # Internationalization support.
///   flutter_localizations:
///     sdk: flutter
///   intl: any # Use the pinned version from flutter_localizations
///
///   # Rest of dependencies
/// ```
///
/// ## iOS Applications
///
/// iOS applications define key application metadata, including supported
/// locales, in an Info.plist file that is built into the application bundle.
/// To configure the locales supported by your app, you’ll need to edit this
/// file.
///
/// First, open your project’s ios/Runner.xcworkspace Xcode workspace file.
/// Then, in the Project Navigator, open the Info.plist file under the Runner
/// project’s Runner folder.
///
/// Next, select the Information Property List item, select Add Item from the
/// Editor menu, then select Localizations from the pop-up menu.
///
/// Select and expand the newly-created Localizations item then, for each
/// locale your application supports, add a new item and select the locale
/// you wish to add from the pop-up menu in the Value field. This list should
/// be consistent with the languages listed in the AppLocalizations.supportedLocales
/// property.
abstract class AppLocalizations {
  AppLocalizations(String locale)
    : localeName = intl.Intl.canonicalizedLocale(locale.toString());

  final String localeName;

  static AppLocalizations? of(BuildContext context) {
    return Localizations.of<AppLocalizations>(context, AppLocalizations);
  }

  static const LocalizationsDelegate<AppLocalizations> delegate =
      _AppLocalizationsDelegate();

  /// A list of this localizations delegate along with the default localizations
  /// delegates.
  ///
  /// Returns a list of localizations delegates containing this delegate along with
  /// GlobalMaterialLocalizations.delegate, GlobalCupertinoLocalizations.delegate,
  /// and GlobalWidgetsLocalizations.delegate.
  ///
  /// Additional delegates can be added by appending to this list in
  /// MaterialApp. This list does not have to be used at all if a custom list
  /// of delegates is preferred or required.
  static const List<LocalizationsDelegate<dynamic>> localizationsDelegates =
      <LocalizationsDelegate<dynamic>>[
        delegate,
        GlobalMaterialLocalizations.delegate,
        GlobalCupertinoLocalizations.delegate,
        GlobalWidgetsLocalizations.delegate,
      ];

  /// A list of this localizations delegate's supported locales.
  static const List<Locale> supportedLocales = <Locale>[
    Locale('en'),
    Locale('es'),
    Locale('pt'),
  ];

  /// No description provided for @sectionPresets.
  ///
  /// In en, this message translates to:
  /// **'Presets'**
  String get sectionPresets;

  /// No description provided for @sectionLibrary.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get sectionLibrary;

  /// No description provided for @sectionFirmware.
  ///
  /// In en, this message translates to:
  /// **'Firmware'**
  String get sectionFirmware;

  /// No description provided for @sectionBackups.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get sectionBackups;

  /// No description provided for @sectionLive.
  ///
  /// In en, this message translates to:
  /// **'Live'**
  String get sectionLive;

  /// No description provided for @settingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settingsTitle;

  /// No description provided for @settingSaveFailed.
  ///
  /// In en, this message translates to:
  /// **'Could not save the setting: {error}'**
  String settingSaveFailed({required String error});

  /// No description provided for @zoomTitle.
  ///
  /// In en, this message translates to:
  /// **'Zoom'**
  String get zoomTitle;

  /// No description provided for @zoomHelp.
  ///
  /// In en, this message translates to:
  /// **'Draws text and graphics larger, to read the screen from a distance.'**
  String get zoomHelp;

  /// No description provided for @editorSettingsTitle.
  ///
  /// In en, this message translates to:
  /// **'Preset editor'**
  String get editorSettingsTitle;

  /// No description provided for @confirmWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Ask before writing to the pedal'**
  String get confirmWriteTitle;

  /// No description provided for @confirmWriteHelp.
  ///
  /// In en, this message translates to:
  /// **'Off: Write to pedal and Ctrl+S write your edits at once. Restoring a backup over presets not read from the pedal always asks.'**
  String get confirmWriteHelp;

  /// No description provided for @languageTitle.
  ///
  /// In en, this message translates to:
  /// **'Language'**
  String get languageTitle;

  /// No description provided for @languageHelp.
  ///
  /// In en, this message translates to:
  /// **'Applies at once. Some texts, such as error messages and the bug report, are not translated yet.'**
  String get languageHelp;

  /// No description provided for @languageSystem.
  ///
  /// In en, this message translates to:
  /// **'Same as the system'**
  String get languageSystem;

  /// No description provided for @languageEnglish.
  ///
  /// In en, this message translates to:
  /// **'English'**
  String get languageEnglish;

  /// No description provided for @languagePortuguese.
  ///
  /// In en, this message translates to:
  /// **'Portuguese (Brazil)'**
  String get languagePortuguese;

  /// No description provided for @liveEmptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Play your presets'**
  String get liveEmptyTitle;

  /// No description provided for @liveEmptyConnected.
  ///
  /// In en, this message translates to:
  /// **'Read the presets from the pedal to switch between them here with large buttons.'**
  String get liveEmptyConnected;

  /// No description provided for @liveEmptyDisconnected.
  ///
  /// In en, this message translates to:
  /// **'Connect the pedal and read its presets to switch between them here with large buttons.'**
  String get liveEmptyDisconnected;

  /// No description provided for @readPresetsFromPedal.
  ///
  /// In en, this message translates to:
  /// **'Read presets from the pedal'**
  String get readPresetsFromPedal;

  /// No description provided for @noPresetMatchesFilter.
  ///
  /// In en, this message translates to:
  /// **'No preset matches the filter.'**
  String get noPresetMatchesFilter;

  /// No description provided for @removeLabel.
  ///
  /// In en, this message translates to:
  /// **'Remove {label}'**
  String removeLabel({required String label});

  /// No description provided for @minStars.
  ///
  /// In en, this message translates to:
  /// **'{stars}+ stars'**
  String minStars({required int stars});

  /// No description provided for @removeRating.
  ///
  /// In en, this message translates to:
  /// **'Remove the rating'**
  String get removeRating;

  /// No description provided for @presetCount.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 preset} other{{count} presets}}'**
  String presetCount({required int count});

  /// No description provided for @presetCountFiltered.
  ///
  /// In en, this message translates to:
  /// **'{shown} of {total} presets'**
  String presetCountFiltered({required int shown, required int total});

  /// No description provided for @clearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear the filter'**
  String get clearFilter;

  /// No description provided for @smallerButtons.
  ///
  /// In en, this message translates to:
  /// **'Smaller buttons'**
  String get smallerButtons;

  /// No description provided for @largerButtons.
  ///
  /// In en, this message translates to:
  /// **'Larger buttons'**
  String get largerButtons;

  /// No description provided for @starsOfFive.
  ///
  /// In en, this message translates to:
  /// **'{stars} of 5 stars'**
  String starsOfFive({required int stars});

  /// No description provided for @edit.
  ///
  /// In en, this message translates to:
  /// **'Edit'**
  String get edit;

  /// No description provided for @eqHead.
  ///
  /// In en, this message translates to:
  /// **'Head'**
  String get eqHead;

  /// No description provided for @eqTail.
  ///
  /// In en, this message translates to:
  /// **'Tail'**
  String get eqTail;

  /// No description provided for @blockN.
  ///
  /// In en, this message translates to:
  /// **'Block {n}'**
  String blockN({required int n});

  /// No description provided for @setlistTooltip.
  ///
  /// In en, this message translates to:
  /// **'Setlist'**
  String get setlistTooltip;

  /// No description provided for @allPresetsFilter.
  ///
  /// In en, this message translates to:
  /// **'All presets (filter)'**
  String get allPresetsFilter;

  /// No description provided for @editSetlists.
  ///
  /// In en, this message translates to:
  /// **'Edit setlists…'**
  String get editSetlists;

  /// No description provided for @setlistNoSongs.
  ///
  /// In en, this message translates to:
  /// **'\"{name}\" has no songs yet. Add some with Edit setlists….'**
  String setlistNoSongs({required String name});

  /// No description provided for @songNotOnPedal.
  ///
  /// In en, this message translates to:
  /// **'{slot} is not on this pedal'**
  String songNotOnPedal({required String slot});

  /// No description provided for @previous.
  ///
  /// In en, this message translates to:
  /// **'Previous'**
  String get previous;

  /// No description provided for @next.
  ///
  /// In en, this message translates to:
  /// **'Next'**
  String get next;

  /// No description provided for @setlistsTitle.
  ///
  /// In en, this message translates to:
  /// **'Setlists'**
  String get setlistsTitle;

  /// No description provided for @done.
  ///
  /// In en, this message translates to:
  /// **'Done'**
  String get done;

  /// No description provided for @noSetlistsYet.
  ///
  /// In en, this message translates to:
  /// **'No setlists yet.'**
  String get noSetlistsYet;

  /// No description provided for @newSetlist.
  ///
  /// In en, this message translates to:
  /// **'New setlist'**
  String get newSetlist;

  /// No description provided for @removeSetlist.
  ///
  /// In en, this message translates to:
  /// **'Remove this setlist'**
  String get removeSetlist;

  /// No description provided for @setlistDefaultName.
  ///
  /// In en, this message translates to:
  /// **'Setlist {n}'**
  String setlistDefaultName({required int n});

  /// No description provided for @nameLabel.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameLabel;

  /// No description provided for @addPresetsHint.
  ///
  /// In en, this message translates to:
  /// **'Add the presets in the order you play them.'**
  String get addPresetsHint;

  /// No description provided for @noteHint.
  ///
  /// In en, this message translates to:
  /// **'Note (key, tempo, cue…)'**
  String get noteHint;

  /// No description provided for @removeFromSetlist.
  ///
  /// In en, this message translates to:
  /// **'Remove from the setlist'**
  String get removeFromSetlist;

  /// No description provided for @presetNumber.
  ///
  /// In en, this message translates to:
  /// **'Preset number'**
  String get presetNumber;

  /// No description provided for @rangeHint.
  ///
  /// In en, this message translates to:
  /// **'1 to {count}'**
  String rangeHint({required int count});

  /// No description provided for @rangeError.
  ///
  /// In en, this message translates to:
  /// **'From 1 to {count}'**
  String rangeError({required int count});

  /// No description provided for @add.
  ///
  /// In en, this message translates to:
  /// **'Add'**
  String get add;

  /// No description provided for @addOpenPreset.
  ///
  /// In en, this message translates to:
  /// **'Add the open preset ({slot})'**
  String addOpenPreset({required String slot});

  /// No description provided for @setlistPointsToSlot.
  ///
  /// In en, this message translates to:
  /// **'A song points to a slot, not to a sound: if the slot is written again, the song plays the new one.'**
  String get setlistPointsToSlot;

  /// No description provided for @languageSpanish.
  ///
  /// In en, this message translates to:
  /// **'Español'**
  String get languageSpanish;
}

class _AppLocalizationsDelegate
    extends LocalizationsDelegate<AppLocalizations> {
  const _AppLocalizationsDelegate();

  @override
  Future<AppLocalizations> load(Locale locale) {
    return SynchronousFuture<AppLocalizations>(lookupAppLocalizations(locale));
  }

  @override
  bool isSupported(Locale locale) =>
      <String>['en', 'es', 'pt'].contains(locale.languageCode);

  @override
  bool shouldReload(_AppLocalizationsDelegate old) => false;
}

AppLocalizations lookupAppLocalizations(Locale locale) {
  // Lookup logic when only language code is specified.
  switch (locale.languageCode) {
    case 'en':
      return AppLocalizationsEn();
    case 'es':
      return AppLocalizationsEs();
    case 'pt':
      return AppLocalizationsPt();
  }

  throw FlutterError(
    'AppLocalizations.delegate failed to load unsupported locale "$locale". This is likely '
    'an issue with the localizations generation tool. Please file an issue '
    'on GitHub with a reproducible sample app and the gen-l10n configuration '
    'that was used.',
  );
}

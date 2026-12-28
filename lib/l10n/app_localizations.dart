// ignore_for_file: deprecated_member_use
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

  /// No description provided for @cancel.
  ///
  /// In en, this message translates to:
  /// **'Cancel'**
  String get cancel;

  /// No description provided for @close.
  ///
  /// In en, this message translates to:
  /// **'Close'**
  String get close;

  /// No description provided for @goAction.
  ///
  /// In en, this message translates to:
  /// **'Go'**
  String get goAction;

  /// No description provided for @presetActions.
  ///
  /// In en, this message translates to:
  /// **'Preset actions'**
  String get presetActions;

  /// No description provided for @more.
  ///
  /// In en, this message translates to:
  /// **'More'**
  String get more;

  /// No description provided for @openFile.
  ///
  /// In en, this message translates to:
  /// **'Open file…'**
  String get openFile;

  /// No description provided for @saveFile.
  ///
  /// In en, this message translates to:
  /// **'Save file…'**
  String get saveFile;

  /// No description provided for @readAgain.
  ///
  /// In en, this message translates to:
  /// **'Read again from pedal'**
  String get readAgain;

  /// No description provided for @copyAsJson.
  ///
  /// In en, this message translates to:
  /// **'Copy preset as JSON'**
  String get copyAsJson;

  /// No description provided for @pasteFromJson.
  ///
  /// In en, this message translates to:
  /// **'Paste preset from JSON'**
  String get pasteFromJson;

  /// No description provided for @copyTo.
  ///
  /// In en, this message translates to:
  /// **'Copy to…'**
  String get copyTo;

  /// No description provided for @swapWith.
  ///
  /// In en, this message translates to:
  /// **'Swap with…'**
  String get swapWith;

  /// No description provided for @moveTo.
  ///
  /// In en, this message translates to:
  /// **'Move to…'**
  String get moveTo;

  /// No description provided for @keyboardShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Keyboard shortcuts'**
  String get keyboardShortcuts;

  /// No description provided for @settings.
  ///
  /// In en, this message translates to:
  /// **'Settings'**
  String get settings;

  /// No description provided for @aboutMenu.
  ///
  /// In en, this message translates to:
  /// **'About…'**
  String get aboutMenu;

  /// No description provided for @copiedAsJson.
  ///
  /// In en, this message translates to:
  /// **'{slot} copied as JSON.'**
  String copiedAsJson({required String slot});

  /// No description provided for @arrangeCopyTitle.
  ///
  /// In en, this message translates to:
  /// **'Copy {slot} to'**
  String arrangeCopyTitle({required String slot});

  /// No description provided for @arrangeSwapTitle.
  ///
  /// In en, this message translates to:
  /// **'Swap {slot} with'**
  String arrangeSwapTitle({required String slot});

  /// No description provided for @arrangeMoveTitle.
  ///
  /// In en, this message translates to:
  /// **'Move {slot} to'**
  String arrangeMoveTitle({required String slot});

  /// No description provided for @pickAnother.
  ///
  /// In en, this message translates to:
  /// **'Pick another preset'**
  String get pickAnother;

  /// No description provided for @replaceDetails.
  ///
  /// In en, this message translates to:
  /// **'Replace its name, labels and rating'**
  String get replaceDetails;

  /// No description provided for @moveShiftNote.
  ///
  /// In en, this message translates to:
  /// **'The presets in between shift by one slot. Names, labels and ratings go with them.'**
  String get moveShiftNote;

  /// No description provided for @swapNote.
  ///
  /// In en, this message translates to:
  /// **'Names, labels and ratings go with the presets.'**
  String get swapNote;

  /// No description provided for @copyAction.
  ///
  /// In en, this message translates to:
  /// **'Copy'**
  String get copyAction;

  /// No description provided for @swapAction.
  ///
  /// In en, this message translates to:
  /// **'Swap'**
  String get swapAction;

  /// No description provided for @moveAction.
  ///
  /// In en, this message translates to:
  /// **'Move'**
  String get moveAction;

  /// No description provided for @pastedInto.
  ///
  /// In en, this message translates to:
  /// **'Pasted into {slot}. Nothing is on the pedal until you write it.'**
  String pastedInto({required String slot});

  /// No description provided for @couldNotPaste.
  ///
  /// In en, this message translates to:
  /// **'Could not paste: {reason}'**
  String couldNotPaste({required String reason});

  /// No description provided for @couldNotReadClipboard.
  ///
  /// In en, this message translates to:
  /// **'Could not read the clipboard: {reason}'**
  String couldNotReadClipboard({required String reason});

  /// No description provided for @discardChanges.
  ///
  /// In en, this message translates to:
  /// **'Discard changes'**
  String get discardChanges;

  /// No description provided for @writeOnePreset.
  ///
  /// In en, this message translates to:
  /// **'Write 1 preset to pedal'**
  String get writeOnePreset;

  /// No description provided for @writeNPresets.
  ///
  /// In en, this message translates to:
  /// **'Write {count} presets to pedal'**
  String writeNPresets({required int count});

  /// No description provided for @writeToPedal.
  ///
  /// In en, this message translates to:
  /// **'Write to pedal…'**
  String get writeToPedal;

  /// No description provided for @viewingBackup.
  ///
  /// In en, this message translates to:
  /// **'Viewing a backup from {when}, not the pedal. Nothing changes on the pedal until you restore it.'**
  String viewingBackup({required String when});

  /// No description provided for @backToPedal.
  ///
  /// In en, this message translates to:
  /// **'Back to the pedal'**
  String get backToPedal;

  /// No description provided for @restoreToPedal.
  ///
  /// In en, this message translates to:
  /// **'Restore to pedal…'**
  String get restoreToPedal;

  /// No description provided for @emptyTitle.
  ///
  /// In en, this message translates to:
  /// **'Edit your 80 presets'**
  String get emptyTitle;

  /// No description provided for @emptyWithPedal.
  ///
  /// In en, this message translates to:
  /// **'Read them from the pedal, change models, knobs, the signal chain and the EQ, then write back only what changed. You can also open a backup file.'**
  String get emptyWithPedal;

  /// No description provided for @emptyNoPedal.
  ///
  /// In en, this message translates to:
  /// **'Connect the pedal to read its presets, or open a backup file to edit it without the pedal.'**
  String get emptyNoPedal;

  /// No description provided for @goToPreset.
  ///
  /// In en, this message translates to:
  /// **'Go to preset'**
  String get goToPreset;

  /// No description provided for @shPrevPreset.
  ///
  /// In en, this message translates to:
  /// **'Previous preset'**
  String get shPrevPreset;

  /// No description provided for @shNextPreset.
  ///
  /// In en, this message translates to:
  /// **'Next preset'**
  String get shNextPreset;

  /// No description provided for @shTenPresets.
  ///
  /// In en, this message translates to:
  /// **'10 presets back or ahead'**
  String get shTenPresets;

  /// No description provided for @shFirstLast.
  ///
  /// In en, this message translates to:
  /// **'First or last preset'**
  String get shFirstLast;

  /// No description provided for @shGoToNumber.
  ///
  /// In en, this message translates to:
  /// **'Go to a preset by number'**
  String get shGoToNumber;

  /// No description provided for @shOpenBlock.
  ///
  /// In en, this message translates to:
  /// **'Open a block, counting from the left of the chain'**
  String get shOpenBlock;

  /// No description provided for @shToggleBlock.
  ///
  /// In en, this message translates to:
  /// **'Turn the open block on or off'**
  String get shToggleBlock;

  /// No description provided for @shPrevNextModel.
  ///
  /// In en, this message translates to:
  /// **'Previous or next model of the open block'**
  String get shPrevNextModel;

  /// No description provided for @shFilter.
  ///
  /// In en, this message translates to:
  /// **'Filter the presets'**
  String get shFilter;

  /// No description provided for @shClearFilter.
  ///
  /// In en, this message translates to:
  /// **'Clear the filter'**
  String get shClearFilter;

  /// No description provided for @shCopyJson.
  ///
  /// In en, this message translates to:
  /// **'Copy the preset as JSON'**
  String get shCopyJson;

  /// No description provided for @shPasteJson.
  ///
  /// In en, this message translates to:
  /// **'Paste a preset from JSON'**
  String get shPasteJson;

  /// No description provided for @shOpenFile.
  ///
  /// In en, this message translates to:
  /// **'Open a file'**
  String get shOpenFile;

  /// No description provided for @shWritePedal.
  ///
  /// In en, this message translates to:
  /// **'Write to the pedal'**
  String get shWritePedal;

  /// No description provided for @shSaveFile.
  ///
  /// In en, this message translates to:
  /// **'Save to a file'**
  String get shSaveFile;

  /// No description provided for @shDiscardAll.
  ///
  /// In en, this message translates to:
  /// **'Discard all changes'**
  String get shDiscardAll;

  /// No description provided for @shReadAgain.
  ///
  /// In en, this message translates to:
  /// **'Read again from the pedal'**
  String get shReadAgain;

  /// No description provided for @shZoom.
  ///
  /// In en, this message translates to:
  /// **'Zoom in, out or back to 100%'**
  String get shZoom;

  /// No description provided for @shShowShortcuts.
  ///
  /// In en, this message translates to:
  /// **'Show these shortcuts'**
  String get shShowShortcuts;

  /// No description provided for @shortcutsNote.
  ///
  /// In en, this message translates to:
  /// **'Moving between presets follows the filter, except F2. Arrows change presets unless a knob or text field has focus.'**
  String get shortcutsNote;

  /// No description provided for @differsFromPedal.
  ///
  /// In en, this message translates to:
  /// **'Differs from the pedal'**
  String get differsFromPedal;

  /// No description provided for @presetVolume.
  ///
  /// In en, this message translates to:
  /// **'Preset volume'**
  String get presetVolume;

  /// No description provided for @chainOrderHint.
  ///
  /// In en, this message translates to:
  /// **'The pedal keeps FX and AMP at the start of the chain; the other four can go in any order.'**
  String get chainOrderHint;

  /// No description provided for @keyHint.
  ///
  /// In en, this message translates to:
  /// **'Key {key}'**
  String keyHint({required String key});

  /// No description provided for @eqNotWritable.
  ///
  /// In en, this message translates to:
  /// **'Stored in a form this app cannot write back ({bytes}). It is kept as it is.'**
  String eqNotWritable({required String bytes});

  /// No description provided for @resetEq.
  ///
  /// In en, this message translates to:
  /// **'Reset EQ (off, flat)'**
  String get resetEq;

  /// No description provided for @arrangedCopied.
  ///
  /// In en, this message translates to:
  /// **'{from} copied to {to}'**
  String arrangedCopied({required String from, required String to});

  /// No description provided for @arrangedSwapped.
  ///
  /// In en, this message translates to:
  /// **'{from} and {to} swapped'**
  String arrangedSwapped({required String from, required String to});

  /// No description provided for @arrangedMoved.
  ///
  /// In en, this message translates to:
  /// **'{from} moved to {to}'**
  String arrangedMoved({required String from, required String to});

  /// No description provided for @arrangedDone.
  ///
  /// In en, this message translates to:
  /// **'{done}. Nothing is on the pedal until you write it.'**
  String arrangedDone({required String done});

  /// No description provided for @arrangedDoneNoEq.
  ///
  /// In en, this message translates to:
  /// **'{done}, except the EQ (kept as stored). Nothing is on the pedal until you write it.'**
  String arrangedDoneNoEq({required String done});

  /// No description provided for @editMetaTooltip.
  ///
  /// In en, this message translates to:
  /// **'Name, labels and rating'**
  String get editMetaTooltip;

  /// No description provided for @addAName.
  ///
  /// In en, this message translates to:
  /// **'Add a name'**
  String get addAName;

  /// No description provided for @noName.
  ///
  /// In en, this message translates to:
  /// **'No name'**
  String get noName;

  /// No description provided for @filterPresets.
  ///
  /// In en, this message translates to:
  /// **'Filter presets'**
  String get filterPresets;

  /// No description provided for @filterPresetsOn.
  ///
  /// In en, this message translates to:
  /// **'Filter presets (on)'**
  String get filterPresetsOn;

  /// No description provided for @nameField.
  ///
  /// In en, this message translates to:
  /// **'Name'**
  String get nameField;

  /// No description provided for @nameFieldHint.
  ///
  /// In en, this message translates to:
  /// **'A short name for this sound'**
  String get nameFieldHint;

  /// No description provided for @descriptionField.
  ///
  /// In en, this message translates to:
  /// **'Description'**
  String get descriptionField;

  /// No description provided for @descriptionHint.
  ///
  /// In en, this message translates to:
  /// **'How it sounds and how it is built'**
  String get descriptionHint;

  /// No description provided for @genresTitle.
  ///
  /// In en, this message translates to:
  /// **'Genres'**
  String get genresTitle;

  /// No description provided for @usesTitle.
  ///
  /// In en, this message translates to:
  /// **'Usage'**
  String get usesTitle;

  /// No description provided for @tagsTitle.
  ///
  /// In en, this message translates to:
  /// **'Tags'**
  String get tagsTitle;

  /// No description provided for @genreNoun.
  ///
  /// In en, this message translates to:
  /// **'genre'**
  String get genreNoun;

  /// No description provided for @useNoun.
  ///
  /// In en, this message translates to:
  /// **'use'**
  String get useNoun;

  /// No description provided for @tagNoun.
  ///
  /// In en, this message translates to:
  /// **'tag'**
  String get tagNoun;

  /// No description provided for @addThing.
  ///
  /// In en, this message translates to:
  /// **'Add {thing}'**
  String addThing({required String thing});

  /// No description provided for @newThing.
  ///
  /// In en, this message translates to:
  /// **'New {thing}'**
  String newThing({required String thing});

  /// No description provided for @change.
  ///
  /// In en, this message translates to:
  /// **'Change'**
  String get change;

  /// No description provided for @pickThings.
  ///
  /// In en, this message translates to:
  /// **'Pick {things}'**
  String pickThings({required String things});

  /// No description provided for @notRated.
  ///
  /// In en, this message translates to:
  /// **'Not rated'**
  String get notRated;

  /// No description provided for @ratedOfFive.
  ///
  /// In en, this message translates to:
  /// **'Rated {stars} of 5'**
  String ratedOfFive({required int stars});

  /// No description provided for @ratingOfFive.
  ///
  /// In en, this message translates to:
  /// **'{stars} of 5'**
  String ratingOfFive({required int stars});

  /// No description provided for @clearRating.
  ///
  /// In en, this message translates to:
  /// **'Clear the rating'**
  String get clearRating;

  /// No description provided for @removeQuoted.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{label}\"'**
  String removeQuoted({required String label});

  /// No description provided for @removeQuotedQuestion.
  ///
  /// In en, this message translates to:
  /// **'Remove \"{label}\"?'**
  String removeQuotedQuestion({required String label});

  /// No description provided for @removeAction.
  ///
  /// In en, this message translates to:
  /// **'Remove'**
  String get removeAction;

  /// No description provided for @losesOne.
  ///
  /// In en, this message translates to:
  /// **'1 preset has it; it loses the {thing}.'**
  String losesOne({required String thing});

  /// No description provided for @losesMany.
  ///
  /// In en, this message translates to:
  /// **'{count} presets have it; they lose the {thing}.'**
  String losesMany({required int count, required String thing});

  /// No description provided for @ratingTitle.
  ///
  /// In en, this message translates to:
  /// **'Rating'**
  String get ratingTitle;

  /// No description provided for @anyRating.
  ///
  /// In en, this message translates to:
  /// **'Any'**
  String get anyRating;

  /// No description provided for @fiveStars.
  ///
  /// In en, this message translates to:
  /// **'5 stars'**
  String get fiveStars;

  /// No description provided for @clear.
  ///
  /// In en, this message translates to:
  /// **'Clear'**
  String get clear;

  /// No description provided for @filterExplain.
  ///
  /// In en, this message translates to:
  /// **'Any value within a group, every group at once. {shown} of {total} presets match.'**
  String filterExplain({required int shown, required int total});

  /// No description provided for @libraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Library'**
  String get libraryTitle;

  /// No description provided for @libraryAmpHint.
  ///
  /// In en, this message translates to:
  /// **'Your amp captures: A2 .nam files from TONE3000. The pedal plays their small (Lite) model.'**
  String get libraryAmpHint;

  /// No description provided for @libraryCabHint.
  ///
  /// In en, this message translates to:
  /// **'Your IRs: WAV files, converted to what the pedal plays (44.1 kHz, mono, {samples} samples).'**
  String libraryCabHint({required int samples});

  /// No description provided for @ampsTab.
  ///
  /// In en, this message translates to:
  /// **'Amps'**
  String get ampsTab;

  /// No description provided for @cabsTab.
  ///
  /// In en, this message translates to:
  /// **'Cabinets'**
  String get cabsTab;

  /// No description provided for @yourFiles.
  ///
  /// In en, this message translates to:
  /// **'Your files'**
  String get yourFiles;

  /// No description provided for @yourFilesN.
  ///
  /// In en, this message translates to:
  /// **'Your files ({count})'**
  String yourFilesN({required int count});

  /// No description provided for @addNamFiles.
  ///
  /// In en, this message translates to:
  /// **'Add .nam files…'**
  String get addNamFiles;

  /// No description provided for @addWavFiles.
  ///
  /// In en, this message translates to:
  /// **'Add WAV files…'**
  String get addWavFiles;

  /// No description provided for @getCapturesFull.
  ///
  /// In en, this message translates to:
  /// **'Get captures from TONE3000'**
  String get getCapturesFull;

  /// No description provided for @getIrsFull.
  ///
  /// In en, this message translates to:
  /// **'Get IRs from TONE3000'**
  String get getIrsFull;

  /// No description provided for @getCapturesFrom.
  ///
  /// In en, this message translates to:
  /// **'Get captures from'**
  String get getCapturesFrom;

  /// No description provided for @getIrsFrom.
  ///
  /// In en, this message translates to:
  /// **'Get IRs from'**
  String get getIrsFrom;

  /// No description provided for @noCapturesYet.
  ///
  /// In en, this message translates to:
  /// **'No captures yet'**
  String get noCapturesYet;

  /// No description provided for @noIrsYet.
  ///
  /// In en, this message translates to:
  /// **'No IRs yet'**
  String get noIrsYet;

  /// No description provided for @addNamHint.
  ///
  /// In en, this message translates to:
  /// **'Add the .nam files you downloaded; they are copied into the library, so the originals can go.'**
  String get addNamHint;

  /// No description provided for @addWavHint.
  ///
  /// In en, this message translates to:
  /// **'Add your WAV files; they are copied into the library, so the originals can go.'**
  String get addWavHint;

  /// No description provided for @sendToPedal.
  ///
  /// In en, this message translates to:
  /// **'Send to pedal…'**
  String get sendToPedal;

  /// No description provided for @renameMenu.
  ///
  /// In en, this message translates to:
  /// **'Rename…'**
  String get renameMenu;

  /// No description provided for @deleteFromLibraryMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete from library…'**
  String get deleteFromLibraryMenu;

  /// No description provided for @inSlot.
  ///
  /// In en, this message translates to:
  /// **'In slot {slots}'**
  String inSlot({required String slots});

  /// No description provided for @inSlots.
  ///
  /// In en, this message translates to:
  /// **'In slots {slots}'**
  String inSlots({required String slots});

  /// No description provided for @onThePedal.
  ///
  /// In en, this message translates to:
  /// **'On the pedal'**
  String get onThePedal;

  /// No description provided for @readFromPedal.
  ///
  /// In en, this message translates to:
  /// **'Read from pedal'**
  String get readFromPedal;

  /// No description provided for @readAgainShort.
  ///
  /// In en, this message translates to:
  /// **'Read again'**
  String get readAgainShort;

  /// No description provided for @ampSlots.
  ///
  /// In en, this message translates to:
  /// **'AMP slots'**
  String get ampSlots;

  /// No description provided for @cabSlots.
  ///
  /// In en, this message translates to:
  /// **'CAB slots'**
  String get cabSlots;

  /// No description provided for @readSlotNamesHint.
  ///
  /// In en, this message translates to:
  /// **'Read the slot names from the pedal to start.'**
  String get readSlotNamesHint;

  /// No description provided for @connectToSeeSlots.
  ///
  /// In en, this message translates to:
  /// **'Connect the pedal to see its {block} slots.'**
  String connectToSeeSlots({required String block});

  /// No description provided for @fromYourLibrary.
  ///
  /// In en, this message translates to:
  /// **'From your library: {name}'**
  String fromYourLibrary({required String name});

  /// No description provided for @loadFromLibrary.
  ///
  /// In en, this message translates to:
  /// **'Load from library…'**
  String get loadFromLibrary;

  /// No description provided for @sendToWhichSlot.
  ///
  /// In en, this message translates to:
  /// **'Send \"{file}\" to which {block} slot?'**
  String sendToWhichSlot({required String file, required String block});

  /// No description provided for @fromNameParen.
  ///
  /// In en, this message translates to:
  /// **'(from {name})'**
  String fromNameParen({required String name});

  /// No description provided for @putWhichFile.
  ///
  /// In en, this message translates to:
  /// **'Put which file in {block} slot {slot}?'**
  String putWhichFile({required String block, required int slot});

  /// No description provided for @replaceSlotTitle.
  ///
  /// In en, this message translates to:
  /// **'Replace {block} slot {slot}?'**
  String replaceSlotTitle({required String block, required int slot});

  /// No description provided for @replaceWarnAmp.
  ///
  /// In en, this message translates to:
  /// **'\"{current}\" is replaced for good: the app cannot read models back from the pedal. Presets that use this slot will play the new model.'**
  String replaceWarnAmp({required String current});

  /// No description provided for @replaceWarnCab.
  ///
  /// In en, this message translates to:
  /// **'\"{current}\" is replaced for good: the app cannot read IRs back from the pedal. Presets that use this slot will play the new IR.'**
  String replaceWarnCab({required String current});

  /// No description provided for @nameOnPedal.
  ///
  /// In en, this message translates to:
  /// **'Name on the pedal'**
  String get nameOnPedal;

  /// No description provided for @replaceAction.
  ///
  /// In en, this message translates to:
  /// **'Replace'**
  String get replaceAction;

  /// No description provided for @renameAction.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameAction;

  /// No description provided for @nameInLibrary.
  ///
  /// In en, this message translates to:
  /// **'Name in the library'**
  String get nameInLibrary;

  /// No description provided for @deleteFromLibraryTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete \"{name}\" from the library?'**
  String deleteFromLibraryTitle({required String name});

  /// No description provided for @deleteFromLibraryWarn.
  ///
  /// In en, this message translates to:
  /// **'The file is deleted from this computer. Pedal slots that have it keep playing it.'**
  String get deleteFromLibraryWarn;

  /// No description provided for @deleteAction.
  ///
  /// In en, this message translates to:
  /// **'Delete'**
  String get deleteAction;

  /// No description provided for @deleteBackupTitle.
  ///
  /// In en, this message translates to:
  /// **'Delete backup \"{name}\"?'**
  String deleteBackupTitle({required String name});

  /// No description provided for @deleteBackupWarn.
  ///
  /// In en, this message translates to:
  /// **'The file is deleted from this computer. This cannot be undone.'**
  String get deleteBackupWarn;

  /// No description provided for @couldNotDelete.
  ///
  /// In en, this message translates to:
  /// **'Could not delete {name}: {reason}'**
  String couldNotDelete({required String name, required String reason});

  /// No description provided for @backupsTitle.
  ///
  /// In en, this message translates to:
  /// **'Backups'**
  String get backupsTitle;

  /// No description provided for @backupsHint.
  ///
  /// In en, this message translates to:
  /// **'Kept in Documents/Pocket AMP Tools. The app adds one before every firmware update.'**
  String get backupsHint;

  /// No description provided for @backUpNow.
  ///
  /// In en, this message translates to:
  /// **'Back up the pedal now'**
  String get backUpNow;

  /// No description provided for @couldNotListBackups.
  ///
  /// In en, this message translates to:
  /// **'Could not list the backups: {reason}'**
  String couldNotListBackups({required String reason});

  /// No description provided for @noBackupsYet.
  ///
  /// In en, this message translates to:
  /// **'No backups yet.'**
  String get noBackupsYet;

  /// No description provided for @noBackupsHint.
  ///
  /// In en, this message translates to:
  /// **'Back up the pedal now, or let the app do it: it keeps a copy before every firmware update.'**
  String get noBackupsHint;

  /// No description provided for @deleteBackupTooltip.
  ///
  /// In en, this message translates to:
  /// **'Delete backup'**
  String get deleteBackupTooltip;

  /// No description provided for @rawCopyNote.
  ///
  /// In en, this message translates to:
  /// **'Raw copy from older firmware: P01–P79 can be restored; P80 and the EQ stay as they are on the pedal.'**
  String get rawCopyNote;

  /// No description provided for @restoreMenu.
  ///
  /// In en, this message translates to:
  /// **'Restore…'**
  String get restoreMenu;

  /// No description provided for @notReadable.
  ///
  /// In en, this message translates to:
  /// **'Not readable: {reason}'**
  String notReadable({required String reason});

  /// No description provided for @actions.
  ///
  /// In en, this message translates to:
  /// **'Actions'**
  String get actions;

  /// No description provided for @openInEditor.
  ///
  /// In en, this message translates to:
  /// **'Open in editor'**
  String get openInEditor;

  /// No description provided for @deleteMenu.
  ///
  /// In en, this message translates to:
  /// **'Delete…'**
  String get deleteMenu;

  /// No description provided for @syncGotThrough.
  ///
  /// In en, this message translates to:
  /// **'Sync now gets through {firewall}, from home and office networks only.'**
  String syncGotThrough({required String firewall});

  /// No description provided for @firewallNotChanged.
  ///
  /// In en, this message translates to:
  /// **'The firewall was not changed. {reason}'**
  String firewallNotChanged({required String reason});

  /// No description provided for @firewallIsOn.
  ///
  /// In en, this message translates to:
  /// **'The {firewall} firewall is on'**
  String firewallIsOn({required String firewall});

  /// No description provided for @firewallExplain.
  ///
  /// In en, this message translates to:
  /// **'It keeps other devices from finding and reaching this one. Letting sync through opens port {port} to home and office networks only (private addresses), never to the internet. The system asks for your password.'**
  String firewallExplain({required int port});

  /// No description provided for @letSyncThrough.
  ///
  /// In en, this message translates to:
  /// **'Let sync through'**
  String get letSyncThrough;

  /// No description provided for @wantsToPair.
  ///
  /// In en, this message translates to:
  /// **'{name} wants to pair'**
  String wantsToPair({required String name});

  /// No description provided for @pairWith.
  ///
  /// In en, this message translates to:
  /// **'Pair with {name}'**
  String pairWith({required String name});

  /// No description provided for @checkSameCode.
  ///
  /// In en, this message translates to:
  /// **'Check that {name} shows this same code:'**
  String checkSameCode({required String name});

  /// No description provided for @codesDifferHint.
  ///
  /// In en, this message translates to:
  /// **'If the codes differ, cancel: another device may be in the way.'**
  String get codesDifferHint;

  /// No description provided for @codesMatch.
  ///
  /// In en, this message translates to:
  /// **'Codes match'**
  String get codesMatch;

  /// No description provided for @notPairedNo.
  ///
  /// In en, this message translates to:
  /// **'Not paired: one of the two devices said no.'**
  String get notPairedNo;

  /// No description provided for @pairedWith.
  ///
  /// In en, this message translates to:
  /// **'Paired with {name}. They now stay in sync while the app is open on both.'**
  String pairedWith({required String name});

  /// No description provided for @notPairedError.
  ///
  /// In en, this message translates to:
  /// **'Not paired: {reason}'**
  String notPairedError({required String reason});

  /// No description provided for @forgetTitle.
  ///
  /// In en, this message translates to:
  /// **'Forget {name}?'**
  String forgetTitle({required String name});

  /// No description provided for @forgetWarn.
  ///
  /// In en, this message translates to:
  /// **'This device stops syncing with it. Nothing is deleted on either. Forget this device on the other one too, or pair them again.'**
  String get forgetWarn;

  /// No description provided for @forgetAction.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get forgetAction;

  /// No description provided for @nameOfThisDevice.
  ///
  /// In en, this message translates to:
  /// **'Name of this device'**
  String get nameOfThisDevice;

  /// No description provided for @save.
  ///
  /// In en, this message translates to:
  /// **'Save'**
  String get save;

  /// No description provided for @firewallHintLinux.
  ///
  /// In en, this message translates to:
  /// **'Nothing after a minute? A firewall may be blocking it: allow port {port}, TCP and UDP (with ufw: sudo ufw allow {port}).'**
  String firewallHintLinux({required int port});

  /// No description provided for @firewallHintDesktop.
  ///
  /// In en, this message translates to:
  /// **'If the system asks whether Pocket AMP Tools may use the network, allow it.'**
  String get firewallHintDesktop;

  /// No description provided for @justNow.
  ///
  /// In en, this message translates to:
  /// **'just now'**
  String get justNow;

  /// No description provided for @minutesAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} min ago'**
  String minutesAgo({required int n});

  /// No description provided for @hoursAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} h ago'**
  String hoursAgo({required int n});

  /// No description provided for @daysAgo.
  ///
  /// In en, this message translates to:
  /// **'{n} d ago'**
  String daysAgo({required int n});

  /// No description provided for @syncDevicesTitle.
  ///
  /// In en, this message translates to:
  /// **'Sync devices'**
  String get syncDevicesTitle;

  /// No description provided for @keepInSync.
  ///
  /// In en, this message translates to:
  /// **'Keep my devices in sync'**
  String get keepInSync;

  /// No description provided for @keepInSyncHelp.
  ///
  /// In en, this message translates to:
  /// **'While the app is open on them, devices paired on this network share the library, preset backups and preset names, notes and ratings, by themselves. Nothing leaves your network; keys, sign-ins and settings stay on each device.'**
  String get keepInSyncHelp;

  /// No description provided for @howOthersSeeThis.
  ///
  /// In en, this message translates to:
  /// **'How other devices see this one'**
  String get howOthersSeeThis;

  /// No description provided for @renameTooltip.
  ///
  /// In en, this message translates to:
  /// **'Rename'**
  String get renameTooltip;

  /// No description provided for @pairedDevices.
  ///
  /// In en, this message translates to:
  /// **'Paired devices'**
  String get pairedDevices;

  /// No description provided for @noneYetPair.
  ///
  /// In en, this message translates to:
  /// **'None yet. Pair one below.'**
  String get noneYetPair;

  /// No description provided for @onThisNetwork.
  ///
  /// In en, this message translates to:
  /// **'On this network'**
  String get onThisNetwork;

  /// No description provided for @notInSight.
  ///
  /// In en, this message translates to:
  /// **'Not in sight (the app is closed or it is on another network)'**
  String get notInSight;

  /// No description provided for @lastSynced.
  ///
  /// In en, this message translates to:
  /// **'last synced {when}'**
  String lastSynced({required String when});

  /// No description provided for @forgetTooltip.
  ///
  /// In en, this message translates to:
  /// **'Forget'**
  String get forgetTooltip;

  /// No description provided for @otherDevicesOnNetwork.
  ///
  /// In en, this message translates to:
  /// **'Other devices on this network'**
  String get otherDevicesOnNetwork;

  /// No description provided for @lookingForDevices.
  ///
  /// In en, this message translates to:
  /// **'Looking… Open this page on the other device, on the same Wi-Fi, with sync on.'**
  String get lookingForDevices;

  /// No description provided for @pairAction.
  ///
  /// In en, this message translates to:
  /// **'Pair'**
  String get pairAction;

  /// No description provided for @toneSignInAgain.
  ///
  /// In en, this message translates to:
  /// **'TONE3000 asked you to sign in again.'**
  String get toneSignInAgain;

  /// No description provided for @toneNoIr.
  ///
  /// In en, this message translates to:
  /// **'This tone has no IR to get.'**
  String get toneNoIr;

  /// No description provided for @toneNoCapture.
  ///
  /// In en, this message translates to:
  /// **'This tone has no A2 NAM capture to get.'**
  String get toneNoCapture;

  /// No description provided for @toneAddedToLibrary.
  ///
  /// In en, this message translates to:
  /// **'Added \"{name}\" to your library.'**
  String toneAddedToLibrary({required String name});

  /// No description provided for @toneHoldsCab.
  ///
  /// In en, this message translates to:
  /// **' It holds its cabinet: presets that play it get their CAB block turned off.'**
  String get toneHoldsCab;

  /// No description provided for @whichIrOf.
  ///
  /// In en, this message translates to:
  /// **'Which IR of \"{title}\"?'**
  String whichIrOf({required String title});

  /// No description provided for @whichCaptureOf.
  ///
  /// In en, this message translates to:
  /// **'Which capture of \"{title}\"?'**
  String whichCaptureOf({required String title});

  /// No description provided for @linkCopied.
  ///
  /// In en, this message translates to:
  /// **'Link copied: open it in your browser.'**
  String get linkCopied;

  /// No description provided for @toneIrsTitle.
  ///
  /// In en, this message translates to:
  /// **'IRs'**
  String get toneIrsTitle;

  /// No description provided for @toneCapturesTitle.
  ///
  /// In en, this message translates to:
  /// **'Captures'**
  String get toneCapturesTitle;

  /// No description provided for @signOut.
  ///
  /// In en, this message translates to:
  /// **'Sign out'**
  String get signOut;

  /// No description provided for @poweredBy.
  ///
  /// In en, this message translates to:
  /// **'Powered by TONE3000 · tone3000.com'**
  String get poweredBy;

  /// No description provided for @toneWelcomeIr.
  ///
  /// In en, this message translates to:
  /// **'TONE3000 hosts free amp captures and IRs made by its community. Sign in with your account there to see what is trending, search, and put IRs in your library without leaving the app.'**
  String get toneWelcomeIr;

  /// No description provided for @toneWelcomeCapture.
  ///
  /// In en, this message translates to:
  /// **'TONE3000 hosts free amp captures and IRs made by its community. Sign in with your account there to see what is trending, search, and put A2 captures in your library without leaving the app.'**
  String get toneWelcomeCapture;

  /// No description provided for @toneApproveNote.
  ///
  /// In en, this message translates to:
  /// **'You approve the sign-in on tone3000.com; the app never sees your password. It only reads your lists and downloads what you pick.'**
  String get toneApproveNote;

  /// No description provided for @signInWithTone.
  ///
  /// In en, this message translates to:
  /// **'Sign in with TONE3000'**
  String get signInWithTone;

  /// No description provided for @approveWithCode.
  ///
  /// In en, this message translates to:
  /// **'Approve the sign-in on TONE3000 with this code:'**
  String get approveWithCode;

  /// No description provided for @openTone3000.
  ///
  /// In en, this message translates to:
  /// **'Open TONE3000'**
  String get openTone3000;

  /// No description provided for @waitingApprove.
  ///
  /// In en, this message translates to:
  /// **'Waiting for you to approve. You can use a phone or another computer for it.'**
  String get waitingApprove;

  /// No description provided for @toneSearchHint.
  ///
  /// In en, this message translates to:
  /// **'Search TONE3000: an amp, a pedal, a creator…'**
  String get toneSearchHint;

  /// No description provided for @toneNothingHere.
  ///
  /// In en, this message translates to:
  /// **'Nothing here for the pedal'**
  String get toneNothingHere;

  /// No description provided for @toneNoMatchIr.
  ///
  /// In en, this message translates to:
  /// **'No IR matches \"{query}\".'**
  String toneNoMatchIr({required String query});

  /// No description provided for @toneNoMatchCapture.
  ///
  /// In en, this message translates to:
  /// **'No A2 NAM capture matches \"{query}\".'**
  String toneNoMatchCapture({required String query});

  /// No description provided for @toneFavoriteIr.
  ///
  /// In en, this message translates to:
  /// **'Favorite a tone on tone3000.com and it shows up here. The pedal takes IRs.'**
  String get toneFavoriteIr;

  /// No description provided for @toneFavoriteCapture.
  ///
  /// In en, this message translates to:
  /// **'Favorite a tone on tone3000.com and it shows up here. The pedal takes A2 NAM captures.'**
  String get toneFavoriteCapture;

  /// No description provided for @toneEmptyListIr.
  ///
  /// In en, this message translates to:
  /// **'This list has no IR right now.'**
  String get toneEmptyListIr;

  /// No description provided for @toneEmptyListCapture.
  ///
  /// In en, this message translates to:
  /// **'This list has no A2 NAM capture right now.'**
  String get toneEmptyListCapture;

  /// No description provided for @toneHiddenIrs.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other tone is not shown: only IRs are listed here.} other{{count} other tones are not shown: only IRs are listed here.}}'**
  String toneHiddenIrs({required int count});

  /// No description provided for @toneHiddenCaptures.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 other tone is not shown: the pedal takes A2 NAM captures only.} other{{count} other tones are not shown: the pedal takes A2 NAM captures only.}}'**
  String toneHiddenCaptures({required int count});

  /// No description provided for @showMore.
  ///
  /// In en, this message translates to:
  /// **'Show more'**
  String get showMore;

  /// No description provided for @byCreator.
  ///
  /// In en, this message translates to:
  /// **'by {creator}'**
  String byCreator({required String creator});

  /// No description provided for @seeOnTone3000.
  ///
  /// In en, this message translates to:
  /// **'See it on TONE3000'**
  String get seeOnTone3000;

  /// No description provided for @getAction.
  ///
  /// In en, this message translates to:
  /// **'Get'**
  String get getAction;

  /// No description provided for @listTrending.
  ///
  /// In en, this message translates to:
  /// **'Trending'**
  String get listTrending;

  /// No description provided for @listLatest.
  ///
  /// In en, this message translates to:
  /// **'Latest'**
  String get listLatest;

  /// No description provided for @listFavorites.
  ///
  /// In en, this message translates to:
  /// **'Favorites'**
  String get listFavorites;

  /// No description provided for @listDownloaded.
  ///
  /// In en, this message translates to:
  /// **'Downloaded'**
  String get listDownloaded;

  /// No description provided for @listMine.
  ///
  /// In en, this message translates to:
  /// **'Mine'**
  String get listMine;

  /// No description provided for @closeTheApp.
  ///
  /// In en, this message translates to:
  /// **'Close the app?'**
  String get closeTheApp;

  /// No description provided for @pedalBeingUpdated.
  ///
  /// In en, this message translates to:
  /// **'The pedal is being updated'**
  String get pedalBeingUpdated;

  /// No description provided for @appBusyWithPedal.
  ///
  /// In en, this message translates to:
  /// **'The app is busy with the pedal ({task})'**
  String appBusyWithPedal({required String task});

  /// No description provided for @closingBrick.
  ///
  /// In en, this message translates to:
  /// **'Closing now can leave the pedal unusable. Wait until the app says it is done.'**
  String get closingBrick;

  /// No description provided for @closingHalfWrite.
  ///
  /// In en, this message translates to:
  /// **'Closing now can leave a write half done. Wait until the app says it is done.'**
  String get closingHalfWrite;

  /// No description provided for @closeAnyway.
  ///
  /// In en, this message translates to:
  /// **'Close anyway'**
  String get closeAnyway;

  /// No description provided for @keepItOpen.
  ///
  /// In en, this message translates to:
  /// **'Keep it open'**
  String get keepItOpen;

  /// No description provided for @unsavedEdits.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{1 edited preset is not written or saved. Write it to the pedal, or save it to a file, to keep it.} other{{count} edited presets are not written or saved. Write them to the pedal, or save them to a file, to keep them.}}'**
  String unsavedEdits({required int count});

  /// No description provided for @discardMyEdits.
  ///
  /// In en, this message translates to:
  /// **'Discard my edits'**
  String get discardMyEdits;

  /// No description provided for @keepEditing.
  ///
  /// In en, this message translates to:
  /// **'Keep editing'**
  String get keepEditing;

  /// No description provided for @sendErrorReports.
  ///
  /// In en, this message translates to:
  /// **'Send error reports?'**
  String get sendErrorReports;

  /// No description provided for @dontSend.
  ///
  /// In en, this message translates to:
  /// **'Don\'t send'**
  String get dontSend;

  /// No description provided for @keepSending.
  ///
  /// In en, this message translates to:
  /// **'Keep sending'**
  String get keepSending;

  /// No description provided for @sendReports.
  ///
  /// In en, this message translates to:
  /// **'Send reports'**
  String get sendReports;

  /// No description provided for @pedalDisconnectedEdits.
  ///
  /// In en, this message translates to:
  /// **'The pedal was disconnected. Edits stay here; connect it again and detect it to go on.'**
  String get pedalDisconnectedEdits;

  /// No description provided for @readPresetsAgainQ.
  ///
  /// In en, this message translates to:
  /// **'Read the presets again?'**
  String get readPresetsAgainQ;

  /// No description provided for @taskReadingPresets.
  ///
  /// In en, this message translates to:
  /// **'Reading presets'**
  String get taskReadingPresets;

  /// No description provided for @readFromAt.
  ///
  /// In en, this message translates to:
  /// **'Read from {identity} at {time}'**
  String readFromAt({required String identity, required String time});

  /// No description provided for @readOldFirmware.
  ///
  /// In en, this message translates to:
  /// **'Read P01-P79. This firmware has no EQ and cannot read P80, so both are left out; its presets are only shown, not edited. Raw copy kept at {path}.'**
  String readOldFirmware({required String path});

  /// No description provided for @presetsWrongLayout.
  ///
  /// In en, this message translates to:
  /// **'Presets are not in the Pocket AMP layout ({reason}). Raw copy kept at {path}.'**
  String presetsWrongLayout({required String reason, required String path});

  /// No description provided for @readAllPresets.
  ///
  /// In en, this message translates to:
  /// **'Read all 80 presets and their EQ.'**
  String get readAllPresets;

  /// No description provided for @openAnotherFileQ.
  ///
  /// In en, this message translates to:
  /// **'Open another file?'**
  String get openAnotherFileQ;

  /// No description provided for @presetBackupType.
  ///
  /// In en, this message translates to:
  /// **'Preset backup'**
  String get presetBackupType;

  /// No description provided for @notValidBackup.
  ///
  /// In en, this message translates to:
  /// **'Not a valid backup: {reason}'**
  String notValidBackup({required String reason});

  /// No description provided for @useFileDetailsQ.
  ///
  /// In en, this message translates to:
  /// **'Use the preset details in this file?'**
  String get useFileDetailsQ;

  /// No description provided for @useFileDetailsHelp.
  ///
  /// In en, this message translates to:
  /// **'The file also has preset names, descriptions, labels and ratings. Replace the ones in the app with them? This applies to every preset, not only the ones you edit.'**
  String get useFileDetailsHelp;

  /// No description provided for @keepMine.
  ///
  /// In en, this message translates to:
  /// **'Keep mine'**
  String get keepMine;

  /// No description provided for @taskSavingFile.
  ///
  /// In en, this message translates to:
  /// **'Saving a file'**
  String get taskSavingFile;

  /// No description provided for @notSavedNoFile.
  ///
  /// In en, this message translates to:
  /// **'Not saved (no file chosen).'**
  String get notSavedNoFile;

  /// No description provided for @savedAs.
  ///
  /// In en, this message translates to:
  /// **'Saved as {name}.'**
  String savedAs({required String name});

  /// No description provided for @savedTo.
  ///
  /// In en, this message translates to:
  /// **'Saved to {path}.'**
  String savedTo({required String path});

  /// No description provided for @taskBackingUp.
  ///
  /// In en, this message translates to:
  /// **'Backing up'**
  String get taskBackingUp;

  /// No description provided for @backupKeptAt.
  ///
  /// In en, this message translates to:
  /// **'Backup kept at {path}.'**
  String backupKeptAt({required String path});

  /// No description provided for @taskReadingNames.
  ///
  /// In en, this message translates to:
  /// **'Reading names'**
  String get taskReadingNames;

  /// No description provided for @readSlotNames20.
  ///
  /// In en, this message translates to:
  /// **'Read the names of the 20 AMP and 20 CAB slots.'**
  String get readSlotNames20;

  /// No description provided for @appUpdateAvailable.
  ///
  /// In en, this message translates to:
  /// **'Pocket AMP Tools {version} is out; you have {current}. Get it where you got this one: the releases page, or your package manager.'**
  String appUpdateAvailable({required String version, required String current});

  /// No description provided for @skipThisVersion.
  ///
  /// In en, this message translates to:
  /// **'Skip this version'**
  String get skipThisVersion;

  /// No description provided for @later.
  ///
  /// In en, this message translates to:
  /// **'Later'**
  String get later;

  /// No description provided for @getIt.
  ///
  /// In en, this message translates to:
  /// **'Get it'**
  String get getIt;

  /// No description provided for @namCaptureType.
  ///
  /// In en, this message translates to:
  /// **'NAM capture (A2)'**
  String get namCaptureType;

  /// No description provided for @impulseResponseType.
  ///
  /// In en, this message translates to:
  /// **'Impulse response'**
  String get impulseResponseType;

  /// No description provided for @addedFiles.
  ///
  /// In en, this message translates to:
  /// **'{count, plural, =1{Added 1 file to the library.} other{Added {count} files to the library.}}'**
  String addedFiles({required int count});

  /// No description provided for @libraryFolderUnreadable.
  ///
  /// In en, this message translates to:
  /// **'The library folder cannot be read: {reason}'**
  String libraryFolderUnreadable({required String reason});

  /// No description provided for @taskSendingModel.
  ///
  /// In en, this message translates to:
  /// **'Sending the model'**
  String get taskSendingModel;

  /// No description provided for @taskSendingIr.
  ///
  /// In en, this message translates to:
  /// **'Sending the IR'**
  String get taskSendingIr;

  /// No description provided for @storedInSlot.
  ///
  /// In en, this message translates to:
  /// **'\"{file}\" stored in {block} slot {slot} as \"{name}\".'**
  String storedInSlot({
    required String file,
    required String block,
    required String name,
    required int slot,
  });

  /// No description provided for @holdsCabNote.
  ///
  /// In en, this message translates to:
  /// **'{stored} It holds its cabinet, so the CAB block was turned off in {presets}; write the presets to keep it.'**
  String holdsCabNote({required String stored, required String presets});

  /// No description provided for @openThisBackupQ.
  ///
  /// In en, this message translates to:
  /// **'Open this backup?'**
  String get openThisBackupQ;

  /// No description provided for @fromTheEditor.
  ///
  /// In en, this message translates to:
  /// **'the editor'**
  String get fromTheEditor;

  /// No description provided for @restorePresetsQ.
  ///
  /// In en, this message translates to:
  /// **'Restore presets?'**
  String get restorePresetsQ;

  /// No description provided for @writePresetsToPedalQ.
  ///
  /// In en, this message translates to:
  /// **'Write presets to the pedal?'**
  String get writePresetsToPedalQ;

  /// No description provided for @overwriteOnPedal.
  ///
  /// In en, this message translates to:
  /// **'Presets and EQ that differ from {from} ({identity}, {when}) will be overwritten on the pedal. Presets that already match are left alone.'**
  String overwriteOnPedal({
    required String from,
    required String identity,
    required String when,
  });

  /// No description provided for @restoreAction.
  ///
  /// In en, this message translates to:
  /// **'Restore'**
  String get restoreAction;

  /// No description provided for @writeAction.
  ///
  /// In en, this message translates to:
  /// **'Write'**
  String get writeAction;

  /// No description provided for @taskRestoringPresets.
  ///
  /// In en, this message translates to:
  /// **'Restoring presets'**
  String get taskRestoringPresets;

  /// No description provided for @eqKeptNote.
  ///
  /// In en, this message translates to:
  /// **' The EQ of {presets} was left as on the pedal: it is stored in a form this app cannot write.'**
  String eqKeptNote({required String presets});

  /// No description provided for @nothingToWrite.
  ///
  /// In en, this message translates to:
  /// **'Nothing to write: the pedal already matches.'**
  String get nothingToWrite;

  /// No description provided for @writtenChecked.
  ///
  /// In en, this message translates to:
  /// **'Written and checked: {diff}.'**
  String writtenChecked({required String diff});

  /// No description provided for @restoreOldFirmwareQ.
  ///
  /// In en, this message translates to:
  /// **'Restore presets from older firmware?'**
  String get restoreOldFirmwareQ;

  /// No description provided for @restoreOldHelp.
  ///
  /// In en, this message translates to:
  /// **'P01 to P79 that differ from {from} ({identity}) will be overwritten on the pedal. P80 could not be read on that firmware and its EQ did not exist, so P80 and the EQ of every preset stay as they are.'**
  String restoreOldHelp({required String from, required String identity});

  /// No description provided for @couldNotReadFile.
  ///
  /// In en, this message translates to:
  /// **'Could not read {name}: {reason}'**
  String couldNotReadFile({required String name, required String reason});

  /// No description provided for @detectPedal.
  ///
  /// In en, this message translates to:
  /// **'Detect pedal'**
  String get detectPedal;

  /// No description provided for @detectAgain.
  ///
  /// In en, this message translates to:
  /// **'Detect again'**
  String get detectAgain;

  /// No description provided for @lookingForPedal.
  ///
  /// In en, this message translates to:
  /// **'Looking for the pedal…'**
  String get lookingForPedal;

  /// No description provided for @noPedalConnected.
  ///
  /// In en, this message translates to:
  /// **'No pedal connected'**
  String get noPedalConnected;

  /// No description provided for @connectItHint.
  ///
  /// In en, this message translates to:
  /// **'Connect it by USB (or pair it by Bluetooth) and close other MIDI apps'**
  String get connectItHint;

  /// No description provided for @bluetoothNoUpdates.
  ///
  /// In en, this message translates to:
  /// **'Bluetooth · no firmware updates'**
  String get bluetoothNoUpdates;

  /// No description provided for @firmwarePresetsOnly.
  ///
  /// In en, this message translates to:
  /// **'Firmware {version} · presets only'**
  String firmwarePresetsOnly({required String version});

  /// No description provided for @inUpdateMode.
  ///
  /// In en, this message translates to:
  /// **'In update mode'**
  String get inUpdateMode;

  /// No description provided for @firmwareVersion.
  ///
  /// In en, this message translates to:
  /// **'Firmware {version}'**
  String firmwareVersion({required String version});

  /// No description provided for @hideAssistant.
  ///
  /// In en, this message translates to:
  /// **'Hide the assistant'**
  String get hideAssistant;

  /// No description provided for @assistant.
  ///
  /// In en, this message translates to:
  /// **'Assistant'**
  String get assistant;

  /// No description provided for @pairOverBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Pair over Bluetooth'**
  String get pairOverBluetooth;

  /// No description provided for @syncDevices.
  ///
  /// In en, this message translates to:
  /// **'Sync devices'**
  String get syncDevices;

  /// No description provided for @errorReports.
  ///
  /// In en, this message translates to:
  /// **'Error reports'**
  String get errorReports;

  /// No description provided for @aboutLegalese.
  ///
  /// In en, this message translates to:
  /// **'Community tool, not affiliated with M-VAVE.\nGPL-3.0. Update protocol from M-VAVE\'s FM1 Open project.'**
  String get aboutLegalese;

  /// No description provided for @restoreBeforeUpdate.
  ///
  /// In en, this message translates to:
  /// **'Restore my presets from before the update'**
  String get restoreBeforeUpdate;

  /// No description provided for @fromBackupBeforeUpdate.
  ///
  /// In en, this message translates to:
  /// **'the backup taken before the update'**
  String get fromBackupBeforeUpdate;

  /// No description provided for @fromRawBeforeUpdate.
  ///
  /// In en, this message translates to:
  /// **'the raw copy taken before the update'**
  String get fromRawBeforeUpdate;

  /// No description provided for @checkingNewerFirmware.
  ///
  /// In en, this message translates to:
  /// **'Checking for a newer firmware…'**
  String get checkingNewerFirmware;

  /// No description provided for @taskEllipsis.
  ///
  /// In en, this message translates to:
  /// **'{task}…'**
  String taskEllipsis({required String task});

  /// No description provided for @resumeUpdate.
  ///
  /// In en, this message translates to:
  /// **'Resume update'**
  String get resumeUpdate;

  /// No description provided for @updateFirmware.
  ///
  /// In en, this message translates to:
  /// **'Update firmware'**
  String get updateFirmware;

  /// No description provided for @firmwareFileStep.
  ///
  /// In en, this message translates to:
  /// **'Firmware file'**
  String get firmwareFileStep;

  /// No description provided for @rowProduct.
  ///
  /// In en, this message translates to:
  /// **'Product'**
  String get rowProduct;

  /// No description provided for @rowVersion.
  ///
  /// In en, this message translates to:
  /// **'Version'**
  String get rowVersion;

  /// No description provided for @rowSource.
  ///
  /// In en, this message translates to:
  /// **'Source'**
  String get rowSource;

  /// No description provided for @rowPackage.
  ///
  /// In en, this message translates to:
  /// **'Package'**
  String get rowPackage;

  /// No description provided for @notKnownOfficialPackage.
  ///
  /// In en, this message translates to:
  /// **'not a known official package'**
  String get notKnownOfficialPackage;

  /// No description provided for @rowLoader.
  ///
  /// In en, this message translates to:
  /// **'Loader'**
  String get rowLoader;

  /// No description provided for @loaderKnown.
  ///
  /// In en, this message translates to:
  /// **'known, verified'**
  String get loaderKnown;

  /// No description provided for @loaderUnknown.
  ///
  /// In en, this message translates to:
  /// **'UNKNOWN (refused)'**
  String get loaderUnknown;

  /// No description provided for @notValidPackage.
  ///
  /// In en, this message translates to:
  /// **'Not a valid package: {reason}'**
  String notValidPackage({required String reason});

  /// No description provided for @useOfficialFwsc.
  ///
  /// In en, this message translates to:
  /// **'Use the official .fwsc file from M-VAVE. Download it here or open one you already have.'**
  String get useOfficialFwsc;

  /// No description provided for @downloadFromMvave.
  ///
  /// In en, this message translates to:
  /// **'Download from M-VAVE'**
  String get downloadFromMvave;

  /// No description provided for @openFwsc.
  ///
  /// In en, this message translates to:
  /// **'Open .fwsc file…'**
  String get openFwsc;

  /// No description provided for @pedalStep.
  ///
  /// In en, this message translates to:
  /// **'Pedal'**
  String get pedalStep;

  /// No description provided for @rowModel.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get rowModel;

  /// No description provided for @rowInstalled.
  ///
  /// In en, this message translates to:
  /// **'Installed'**
  String get rowInstalled;

  /// No description provided for @notKnownOverBluetooth.
  ///
  /// In en, this message translates to:
  /// **'not known over Bluetooth'**
  String get notKnownOverBluetooth;

  /// No description provided for @updateModeLower.
  ///
  /// In en, this message translates to:
  /// **'update mode'**
  String get updateModeLower;

  /// No description provided for @rowPort.
  ///
  /// In en, this message translates to:
  /// **'Port'**
  String get rowPort;

  /// No description provided for @waitingInUpdateMode.
  ///
  /// In en, this message translates to:
  /// **'The pedal is waiting in update mode, probably from an interrupted update. Updating again will finish the job.'**
  String get waitingInUpdateMode;

  /// No description provided for @noPocketAmpFound.
  ///
  /// In en, this message translates to:
  /// **'No Pocket AMP found. Connect it with a USB data cable, turn it on, close the M-VAVE app and try again.'**
  String get noPocketAmpFound;

  /// No description provided for @connectByUsbHint.
  ///
  /// In en, this message translates to:
  /// **'Connect the pedal by USB, turn it on and close any other app that uses MIDI.'**
  String get connectByUsbHint;

  /// No description provided for @warnBackup.
  ///
  /// In en, this message translates to:
  /// **'A firmware update can overwrite some presets and their EQ. When it can read them, the app backs up all 80 first and offers to restore them when it is done.'**
  String get warnBackup;

  /// No description provided for @warnCharge.
  ///
  /// In en, this message translates to:
  /// **'Charge the battery and use a reliable USB data cable.'**
  String get warnCharge;

  /// No description provided for @warnDontUnplug.
  ///
  /// In en, this message translates to:
  /// **'Do not unplug, turn off or let the computer sleep until the app says it is done (about 2 minutes).'**
  String get warnDontUnplug;

  /// No description provided for @warnOwnRisk.
  ///
  /// In en, this message translates to:
  /// **'Use at your own risk. This is a community tool, not affiliated with M-VAVE.'**
  String get warnOwnRisk;

  /// No description provided for @beforeYouUpdate.
  ///
  /// In en, this message translates to:
  /// **'Before you update'**
  String get beforeYouUpdate;

  /// No description provided for @pedalUpToDate.
  ///
  /// In en, this message translates to:
  /// **'Your pedal is up to date'**
  String get pedalUpToDate;

  /// No description provided for @runsLatestOfficial.
  ///
  /// In en, this message translates to:
  /// **'It runs {version}, the latest firmware from M-VAVE.'**
  String runsLatestOfficial({required String version});

  /// No description provided for @runsFileVersion.
  ///
  /// In en, this message translates to:
  /// **'It runs {version}, the version in this file.'**
  String runsFileVersion({required String version});

  /// No description provided for @alreadyOnVersion.
  ///
  /// In en, this message translates to:
  /// **'Already on this version'**
  String get alreadyOnVersion;

  /// No description provided for @updateReady.
  ///
  /// In en, this message translates to:
  /// **'Update ready'**
  String get updateReady;

  /// No description provided for @fromVersionToVersion.
  ///
  /// In en, this message translates to:
  /// **'From version {from} to {to}'**
  String fromVersionToVersion({required String from, required String to});

  /// No description provided for @phaseBackup.
  ///
  /// In en, this message translates to:
  /// **'Backing up your presets'**
  String get phaseBackup;

  /// No description provided for @phasePreparing.
  ///
  /// In en, this message translates to:
  /// **'Checking the pedal'**
  String get phasePreparing;

  /// No description provided for @phaseLoader.
  ///
  /// In en, this message translates to:
  /// **'Sending the update loader'**
  String get phaseLoader;

  /// No description provided for @phaseWaitingLoader.
  ///
  /// In en, this message translates to:
  /// **'Waiting for update mode'**
  String get phaseWaitingLoader;

  /// No description provided for @phaseFlash.
  ///
  /// In en, this message translates to:
  /// **'Writing the firmware'**
  String get phaseFlash;

  /// No description provided for @phaseRebooting.
  ///
  /// In en, this message translates to:
  /// **'Waiting for the pedal to restart'**
  String get phaseRebooting;

  /// No description provided for @updating.
  ///
  /// In en, this message translates to:
  /// **'Updating…'**
  String get updating;

  /// No description provided for @doNotUnplug.
  ///
  /// In en, this message translates to:
  /// **'Do not unplug or turn off the pedal.'**
  String get doNotUnplug;

  /// No description provided for @updateFinished.
  ///
  /// In en, this message translates to:
  /// **'Update finished'**
  String get updateFinished;

  /// No description provided for @updateFailed.
  ///
  /// In en, this message translates to:
  /// **'Update failed'**
  String get updateFailed;

  /// No description provided for @dismiss.
  ///
  /// In en, this message translates to:
  /// **'Dismiss'**
  String get dismiss;

  /// No description provided for @writeNewFirmwareQ.
  ///
  /// In en, this message translates to:
  /// **'Write new firmware?'**
  String get writeNewFirmwareQ;

  /// No description provided for @interruptedUpdate.
  ///
  /// In en, this message translates to:
  /// **'An interrupted update can leave the pedal unusable. Keep it connected and powered until the app says it is done.'**
  String get interruptedUpdate;

  /// No description provided for @rebrandWarning.
  ///
  /// In en, this message translates to:
  /// **'This is a {rebrand}, sold as a rebranded {family}. This writes the {family} firmware: afterwards the pedal reports itself as a {family}, and this app cannot put the {rebrand} firmware back. {evidence} If its hardware differs, the pedal may stop working.'**
  String rebrandWarning({
    required String rebrand,
    required String family,
    required String evidence,
  });

  /// No description provided for @noUnitUpdatedYet.
  ///
  /// In en, this message translates to:
  /// **'No unit has been updated this way yet.'**
  String get noUnitUpdatedYet;

  /// No description provided for @turnRebrandInto.
  ///
  /// In en, this message translates to:
  /// **'Turn my {rebrand} into a {family}. I accept it may brick the pedal.'**
  String turnRebrandInto({required String rebrand, required String family});

  /// No description provided for @unknownPackageWarning.
  ///
  /// In en, this message translates to:
  /// **'This is not a firmware package this app knows. It may be a newer official release, or a modified file: only the update loader inside it was checked. Write it only if it came from M-VAVE\'s own site.'**
  String get unknownPackageWarning;

  /// No description provided for @iTrustFile.
  ///
  /// In en, this message translates to:
  /// **'I trust where this file came from.'**
  String get iTrustFile;

  /// No description provided for @iBackedUp.
  ///
  /// In en, this message translates to:
  /// **'I backed up my presets and accept the risk.'**
  String get iBackedUp;

  /// No description provided for @updateAction.
  ///
  /// In en, this message translates to:
  /// **'Update'**
  String get updateAction;

  /// No description provided for @presetsPartBackup.
  ///
  /// In en, this message translates to:
  /// **'Presets can only be backed up in part'**
  String get presetsPartBackup;

  /// No description provided for @presetsNoBackup.
  ///
  /// In en, this message translates to:
  /// **'Presets cannot be backed up'**
  String get presetsNoBackup;

  /// No description provided for @oldLayoutBackupHelp.
  ///
  /// In en, this message translates to:
  /// **'This firmware keeps presets in an older layout. A raw copy was saved to:\n{path}\n\nAfter the update, P01 to P79 can be restored from it. P80 cannot be read on this firmware and will be lost.\n\nNothing has been written to the pedal yet.'**
  String oldLayoutBackupHelp({required String path});

  /// No description provided for @otherLayoutBackupHelp.
  ///
  /// In en, this message translates to:
  /// **'This pedal\'s presets are not in the Pocket AMP layout, so they cannot be restored on the new firmware. A raw copy was saved to:\n{path}\n\nNothing has been written to the pedal yet. If you continue, its current presets may be lost for good.'**
  String otherLayoutBackupHelp({required String path});

  /// No description provided for @updateWithoutBackup.
  ///
  /// In en, this message translates to:
  /// **'Update without a backup'**
  String get updateWithoutBackup;

  /// No description provided for @reportsExplained.
  ///
  /// In en, this message translates to:
  /// **'Reports help fix crashes and show which pedals update well. They hold the error, the recent log lines, the app version, your system, and the pedal and firmware names. No presets, files or user name are sent, and your IP address is not stored. You can change this later with the bug button at the top.'**
  String get reportsExplained;

  /// No description provided for @onbWelcome.
  ///
  /// In en, this message translates to:
  /// **'Welcome to Pocket AMP Tools'**
  String get onbWelcome;

  /// No description provided for @onbEdit.
  ///
  /// In en, this message translates to:
  /// **'Edit the 80 presets of a Pocket AMP, whatever brand is printed on it, and hear each change on the pedal'**
  String get onbEdit;

  /// No description provided for @onbSend.
  ///
  /// In en, this message translates to:
  /// **'Send your own IRs and amp captures to its CAB and AMP slots'**
  String get onbSend;

  /// No description provided for @onbUpdate.
  ///
  /// In en, this message translates to:
  /// **'Update its firmware. Your presets are backed up first'**
  String get onbUpdate;

  /// No description provided for @onbConnect.
  ///
  /// In en, this message translates to:
  /// **'Connect the pedal'**
  String get onbConnect;

  /// No description provided for @onbCharge.
  ///
  /// In en, this message translates to:
  /// **'Charge it and turn it on'**
  String get onbCharge;

  /// No description provided for @onbCable.
  ///
  /// In en, this message translates to:
  /// **'Use a USB data cable. Many cables only charge, and the pedal is not found with them'**
  String get onbCable;

  /// No description provided for @onbCloseApps.
  ///
  /// In en, this message translates to:
  /// **'Close the M-VAVE app, DAWs and browser tabs with Web MIDI: only one app can talk to the pedal at a time'**
  String get onbCloseApps;

  /// No description provided for @onbReportsTitle.
  ///
  /// In en, this message translates to:
  /// **'Send error reports?'**
  String get onbReportsTitle;

  /// No description provided for @onbReportsWhy.
  ///
  /// In en, this message translates to:
  /// **'They help fix crashes and show which pedals update well'**
  String get onbReportsWhy;

  /// No description provided for @onbReportsSent.
  ///
  /// In en, this message translates to:
  /// **'Sent: the error, recent log lines, app version, system, and the pedal and firmware names'**
  String get onbReportsSent;

  /// No description provided for @onbReportsNever.
  ///
  /// In en, this message translates to:
  /// **'Never sent: presets, files or your user name. Your IP address is not stored'**
  String get onbReportsNever;

  /// No description provided for @onbReportsLater.
  ///
  /// In en, this message translates to:
  /// **'Change it later with the bug button at the top'**
  String get onbReportsLater;

  /// No description provided for @pageOf.
  ///
  /// In en, this message translates to:
  /// **'Page {page} of {count}'**
  String pageOf({required int page, required int count});

  /// No description provided for @back.
  ///
  /// In en, this message translates to:
  /// **'Back'**
  String get back;

  /// No description provided for @start.
  ///
  /// In en, this message translates to:
  /// **'Start'**
  String get start;

  /// No description provided for @turnOnBluetooth.
  ///
  /// In en, this message translates to:
  /// **'Turn on Bluetooth and allow \"Nearby devices\".'**
  String get turnOnBluetooth;

  /// No description provided for @notPairedBle.
  ///
  /// In en, this message translates to:
  /// **'Not paired: {reason}'**
  String notPairedBle({required String reason});

  /// No description provided for @lookingForPocketAmp.
  ///
  /// In en, this message translates to:
  /// **'Looking for a Pocket AMP nearby…'**
  String get lookingForPocketAmp;

  /// No description provided for @noUnpairedPedal.
  ///
  /// In en, this message translates to:
  /// **'No unpaired pedal in range. Turn the pedal on, keep it close and look again. A pedal already paired is found by Detect again.'**
  String get noUnpairedPedal;

  /// No description provided for @lookAgain.
  ///
  /// In en, this message translates to:
  /// **'Look again'**
  String get lookAgain;

  /// No description provided for @newConversation.
  ///
  /// In en, this message translates to:
  /// **'New conversation'**
  String get newConversation;

  /// No description provided for @chooseAiService.
  ///
  /// In en, this message translates to:
  /// **'Choose the AI service, its model and your API key to start.'**
  String get chooseAiService;

  /// No description provided for @openSettings.
  ///
  /// In en, this message translates to:
  /// **'Open settings'**
  String get openSettings;

  /// No description provided for @ideaBlues.
  ///
  /// In en, this message translates to:
  /// **'Make P01 a crunchy blues tone'**
  String get ideaBlues;

  /// No description provided for @ideaSlapback.
  ///
  /// In en, this message translates to:
  /// **'Turn on a short slapback delay'**
  String get ideaSlapback;

  /// No description provided for @ideaIrs.
  ///
  /// In en, this message translates to:
  /// **'Which IRs do I have in the library?'**
  String get ideaIrs;

  /// No description provided for @ideaCab.
  ///
  /// In en, this message translates to:
  /// **'Put a 4x12 cab IR in a free CAB slot'**
  String get ideaCab;

  /// No description provided for @assistantIntro.
  ///
  /// In en, this message translates to:
  /// **'Ask for a sound, or tell it what to change: blocks, models, knobs, the chain, the EQ, the files in your library. It edits the editor and, with the pedal connected, you hear it at once.'**
  String get assistantIntro;

  /// No description provided for @declined.
  ///
  /// In en, this message translates to:
  /// **'Declined'**
  String get declined;

  /// No description provided for @writesPedalMemory.
  ///
  /// In en, this message translates to:
  /// **'This writes the pedal\'s memory and cannot be undone from the app.'**
  String get writesPedalMemory;

  /// No description provided for @decline.
  ///
  /// In en, this message translates to:
  /// **'Decline'**
  String get decline;

  /// No description provided for @allow.
  ///
  /// In en, this message translates to:
  /// **'Allow'**
  String get allow;

  /// No description provided for @askTheAssistant.
  ///
  /// In en, this message translates to:
  /// **'Ask the assistant…'**
  String get askTheAssistant;

  /// No description provided for @stop.
  ///
  /// In en, this message translates to:
  /// **'Stop'**
  String get stop;

  /// No description provided for @sendAction.
  ///
  /// In en, this message translates to:
  /// **'Send'**
  String get sendAction;

  /// No description provided for @assistantSettingsSaved.
  ///
  /// In en, this message translates to:
  /// **'Assistant settings saved.'**
  String get assistantSettingsSaved;

  /// No description provided for @couldNotSaveAssistant.
  ///
  /// In en, this message translates to:
  /// **'Could not save the assistant settings: {reason}'**
  String couldNotSaveAssistant({required String reason});

  /// No description provided for @assistantCardHelp.
  ///
  /// In en, this message translates to:
  /// **'The assistant sends your request and the preset to this service and puts its answer in the editor.'**
  String get assistantCardHelp;

  /// No description provided for @serviceField.
  ///
  /// In en, this message translates to:
  /// **'Service'**
  String get serviceField;

  /// No description provided for @otherOpenAi.
  ///
  /// In en, this message translates to:
  /// **'Other (OpenAI-compatible address)'**
  String get otherOpenAi;

  /// No description provided for @addressField.
  ///
  /// In en, this message translates to:
  /// **'Address'**
  String get addressField;

  /// No description provided for @modelField.
  ///
  /// In en, this message translates to:
  /// **'Model'**
  String get modelField;

  /// No description provided for @apiKeyLocal.
  ///
  /// In en, this message translates to:
  /// **'API key (not needed on this computer)'**
  String get apiKeyLocal;

  /// No description provided for @apiKey.
  ///
  /// In en, this message translates to:
  /// **'API key'**
  String get apiKey;

  /// No description provided for @keyKeptPlain.
  ///
  /// In en, this message translates to:
  /// **'Kept on this computer, in plain text.'**
  String get keyKeptPlain;

  /// No description provided for @autoWriteTitle.
  ///
  /// In en, this message translates to:
  /// **'Write to the pedal without asking'**
  String get autoWriteTitle;

  /// No description provided for @autoWriteHelp.
  ///
  /// In en, this message translates to:
  /// **'Off: the assistant asks before it sends a file to a slot or writes presets. On: it does them on its own; a slot it replaces is lost for good.'**
  String get autoWriteHelp;

  /// No description provided for @getKeyAt.
  ///
  /// In en, this message translates to:
  /// **'Get a key at '**
  String get getKeyAt;

  /// No description provided for @copyAddress.
  ///
  /// In en, this message translates to:
  /// **'Copy address'**
  String get copyAddress;

  /// No description provided for @addressCopied.
  ///
  /// In en, this message translates to:
  /// **'Address copied.'**
  String get addressCopied;

  /// No description provided for @logTitle.
  ///
  /// In en, this message translates to:
  /// **'Log'**
  String get logTitle;

  /// No description provided for @logLines.
  ///
  /// In en, this message translates to:
  /// **'{count} log lines'**
  String logLines({required int count});

  /// No description provided for @copyForBugReport.
  ///
  /// In en, this message translates to:
  /// **'Copy for a bug report'**
  String get copyForBugReport;

  /// No description provided for @tellMeNewVersion.
  ///
  /// In en, this message translates to:
  /// **'Tell me when a new version is out'**
  String get tellMeNewVersion;

  /// No description provided for @updateCardHelp.
  ///
  /// In en, this message translates to:
  /// **'You have version {version}. Once a day the app asks GitHub which version is the latest; nothing about you is sent.'**
  String updateCardHelp({required String version});

  /// No description provided for @updBlockBluetooth.
  ///
  /// In en, this message translates to:
  /// **'The pedal is connected over Bluetooth. Firmware updates need the USB cable.'**
  String get updBlockBluetooth;

  /// No description provided for @updBlockUnsupported.
  ///
  /// In en, this message translates to:
  /// **'This package is for \"{family}\", which this tool does not support.'**
  String updBlockUnsupported({required String family});

  /// No description provided for @updBlockLoader.
  ///
  /// In en, this message translates to:
  /// **'The package carries an unknown update loader; refusing to use it.'**
  String get updBlockLoader;

  /// No description provided for @updBlockPresetsOnly.
  ///
  /// In en, this message translates to:
  /// **'\"{family}\" is not on the list of pedals confirmed to be a Pocket AMP. Its presets can be used, but its firmware is not updated: a different pedal on the same chip would be bricked.'**
  String updBlockPresetsOnly({required String family});

  /// No description provided for @updBlockFamily.
  ///
  /// In en, this message translates to:
  /// **'The pedal is a \"{pedal}\" but the package is for \"{package}\".'**
  String updBlockFamily({required String pedal, required String package});

  /// No description provided for @updBlockSameVersion.
  ///
  /// In en, this message translates to:
  /// **'The pedal already runs version {version}. It does not reinstall the version it already has.'**
  String updBlockSameVersion({required String version});

  /// No description provided for @updAnotherPedal.
  ///
  /// In en, this message translates to:
  /// **'Another pedal is connected. Unplug it and keep only the pedal to update.'**
  String get updAnotherPedal;

  /// No description provided for @updIdentityNotConfirmed.
  ///
  /// In en, this message translates to:
  /// **'The pedal did not confirm its identity (expected \"{expected}\", got {got}). Click Detect again.'**
  String updIdentityNotConfirmed({
    required String expected,
    required String got,
  });

  /// No description provided for @updNothing.
  ///
  /// In en, this message translates to:
  /// **'nothing'**
  String get updNothing;

  /// No description provided for @updWrongResult.
  ///
  /// In en, this message translates to:
  /// **'The pedal restarted as \"{result}\", not \"{expected}\". The new firmware may not have been accepted; try the update again.'**
  String updWrongResult({required String result, required String expected});

  /// No description provided for @updDidNotReturn.
  ///
  /// In en, this message translates to:
  /// **'The pedal did not come back. Do not unplug it: reconnect it, open this app again and run the update once more; it resumes from update mode.'**
  String get updDidNotReturn;

  /// No description provided for @updStoppedAfterStart.
  ///
  /// In en, this message translates to:
  /// **'The pedal stopped after reading the start of the update and did not accept it. Its firmware was not changed.'**
  String get updStoppedAfterStart;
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

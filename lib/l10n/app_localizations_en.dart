// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for English (`en`).
class AppLocalizationsEn extends AppLocalizations {
  AppLocalizationsEn([String locale = 'en']) : super(locale);

  @override
  String get sectionPresets => 'Presets';

  @override
  String get sectionLibrary => 'Library';

  @override
  String get sectionFirmware => 'Firmware';

  @override
  String get sectionBackups => 'Backups';

  @override
  String get sectionLive => 'Live';

  @override
  String get settingsTitle => 'Settings';

  @override
  String settingSaveFailed({required String error}) {
    return 'Could not save the setting: $error';
  }

  @override
  String get zoomTitle => 'Zoom';

  @override
  String get zoomHelp =>
      'Draws text and graphics larger, to read the screen from a distance.';

  @override
  String get editorSettingsTitle => 'Preset editor';

  @override
  String get confirmWriteTitle => 'Ask before writing to the pedal';

  @override
  String get confirmWriteHelp =>
      'Off: Write to pedal and Ctrl+S write your edits at once. Restoring a backup over presets not read from the pedal always asks.';

  @override
  String get languageTitle => 'Language';

  @override
  String get languageHelp =>
      'Applies at once. Some texts, such as error messages and the bug report, are not translated yet.';

  @override
  String get languageSystem => 'Same as the system';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Portuguese (Brazil)';

  @override
  String get liveEmptyTitle => 'Play your presets';

  @override
  String get liveEmptyConnected =>
      'Read the presets from the pedal to switch between them here with large buttons.';

  @override
  String get liveEmptyDisconnected =>
      'Connect the pedal and read its presets to switch between them here with large buttons.';

  @override
  String get readPresetsFromPedal => 'Read presets from the pedal';

  @override
  String get noPresetMatchesFilter => 'No preset matches the filter.';

  @override
  String removeLabel({required String label}) {
    return 'Remove $label';
  }

  @override
  String minStars({required int stars}) {
    return '$stars+ stars';
  }

  @override
  String get removeRating => 'Remove the rating';

  @override
  String presetCount({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count presets',
      one: '1 preset',
    );
    return '$_temp0';
  }

  @override
  String presetCountFiltered({required int shown, required int total}) {
    return '$shown of $total presets';
  }

  @override
  String get clearFilter => 'Clear the filter';

  @override
  String get smallerButtons => 'Smaller buttons';

  @override
  String get largerButtons => 'Larger buttons';

  @override
  String starsOfFive({required int stars}) {
    return '$stars of 5 stars';
  }

  @override
  String get edit => 'Edit';

  @override
  String get eqHead => 'Head';

  @override
  String get eqTail => 'Tail';

  @override
  String blockN({required int n}) {
    return 'Block $n';
  }

  @override
  String get setlistTooltip => 'Setlist';

  @override
  String get allPresetsFilter => 'All presets (filter)';

  @override
  String get editSetlists => 'Edit setlists…';

  @override
  String setlistNoSongs({required String name}) {
    return '\"$name\" has no songs yet. Add some with Edit setlists….';
  }

  @override
  String songNotOnPedal({required String slot}) {
    return '$slot is not on this pedal';
  }

  @override
  String get previous => 'Previous';

  @override
  String get next => 'Next';

  @override
  String get setlistsTitle => 'Setlists';

  @override
  String get done => 'Done';

  @override
  String get noSetlistsYet => 'No setlists yet.';

  @override
  String get newSetlist => 'New setlist';

  @override
  String get removeSetlist => 'Remove this setlist';

  @override
  String setlistDefaultName({required int n}) {
    return 'Setlist $n';
  }

  @override
  String get nameLabel => 'Name';

  @override
  String get addPresetsHint => 'Add the presets in the order you play them.';

  @override
  String get noteHint => 'Note (key, tempo, cue…)';

  @override
  String get removeFromSetlist => 'Remove from the setlist';

  @override
  String get presetNumber => 'Preset number';

  @override
  String rangeHint({required int count}) {
    return '1 to $count';
  }

  @override
  String rangeError({required int count}) {
    return 'From 1 to $count';
  }

  @override
  String get add => 'Add';

  @override
  String addOpenPreset({required String slot}) {
    return 'Add the open preset ($slot)';
  }

  @override
  String get setlistPointsToSlot =>
      'A song points to a slot, not to a sound: if the slot is written again, the song plays the new one.';

  @override
  String get languageSpanish => 'Español';
}

// ignore_for_file: deprecated_member_use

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

  @override
  String get cancel => 'Cancel';

  @override
  String get close => 'Close';

  @override
  String get goAction => 'Go';

  @override
  String get presetActions => 'Preset actions';

  @override
  String get more => 'More';

  @override
  String get openFile => 'Open file…';

  @override
  String get saveFile => 'Save file…';

  @override
  String get readAgain => 'Read again from pedal';

  @override
  String get copyAsJson => 'Copy preset as JSON';

  @override
  String get pasteFromJson => 'Paste preset from JSON';

  @override
  String get copyTo => 'Copy to…';

  @override
  String get swapWith => 'Swap with…';

  @override
  String get moveTo => 'Move to…';

  @override
  String get keyboardShortcuts => 'Keyboard shortcuts';

  @override
  String get settings => 'Settings';

  @override
  String get aboutMenu => 'About…';

  @override
  String copiedAsJson({required String slot}) {
    return '$slot copied as JSON.';
  }

  @override
  String arrangeCopyTitle({required String slot}) {
    return 'Copy $slot to';
  }

  @override
  String arrangeSwapTitle({required String slot}) {
    return 'Swap $slot with';
  }

  @override
  String arrangeMoveTitle({required String slot}) {
    return 'Move $slot to';
  }

  @override
  String get pickAnother => 'Pick another preset';

  @override
  String get replaceDetails => 'Replace its name, labels and rating';

  @override
  String get moveShiftNote =>
      'The presets in between shift by one slot. Names, labels and ratings go with them.';

  @override
  String get swapNote => 'Names, labels and ratings go with the presets.';

  @override
  String get copyAction => 'Copy';

  @override
  String get swapAction => 'Swap';

  @override
  String get moveAction => 'Move';

  @override
  String pastedInto({required String slot}) {
    return 'Pasted into $slot. Nothing is on the pedal until you write it.';
  }

  @override
  String couldNotPaste({required String reason}) {
    return 'Could not paste: $reason';
  }

  @override
  String couldNotReadClipboard({required String reason}) {
    return 'Could not read the clipboard: $reason';
  }

  @override
  String get discardChanges => 'Discard changes';

  @override
  String get writeOnePreset => 'Write 1 preset to pedal';

  @override
  String writeNPresets({required int count}) {
    return 'Write $count presets to pedal';
  }

  @override
  String get writeToPedal => 'Write to pedal…';

  @override
  String viewingBackup({required String when}) {
    return 'Viewing a backup from $when, not the pedal. Nothing changes on the pedal until you restore it.';
  }

  @override
  String get backToPedal => 'Back to the pedal';

  @override
  String get restoreToPedal => 'Restore to pedal…';

  @override
  String get emptyTitle => 'Edit your 80 presets';

  @override
  String get emptyWithPedal =>
      'Read them from the pedal, change models, knobs, the signal chain and the EQ, then write back only what changed. You can also open a backup file.';

  @override
  String get emptyNoPedal =>
      'Connect the pedal to read its presets, or open a backup file to edit it without the pedal.';

  @override
  String get goToPreset => 'Go to preset';

  @override
  String get shPrevPreset => 'Previous preset';

  @override
  String get shNextPreset => 'Next preset';

  @override
  String get shTenPresets => '10 presets back or ahead';

  @override
  String get shFirstLast => 'First or last preset';

  @override
  String get shGoToNumber => 'Go to a preset by number';

  @override
  String get shOpenBlock => 'Open a block, counting from the left of the chain';

  @override
  String get shToggleBlock => 'Turn the open block on or off';

  @override
  String get shPrevNextModel => 'Previous or next model of the open block';

  @override
  String get shFilter => 'Filter the presets';

  @override
  String get shClearFilter => 'Clear the filter';

  @override
  String get shCopyJson => 'Copy the preset as JSON';

  @override
  String get shPasteJson => 'Paste a preset from JSON';

  @override
  String get shOpenFile => 'Open a file';

  @override
  String get shWritePedal => 'Write to the pedal';

  @override
  String get shSaveFile => 'Save to a file';

  @override
  String get shDiscardAll => 'Discard all changes';

  @override
  String get shReadAgain => 'Read again from the pedal';

  @override
  String get shZoom => 'Zoom in, out or back to 100%';

  @override
  String get shShowShortcuts => 'Show these shortcuts';

  @override
  String get shortcutsNote =>
      'Moving between presets follows the filter, except F2. Arrows change presets unless a knob or text field has focus.';

  @override
  String get differsFromPedal => 'Differs from the pedal';

  @override
  String get presetVolume => 'Preset volume';

  @override
  String get chainOrderHint =>
      'The pedal keeps FX and AMP at the start of the chain; the other four can go in any order.';

  @override
  String keyHint({required String key}) {
    return 'Key $key';
  }

  @override
  String eqNotWritable({required String bytes}) {
    return 'Stored in a form this app cannot write back ($bytes). It is kept as it is.';
  }

  @override
  String get resetEq => 'Reset EQ (off, flat)';

  @override
  String arrangedCopied({required String from, required String to}) {
    return '$from copied to $to';
  }

  @override
  String arrangedSwapped({required String from, required String to}) {
    return '$from and $to swapped';
  }

  @override
  String arrangedMoved({required String from, required String to}) {
    return '$from moved to $to';
  }

  @override
  String arrangedDone({required String done}) {
    return '$done. Nothing is on the pedal until you write it.';
  }

  @override
  String arrangedDoneNoEq({required String done}) {
    return '$done, except the EQ (kept as stored). Nothing is on the pedal until you write it.';
  }

  @override
  String get editMetaTooltip => 'Name, labels and rating';

  @override
  String get addAName => 'Add a name';

  @override
  String get noName => 'No name';

  @override
  String get filterPresets => 'Filter presets';

  @override
  String get filterPresetsOn => 'Filter presets (on)';

  @override
  String get nameField => 'Name';

  @override
  String get nameFieldHint => 'A short name for this sound';

  @override
  String get descriptionField => 'Description';

  @override
  String get descriptionHint => 'How it sounds and how it is built';

  @override
  String get genresTitle => 'Genres';

  @override
  String get usesTitle => 'Usage';

  @override
  String get tagsTitle => 'Tags';

  @override
  String get genreNoun => 'genre';

  @override
  String get useNoun => 'use';

  @override
  String get tagNoun => 'tag';

  @override
  String addThing({required String thing}) {
    return 'Add $thing';
  }

  @override
  String newThing({required String thing}) {
    return 'New $thing';
  }

  @override
  String get change => 'Change';

  @override
  String pickThings({required String things}) {
    return 'Pick $things';
  }

  @override
  String get notRated => 'Not rated';

  @override
  String ratedOfFive({required int stars}) {
    return 'Rated $stars of 5';
  }

  @override
  String ratingOfFive({required int stars}) {
    return '$stars of 5';
  }

  @override
  String get clearRating => 'Clear the rating';

  @override
  String removeQuoted({required String label}) {
    return 'Remove \"$label\"';
  }

  @override
  String removeQuotedQuestion({required String label}) {
    return 'Remove \"$label\"?';
  }

  @override
  String get removeAction => 'Remove';

  @override
  String losesOne({required String thing}) {
    return '1 preset has it; it loses the $thing.';
  }

  @override
  String losesMany({required int count, required String thing}) {
    return '$count presets have it; they lose the $thing.';
  }

  @override
  String get ratingTitle => 'Rating';

  @override
  String get anyRating => 'Any';

  @override
  String get fiveStars => '5 stars';

  @override
  String get clear => 'Clear';

  @override
  String filterExplain({required int shown, required int total}) {
    return 'Any value within a group, every group at once. $shown of $total presets match.';
  }

  @override
  String get libraryTitle => 'Library';

  @override
  String get libraryAmpHint =>
      'Your amp captures: A2 .nam files from TONE3000. The pedal plays their small (Lite) model.';

  @override
  String libraryCabHint({required int samples}) {
    return 'Your IRs: WAV files, converted to what the pedal plays (44.1 kHz, mono, $samples samples).';
  }

  @override
  String get ampsTab => 'Amps';

  @override
  String get cabsTab => 'Cabinets';

  @override
  String get yourFiles => 'Your files';

  @override
  String yourFilesN({required int count}) {
    return 'Your files ($count)';
  }

  @override
  String get addNamFiles => 'Add .nam files…';

  @override
  String get addWavFiles => 'Add WAV files…';

  @override
  String get getCapturesFull => 'Get captures from TONE3000';

  @override
  String get getIrsFull => 'Get IRs from TONE3000';

  @override
  String get getCapturesFrom => 'Get captures from';

  @override
  String get getIrsFrom => 'Get IRs from';

  @override
  String get noCapturesYet => 'No captures yet';

  @override
  String get noIrsYet => 'No IRs yet';

  @override
  String get addNamHint =>
      'Add the .nam files you downloaded; they are copied into the library, so the originals can go.';

  @override
  String get addWavHint =>
      'Add your WAV files; they are copied into the library, so the originals can go.';

  @override
  String get sendToPedal => 'Send to pedal…';

  @override
  String get renameMenu => 'Rename…';

  @override
  String get deleteFromLibraryMenu => 'Delete from library…';

  @override
  String inSlot({required String slots}) {
    return 'In slot $slots';
  }

  @override
  String inSlots({required String slots}) {
    return 'In slots $slots';
  }

  @override
  String get onThePedal => 'On the pedal';

  @override
  String get readFromPedal => 'Read from pedal';

  @override
  String get readAgainShort => 'Read again';

  @override
  String get ampSlots => 'AMP slots';

  @override
  String get cabSlots => 'CAB slots';

  @override
  String get readSlotNamesHint =>
      'Read the slot names from the pedal to start.';

  @override
  String connectToSeeSlots({required String block}) {
    return 'Connect the pedal to see its $block slots.';
  }

  @override
  String fromYourLibrary({required String name}) {
    return 'From your library: $name';
  }

  @override
  String get loadFromLibrary => 'Load from library…';

  @override
  String sendToWhichSlot({required String file, required String block}) {
    return 'Send \"$file\" to which $block slot?';
  }

  @override
  String fromNameParen({required String name}) {
    return '(from $name)';
  }

  @override
  String putWhichFile({required String block, required int slot}) {
    return 'Put which file in $block slot $slot?';
  }

  @override
  String replaceSlotTitle({required String block, required int slot}) {
    return 'Replace $block slot $slot?';
  }

  @override
  String replaceWarnAmp({required String current}) {
    return '\"$current\" is replaced for good: the app cannot read models back from the pedal. Presets that use this slot will play the new model.';
  }

  @override
  String replaceWarnCab({required String current}) {
    return '\"$current\" is replaced for good: the app cannot read IRs back from the pedal. Presets that use this slot will play the new IR.';
  }

  @override
  String get nameOnPedal => 'Name on the pedal';

  @override
  String get replaceAction => 'Replace';

  @override
  String get renameAction => 'Rename';

  @override
  String get nameInLibrary => 'Name in the library';

  @override
  String deleteFromLibraryTitle({required String name}) {
    return 'Delete \"$name\" from the library?';
  }

  @override
  String get deleteFromLibraryWarn =>
      'The file is deleted from this computer. Pedal slots that have it keep playing it.';

  @override
  String get deleteAction => 'Delete';

  @override
  String deleteBackupTitle({required String name}) {
    return 'Delete backup \"$name\"?';
  }

  @override
  String get deleteBackupWarn =>
      'The file is deleted from this computer. This cannot be undone.';

  @override
  String couldNotDelete({required String name, required String reason}) {
    return 'Could not delete $name: $reason';
  }

  @override
  String get backupsTitle => 'Backups';

  @override
  String get backupsHint =>
      'Kept in Documents/Pocket AMP Tools. The app adds one before every firmware update.';

  @override
  String get backUpNow => 'Back up the pedal now';

  @override
  String couldNotListBackups({required String reason}) {
    return 'Could not list the backups: $reason';
  }

  @override
  String get noBackupsYet => 'No backups yet.';

  @override
  String get noBackupsHint =>
      'Back up the pedal now, or let the app do it: it keeps a copy before every firmware update.';

  @override
  String get deleteBackupTooltip => 'Delete backup';

  @override
  String get rawCopyNote =>
      'Raw copy from older firmware: P01–P79 can be restored; P80 and the EQ stay as they are on the pedal.';

  @override
  String get restoreMenu => 'Restore…';

  @override
  String notReadable({required String reason}) {
    return 'Not readable: $reason';
  }

  @override
  String get actions => 'Actions';

  @override
  String get openInEditor => 'Open in editor';

  @override
  String get deleteMenu => 'Delete…';

  @override
  String syncGotThrough({required String firewall}) {
    return 'Sync now gets through $firewall, from home and office networks only.';
  }

  @override
  String firewallNotChanged({required String reason}) {
    return 'The firewall was not changed. $reason';
  }

  @override
  String firewallIsOn({required String firewall}) {
    return 'The $firewall firewall is on';
  }

  @override
  String firewallExplain({required int port}) {
    return 'It keeps other devices from finding and reaching this one. Letting sync through opens port $port to home and office networks only (private addresses), never to the internet. The system asks for your password.';
  }

  @override
  String get letSyncThrough => 'Let sync through';

  @override
  String wantsToPair({required String name}) {
    return '$name wants to pair';
  }

  @override
  String pairWith({required String name}) {
    return 'Pair with $name';
  }

  @override
  String checkSameCode({required String name}) {
    return 'Check that $name shows this same code:';
  }

  @override
  String get codesDifferHint =>
      'If the codes differ, cancel: another device may be in the way.';

  @override
  String get codesMatch => 'Codes match';

  @override
  String get notPairedNo => 'Not paired: one of the two devices said no.';

  @override
  String pairedWith({required String name}) {
    return 'Paired with $name. They now stay in sync while the app is open on both.';
  }

  @override
  String notPairedError({required String reason}) {
    return 'Not paired: $reason';
  }

  @override
  String forgetTitle({required String name}) {
    return 'Forget $name?';
  }

  @override
  String get forgetWarn =>
      'This device stops syncing with it. Nothing is deleted on either. Forget this device on the other one too, or pair them again.';

  @override
  String get forgetAction => 'Forget';

  @override
  String get nameOfThisDevice => 'Name of this device';

  @override
  String get save => 'Save';

  @override
  String firewallHintLinux({required int port}) {
    return 'Nothing after a minute? A firewall may be blocking it: allow port $port, TCP and UDP (with ufw: sudo ufw allow $port).';
  }

  @override
  String get firewallHintDesktop =>
      'If the system asks whether Pocket AMP Tools may use the network, allow it.';

  @override
  String get justNow => 'just now';

  @override
  String minutesAgo({required int n}) {
    return '$n min ago';
  }

  @override
  String hoursAgo({required int n}) {
    return '$n h ago';
  }

  @override
  String daysAgo({required int n}) {
    return '$n d ago';
  }

  @override
  String get syncDevicesTitle => 'Sync devices';

  @override
  String get keepInSync => 'Keep my devices in sync';

  @override
  String get keepInSyncHelp =>
      'While the app is open on them, devices paired on this network share the library, preset backups and preset names, notes and ratings, by themselves. Nothing leaves your network; keys, sign-ins and settings stay on each device.';

  @override
  String get howOthersSeeThis => 'How other devices see this one';

  @override
  String get renameTooltip => 'Rename';

  @override
  String get pairedDevices => 'Paired devices';

  @override
  String get noneYetPair => 'None yet. Pair one below.';

  @override
  String get onThisNetwork => 'On this network';

  @override
  String get notInSight =>
      'Not in sight (the app is closed or it is on another network)';

  @override
  String lastSynced({required String when}) {
    return 'last synced $when';
  }

  @override
  String get forgetTooltip => 'Forget';

  @override
  String get otherDevicesOnNetwork => 'Other devices on this network';

  @override
  String get lookingForDevices =>
      'Looking… Open this page on the other device, on the same Wi-Fi, with sync on.';

  @override
  String get pairAction => 'Pair';

  @override
  String get toneSignInAgain => 'TONE3000 asked you to sign in again.';

  @override
  String get toneNoIr => 'This tone has no IR to get.';

  @override
  String get toneNoCapture => 'This tone has no A2 NAM capture to get.';

  @override
  String toneAddedToLibrary({required String name}) {
    return 'Added \"$name\" to your library.';
  }

  @override
  String get toneHoldsCab =>
      ' It holds its cabinet: presets that play it get their CAB block turned off.';

  @override
  String whichIrOf({required String title}) {
    return 'Which IR of \"$title\"?';
  }

  @override
  String whichCaptureOf({required String title}) {
    return 'Which capture of \"$title\"?';
  }

  @override
  String get linkCopied => 'Link copied: open it in your browser.';

  @override
  String get toneIrsTitle => 'IRs';

  @override
  String get toneCapturesTitle => 'Captures';

  @override
  String get signOut => 'Sign out';

  @override
  String get poweredBy => 'Powered by TONE3000 · tone3000.com';

  @override
  String get toneWelcomeIr =>
      'TONE3000 hosts free amp captures and IRs made by its community. Sign in with your account there to see what is trending, search, and put IRs in your library without leaving the app.';

  @override
  String get toneWelcomeCapture =>
      'TONE3000 hosts free amp captures and IRs made by its community. Sign in with your account there to see what is trending, search, and put A2 captures in your library without leaving the app.';

  @override
  String get toneApproveNote =>
      'You approve the sign-in on tone3000.com; the app never sees your password. It only reads your lists and downloads what you pick.';

  @override
  String get signInWithTone => 'Sign in with TONE3000';

  @override
  String get approveWithCode =>
      'Approve the sign-in on TONE3000 with this code:';

  @override
  String get openTone3000 => 'Open TONE3000';

  @override
  String get waitingApprove =>
      'Waiting for you to approve. You can use a phone or another computer for it.';

  @override
  String get toneSearchHint => 'Search TONE3000: an amp, a pedal, a creator…';

  @override
  String get toneNothingHere => 'Nothing here for the pedal';

  @override
  String toneNoMatchIr({required String query}) {
    return 'No IR matches \"$query\".';
  }

  @override
  String toneNoMatchCapture({required String query}) {
    return 'No A2 NAM capture matches \"$query\".';
  }

  @override
  String get toneFavoriteIr =>
      'Favorite a tone on tone3000.com and it shows up here. The pedal takes IRs.';

  @override
  String get toneFavoriteCapture =>
      'Favorite a tone on tone3000.com and it shows up here. The pedal takes A2 NAM captures.';

  @override
  String get toneEmptyListIr => 'This list has no IR right now.';

  @override
  String get toneEmptyListCapture =>
      'This list has no A2 NAM capture right now.';

  @override
  String toneHiddenIrs({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count other tones are not shown: only IRs are listed here.',
      one: '1 other tone is not shown: only IRs are listed here.',
    );
    return '$_temp0';
  }

  @override
  String toneHiddenCaptures({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count other tones are not shown: the pedal takes A2 NAM captures only.',
      one: '1 other tone is not shown: the pedal takes A2 NAM captures only.',
    );
    return '$_temp0';
  }

  @override
  String get showMore => 'Show more';

  @override
  String byCreator({required String creator}) {
    return 'by $creator';
  }

  @override
  String get seeOnTone3000 => 'See it on TONE3000';

  @override
  String get getAction => 'Get';

  @override
  String get listTrending => 'Trending';

  @override
  String get listLatest => 'Latest';

  @override
  String get listFavorites => 'Favorites';

  @override
  String get listDownloaded => 'Downloaded';

  @override
  String get listMine => 'Mine';

  @override
  String get closeTheApp => 'Close the app?';

  @override
  String get pedalBeingUpdated => 'The pedal is being updated';

  @override
  String appBusyWithPedal({required String task}) {
    return 'The app is busy with the pedal ($task)';
  }

  @override
  String get closingBrick =>
      'Closing now can leave the pedal unusable. Wait until the app says it is done.';

  @override
  String get closingHalfWrite =>
      'Closing now can leave a write half done. Wait until the app says it is done.';

  @override
  String get closeAnyway => 'Close anyway';

  @override
  String get keepItOpen => 'Keep it open';

  @override
  String unsavedEdits({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count edited presets are not written or saved. Write them to the pedal, or save them to a file, to keep them.',
      one: '1 edited preset is not written or saved. Write it to the pedal, or save it to a file, to keep it.',
    );
    return '$_temp0';
  }

  @override
  String get discardMyEdits => 'Discard my edits';

  @override
  String get keepEditing => 'Keep editing';

  @override
  String get sendErrorReports => 'Send error reports?';

  @override
  String get dontSend => 'Don\'t send';

  @override
  String get keepSending => 'Keep sending';

  @override
  String get sendReports => 'Send reports';

  @override
  String get pedalDisconnectedEdits =>
      'The pedal was disconnected. Edits stay here; connect it again and detect it to go on.';

  @override
  String get readPresetsAgainQ => 'Read the presets again?';

  @override
  String get taskReadingPresets => 'Reading presets';

  @override
  String readFromAt({required String identity, required String time}) {
    return 'Read from $identity at $time';
  }

  @override
  String readOldFirmware({required String path}) {
    return 'Read P01-P79. This firmware has no EQ and cannot read P80, so both are left out; its presets are only shown, not edited. Raw copy kept at $path.';
  }

  @override
  String presetsWrongLayout({required String reason, required String path}) {
    return 'Presets are not in the Pocket AMP layout ($reason). Raw copy kept at $path.';
  }

  @override
  String get readAllPresets => 'Read all 80 presets and their EQ.';

  @override
  String get openAnotherFileQ => 'Open another file?';

  @override
  String get presetBackupType => 'Preset backup';

  @override
  String notValidBackup({required String reason}) {
    return 'Not a valid backup: $reason';
  }

  @override
  String get useFileDetailsQ => 'Use the preset details in this file?';

  @override
  String get useFileDetailsHelp =>
      'The file also has preset names, descriptions, labels and ratings. Replace the ones in the app with them? This applies to every preset, not only the ones you edit.';

  @override
  String get keepMine => 'Keep mine';

  @override
  String get taskSavingFile => 'Saving a file';

  @override
  String get notSavedNoFile => 'Not saved (no file chosen).';

  @override
  String savedAs({required String name}) {
    return 'Saved as $name.';
  }

  @override
  String savedTo({required String path}) {
    return 'Saved to $path.';
  }

  @override
  String get taskBackingUp => 'Backing up';

  @override
  String backupKeptAt({required String path}) {
    return 'Backup kept at $path.';
  }

  @override
  String get taskReadingNames => 'Reading names';

  @override
  String get readSlotNames20 =>
      'Read the names of the 20 AMP and 20 CAB slots.';

  @override
  String appUpdateAvailable({
    required String version,
    required String current,
  }) {
    return 'Pocket AMP Tools $version is out; you have $current. Get it where you got this one: the releases page, or your package manager.';
  }

  @override
  String get skipThisVersion => 'Skip this version';

  @override
  String get later => 'Later';

  @override
  String get getIt => 'Get it';

  @override
  String get namCaptureType => 'NAM capture (A2)';

  @override
  String get impulseResponseType => 'Impulse response';

  @override
  String addedFiles({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: 'Added $count files to the library.',
      one: 'Added 1 file to the library.',
    );
    return '$_temp0';
  }

  @override
  String libraryFolderUnreadable({required String reason}) {
    return 'The library folder cannot be read: $reason';
  }

  @override
  String get taskSendingModel => 'Sending the model';

  @override
  String get taskSendingIr => 'Sending the IR';

  @override
  String storedInSlot({
    required String file,
    required String block,
    required String name,
    required int slot,
  }) {
    return '\"$file\" stored in $block slot $slot as \"$name\".';
  }

  @override
  String holdsCabNote({required String stored, required String presets}) {
    return '$stored It holds its cabinet, so the CAB block was turned off in $presets; write the presets to keep it.';
  }

  @override
  String get openThisBackupQ => 'Open this backup?';

  @override
  String get fromTheEditor => 'the editor';

  @override
  String get restorePresetsQ => 'Restore presets?';

  @override
  String get writePresetsToPedalQ => 'Write presets to the pedal?';

  @override
  String overwriteOnPedal({
    required String from,
    required String identity,
    required String when,
  }) {
    return 'Presets and EQ that differ from $from ($identity, $when) will be overwritten on the pedal. Presets that already match are left alone.';
  }

  @override
  String get restoreAction => 'Restore';

  @override
  String get writeAction => 'Write';

  @override
  String get taskRestoringPresets => 'Restoring presets';

  @override
  String eqKeptNote({required String presets}) {
    return ' The EQ of $presets was left as on the pedal: it is stored in a form this app cannot write.';
  }

  @override
  String get nothingToWrite => 'Nothing to write: the pedal already matches.';

  @override
  String writtenChecked({required String diff}) {
    return 'Written and checked: $diff.';
  }

  @override
  String get restoreOldFirmwareQ => 'Restore presets from older firmware?';

  @override
  String restoreOldHelp({required String from, required String identity}) {
    return 'P01 to P79 that differ from $from ($identity) will be overwritten on the pedal. P80 could not be read on that firmware and its EQ did not exist, so P80 and the EQ of every preset stay as they are.';
  }

  @override
  String couldNotReadFile({required String name, required String reason}) {
    return 'Could not read $name: $reason';
  }

  @override
  String get detectPedal => 'Detect pedal';

  @override
  String get detectAgain => 'Detect again';

  @override
  String get lookingForPedal => 'Looking for the pedal…';

  @override
  String get noPedalConnected => 'No pedal connected';

  @override
  String get connectItHint =>
      'Connect it by USB (or pair it by Bluetooth) and close other MIDI apps';

  @override
  String get bluetoothNoUpdates => 'Bluetooth · no firmware updates';

  @override
  String firmwarePresetsOnly({required String version}) {
    return 'Firmware $version · presets only';
  }

  @override
  String get inUpdateMode => 'In update mode';

  @override
  String firmwareVersion({required String version}) {
    return 'Firmware $version';
  }

  @override
  String get hideAssistant => 'Hide the assistant';

  @override
  String get assistant => 'Assistant';

  @override
  String get pairOverBluetooth => 'Pair over Bluetooth';

  @override
  String get syncDevices => 'Sync devices';

  @override
  String get errorReports => 'Error reports';

  @override
  String get aboutLegalese =>
      'Community tool, not affiliated with M-VAVE.\nGPL-3.0. Update protocol from M-VAVE\'s FM1 Open project.';

  @override
  String get restoreBeforeUpdate => 'Restore my presets from before the update';

  @override
  String get fromBackupBeforeUpdate => 'the backup taken before the update';

  @override
  String get fromRawBeforeUpdate => 'the raw copy taken before the update';

  @override
  String get checkingNewerFirmware => 'Checking for a newer firmware…';

  @override
  String taskEllipsis({required String task}) {
    return '$task…';
  }

  @override
  String get resumeUpdate => 'Resume update';

  @override
  String get updateFirmware => 'Update firmware';

  @override
  String get firmwareFileStep => 'Firmware file';

  @override
  String get rowProduct => 'Product';

  @override
  String get rowVersion => 'Version';

  @override
  String get rowSource => 'Source';

  @override
  String get rowPackage => 'Package';

  @override
  String get notKnownOfficialPackage => 'not a known official package';

  @override
  String get rowLoader => 'Loader';

  @override
  String get loaderKnown => 'known, verified';

  @override
  String get loaderUnknown => 'UNKNOWN (refused)';

  @override
  String notValidPackage({required String reason}) {
    return 'Not a valid package: $reason';
  }

  @override
  String get useOfficialFwsc =>
      'Use the official .fwsc file from M-VAVE. Download it here or open one you already have.';

  @override
  String get downloadFromMvave => 'Download from M-VAVE';

  @override
  String get openFwsc => 'Open .fwsc file…';

  @override
  String get pedalStep => 'Pedal';

  @override
  String get rowModel => 'Model';

  @override
  String get rowInstalled => 'Installed';

  @override
  String get notKnownOverBluetooth => 'not known over Bluetooth';

  @override
  String get updateModeLower => 'update mode';

  @override
  String get rowPort => 'Port';

  @override
  String get waitingInUpdateMode =>
      'The pedal is waiting in update mode, probably from an interrupted update. Updating again will finish the job.';

  @override
  String get noPocketAmpFound =>
      'No Pocket AMP found. Connect it with a USB data cable, turn it on, close the M-VAVE app and try again.';

  @override
  String get connectByUsbHint =>
      'Connect the pedal by USB, turn it on and close any other app that uses MIDI.';

  @override
  String get warnBackup =>
      'A firmware update can overwrite some presets and their EQ. When it can read them, the app backs up all 80 first and offers to restore them when it is done.';

  @override
  String get warnCharge =>
      'Charge the battery and use a reliable USB data cable.';

  @override
  String get warnDontUnplug =>
      'Do not unplug, turn off or let the computer sleep until the app says it is done (about 2 minutes).';

  @override
  String get warnOwnRisk =>
      'Use at your own risk. This is a community tool, not affiliated with M-VAVE.';

  @override
  String get beforeYouUpdate => 'Before you update';

  @override
  String get pedalUpToDate => 'Your pedal is up to date';

  @override
  String runsLatestOfficial({required String version}) {
    return 'It runs $version, the latest firmware from M-VAVE.';
  }

  @override
  String runsFileVersion({required String version}) {
    return 'It runs $version, the version in this file.';
  }

  @override
  String get alreadyOnVersion => 'Already on this version';

  @override
  String get updateReady => 'Update ready';

  @override
  String fromVersionToVersion({required String from, required String to}) {
    return 'From version $from to $to';
  }

  @override
  String get phaseBackup => 'Backing up your presets';

  @override
  String get phasePreparing => 'Checking the pedal';

  @override
  String get phaseLoader => 'Sending the update loader';

  @override
  String get phaseWaitingLoader => 'Waiting for update mode';

  @override
  String get phaseFlash => 'Writing the firmware';

  @override
  String get phaseRebooting => 'Waiting for the pedal to restart';

  @override
  String get updating => 'Updating…';

  @override
  String get doNotUnplug => 'Do not unplug or turn off the pedal.';

  @override
  String get updateFinished => 'Update finished';

  @override
  String get updateFailed => 'Update failed';

  @override
  String get dismiss => 'Dismiss';

  @override
  String get writeNewFirmwareQ => 'Write new firmware?';

  @override
  String get interruptedUpdate =>
      'An interrupted update can leave the pedal unusable. Keep it connected and powered until the app says it is done.';

  @override
  String rebrandWarning({
    required String rebrand,
    required String family,
    required String evidence,
  }) {
    return 'This is a $rebrand, sold as a rebranded $family. This writes the $family firmware: afterwards the pedal reports itself as a $family, and this app cannot put the $rebrand firmware back. $evidence If its hardware differs, the pedal may stop working.';
  }

  @override
  String get noUnitUpdatedYet => 'No unit has been updated this way yet.';

  @override
  String turnRebrandInto({required String rebrand, required String family}) {
    return 'Turn my $rebrand into a $family. I accept it may brick the pedal.';
  }

  @override
  String get unknownPackageWarning =>
      'This is not a firmware package this app knows. It may be a newer official release, or a modified file: only the update loader inside it was checked. Write it only if it came from M-VAVE\'s own site.';

  @override
  String get iTrustFile => 'I trust where this file came from.';

  @override
  String get iBackedUp => 'I backed up my presets and accept the risk.';

  @override
  String get updateAction => 'Update';

  @override
  String get presetsPartBackup => 'Presets can only be backed up in part';

  @override
  String get presetsNoBackup => 'Presets cannot be backed up';

  @override
  String oldLayoutBackupHelp({required String path}) {
    return 'This firmware keeps presets in an older layout. A raw copy was saved to:\n$path\n\nAfter the update, P01 to P79 can be restored from it. P80 cannot be read on this firmware and will be lost.\n\nNothing has been written to the pedal yet.';
  }

  @override
  String otherLayoutBackupHelp({required String path}) {
    return 'This pedal\'s presets are not in the Pocket AMP layout, so they cannot be restored on the new firmware. A raw copy was saved to:\n$path\n\nNothing has been written to the pedal yet. If you continue, its current presets may be lost for good.';
  }

  @override
  String get updateWithoutBackup => 'Update without a backup';

  @override
  String get reportsExplained =>
      'Reports help fix crashes and show which pedals update well. They hold the error, the recent log lines, the app version, your system, and the pedal and firmware names. No presets, files or user name are sent, and your IP address is not stored. You can change this later with the bug button at the top.';

  @override
  String get onbWelcome => 'Welcome to Pocket AMP Tools';

  @override
  String get onbEdit =>
      'Edit the 80 presets of a Pocket AMP, whatever brand is printed on it, and hear each change on the pedal';

  @override
  String get onbSend =>
      'Send your own IRs and amp captures to its CAB and AMP slots';

  @override
  String get onbUpdate =>
      'Update its firmware. Your presets are backed up first';

  @override
  String get onbConnect => 'Connect the pedal';

  @override
  String get onbCharge => 'Charge it and turn it on';

  @override
  String get onbCable =>
      'Use a USB data cable. Many cables only charge, and the pedal is not found with them';

  @override
  String get onbCloseApps =>
      'Close the M-VAVE app, DAWs and browser tabs with Web MIDI: only one app can talk to the pedal at a time';

  @override
  String get onbReportsTitle => 'Send error reports?';

  @override
  String get onbReportsWhy =>
      'They help fix crashes and show which pedals update well';

  @override
  String get onbReportsSent =>
      'Sent: the error, recent log lines, app version, system, and the pedal and firmware names';

  @override
  String get onbReportsNever =>
      'Never sent: presets, files or your user name. Your IP address is not stored';

  @override
  String get onbReportsLater =>
      'Change it later with the bug button at the top';

  @override
  String pageOf({required int page, required int count}) {
    return 'Page $page of $count';
  }

  @override
  String get back => 'Back';

  @override
  String get start => 'Start';

  @override
  String get turnOnBluetooth =>
      'Turn on Bluetooth and allow \"Nearby devices\".';

  @override
  String notPairedBle({required String reason}) {
    return 'Not paired: $reason';
  }

  @override
  String get lookingForPocketAmp => 'Looking for a Pocket AMP nearby…';

  @override
  String get noUnpairedPedal =>
      'No unpaired pedal in range. Turn the pedal on, keep it close and look again. A pedal already paired is found by Detect again.';

  @override
  String get lookAgain => 'Look again';

  @override
  String get newConversation => 'New conversation';

  @override
  String get chooseAiService =>
      'Choose the AI service, its model and your API key to start.';

  @override
  String get openSettings => 'Open settings';

  @override
  String get ideaBlues => 'Make P01 a crunchy blues tone';

  @override
  String get ideaSlapback => 'Turn on a short slapback delay';

  @override
  String get ideaIrs => 'Which IRs do I have in the library?';

  @override
  String get ideaCab => 'Put a 4x12 cab IR in a free CAB slot';

  @override
  String get assistantIntro =>
      'Ask for a sound, or tell it what to change: blocks, models, knobs, the chain, the EQ, the files in your library. It edits the editor and, with the pedal connected, you hear it at once.';

  @override
  String get declined => 'Declined';

  @override
  String get writesPedalMemory =>
      'This writes the pedal\'s memory and cannot be undone from the app.';

  @override
  String get decline => 'Decline';

  @override
  String get allow => 'Allow';

  @override
  String get askTheAssistant => 'Ask the assistant…';

  @override
  String get stop => 'Stop';

  @override
  String get sendAction => 'Send';

  @override
  String get assistantSettingsSaved => 'Assistant settings saved.';

  @override
  String couldNotSaveAssistant({required String reason}) {
    return 'Could not save the assistant settings: $reason';
  }

  @override
  String get assistantCardHelp =>
      'The assistant sends your request and the preset to this service and puts its answer in the editor.';

  @override
  String get serviceField => 'Service';

  @override
  String get otherOpenAi => 'Other (OpenAI-compatible address)';

  @override
  String get addressField => 'Address';

  @override
  String get modelField => 'Model';

  @override
  String get apiKeyLocal => 'API key (not needed on this computer)';

  @override
  String get apiKey => 'API key';

  @override
  String get keyKeptPlain => 'Kept on this computer, in plain text.';

  @override
  String get autoWriteTitle => 'Write to the pedal without asking';

  @override
  String get autoWriteHelp =>
      'Off: the assistant asks before it sends a file to a slot or writes presets. On: it does them on its own; a slot it replaces is lost for good.';

  @override
  String get getKeyAt => 'Get a key at ';

  @override
  String get copyAddress => 'Copy address';

  @override
  String get addressCopied => 'Address copied.';

  @override
  String get logTitle => 'Log';

  @override
  String logLines({required int count}) {
    return '$count log lines';
  }

  @override
  String get copyForBugReport => 'Copy for a bug report';

  @override
  String get tellMeNewVersion => 'Tell me when a new version is out';

  @override
  String updateCardHelp({required String version}) {
    return 'You have version $version. Once a day the app asks GitHub which version is the latest; nothing about you is sent.';
  }

  @override
  String get updBlockBluetooth =>
      'The pedal is connected over Bluetooth. Firmware updates need the USB cable.';

  @override
  String updBlockUnsupported({required String family}) {
    return 'This package is for \"$family\", which this tool does not support.';
  }

  @override
  String get updBlockLoader =>
      'The package carries an unknown update loader; refusing to use it.';

  @override
  String updBlockPresetsOnly({required String family}) {
    return '\"$family\" is not on the list of pedals confirmed to be a Pocket AMP. Its presets can be used, but its firmware is not updated: a different pedal on the same chip would be bricked.';
  }

  @override
  String updBlockFamily({required String pedal, required String package}) {
    return 'The pedal is a \"$pedal\" but the package is for \"$package\".';
  }

  @override
  String updBlockSameVersion({required String version}) {
    return 'The pedal already runs version $version. It does not reinstall the version it already has.';
  }

  @override
  String get updAnotherPedal =>
      'Another pedal is connected. Unplug it and keep only the pedal to update.';

  @override
  String updIdentityNotConfirmed({
    required String expected,
    required String got,
  }) {
    return 'The pedal did not confirm its identity (expected \"$expected\", got $got). Click Detect again.';
  }

  @override
  String get updNothing => 'nothing';

  @override
  String updWrongResult({required String result, required String expected}) {
    return 'The pedal restarted as \"$result\", not \"$expected\". The new firmware may not have been accepted; try the update again.';
  }

  @override
  String get updDidNotReturn =>
      'The pedal did not come back. Do not unplug it: reconnect it, open this app again and run the update once more; it resumes from update mode.';

  @override
  String get updStoppedAfterStart =>
      'The pedal stopped after reading the start of the update and did not accept it. Its firmware was not changed.';
}

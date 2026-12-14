// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Spanish Castilian (`es`).
class AppLocalizationsEs extends AppLocalizations {
  AppLocalizationsEs([String locale = 'es']) : super(locale);

  @override
  String get sectionPresets => 'Presets';

  @override
  String get sectionLibrary => 'Biblioteca';

  @override
  String get sectionFirmware => 'Firmware';

  @override
  String get sectionBackups => 'Copias';

  @override
  String get sectionLive => 'En vivo';

  @override
  String get settingsTitle => 'Ajustes';

  @override
  String settingSaveFailed({required String error}) {
    return 'No se pudo guardar el ajuste: $error';
  }

  @override
  String get zoomTitle => 'Zoom';

  @override
  String get zoomHelp =>
      'Dibuja textos y gráficos más grandes, para leer la pantalla desde lejos.';

  @override
  String get editorSettingsTitle => 'Editor de presets';

  @override
  String get confirmWriteTitle => 'Preguntar antes de grabar en el pedal';

  @override
  String get confirmWriteHelp =>
      'Desactivado: Grabar en el pedal y Ctrl+S graban tus ediciones al instante. Restaurar una copia sobre presets que no se leyeron del pedal siempre pregunta.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageHelp =>
      'Se aplica al instante. Algunos textos, como los mensajes de error y el informe de errores, aún no están traducidos.';

  @override
  String get languageSystem => 'Igual que el sistema';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português (Brasil)';

  @override
  String get liveEmptyTitle => 'Toca tus presets';

  @override
  String get liveEmptyConnected =>
      'Lee los presets del pedal para cambiar entre ellos aquí, con botones grandes.';

  @override
  String get liveEmptyDisconnected =>
      'Conecta el pedal y lee sus presets para cambiar entre ellos aquí, con botones grandes.';

  @override
  String get readPresetsFromPedal => 'Leer los presets del pedal';

  @override
  String get noPresetMatchesFilter => 'Ningún preset coincide con el filtro.';

  @override
  String removeLabel({required String label}) {
    return 'Quitar $label';
  }

  @override
  String minStars({required int stars}) {
    return '$stars+ estrellas';
  }

  @override
  String get removeRating => 'Quitar la valoración';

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
    return '$shown de $total presets';
  }

  @override
  String get clearFilter => 'Borrar el filtro';

  @override
  String get smallerButtons => 'Botones más pequeños';

  @override
  String get largerButtons => 'Botones más grandes';

  @override
  String starsOfFive({required int stars}) {
    return '$stars de 5 estrellas';
  }

  @override
  String get edit => 'Editar';

  @override
  String get eqHead => 'Inicio';

  @override
  String get eqTail => 'Final';

  @override
  String blockN({required int n}) {
    return 'Bloque $n';
  }

  @override
  String get setlistTooltip => 'Setlist';

  @override
  String get allPresetsFilter => 'Todos los presets (filtro)';

  @override
  String get editSetlists => 'Editar setlists…';

  @override
  String setlistNoSongs({required String name}) {
    return '\"$name\" aún no tiene canciones. Añade algunas en Editar setlists….';
  }

  @override
  String songNotOnPedal({required String slot}) {
    return '$slot no existe en este pedal';
  }

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Siguiente';

  @override
  String get setlistsTitle => 'Setlists';

  @override
  String get done => 'Listo';

  @override
  String get noSetlistsYet => 'Aún no hay setlists.';

  @override
  String get newSetlist => 'Nueva setlist';

  @override
  String get removeSetlist => 'Quitar esta setlist';

  @override
  String setlistDefaultName({required int n}) {
    return 'Setlist $n';
  }

  @override
  String get nameLabel => 'Nombre';

  @override
  String get addPresetsHint =>
      'Añade los presets en el orden en que los tocas.';

  @override
  String get noteHint => 'Nota (tono, tempo, entrada…)';

  @override
  String get removeFromSetlist => 'Quitar de la setlist';

  @override
  String get presetNumber => 'Número de preset';

  @override
  String rangeHint({required int count}) {
    return '1 a $count';
  }

  @override
  String rangeError({required int count}) {
    return 'De 1 a $count';
  }

  @override
  String get add => 'Añadir';

  @override
  String addOpenPreset({required String slot}) {
    return 'Añadir el preset abierto ($slot)';
  }

  @override
  String get setlistPointsToSlot =>
      'Una canción apunta a un slot, no a un sonido: si el slot se graba de nuevo, la canción suena con el nuevo.';

  @override
  String get languageSpanish => 'Español';
}

// ignore: unused_import
import 'package:intl/intl.dart' as intl;

import 'app_localizations.dart';

// ignore_for_file: type=lint

/// The translations for Portuguese (`pt`).
class AppLocalizationsPt extends AppLocalizations {
  AppLocalizationsPt([String locale = 'pt']) : super(locale);

  @override
  String get sectionPresets => 'Presets';

  @override
  String get sectionLibrary => 'Biblioteca';

  @override
  String get sectionFirmware => 'Firmware';

  @override
  String get sectionBackups => 'Backups';

  @override
  String get sectionLive => 'Ao vivo';

  @override
  String get settingsTitle => 'Configurações';

  @override
  String settingSaveFailed({required String error}) {
    return 'Não foi possível salvar a configuração: $error';
  }

  @override
  String get zoomTitle => 'Zoom';

  @override
  String get zoomHelp =>
      'Desenha textos e gráficos maiores, para ler a tela de longe.';

  @override
  String get editorSettingsTitle => 'Editor de presets';

  @override
  String get confirmWriteTitle => 'Perguntar antes de gravar no pedal';

  @override
  String get confirmWriteHelp =>
      'Desligado: Gravar no pedal e Ctrl+S gravam suas edições na hora. Restaurar um backup sobre presets que não foram lidos do pedal sempre pergunta.';

  @override
  String get languageTitle => 'Idioma';

  @override
  String get languageHelp =>
      'Vale na hora. Alguns textos, como mensagens de erro e o relatório de bug, ainda não foram traduzidos.';

  @override
  String get languageSystem => 'Igual ao sistema';

  @override
  String get languageEnglish => 'English';

  @override
  String get languagePortuguese => 'Português (Brasil)';

  @override
  String get liveEmptyTitle => 'Toque seus presets';

  @override
  String get liveEmptyConnected =>
      'Leia os presets do pedal para trocar entre eles aqui, com botões grandes.';

  @override
  String get liveEmptyDisconnected =>
      'Conecte o pedal e leia os presets para trocar entre eles aqui, com botões grandes.';

  @override
  String get readPresetsFromPedal => 'Ler os presets do pedal';

  @override
  String get noPresetMatchesFilter => 'Nenhum preset corresponde ao filtro.';

  @override
  String removeLabel({required String label}) {
    return 'Remover $label';
  }

  @override
  String minStars({required int stars}) {
    return '$stars+ estrelas';
  }

  @override
  String get removeRating => 'Remover a nota';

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
  String get clearFilter => 'Limpar o filtro';

  @override
  String get smallerButtons => 'Botões menores';

  @override
  String get largerButtons => 'Botões maiores';

  @override
  String starsOfFive({required int stars}) {
    return '$stars de 5 estrelas';
  }

  @override
  String get edit => 'Editar';

  @override
  String get eqHead => 'Início';

  @override
  String get eqTail => 'Fim';

  @override
  String blockN({required int n}) {
    return 'Bloco $n';
  }

  @override
  String get setlistTooltip => 'Setlist';

  @override
  String get allPresetsFilter => 'Todos os presets (filtro)';

  @override
  String get editSetlists => 'Editar setlists…';

  @override
  String setlistNoSongs({required String name}) {
    return '\"$name\" ainda não tem músicas. Adicione algumas em Editar setlists….';
  }

  @override
  String songNotOnPedal({required String slot}) {
    return '$slot não existe neste pedal';
  }

  @override
  String get previous => 'Anterior';

  @override
  String get next => 'Próxima';

  @override
  String get setlistsTitle => 'Setlists';

  @override
  String get done => 'Pronto';

  @override
  String get noSetlistsYet => 'Ainda não há setlists.';

  @override
  String get newSetlist => 'Nova setlist';

  @override
  String get removeSetlist => 'Remover esta setlist';

  @override
  String setlistDefaultName({required int n}) {
    return 'Setlist $n';
  }

  @override
  String get nameLabel => 'Nome';

  @override
  String get addPresetsHint => 'Adicione os presets na ordem em que você toca.';

  @override
  String get noteHint => 'Nota (tom, andamento, deixa…)';

  @override
  String get removeFromSetlist => 'Remover da setlist';

  @override
  String get presetNumber => 'Número do preset';

  @override
  String rangeHint({required int count}) {
    return '1 a $count';
  }

  @override
  String rangeError({required int count}) {
    return 'De 1 a $count';
  }

  @override
  String get add => 'Adicionar';

  @override
  String addOpenPreset({required String slot}) {
    return 'Adicionar o preset aberto ($slot)';
  }

  @override
  String get setlistPointsToSlot =>
      'Uma música aponta para um slot, não para um som: se o slot for gravado de novo, a música toca o som novo.';

  @override
  String get languageSpanish => 'Español';
}

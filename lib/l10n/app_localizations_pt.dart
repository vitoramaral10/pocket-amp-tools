// ignore_for_file: deprecated_member_use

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

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Fechar';

  @override
  String get goAction => 'Ir';

  @override
  String get presetActions => 'Ações do preset';

  @override
  String get more => 'Mais';

  @override
  String get openFile => 'Abrir arquivo…';

  @override
  String get saveFile => 'Salvar arquivo…';

  @override
  String get readAgain => 'Ler de novo do pedal';

  @override
  String get copyAsJson => 'Copiar preset como JSON';

  @override
  String get pasteFromJson => 'Colar preset de JSON';

  @override
  String get copyTo => 'Copiar para…';

  @override
  String get swapWith => 'Trocar com…';

  @override
  String get moveTo => 'Mover para…';

  @override
  String get keyboardShortcuts => 'Atalhos de teclado';

  @override
  String get settings => 'Configurações';

  @override
  String get aboutMenu => 'Sobre…';

  @override
  String copiedAsJson({required String slot}) {
    return '$slot copiado como JSON.';
  }

  @override
  String arrangeCopyTitle({required String slot}) {
    return 'Copiar $slot para';
  }

  @override
  String arrangeSwapTitle({required String slot}) {
    return 'Trocar $slot com';
  }

  @override
  String arrangeMoveTitle({required String slot}) {
    return 'Mover $slot para';
  }

  @override
  String get pickAnother => 'Escolha outro preset';

  @override
  String get replaceDetails => 'Substituir nome, etiquetas e nota';

  @override
  String get moveShiftNote =>
      'Os presets do meio andam uma posição. Nomes, etiquetas e notas vão com eles.';

  @override
  String get swapNote => 'Nomes, etiquetas e notas vão com os presets.';

  @override
  String get copyAction => 'Copiar';

  @override
  String get swapAction => 'Trocar';

  @override
  String get moveAction => 'Mover';

  @override
  String pastedInto({required String slot}) {
    return 'Colado em $slot. Nada vai para o pedal até você gravar.';
  }

  @override
  String couldNotPaste({required String reason}) {
    return 'Não foi possível colar: $reason';
  }

  @override
  String couldNotReadClipboard({required String reason}) {
    return 'Não foi possível ler a área de transferência: $reason';
  }

  @override
  String get discardChanges => 'Descartar alterações';

  @override
  String get writeOnePreset => 'Gravar 1 preset no pedal';

  @override
  String writeNPresets({required int count}) {
    return 'Gravar $count presets no pedal';
  }

  @override
  String get writeToPedal => 'Gravar no pedal…';

  @override
  String viewingBackup({required String when}) {
    return 'Vendo um backup de $when, não o pedal. Nada muda no pedal até você restaurar.';
  }

  @override
  String get backToPedal => 'Voltar ao pedal';

  @override
  String get restoreToPedal => 'Restaurar no pedal…';

  @override
  String get emptyTitle => 'Edite seus 80 presets';

  @override
  String get emptyWithPedal =>
      'Leia-os do pedal, mude modelos, knobs, a cadeia de sinal e o EQ, e grave de volta só o que mudou. Você também pode abrir um arquivo de backup.';

  @override
  String get emptyNoPedal =>
      'Conecte o pedal para ler os presets, ou abra um arquivo de backup para editar sem o pedal.';

  @override
  String get goToPreset => 'Ir para o preset';

  @override
  String get shPrevPreset => 'Preset anterior';

  @override
  String get shNextPreset => 'Próximo preset';

  @override
  String get shTenPresets => '10 presets para trás ou para a frente';

  @override
  String get shFirstLast => 'Primeiro ou último preset';

  @override
  String get shGoToNumber => 'Ir a um preset pelo número';

  @override
  String get shOpenBlock => 'Abrir um bloco, contando da esquerda da cadeia';

  @override
  String get shToggleBlock => 'Ligar ou desligar o bloco aberto';

  @override
  String get shPrevNextModel => 'Modelo anterior ou próximo do bloco aberto';

  @override
  String get shFilter => 'Filtrar os presets';

  @override
  String get shClearFilter => 'Limpar o filtro';

  @override
  String get shCopyJson => 'Copiar o preset como JSON';

  @override
  String get shPasteJson => 'Colar um preset de JSON';

  @override
  String get shOpenFile => 'Abrir um arquivo';

  @override
  String get shWritePedal => 'Gravar no pedal';

  @override
  String get shSaveFile => 'Salvar em arquivo';

  @override
  String get shDiscardAll => 'Descartar todas as alterações';

  @override
  String get shReadAgain => 'Ler de novo do pedal';

  @override
  String get shZoom => 'Aumentar, diminuir ou voltar a 100%';

  @override
  String get shShowShortcuts => 'Mostrar estes atalhos';

  @override
  String get shortcutsNote =>
      'Navegar entre presets segue o filtro, exceto F2. As setas trocam de preset, a menos que um knob ou campo de texto esteja com foco.';

  @override
  String get differsFromPedal => 'Diferente do pedal';

  @override
  String get presetVolume => 'Volume do preset';

  @override
  String get chainOrderHint =>
      'O pedal mantém FX e AMP no início da cadeia; os outros quatro podem ficar em qualquer ordem.';

  @override
  String keyHint({required String key}) {
    return 'Tecla $key';
  }

  @override
  String eqNotWritable({required String bytes}) {
    return 'Guardado numa forma que este app não consegue gravar de volta ($bytes). Fica como está.';
  }

  @override
  String get resetEq => 'Zerar o EQ (desligado, plano)';

  @override
  String arrangedCopied({required String from, required String to}) {
    return '$from copiado para $to';
  }

  @override
  String arrangedSwapped({required String from, required String to}) {
    return '$from e $to trocados';
  }

  @override
  String arrangedMoved({required String from, required String to}) {
    return '$from movido para $to';
  }

  @override
  String arrangedDone({required String done}) {
    return '$done. Nada vai para o pedal até você gravar.';
  }

  @override
  String arrangedDoneNoEq({required String done}) {
    return '$done, exceto o EQ (mantido como está). Nada vai para o pedal até você gravar.';
  }

  @override
  String get editMetaTooltip => 'Nome, etiquetas e nota';

  @override
  String get addAName => 'Adicionar um nome';

  @override
  String get noName => 'Sem nome';

  @override
  String get filterPresets => 'Filtrar presets';

  @override
  String get filterPresetsOn => 'Filtrar presets (ligado)';

  @override
  String get nameField => 'Nome';

  @override
  String get nameFieldHint => 'Um nome curto para este som';

  @override
  String get descriptionField => 'Descrição';

  @override
  String get descriptionHint => 'Como soa e como foi montado';

  @override
  String get genresTitle => 'Gêneros';

  @override
  String get usesTitle => 'Uso';

  @override
  String get tagsTitle => 'Tags';

  @override
  String get genreNoun => 'gênero';

  @override
  String get useNoun => 'uso';

  @override
  String get tagNoun => 'tag';

  @override
  String addThing({required String thing}) {
    return 'Adicionar $thing';
  }

  @override
  String newThing({required String thing}) {
    return 'Adicionar $thing';
  }

  @override
  String get change => 'Alterar';

  @override
  String pickThings({required String things}) {
    return 'Escolher $things';
  }

  @override
  String get notRated => 'Sem nota';

  @override
  String ratedOfFive({required int stars}) {
    return 'Nota $stars de 5';
  }

  @override
  String ratingOfFive({required int stars}) {
    return '$stars de 5';
  }

  @override
  String get clearRating => 'Limpar a nota';

  @override
  String removeQuoted({required String label}) {
    return 'Remover \"$label\"';
  }

  @override
  String removeQuotedQuestion({required String label}) {
    return 'Remover \"$label\"?';
  }

  @override
  String get removeAction => 'Remover';

  @override
  String losesOne({required String thing}) {
    return '1 preset tem esse item e perde essa informação ($thing).';
  }

  @override
  String losesMany({required int count, required String thing}) {
    return '$count presets têm esse item e perdem essa informação ($thing).';
  }

  @override
  String get ratingTitle => 'Nota';

  @override
  String get anyRating => 'Qualquer';

  @override
  String get fiveStars => '5 estrelas';

  @override
  String get clear => 'Limpar';

  @override
  String filterExplain({required int shown, required int total}) {
    return 'Qualquer valor dentro de um grupo, todos os grupos ao mesmo tempo. $shown de $total presets combinam.';
  }

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get libraryAmpHint =>
      'Suas capturas de amp: arquivos .nam A2 do TONE3000. O pedal toca o modelo pequeno (Lite) delas.';

  @override
  String libraryCabHint({required int samples}) {
    return 'Suas IRs: arquivos WAV, convertidos para o que o pedal toca (44,1 kHz, mono, $samples amostras).';
  }

  @override
  String get ampsTab => 'Amps';

  @override
  String get cabsTab => 'Gabinetes';

  @override
  String get yourFiles => 'Seus arquivos';

  @override
  String yourFilesN({required int count}) {
    return 'Seus arquivos ($count)';
  }

  @override
  String get addNamFiles => 'Adicionar arquivos .nam…';

  @override
  String get addWavFiles => 'Adicionar arquivos WAV…';

  @override
  String get getCapturesFull => 'Baixar capturas do TONE3000';

  @override
  String get getIrsFull => 'Baixar IRs do TONE3000';

  @override
  String get getCapturesFrom => 'Baixar capturas do';

  @override
  String get getIrsFrom => 'Baixar IRs do';

  @override
  String get noCapturesYet => 'Nenhuma captura ainda';

  @override
  String get noIrsYet => 'Nenhuma IR ainda';

  @override
  String get addNamHint =>
      'Adicione os arquivos .nam que você baixou; eles são copiados para a biblioteca, então os originais podem ir embora.';

  @override
  String get addWavHint =>
      'Adicione seus arquivos WAV; eles são copiados para a biblioteca, então os originais podem ir embora.';

  @override
  String get sendToPedal => 'Enviar ao pedal…';

  @override
  String get renameMenu => 'Renomear…';

  @override
  String get deleteFromLibraryMenu => 'Excluir da biblioteca…';

  @override
  String inSlot({required String slots}) {
    return 'No slot $slots';
  }

  @override
  String inSlots({required String slots}) {
    return 'Nos slots $slots';
  }

  @override
  String get onThePedal => 'No pedal';

  @override
  String get readFromPedal => 'Ler do pedal';

  @override
  String get readAgainShort => 'Ler de novo';

  @override
  String get ampSlots => 'Slots de AMP';

  @override
  String get cabSlots => 'Slots de CAB';

  @override
  String get readSlotNamesHint =>
      'Leia os nomes dos slots do pedal para começar.';

  @override
  String connectToSeeSlots({required String block}) {
    return 'Conecte o pedal para ver os slots de $block.';
  }

  @override
  String fromYourLibrary({required String name}) {
    return 'Da sua biblioteca: $name';
  }

  @override
  String get loadFromLibrary => 'Carregar da biblioteca…';

  @override
  String sendToWhichSlot({required String file, required String block}) {
    return 'Enviar \"$file\" para qual slot de $block?';
  }

  @override
  String fromNameParen({required String name}) {
    return '(de $name)';
  }

  @override
  String putWhichFile({required String block, required int slot}) {
    return 'Qual arquivo colocar no slot $slot de $block?';
  }

  @override
  String replaceSlotTitle({required String block, required int slot}) {
    return 'Substituir o slot $slot de $block?';
  }

  @override
  String replaceWarnAmp({required String current}) {
    return '\"$current\" é substituído de vez: o app não consegue ler os modelos de volta do pedal. Presets que usam este slot vão tocar o modelo novo.';
  }

  @override
  String replaceWarnCab({required String current}) {
    return '\"$current\" é substituída de vez: o app não consegue ler as IRs de volta do pedal. Presets que usam este slot vão tocar a IR nova.';
  }

  @override
  String get nameOnPedal => 'Nome no pedal';

  @override
  String get replaceAction => 'Substituir';

  @override
  String get renameAction => 'Renomear';

  @override
  String get nameInLibrary => 'Nome na biblioteca';

  @override
  String deleteFromLibraryTitle({required String name}) {
    return 'Excluir \"$name\" da biblioteca?';
  }

  @override
  String get deleteFromLibraryWarn =>
      'O arquivo é excluído deste computador. Slots do pedal que o têm continuam tocando.';

  @override
  String get deleteAction => 'Excluir';

  @override
  String deleteBackupTitle({required String name}) {
    return 'Excluir o backup \"$name\"?';
  }

  @override
  String get deleteBackupWarn =>
      'O arquivo é excluído deste computador. Isso não pode ser desfeito.';

  @override
  String couldNotDelete({required String name, required String reason}) {
    return 'Não foi possível excluir $name: $reason';
  }

  @override
  String get backupsTitle => 'Backups';

  @override
  String get backupsHint =>
      'Ficam em Documentos/Pocket AMP Tools. O app cria um antes de cada atualização de firmware.';

  @override
  String get backUpNow => 'Fazer backup do pedal agora';

  @override
  String couldNotListBackups({required String reason}) {
    return 'Não foi possível listar os backups: $reason';
  }

  @override
  String get noBackupsYet => 'Nenhum backup ainda.';

  @override
  String get noBackupsHint =>
      'Faça backup do pedal agora, ou deixe o app fazer: ele guarda uma cópia antes de cada atualização de firmware.';

  @override
  String get deleteBackupTooltip => 'Excluir backup';

  @override
  String get rawCopyNote =>
      'Cópia bruta de firmware antigo: P01–P79 podem ser restaurados; P80 e o EQ ficam como estão no pedal.';

  @override
  String get restoreMenu => 'Restaurar…';

  @override
  String notReadable({required String reason}) {
    return 'Ilegível: $reason';
  }

  @override
  String get actions => 'Ações';

  @override
  String get openInEditor => 'Abrir no editor';

  @override
  String get deleteMenu => 'Excluir…';

  @override
  String syncGotThrough({required String firewall}) {
    return 'A sincronização agora passa pelo $firewall, só em redes de casa e escritório.';
  }

  @override
  String firewallNotChanged({required String reason}) {
    return 'O firewall não foi alterado. $reason';
  }

  @override
  String firewallIsOn({required String firewall}) {
    return 'O firewall $firewall está ligado';
  }

  @override
  String firewallExplain({required int port}) {
    return 'Ele impede que outros dispositivos encontrem e alcancem este. Liberar a sincronização abre a porta $port só para redes de casa e escritório (endereços privados), nunca para a internet. O sistema pede sua senha.';
  }

  @override
  String get letSyncThrough => 'Liberar a sincronização';

  @override
  String wantsToPair({required String name}) {
    return '$name quer parear';
  }

  @override
  String pairWith({required String name}) {
    return 'Parear com $name';
  }

  @override
  String checkSameCode({required String name}) {
    return 'Confira se $name mostra este mesmo código:';
  }

  @override
  String get codesDifferHint =>
      'Se os códigos forem diferentes, cancele: outro dispositivo pode estar no meio.';

  @override
  String get codesMatch => 'Os códigos conferem';

  @override
  String get notPairedNo => 'Não pareou: um dos dois dispositivos recusou.';

  @override
  String pairedWith({required String name}) {
    return 'Pareado com $name. Eles ficam em sincronia enquanto o app estiver aberto nos dois.';
  }

  @override
  String notPairedError({required String reason}) {
    return 'Não pareou: $reason';
  }

  @override
  String forgetTitle({required String name}) {
    return 'Esquecer $name?';
  }

  @override
  String get forgetWarn =>
      'Este dispositivo para de sincronizar com ele. Nada é apagado em nenhum dos dois. Esqueça este dispositivo no outro também, ou pareie de novo.';

  @override
  String get forgetAction => 'Esquecer';

  @override
  String get nameOfThisDevice => 'Nome deste dispositivo';

  @override
  String get save => 'Salvar';

  @override
  String firewallHintLinux({required int port}) {
    return 'Nada depois de um minuto? Um firewall pode estar bloqueando: libere a porta $port, TCP e UDP (com ufw: sudo ufw allow $port).';
  }

  @override
  String get firewallHintDesktop =>
      'Se o sistema perguntar se o Pocket AMP Tools pode usar a rede, permita.';

  @override
  String get justNow => 'agora há pouco';

  @override
  String minutesAgo({required int n}) {
    return 'há $n min';
  }

  @override
  String hoursAgo({required int n}) {
    return 'há $n h';
  }

  @override
  String daysAgo({required int n}) {
    return 'há $n d';
  }

  @override
  String get syncDevicesTitle => 'Sincronizar dispositivos';

  @override
  String get keepInSync => 'Manter meus dispositivos em sincronia';

  @override
  String get keepInSyncHelp =>
      'Com o app aberto neles, os dispositivos pareados nesta rede compartilham sozinhos a biblioteca, os backups de presets e os nomes, notas e avaliações dos presets. Nada sai da sua rede; chaves, logins e configurações ficam em cada dispositivo.';

  @override
  String get howOthersSeeThis => 'Como os outros dispositivos veem este';

  @override
  String get renameTooltip => 'Renomear';

  @override
  String get pairedDevices => 'Dispositivos pareados';

  @override
  String get noneYetPair => 'Nenhum ainda. Pareie um abaixo.';

  @override
  String get onThisNetwork => 'Nesta rede';

  @override
  String get notInSight =>
      'Fora de alcance (o app está fechado ou ele está em outra rede)';

  @override
  String lastSynced({required String when}) {
    return 'última sincronização $when';
  }

  @override
  String get forgetTooltip => 'Esquecer';

  @override
  String get otherDevicesOnNetwork => 'Outros dispositivos nesta rede';

  @override
  String get lookingForDevices =>
      'Procurando… Abra esta página no outro dispositivo, no mesmo Wi-Fi, com a sincronização ligada.';

  @override
  String get pairAction => 'Parear';

  @override
  String get toneSignInAgain => 'O TONE3000 pediu que você entre de novo.';

  @override
  String get toneNoIr => 'Este tom não tem IR para baixar.';

  @override
  String get toneNoCapture => 'Este tom não tem captura A2 NAM para baixar.';

  @override
  String toneAddedToLibrary({required String name}) {
    return '\"$name\" adicionado à sua biblioteca.';
  }

  @override
  String get toneHoldsCab =>
      ' Ela já traz o gabinete: presets que a tocam ficam com o bloco CAB desligado.';

  @override
  String whichIrOf({required String title}) {
    return 'Qual IR de \"$title\"?';
  }

  @override
  String whichCaptureOf({required String title}) {
    return 'Qual captura de \"$title\"?';
  }

  @override
  String get linkCopied => 'Link copiado: abra no navegador.';

  @override
  String get toneIrsTitle => 'IRs';

  @override
  String get toneCapturesTitle => 'Capturas';

  @override
  String get signOut => 'Sair';

  @override
  String get poweredBy => 'Com tecnologia TONE3000 · tone3000.com';

  @override
  String get toneWelcomeIr =>
      'O TONE3000 hospeda capturas de amp e IRs gratuitas feitas pela comunidade. Entre com sua conta lá para ver o que está em alta, buscar e colocar IRs na sua biblioteca sem sair do app.';

  @override
  String get toneWelcomeCapture =>
      'O TONE3000 hospeda capturas de amp e IRs gratuitas feitas pela comunidade. Entre com sua conta lá para ver o que está em alta, buscar e colocar capturas A2 na sua biblioteca sem sair do app.';

  @override
  String get toneApproveNote =>
      'Você aprova o login em tone3000.com; o app nunca vê sua senha. Ele só lê suas listas e baixa o que você escolher.';

  @override
  String get signInWithTone => 'Entrar com o TONE3000';

  @override
  String get approveWithCode => 'Aprove o login no TONE3000 com este código:';

  @override
  String get openTone3000 => 'Abrir o TONE3000';

  @override
  String get waitingApprove =>
      'Esperando você aprovar. Você pode usar um celular ou outro computador para isso.';

  @override
  String get toneSearchHint =>
      'Buscar no TONE3000: um amp, um pedal, um criador…';

  @override
  String get toneNothingHere => 'Nada aqui para o pedal';

  @override
  String toneNoMatchIr({required String query}) {
    return 'Nenhuma IR corresponde a \"$query\".';
  }

  @override
  String toneNoMatchCapture({required String query}) {
    return 'Nenhuma captura A2 NAM corresponde a \"$query\".';
  }

  @override
  String get toneFavoriteIr =>
      'Favorite um tom em tone3000.com e ele aparece aqui. O pedal aceita IRs.';

  @override
  String get toneFavoriteCapture =>
      'Favorite um tom em tone3000.com e ele aparece aqui. O pedal aceita capturas A2 NAM.';

  @override
  String get toneEmptyListIr => 'Esta lista não tem IR no momento.';

  @override
  String get toneEmptyListCapture =>
      'Esta lista não tem captura A2 NAM no momento.';

  @override
  String toneHiddenIrs({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count outros tons não são mostrados: aqui só aparecem IRs.',
      one: '1 outro tom não é mostrado: aqui só aparecem IRs.',
    );
    return '$_temp0';
  }

  @override
  String toneHiddenCaptures({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count outros tons não são mostrados: o pedal aceita só capturas A2 NAM.',
      one: '1 outro tom não é mostrado: o pedal aceita só capturas A2 NAM.',
    );
    return '$_temp0';
  }

  @override
  String get showMore => 'Mostrar mais';

  @override
  String byCreator({required String creator}) {
    return 'por $creator';
  }

  @override
  String get seeOnTone3000 => 'Ver no TONE3000';

  @override
  String get getAction => 'Baixar';

  @override
  String get listTrending => 'Em alta';

  @override
  String get listLatest => 'Recentes';

  @override
  String get listFavorites => 'Favoritos';

  @override
  String get listDownloaded => 'Baixados';

  @override
  String get listMine => 'Meus';

  @override
  String get closeTheApp => 'Fechar o app?';

  @override
  String get pedalBeingUpdated => 'O pedal está sendo atualizado';

  @override
  String appBusyWithPedal({required String task}) {
    return 'O app está ocupado com o pedal ($task)';
  }

  @override
  String get closingBrick =>
      'Fechar agora pode deixar o pedal inutilizável. Espere o app avisar que terminou.';

  @override
  String get closingHalfWrite =>
      'Fechar agora pode deixar uma gravação pela metade. Espere o app avisar que terminou.';

  @override
  String get closeAnyway => 'Fechar mesmo assim';

  @override
  String get keepItOpen => 'Manter aberto';

  @override
  String unsavedEdits({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count presets editados não foram gravados nem salvos. Grave-os no pedal ou salve em arquivo para guardá-los.',
      one: '1 preset editado não foi gravado nem salvo. Grave-o no pedal ou salve em arquivo para guardá-lo.',
    );
    return '$_temp0';
  }

  @override
  String get discardMyEdits => 'Descartar minhas edições';

  @override
  String get keepEditing => 'Continuar editando';

  @override
  String get sendErrorReports => 'Enviar relatórios de erro?';

  @override
  String get dontSend => 'Não enviar';

  @override
  String get keepSending => 'Continuar enviando';

  @override
  String get sendReports => 'Enviar relatórios';

  @override
  String get pedalDisconnectedEdits =>
      'O pedal foi desconectado. As edições ficam aqui; conecte-o de novo e detecte-o para continuar.';

  @override
  String get readPresetsAgainQ => 'Ler os presets de novo?';

  @override
  String get taskReadingPresets => 'Lendo os presets';

  @override
  String readFromAt({required String identity, required String time}) {
    return 'Lido de $identity às $time';
  }

  @override
  String readOldFirmware({required String path}) {
    return 'P01-P79 lidos. Este firmware não tem EQ e não consegue ler o P80, então os dois ficam de fora; os presets dele só são mostrados, não editados. Cópia bruta guardada em $path.';
  }

  @override
  String presetsWrongLayout({required String reason, required String path}) {
    return 'Os presets não estão no formato do Pocket AMP ($reason). Cópia bruta guardada em $path.';
  }

  @override
  String get readAllPresets => 'Lidos os 80 presets e o EQ deles.';

  @override
  String get openAnotherFileQ => 'Abrir outro arquivo?';

  @override
  String get presetBackupType => 'Backup de presets';

  @override
  String notValidBackup({required String reason}) {
    return 'Backup inválido: $reason';
  }

  @override
  String get useFileDetailsQ => 'Usar os detalhes dos presets deste arquivo?';

  @override
  String get useFileDetailsHelp =>
      'O arquivo também tem nomes, descrições, etiquetas e notas dos presets. Substituir os do app por eles? Isso vale para todos os presets, não só os que você edita.';

  @override
  String get keepMine => 'Manter os meus';

  @override
  String get taskSavingFile => 'Salvando um arquivo';

  @override
  String get notSavedNoFile => 'Não salvo (nenhum arquivo escolhido).';

  @override
  String savedAs({required String name}) {
    return 'Salvo como $name.';
  }

  @override
  String savedTo({required String path}) {
    return 'Salvo em $path.';
  }

  @override
  String get taskBackingUp => 'Fazendo backup';

  @override
  String backupKeptAt({required String path}) {
    return 'Backup guardado em $path.';
  }

  @override
  String get taskReadingNames => 'Lendo os nomes';

  @override
  String get readSlotNames20 =>
      'Lidos os nomes dos 20 slots de AMP e dos 20 de CAB.';

  @override
  String appUpdateAvailable({
    required String version,
    required String current,
  }) {
    return 'O Pocket AMP Tools $version saiu; você tem o $current. Baixe onde baixou este: a página de releases ou seu gerenciador de pacotes.';
  }

  @override
  String get skipThisVersion => 'Pular esta versão';

  @override
  String get later => 'Depois';

  @override
  String get getIt => 'Baixar';

  @override
  String get namCaptureType => 'Captura NAM (A2)';

  @override
  String get impulseResponseType => 'Resposta ao impulso';

  @override
  String addedFiles({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count arquivos adicionados à biblioteca.',
      one: '1 arquivo adicionado à biblioteca.',
    );
    return '$_temp0';
  }

  @override
  String libraryFolderUnreadable({required String reason}) {
    return 'Não foi possível ler a pasta da biblioteca: $reason';
  }

  @override
  String get taskSendingModel => 'Enviando o modelo';

  @override
  String get taskSendingIr => 'Enviando a IR';

  @override
  String storedInSlot({
    required String file,
    required String block,
    required String name,
    required int slot,
  }) {
    return '\"$file\" guardado no slot $slot de $block como \"$name\".';
  }

  @override
  String holdsCabNote({required String stored, required String presets}) {
    return '$stored Ele já traz o gabinete, então o bloco CAB foi desligado em $presets; grave os presets para manter.';
  }

  @override
  String get openThisBackupQ => 'Abrir este backup?';

  @override
  String get fromTheEditor => 'o editor';

  @override
  String get restorePresetsQ => 'Restaurar os presets?';

  @override
  String get writePresetsToPedalQ => 'Gravar os presets no pedal?';

  @override
  String overwriteOnPedal({
    required String from,
    required String identity,
    required String when,
  }) {
    return 'Presets e EQ que diferem de $from ($identity, $when) serão sobrescritos no pedal. Presets que já são iguais ficam como estão.';
  }

  @override
  String get restoreAction => 'Restaurar';

  @override
  String get writeAction => 'Gravar';

  @override
  String get taskRestoringPresets => 'Restaurando os presets';

  @override
  String eqKeptNote({required String presets}) {
    return ' O EQ de $presets ficou como está no pedal: ele está guardado num formato que este app não consegue gravar.';
  }

  @override
  String get nothingToWrite => 'Nada para gravar: o pedal já está igual.';

  @override
  String writtenChecked({required String diff}) {
    return 'Gravado e conferido: $diff.';
  }

  @override
  String get restoreOldFirmwareQ => 'Restaurar presets de um firmware antigo?';

  @override
  String restoreOldHelp({required String from, required String identity}) {
    return 'Os P01 a P79 que diferem de $from ($identity) serão sobrescritos no pedal. O P80 não pôde ser lido nesse firmware e o EQ não existia, então o P80 e o EQ de todos os presets ficam como estão.';
  }

  @override
  String couldNotReadFile({required String name, required String reason}) {
    return 'Não foi possível ler $name: $reason';
  }

  @override
  String get detectPedal => 'Detectar pedal';

  @override
  String get detectAgain => 'Detectar de novo';

  @override
  String get lookingForPedal => 'Procurando o pedal…';

  @override
  String get noPedalConnected => 'Nenhum pedal conectado';

  @override
  String get connectItHint =>
      'Conecte por USB (ou pareie por Bluetooth) e feche os outros apps de MIDI';

  @override
  String get bluetoothNoUpdates => 'Bluetooth · sem atualização de firmware';

  @override
  String firmwarePresetsOnly({required String version}) {
    return 'Firmware $version · só presets';
  }

  @override
  String get inUpdateMode => 'Em modo de atualização';

  @override
  String firmwareVersion({required String version}) {
    return 'Firmware $version';
  }

  @override
  String get hideAssistant => 'Esconder o assistente';

  @override
  String get assistant => 'Assistente';

  @override
  String get pairOverBluetooth => 'Parear por Bluetooth';

  @override
  String get syncDevices => 'Sincronizar dispositivos';

  @override
  String get errorReports => 'Relatórios de erro';

  @override
  String get aboutLegalese =>
      'Ferramenta da comunidade, sem ligação com a M-VAVE.\nGPL-3.0. Protocolo de atualização do projeto FM1 Open da M-VAVE.';

  @override
  String get restoreBeforeUpdate =>
      'Restaurar meus presets de antes da atualização';

  @override
  String get fromBackupBeforeUpdate => 'o backup feito antes da atualização';

  @override
  String get fromRawBeforeUpdate => 'a cópia bruta feita antes da atualização';

  @override
  String get checkingNewerFirmware => 'Procurando um firmware mais novo…';

  @override
  String taskEllipsis({required String task}) {
    return '$task…';
  }

  @override
  String get resumeUpdate => 'Retomar a atualização';

  @override
  String get updateFirmware => 'Atualizar o firmware';

  @override
  String get firmwareFileStep => 'Arquivo de firmware';

  @override
  String get rowProduct => 'Produto';

  @override
  String get rowVersion => 'Versão';

  @override
  String get rowSource => 'Origem';

  @override
  String get rowPackage => 'Pacote';

  @override
  String get notKnownOfficialPackage => 'não é um pacote oficial conhecido';

  @override
  String get rowLoader => 'Loader';

  @override
  String get loaderKnown => 'conhecido, verificado';

  @override
  String get loaderUnknown => 'DESCONHECIDO (recusado)';

  @override
  String notValidPackage({required String reason}) {
    return 'Pacote inválido: $reason';
  }

  @override
  String get useOfficialFwsc =>
      'Use o arquivo .fwsc oficial da M-VAVE. Baixe aqui ou abra um que você já tenha.';

  @override
  String get downloadFromMvave => 'Baixar da M-VAVE';

  @override
  String get openFwsc => 'Abrir arquivo .fwsc…';

  @override
  String get pedalStep => 'Pedal';

  @override
  String get rowModel => 'Modelo';

  @override
  String get rowInstalled => 'Instalado';

  @override
  String get notKnownOverBluetooth => 'desconhecido por Bluetooth';

  @override
  String get updateModeLower => 'modo de atualização';

  @override
  String get rowPort => 'Porta';

  @override
  String get waitingInUpdateMode =>
      'O pedal está esperando em modo de atualização, provavelmente de uma atualização interrompida. Atualizar de novo termina o trabalho.';

  @override
  String get noPocketAmpFound =>
      'Nenhum Pocket AMP encontrado. Conecte com um cabo USB de dados, ligue-o, feche o app da M-VAVE e tente de novo.';

  @override
  String get connectByUsbHint =>
      'Conecte o pedal por USB, ligue-o e feche qualquer outro app que use MIDI.';

  @override
  String get warnBackup =>
      'Uma atualização de firmware pode sobrescrever alguns presets e o EQ deles. Quando consegue lê-los, o app faz backup dos 80 antes e oferece restaurá-los no fim.';

  @override
  String get warnCharge =>
      'Carregue a bateria e use um cabo USB de dados confiável.';

  @override
  String get warnDontUnplug =>
      'Não desconecte, não desligue nem deixe o computador suspender até o app avisar que terminou (cerca de 2 minutos).';

  @override
  String get warnOwnRisk =>
      'Use por sua conta e risco. Esta é uma ferramenta da comunidade, sem ligação com a M-VAVE.';

  @override
  String get beforeYouUpdate => 'Antes de atualizar';

  @override
  String get pedalUpToDate => 'Seu pedal está atualizado';

  @override
  String runsLatestOfficial({required String version}) {
    return 'Ele roda a $version, o firmware mais recente da M-VAVE.';
  }

  @override
  String runsFileVersion({required String version}) {
    return 'Ele roda a $version, a versão deste arquivo.';
  }

  @override
  String get alreadyOnVersion => 'Já está nesta versão';

  @override
  String get updateReady => 'Atualização pronta';

  @override
  String fromVersionToVersion({required String from, required String to}) {
    return 'Da versão $from para a $to';
  }

  @override
  String get phaseBackup => 'Fazendo backup dos seus presets';

  @override
  String get phasePreparing => 'Verificando o pedal';

  @override
  String get phaseLoader => 'Enviando o loader de atualização';

  @override
  String get phaseWaitingLoader => 'Esperando o modo de atualização';

  @override
  String get phaseFlash => 'Gravando o firmware';

  @override
  String get phaseRebooting => 'Esperando o pedal reiniciar';

  @override
  String get updating => 'Atualizando…';

  @override
  String get doNotUnplug => 'Não desconecte nem desligue o pedal.';

  @override
  String get updateFinished => 'Atualização concluída';

  @override
  String get updateFailed => 'Falha na atualização';

  @override
  String get dismiss => 'Dispensar';

  @override
  String get writeNewFirmwareQ => 'Gravar o novo firmware?';

  @override
  String get interruptedUpdate =>
      'Uma atualização interrompida pode deixar o pedal inutilizável. Mantenha-o conectado e ligado até o app avisar que terminou.';

  @override
  String rebrandWarning({
    required String rebrand,
    required String family,
    required String evidence,
  }) {
    return 'Este é um $rebrand, vendido como um $family com outra marca. Isto grava o firmware do $family: depois o pedal se apresenta como $family, e este app não consegue recolocar o firmware do $rebrand. $evidence Se o hardware dele for diferente, o pedal pode parar de funcionar.';
  }

  @override
  String get noUnitUpdatedYet => 'Nenhuma unidade foi atualizada assim ainda.';

  @override
  String turnRebrandInto({required String rebrand, required String family}) {
    return 'Transformar meu $rebrand em um $family. Aceito que isso pode inutilizar o pedal.';
  }

  @override
  String get unknownPackageWarning =>
      'Este não é um pacote de firmware que o app conhece. Pode ser uma versão oficial mais nova ou um arquivo modificado: só o loader de atualização dentro dele foi verificado. Grave só se ele veio do site da própria M-VAVE.';

  @override
  String get iTrustFile => 'Confio na origem deste arquivo.';

  @override
  String get iBackedUp => 'Fiz backup dos meus presets e aceito o risco.';

  @override
  String get updateAction => 'Atualizar';

  @override
  String get presetsPartBackup => 'Os presets só podem ter backup parcial';

  @override
  String get presetsNoBackup => 'Os presets não podem ter backup';

  @override
  String oldLayoutBackupHelp({required String path}) {
    return 'Este firmware guarda os presets num formato antigo. Uma cópia bruta foi salva em:\n$path\n\nDepois da atualização, dá para restaurar o P01 ao P79 a partir dela. O P80 não pode ser lido neste firmware e será perdido.\n\nNada foi gravado no pedal ainda.';
  }

  @override
  String otherLayoutBackupHelp({required String path}) {
    return 'Os presets deste pedal não estão no formato do Pocket AMP, então não podem ser restaurados no firmware novo. Uma cópia bruta foi salva em:\n$path\n\nNada foi gravado no pedal ainda. Se continuar, os presets atuais dele podem ser perdidos para sempre.';
  }

  @override
  String get updateWithoutBackup => 'Atualizar sem backup';

  @override
  String get reportsExplained =>
      'Os relatórios ajudam a corrigir falhas e mostram quais pedais atualizam bem. Eles contêm o erro, as últimas linhas do log, a versão do app, seu sistema e os nomes do pedal e do firmware. Nenhum preset, arquivo ou nome de usuário é enviado, e seu endereço IP não é guardado. Você pode mudar isso depois no botão de bug no alto.';

  @override
  String get onbWelcome => 'Bem-vindo ao Pocket AMP Tools';

  @override
  String get onbEdit =>
      'Edite os 80 presets de um Pocket AMP, seja qual for a marca impressa nele, e ouça cada mudança no pedal';

  @override
  String get onbSend =>
      'Envie suas próprias IRs e capturas de amp para os slots de CAB e AMP dele';

  @override
  String get onbUpdate =>
      'Atualize o firmware dele. Seus presets passam por backup antes';

  @override
  String get onbConnect => 'Conecte o pedal';

  @override
  String get onbCharge => 'Carregue-o e ligue-o';

  @override
  String get onbCable =>
      'Use um cabo USB de dados. Muitos cabos só carregam, e com eles o pedal não é encontrado';

  @override
  String get onbCloseApps =>
      'Feche o app da M-VAVE, DAWs e abas do navegador com Web MIDI: só um app pode falar com o pedal por vez';

  @override
  String get onbReportsTitle => 'Enviar relatórios de erro?';

  @override
  String get onbReportsWhy =>
      'Eles ajudam a corrigir falhas e mostram quais pedais atualizam bem';

  @override
  String get onbReportsSent =>
      'Enviado: o erro, as últimas linhas do log, a versão do app, o sistema e os nomes do pedal e do firmware';

  @override
  String get onbReportsNever =>
      'Nunca enviado: presets, arquivos ou seu nome de usuário. Seu endereço IP não é guardado';

  @override
  String get onbReportsLater => 'Mude depois no botão de bug no alto';

  @override
  String pageOf({required int page, required int count}) {
    return 'Página $page de $count';
  }

  @override
  String get back => 'Voltar';

  @override
  String get start => 'Começar';

  @override
  String get turnOnBluetooth =>
      'Ligue o Bluetooth e permita \"Dispositivos próximos\".';

  @override
  String notPairedBle({required String reason}) {
    return 'Não pareou: $reason';
  }

  @override
  String get lookingForPocketAmp => 'Procurando um Pocket AMP por perto…';

  @override
  String get noUnpairedPedal =>
      'Nenhum pedal sem pareamento ao alcance. Ligue o pedal, mantenha-o perto e procure de novo. Um pedal já pareado é encontrado por Detectar de novo.';

  @override
  String get lookAgain => 'Procurar de novo';

  @override
  String get newConversation => 'Nova conversa';

  @override
  String get chooseAiService =>
      'Escolha o serviço de IA, o modelo e sua chave de API para começar.';

  @override
  String get openSettings => 'Abrir configurações';

  @override
  String get ideaBlues => 'Faça do P01 um blues com crunch';

  @override
  String get ideaSlapback => 'Ligue um delay slapback curto';

  @override
  String get ideaIrs => 'Que IRs eu tenho na biblioteca?';

  @override
  String get ideaCab => 'Coloque uma IR de gabinete 4x12 num slot de CAB livre';

  @override
  String get assistantIntro =>
      'Peça um som, ou diga o que mudar: blocos, modelos, knobs, a cadeia, o EQ, os arquivos da biblioteca. Ele edita o editor e, com o pedal conectado, você ouve na hora.';

  @override
  String get declined => 'Recusado';

  @override
  String get writesPedalMemory =>
      'Isto grava na memória do pedal e não pode ser desfeito pelo app.';

  @override
  String get decline => 'Recusar';

  @override
  String get allow => 'Permitir';

  @override
  String get askTheAssistant => 'Pergunte ao assistente…';

  @override
  String get stop => 'Parar';

  @override
  String get sendAction => 'Enviar';

  @override
  String get assistantSettingsSaved => 'Configurações do assistente salvas.';

  @override
  String couldNotSaveAssistant({required String reason}) {
    return 'Não foi possível salvar as configurações do assistente: $reason';
  }

  @override
  String get assistantCardHelp =>
      'O assistente envia seu pedido e o preset a este serviço e coloca a resposta no editor.';

  @override
  String get serviceField => 'Serviço';

  @override
  String get otherOpenAi => 'Outro (endereço compatível com OpenAI)';

  @override
  String get addressField => 'Endereço';

  @override
  String get modelField => 'Modelo';

  @override
  String get apiKeyLocal => 'Chave de API (não precisa neste computador)';

  @override
  String get apiKey => 'Chave de API';

  @override
  String get keyKeptPlain => 'Guardada neste computador, em texto simples.';

  @override
  String get autoWriteTitle => 'Gravar no pedal sem perguntar';

  @override
  String get autoWriteHelp =>
      'Desligado: o assistente pergunta antes de enviar um arquivo a um slot ou gravar presets. Ligado: ele faz isso sozinho; o slot que ele substitui é perdido para sempre.';

  @override
  String get getKeyAt => 'Pegue uma chave em ';

  @override
  String get copyAddress => 'Copiar endereço';

  @override
  String get addressCopied => 'Endereço copiado.';

  @override
  String get logTitle => 'Log';

  @override
  String logLines({required int count}) {
    return '$count linhas de log';
  }

  @override
  String get copyForBugReport => 'Copiar para um relatório de bug';

  @override
  String get tellMeNewVersion => 'Avise-me quando sair uma versão nova';

  @override
  String updateCardHelp({required String version}) {
    return 'Você tem a versão $version. Uma vez por dia o app pergunta ao GitHub qual é a versão mais recente; nada sobre você é enviado.';
  }

  @override
  String get updBlockBluetooth =>
      'O pedal está conectado por Bluetooth. A atualização de firmware precisa do cabo USB.';

  @override
  String updBlockUnsupported({required String family}) {
    return 'Este pacote é para \"$family\", que esta ferramenta não suporta.';
  }

  @override
  String get updBlockLoader =>
      'O pacote traz um loader de atualização desconhecido; recusado.';

  @override
  String updBlockPresetsOnly({required String family}) {
    return '\"$family\" não está na lista de pedais confirmados como Pocket AMP. Os presets dele podem ser usados, mas o firmware não é atualizado: um pedal diferente com o mesmo chip seria inutilizado.';
  }

  @override
  String updBlockFamily({required String pedal, required String package}) {
    return 'O pedal é um \"$pedal\", mas o pacote é para \"$package\".';
  }

  @override
  String updBlockSameVersion({required String version}) {
    return 'O pedal já roda a versão $version. Ele não reinstala a versão que já tem.';
  }

  @override
  String get updAnotherPedal =>
      'Outro pedal está conectado. Desconecte-o e deixe só o pedal a atualizar.';

  @override
  String updIdentityNotConfirmed({
    required String expected,
    required String got,
  }) {
    return 'O pedal não confirmou a identidade dele (esperado \"$expected\", recebido $got). Clique em Detectar de novo.';
  }

  @override
  String get updNothing => 'nada';

  @override
  String updWrongResult({required String result, required String expected}) {
    return 'O pedal reiniciou como \"$result\", não como \"$expected\". O firmware novo pode não ter sido aceito; tente a atualização de novo.';
  }

  @override
  String get updDidNotReturn =>
      'O pedal não voltou. Não o desconecte: reconecte-o, abra este app de novo e rode a atualização mais uma vez; ela continua a partir do modo de atualização.';

  @override
  String get updStoppedAfterStart =>
      'O pedal parou depois de ler o início da atualização e não a aceitou. O firmware dele não foi alterado.';
}

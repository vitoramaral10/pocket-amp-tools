// ignore_for_file: deprecated_member_use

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

  @override
  String get cancel => 'Cancelar';

  @override
  String get close => 'Cerrar';

  @override
  String get goAction => 'Ir';

  @override
  String get presetActions => 'Acciones del preset';

  @override
  String get more => 'Más';

  @override
  String get openFile => 'Abrir archivo…';

  @override
  String get saveFile => 'Guardar archivo…';

  @override
  String get readAgain => 'Volver a leer del pedal';

  @override
  String get copyAsJson => 'Copiar preset como JSON';

  @override
  String get pasteFromJson => 'Pegar preset desde JSON';

  @override
  String get copyTo => 'Copiar a…';

  @override
  String get swapWith => 'Intercambiar con…';

  @override
  String get moveTo => 'Mover a…';

  @override
  String get keyboardShortcuts => 'Atajos de teclado';

  @override
  String get settings => 'Ajustes';

  @override
  String get aboutMenu => 'Acerca de…';

  @override
  String copiedAsJson({required String slot}) {
    return '$slot copiado como JSON.';
  }

  @override
  String arrangeCopyTitle({required String slot}) {
    return 'Copiar $slot a';
  }

  @override
  String arrangeSwapTitle({required String slot}) {
    return 'Intercambiar $slot con';
  }

  @override
  String arrangeMoveTitle({required String slot}) {
    return 'Mover $slot a';
  }

  @override
  String get pickAnother => 'Elige otro preset';

  @override
  String get replaceDetails => 'Reemplazar su nombre, etiquetas y valoración';

  @override
  String get moveShiftNote =>
      'Los presets intermedios se desplazan una posición. Nombres, etiquetas y valoraciones van con ellos.';

  @override
  String get swapNote =>
      'Nombres, etiquetas y valoraciones van con los presets.';

  @override
  String get copyAction => 'Copiar';

  @override
  String get swapAction => 'Intercambiar';

  @override
  String get moveAction => 'Mover';

  @override
  String pastedInto({required String slot}) {
    return 'Pegado en $slot. Nada llega al pedal hasta que lo escribas.';
  }

  @override
  String couldNotPaste({required String reason}) {
    return 'No se pudo pegar: $reason';
  }

  @override
  String couldNotReadClipboard({required String reason}) {
    return 'No se pudo leer el portapapeles: $reason';
  }

  @override
  String get discardChanges => 'Descartar cambios';

  @override
  String get writeOnePreset => 'Escribir 1 preset en el pedal';

  @override
  String writeNPresets({required int count}) {
    return 'Escribir $count presets en el pedal';
  }

  @override
  String get writeToPedal => 'Escribir en el pedal…';

  @override
  String viewingBackup({required String when}) {
    return 'Viendo una copia de $when, no el pedal. Nada cambia en el pedal hasta que la restaures.';
  }

  @override
  String get backToPedal => 'Volver al pedal';

  @override
  String get restoreToPedal => 'Restaurar en el pedal…';

  @override
  String get emptyTitle => 'Edita tus 80 presets';

  @override
  String get emptyWithPedal =>
      'Léelos del pedal, cambia modelos, potenciómetros, la cadena de señal y el EQ, y escribe de vuelta solo lo que cambió. También puedes abrir un archivo de copia.';

  @override
  String get emptyNoPedal =>
      'Conecta el pedal para leer sus presets, o abre un archivo de copia para editar sin el pedal.';

  @override
  String get goToPreset => 'Ir al preset';

  @override
  String get shPrevPreset => 'Preset anterior';

  @override
  String get shNextPreset => 'Preset siguiente';

  @override
  String get shTenPresets => '10 presets atrás o adelante';

  @override
  String get shFirstLast => 'Primer o último preset';

  @override
  String get shGoToNumber => 'Ir a un preset por número';

  @override
  String get shOpenBlock =>
      'Abrir un bloque, contando desde la izquierda de la cadena';

  @override
  String get shToggleBlock => 'Encender o apagar el bloque abierto';

  @override
  String get shPrevNextModel =>
      'Modelo anterior o siguiente del bloque abierto';

  @override
  String get shFilter => 'Filtrar los presets';

  @override
  String get shClearFilter => 'Borrar el filtro';

  @override
  String get shCopyJson => 'Copiar el preset como JSON';

  @override
  String get shPasteJson => 'Pegar un preset desde JSON';

  @override
  String get shOpenFile => 'Abrir un archivo';

  @override
  String get shWritePedal => 'Escribir en el pedal';

  @override
  String get shSaveFile => 'Guardar en un archivo';

  @override
  String get shDiscardAll => 'Descartar todos los cambios';

  @override
  String get shReadAgain => 'Volver a leer del pedal';

  @override
  String get shZoom => 'Acercar, alejar o volver al 100%';

  @override
  String get shShowShortcuts => 'Mostrar estos atajos';

  @override
  String get shortcutsNote =>
      'Moverse entre presets sigue el filtro, salvo F2. Las flechas cambian de preset salvo que un potenciómetro o campo de texto tenga el foco.';

  @override
  String get differsFromPedal => 'Distinto del pedal';

  @override
  String get presetVolume => 'Volumen del preset';

  @override
  String get chainOrderHint =>
      'El pedal mantiene FX y AMP al inicio de la cadena; los otros cuatro pueden ir en cualquier orden.';

  @override
  String keyHint({required String key}) {
    return 'Tecla $key';
  }

  @override
  String eqNotWritable({required String bytes}) {
    return 'Guardado de una forma que esta app no puede escribir de vuelta ($bytes). Se queda como está.';
  }

  @override
  String get resetEq => 'Restablecer EQ (apagado, plano)';

  @override
  String arrangedCopied({required String from, required String to}) {
    return '$from copiado a $to';
  }

  @override
  String arrangedSwapped({required String from, required String to}) {
    return '$from y $to intercambiados';
  }

  @override
  String arrangedMoved({required String from, required String to}) {
    return '$from movido a $to';
  }

  @override
  String arrangedDone({required String done}) {
    return '$done. Nada llega al pedal hasta que lo escribas.';
  }

  @override
  String arrangedDoneNoEq({required String done}) {
    return '$done, salvo el EQ (se queda como está). Nada llega al pedal hasta que lo escribas.';
  }

  @override
  String get editMetaTooltip => 'Nombre, etiquetas y valoración';

  @override
  String get addAName => 'Añadir un nombre';

  @override
  String get noName => 'Sin nombre';

  @override
  String get filterPresets => 'Filtrar presets';

  @override
  String get filterPresetsOn => 'Filtrar presets (activo)';

  @override
  String get nameField => 'Nombre';

  @override
  String get nameFieldHint => 'Un nombre corto para este sonido';

  @override
  String get descriptionField => 'Descripción';

  @override
  String get descriptionHint => 'Cómo suena y cómo está montado';

  @override
  String get genresTitle => 'Géneros';

  @override
  String get usesTitle => 'Uso';

  @override
  String get tagsTitle => 'Etiquetas';

  @override
  String get genreNoun => 'género';

  @override
  String get useNoun => 'uso';

  @override
  String get tagNoun => 'etiqueta';

  @override
  String addThing({required String thing}) {
    return 'Añadir $thing';
  }

  @override
  String newThing({required String thing}) {
    return 'Añadir $thing';
  }

  @override
  String get change => 'Cambiar';

  @override
  String pickThings({required String things}) {
    return 'Elegir $things';
  }

  @override
  String get notRated => 'Sin valoración';

  @override
  String ratedOfFive({required int stars}) {
    return 'Valoración $stars de 5';
  }

  @override
  String ratingOfFive({required int stars}) {
    return '$stars de 5';
  }

  @override
  String get clearRating => 'Borrar la valoración';

  @override
  String removeQuoted({required String label}) {
    return 'Quitar \"$label\"';
  }

  @override
  String removeQuotedQuestion({required String label}) {
    return '¿Quitar \"$label\"?';
  }

  @override
  String get removeAction => 'Quitar';

  @override
  String losesOne({required String thing}) {
    return '1 preset lo tiene y pierde esa información ($thing).';
  }

  @override
  String losesMany({required int count, required String thing}) {
    return '$count presets lo tienen y pierden esa información ($thing).';
  }

  @override
  String get ratingTitle => 'Valoración';

  @override
  String get anyRating => 'Cualquiera';

  @override
  String get fiveStars => '5 estrellas';

  @override
  String get clear => 'Borrar';

  @override
  String filterExplain({required int shown, required int total}) {
    return 'Cualquier valor dentro de un grupo, todos los grupos a la vez. Coinciden $shown de $total presets.';
  }

  @override
  String get libraryTitle => 'Biblioteca';

  @override
  String get libraryAmpHint =>
      'Tus capturas de ampli: archivos .nam A2 de TONE3000. El pedal reproduce su modelo pequeño (Lite).';

  @override
  String libraryCabHint({required int samples}) {
    return 'Tus IR: archivos WAV, convertidos a lo que reproduce el pedal (44,1 kHz, mono, $samples muestras).';
  }

  @override
  String get ampsTab => 'Amplis';

  @override
  String get cabsTab => 'Pantallas';

  @override
  String get yourFiles => 'Tus archivos';

  @override
  String yourFilesN({required int count}) {
    return 'Tus archivos ($count)';
  }

  @override
  String get addNamFiles => 'Añadir archivos .nam…';

  @override
  String get addWavFiles => 'Añadir archivos WAV…';

  @override
  String get getCapturesFull => 'Obtener capturas de TONE3000';

  @override
  String get getIrsFull => 'Obtener IR de TONE3000';

  @override
  String get getCapturesFrom => 'Obtener capturas de';

  @override
  String get getIrsFrom => 'Obtener IR de';

  @override
  String get noCapturesYet => 'Aún no hay capturas';

  @override
  String get noIrsYet => 'Aún no hay IR';

  @override
  String get addNamHint =>
      'Añade los archivos .nam que descargaste; se copian a la biblioteca, así que puedes borrar los originales.';

  @override
  String get addWavHint =>
      'Añade tus archivos WAV; se copian a la biblioteca, así que puedes borrar los originales.';

  @override
  String get sendToPedal => 'Enviar al pedal…';

  @override
  String get renameMenu => 'Renombrar…';

  @override
  String get deleteFromLibraryMenu => 'Eliminar de la biblioteca…';

  @override
  String inSlot({required String slots}) {
    return 'En el slot $slots';
  }

  @override
  String inSlots({required String slots}) {
    return 'En los slots $slots';
  }

  @override
  String get onThePedal => 'En el pedal';

  @override
  String get readFromPedal => 'Leer del pedal';

  @override
  String get readAgainShort => 'Leer otra vez';

  @override
  String get ampSlots => 'Slots de AMP';

  @override
  String get cabSlots => 'Slots de CAB';

  @override
  String get readSlotNamesHint =>
      'Lee los nombres de los slots del pedal para empezar.';

  @override
  String connectToSeeSlots({required String block}) {
    return 'Conecta el pedal para ver sus slots de $block.';
  }

  @override
  String fromYourLibrary({required String name}) {
    return 'De tu biblioteca: $name';
  }

  @override
  String get loadFromLibrary => 'Cargar desde la biblioteca…';

  @override
  String sendToWhichSlot({required String file, required String block}) {
    return '¿A qué slot de $block enviar \"$file\"?';
  }

  @override
  String fromNameParen({required String name}) {
    return '(de $name)';
  }

  @override
  String putWhichFile({required String block, required int slot}) {
    return '¿Qué archivo poner en el slot $slot de $block?';
  }

  @override
  String replaceSlotTitle({required String block, required int slot}) {
    return '¿Reemplazar el slot $slot de $block?';
  }

  @override
  String replaceWarnAmp({required String current}) {
    return '\"$current\" se reemplaza para siempre: la app no puede leer los modelos de vuelta del pedal. Los presets que usan este slot sonarán con el modelo nuevo.';
  }

  @override
  String replaceWarnCab({required String current}) {
    return '\"$current\" se reemplaza para siempre: la app no puede leer las IR de vuelta del pedal. Los presets que usan este slot sonarán con la IR nueva.';
  }

  @override
  String get nameOnPedal => 'Nombre en el pedal';

  @override
  String get replaceAction => 'Reemplazar';

  @override
  String get renameAction => 'Renombrar';

  @override
  String get nameInLibrary => 'Nombre en la biblioteca';

  @override
  String deleteFromLibraryTitle({required String name}) {
    return '¿Eliminar \"$name\" de la biblioteca?';
  }

  @override
  String get deleteFromLibraryWarn =>
      'El archivo se elimina de este equipo. Los slots del pedal que lo tienen siguen reproduciéndolo.';

  @override
  String get deleteAction => 'Eliminar';

  @override
  String deleteBackupTitle({required String name}) {
    return '¿Eliminar la copia \"$name\"?';
  }

  @override
  String get deleteBackupWarn =>
      'El archivo se elimina de este equipo. No se puede deshacer.';

  @override
  String couldNotDelete({required String name, required String reason}) {
    return 'No se pudo eliminar $name: $reason';
  }

  @override
  String get backupsTitle => 'Copias de seguridad';

  @override
  String get backupsHint =>
      'Se guardan en Documentos/Pocket AMP Tools. La app crea una antes de cada actualización de firmware.';

  @override
  String get backUpNow => 'Copiar el pedal ahora';

  @override
  String couldNotListBackups({required String reason}) {
    return 'No se pudieron listar las copias: $reason';
  }

  @override
  String get noBackupsYet => 'Aún no hay copias.';

  @override
  String get noBackupsHint =>
      'Copia el pedal ahora, o deja que lo haga la app: guarda una copia antes de cada actualización de firmware.';

  @override
  String get deleteBackupTooltip => 'Eliminar copia';

  @override
  String get rawCopyNote =>
      'Copia en bruto de firmware antiguo: se pueden restaurar P01–P79; P80 y el EQ se quedan como están en el pedal.';

  @override
  String get restoreMenu => 'Restaurar…';

  @override
  String notReadable({required String reason}) {
    return 'No se puede leer: $reason';
  }

  @override
  String get actions => 'Acciones';

  @override
  String get openInEditor => 'Abrir en el editor';

  @override
  String get deleteMenu => 'Eliminar…';

  @override
  String syncGotThrough({required String firewall}) {
    return 'La sincronización ya pasa por $firewall, solo en redes de casa y oficina.';
  }

  @override
  String firewallNotChanged({required String reason}) {
    return 'No se cambió el cortafuegos. $reason';
  }

  @override
  String firewallIsOn({required String firewall}) {
    return 'El cortafuegos de $firewall está activo';
  }

  @override
  String firewallExplain({required int port}) {
    return 'Impide que otros dispositivos encuentren y alcancen a este. Permitir la sincronización abre el puerto $port solo a redes de casa y oficina (direcciones privadas), nunca a internet. El sistema te pide la contraseña.';
  }

  @override
  String get letSyncThrough => 'Permitir la sincronización';

  @override
  String wantsToPair({required String name}) {
    return '$name quiere emparejarse';
  }

  @override
  String pairWith({required String name}) {
    return 'Emparejar con $name';
  }

  @override
  String checkSameCode({required String name}) {
    return 'Comprueba que $name muestra este mismo código:';
  }

  @override
  String get codesDifferHint =>
      'Si los códigos son distintos, cancela: otro dispositivo puede estar en medio.';

  @override
  String get codesMatch => 'Los códigos coinciden';

  @override
  String get notPairedNo =>
      'No se emparejó: uno de los dos dispositivos dijo que no.';

  @override
  String pairedWith({required String name}) {
    return 'Emparejado con $name. Se mantienen sincronizados mientras la app esté abierta en ambos.';
  }

  @override
  String notPairedError({required String reason}) {
    return 'No se emparejó: $reason';
  }

  @override
  String forgetTitle({required String name}) {
    return '¿Olvidar $name?';
  }

  @override
  String get forgetWarn =>
      'Este dispositivo deja de sincronizarse con él. No se borra nada en ninguno. Olvida este dispositivo también en el otro, o vuelve a emparejarlos.';

  @override
  String get forgetAction => 'Olvidar';

  @override
  String get nameOfThisDevice => 'Nombre de este dispositivo';

  @override
  String get save => 'Guardar';

  @override
  String firewallHintLinux({required int port}) {
    return '¿Nada tras un minuto? Puede que un cortafuegos lo bloquee: permite el puerto $port, TCP y UDP (con ufw: sudo ufw allow $port).';
  }

  @override
  String get firewallHintDesktop =>
      'Si el sistema pregunta si Pocket AMP Tools puede usar la red, permítelo.';

  @override
  String get justNow => 'justo ahora';

  @override
  String minutesAgo({required int n}) {
    return 'hace $n min';
  }

  @override
  String hoursAgo({required int n}) {
    return 'hace $n h';
  }

  @override
  String daysAgo({required int n}) {
    return 'hace $n d';
  }

  @override
  String get syncDevicesTitle => 'Sincronizar dispositivos';

  @override
  String get keepInSync => 'Mantener mis dispositivos sincronizados';

  @override
  String get keepInSyncHelp =>
      'Con la app abierta en ellos, los dispositivos emparejados en esta red comparten por sí solos la biblioteca, las copias de presets y los nombres, notas y valoraciones de los presets. Nada sale de tu red; las claves, sesiones y ajustes se quedan en cada dispositivo.';

  @override
  String get howOthersSeeThis => 'Cómo ven este dispositivo los demás';

  @override
  String get renameTooltip => 'Renombrar';

  @override
  String get pairedDevices => 'Dispositivos emparejados';

  @override
  String get noneYetPair => 'Ninguno aún. Empareja uno abajo.';

  @override
  String get onThisNetwork => 'En esta red';

  @override
  String get notInSight =>
      'Fuera de alcance (la app está cerrada o está en otra red)';

  @override
  String lastSynced({required String when}) {
    return 'última sincronización $when';
  }

  @override
  String get forgetTooltip => 'Olvidar';

  @override
  String get otherDevicesOnNetwork => 'Otros dispositivos en esta red';

  @override
  String get lookingForDevices =>
      'Buscando… Abre esta página en el otro dispositivo, en la misma Wi-Fi, con la sincronización activada.';

  @override
  String get pairAction => 'Emparejar';

  @override
  String get toneSignInAgain =>
      'TONE3000 te pidió que inicies sesión otra vez.';

  @override
  String get toneNoIr => 'Este tono no tiene IR para obtener.';

  @override
  String get toneNoCapture => 'Este tono no tiene captura A2 NAM para obtener.';

  @override
  String toneAddedToLibrary({required String name}) {
    return '\"$name\" añadido a tu biblioteca.';
  }

  @override
  String get toneHoldsCab =>
      ' Incluye su pantalla: los presets que la reproducen tienen el bloque CAB apagado.';

  @override
  String whichIrOf({required String title}) {
    return '¿Qué IR de \"$title\"?';
  }

  @override
  String whichCaptureOf({required String title}) {
    return '¿Qué captura de \"$title\"?';
  }

  @override
  String get linkCopied => 'Enlace copiado: ábrelo en el navegador.';

  @override
  String get toneIrsTitle => 'IR';

  @override
  String get toneCapturesTitle => 'Capturas';

  @override
  String get signOut => 'Cerrar sesión';

  @override
  String get poweredBy => 'Con tecnología de TONE3000 · tone3000.com';

  @override
  String get toneWelcomeIr =>
      'TONE3000 aloja capturas de ampli e IR gratuitas hechas por su comunidad. Inicia sesión con tu cuenta allí para ver lo que está de moda, buscar y poner IR en tu biblioteca sin salir de la app.';

  @override
  String get toneWelcomeCapture =>
      'TONE3000 aloja capturas de ampli e IR gratuitas hechas por su comunidad. Inicia sesión con tu cuenta allí para ver lo que está de moda, buscar y poner capturas A2 en tu biblioteca sin salir de la app.';

  @override
  String get toneApproveNote =>
      'Apruebas el inicio de sesión en tone3000.com; la app nunca ve tu contraseña. Solo lee tus listas y descarga lo que elijas.';

  @override
  String get signInWithTone => 'Iniciar sesión con TONE3000';

  @override
  String get approveWithCode =>
      'Aprueba el inicio de sesión en TONE3000 con este código:';

  @override
  String get openTone3000 => 'Abrir TONE3000';

  @override
  String get waitingApprove =>
      'Esperando a que apruebes. Puedes usar un móvil u otro ordenador para hacerlo.';

  @override
  String get toneSearchHint =>
      'Buscar en TONE3000: un ampli, un pedal, un creador…';

  @override
  String get toneNothingHere => 'Nada aquí para el pedal';

  @override
  String toneNoMatchIr({required String query}) {
    return 'Ninguna IR coincide con \"$query\".';
  }

  @override
  String toneNoMatchCapture({required String query}) {
    return 'Ninguna captura A2 NAM coincide con \"$query\".';
  }

  @override
  String get toneFavoriteIr =>
      'Marca un tono como favorito en tone3000.com y aparece aquí. El pedal acepta IR.';

  @override
  String get toneFavoriteCapture =>
      'Marca un tono como favorito en tone3000.com y aparece aquí. El pedal acepta capturas A2 NAM.';

  @override
  String get toneEmptyListIr => 'Esta lista no tiene IR por ahora.';

  @override
  String get toneEmptyListCapture =>
      'Esta lista no tiene capturas A2 NAM por ahora.';

  @override
  String toneHiddenIrs({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count tonos más no se muestran: aquí solo se listan IR.',
      one: '1 tono más no se muestra: aquí solo se listan IR.',
    );
    return '$_temp0';
  }

  @override
  String toneHiddenCaptures({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count tonos más no se muestran: el pedal solo acepta capturas A2 NAM.',
      one: '1 tono más no se muestra: el pedal solo acepta capturas A2 NAM.',
    );
    return '$_temp0';
  }

  @override
  String get showMore => 'Mostrar más';

  @override
  String byCreator({required String creator}) {
    return 'por $creator';
  }

  @override
  String get seeOnTone3000 => 'Verlo en TONE3000';

  @override
  String get getAction => 'Obtener';

  @override
  String get listTrending => 'Tendencias';

  @override
  String get listLatest => 'Recientes';

  @override
  String get listFavorites => 'Favoritos';

  @override
  String get listDownloaded => 'Descargados';

  @override
  String get listMine => 'Míos';

  @override
  String get closeTheApp => '¿Cerrar la app?';

  @override
  String get pedalBeingUpdated => 'El pedal se está actualizando';

  @override
  String appBusyWithPedal({required String task}) {
    return 'La app está ocupada con el pedal ($task)';
  }

  @override
  String get closingBrick =>
      'Cerrar ahora puede dejar el pedal inservible. Espera a que la app avise de que ha terminado.';

  @override
  String get closingHalfWrite =>
      'Cerrar ahora puede dejar una escritura a medias. Espera a que la app avise de que ha terminado.';

  @override
  String get closeAnyway => 'Cerrar de todos modos';

  @override
  String get keepItOpen => 'Mantenerla abierta';

  @override
  String unsavedEdits({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other:
          '$count presets editados no se han escrito ni guardado. Escríbelos en el pedal, o guárdalos en un archivo, para conservarlos.',
      one: '1 preset editado no se ha escrito ni guardado. Escríbelo en el pedal, o guárdalo en un archivo, para conservarlo.',
    );
    return '$_temp0';
  }

  @override
  String get discardMyEdits => 'Descartar mis ediciones';

  @override
  String get keepEditing => 'Seguir editando';

  @override
  String get sendErrorReports => '¿Enviar informes de errores?';

  @override
  String get dontSend => 'No enviar';

  @override
  String get keepSending => 'Seguir enviando';

  @override
  String get sendReports => 'Enviar informes';

  @override
  String get pedalDisconnectedEdits =>
      'Se desconectó el pedal. Las ediciones se quedan aquí; conéctalo otra vez y detéctalo para seguir.';

  @override
  String get readPresetsAgainQ => '¿Volver a leer los presets?';

  @override
  String get taskReadingPresets => 'Leyendo los presets';

  @override
  String readFromAt({required String identity, required String time}) {
    return 'Leído de $identity a las $time';
  }

  @override
  String readOldFirmware({required String path}) {
    return 'Leídos P01-P79. Este firmware no tiene EQ y no puede leer P80, así que ambos se dejan fuera; sus presets solo se muestran, no se editan. Copia en bruto guardada en $path.';
  }

  @override
  String presetsWrongLayout({required String reason, required String path}) {
    return 'Los presets no están en el formato del Pocket AMP ($reason). Copia en bruto guardada en $path.';
  }

  @override
  String get readAllPresets => 'Leídos los 80 presets y su EQ.';

  @override
  String get openAnotherFileQ => '¿Abrir otro archivo?';

  @override
  String get presetBackupType => 'Copia de presets';

  @override
  String notValidBackup({required String reason}) {
    return 'Copia no válida: $reason';
  }

  @override
  String get useFileDetailsQ =>
      '¿Usar los detalles de los presets de este archivo?';

  @override
  String get useFileDetailsHelp =>
      'El archivo también tiene nombres, descripciones, etiquetas y valoraciones de los presets. ¿Reemplazar los de la app por ellos? Se aplica a todos los presets, no solo a los que editas.';

  @override
  String get keepMine => 'Conservar los míos';

  @override
  String get taskSavingFile => 'Guardando un archivo';

  @override
  String get notSavedNoFile => 'No se guardó (no se eligió archivo).';

  @override
  String savedAs({required String name}) {
    return 'Guardado como $name.';
  }

  @override
  String savedTo({required String path}) {
    return 'Guardado en $path.';
  }

  @override
  String get taskBackingUp => 'Haciendo copia';

  @override
  String backupKeptAt({required String path}) {
    return 'Copia guardada en $path.';
  }

  @override
  String get taskReadingNames => 'Leyendo los nombres';

  @override
  String get readSlotNames20 =>
      'Leídos los nombres de los 20 slots de AMP y los 20 de CAB.';

  @override
  String appUpdateAvailable({
    required String version,
    required String current,
  }) {
    return 'Ya salió Pocket AMP Tools $version; tienes la $current. Descárgala de donde bajaste esta: la página de releases o tu gestor de paquetes.';
  }

  @override
  String get skipThisVersion => 'Omitir esta versión';

  @override
  String get later => 'Más tarde';

  @override
  String get getIt => 'Obtenerla';

  @override
  String get namCaptureType => 'Captura NAM (A2)';

  @override
  String get impulseResponseType => 'Respuesta al impulso';

  @override
  String addedFiles({required int count}) {
    String _temp0 = intl.Intl.pluralLogic(
      count,
      locale: localeName,
      other: '$count archivos añadidos a la biblioteca.',
      one: '1 archivo añadido a la biblioteca.',
    );
    return '$_temp0';
  }

  @override
  String libraryFolderUnreadable({required String reason}) {
    return 'No se puede leer la carpeta de la biblioteca: $reason';
  }

  @override
  String get taskSendingModel => 'Enviando el modelo';

  @override
  String get taskSendingIr => 'Enviando la IR';

  @override
  String storedInSlot({
    required String file,
    required String block,
    required String name,
    required int slot,
  }) {
    return '\"$file\" guardado en el slot $slot de $block como \"$name\".';
  }

  @override
  String holdsCabNote({required String stored, required String presets}) {
    return '$stored Incluye su pantalla, así que el bloque CAB se apagó en $presets; escribe los presets para conservarlo.';
  }

  @override
  String get openThisBackupQ => '¿Abrir esta copia?';

  @override
  String get fromTheEditor => 'el editor';

  @override
  String get restorePresetsQ => '¿Restaurar los presets?';

  @override
  String get writePresetsToPedalQ => '¿Escribir los presets en el pedal?';

  @override
  String overwriteOnPedal({
    required String from,
    required String identity,
    required String when,
  }) {
    return 'Los presets y el EQ que difieran de $from ($identity, $when) se sobrescribirán en el pedal. Los presets que ya coinciden se dejan como están.';
  }

  @override
  String get restoreAction => 'Restaurar';

  @override
  String get writeAction => 'Escribir';

  @override
  String get taskRestoringPresets => 'Restaurando los presets';

  @override
  String eqKeptNote({required String presets}) {
    return ' El EQ de $presets se dejó como está en el pedal: está guardado de una forma que esta app no puede escribir.';
  }

  @override
  String get nothingToWrite => 'Nada que escribir: el pedal ya coincide.';

  @override
  String writtenChecked({required String diff}) {
    return 'Escrito y comprobado: $diff.';
  }

  @override
  String get restoreOldFirmwareQ =>
      '¿Restaurar presets de un firmware antiguo?';

  @override
  String restoreOldHelp({required String from, required String identity}) {
    return 'Los P01 a P79 que difieran de $from ($identity) se sobrescribirán en el pedal. P80 no se pudo leer en ese firmware y el EQ no existía, así que P80 y el EQ de todos los presets se quedan como están.';
  }

  @override
  String couldNotReadFile({required String name, required String reason}) {
    return 'No se pudo leer $name: $reason';
  }

  @override
  String get detectPedal => 'Detectar pedal';

  @override
  String get detectAgain => 'Detectar otra vez';

  @override
  String get lookingForPedal => 'Buscando el pedal…';

  @override
  String get noPedalConnected => 'Ningún pedal conectado';

  @override
  String get connectItHint =>
      'Conéctalo por USB (o empárejalo por Bluetooth) y cierra otras apps de MIDI';

  @override
  String get bluetoothNoUpdates =>
      'Bluetooth · sin actualizaciones de firmware';

  @override
  String firmwarePresetsOnly({required String version}) {
    return 'Firmware $version · solo presets';
  }

  @override
  String get inUpdateMode => 'En modo de actualización';

  @override
  String firmwareVersion({required String version}) {
    return 'Firmware $version';
  }

  @override
  String get hideAssistant => 'Ocultar el asistente';

  @override
  String get assistant => 'Asistente';

  @override
  String get pairOverBluetooth => 'Emparejar por Bluetooth';

  @override
  String get syncDevices => 'Sincronizar dispositivos';

  @override
  String get errorReports => 'Informes de errores';

  @override
  String get aboutLegalese =>
      'Herramienta de la comunidad, sin relación con M-VAVE.\nGPL-3.0. Protocolo de actualización del proyecto FM1 Open de M-VAVE.';

  @override
  String get restoreBeforeUpdate =>
      'Restaurar mis presets de antes de la actualización';

  @override
  String get fromBackupBeforeUpdate =>
      'la copia hecha antes de la actualización';

  @override
  String get fromRawBeforeUpdate =>
      'la copia en bruto hecha antes de la actualización';

  @override
  String get checkingNewerFirmware => 'Buscando un firmware más reciente…';

  @override
  String taskEllipsis({required String task}) {
    return '$task…';
  }

  @override
  String get resumeUpdate => 'Reanudar la actualización';

  @override
  String get updateFirmware => 'Actualizar el firmware';

  @override
  String get firmwareFileStep => 'Archivo de firmware';

  @override
  String get rowProduct => 'Producto';

  @override
  String get rowVersion => 'Versión';

  @override
  String get rowSource => 'Origen';

  @override
  String get rowPackage => 'Paquete';

  @override
  String get notKnownOfficialPackage => 'no es un paquete oficial conocido';

  @override
  String get rowLoader => 'Cargador';

  @override
  String get loaderKnown => 'conocido, verificado';

  @override
  String get loaderUnknown => 'DESCONOCIDO (rechazado)';

  @override
  String notValidPackage({required String reason}) {
    return 'Paquete no válido: $reason';
  }

  @override
  String get useOfficialFwsc =>
      'Usa el archivo .fwsc oficial de M-VAVE. Descárgalo aquí o abre uno que ya tengas.';

  @override
  String get downloadFromMvave => 'Descargar de M-VAVE';

  @override
  String get openFwsc => 'Abrir archivo .fwsc…';

  @override
  String get pedalStep => 'Pedal';

  @override
  String get rowModel => 'Modelo';

  @override
  String get rowInstalled => 'Instalado';

  @override
  String get notKnownOverBluetooth => 'no se conoce por Bluetooth';

  @override
  String get updateModeLower => 'modo de actualización';

  @override
  String get rowPort => 'Puerto';

  @override
  String get waitingInUpdateMode =>
      'El pedal está esperando en modo de actualización, probablemente por una actualización interrumpida. Actualizar otra vez terminará el trabajo.';

  @override
  String get noPocketAmpFound =>
      'No se encontró ningún Pocket AMP. Conéctalo con un cable USB de datos, enciéndelo, cierra la app de M-VAVE y vuelve a intentarlo.';

  @override
  String get connectByUsbHint =>
      'Conecta el pedal por USB, enciéndelo y cierra cualquier otra app que use MIDI.';

  @override
  String get warnBackup =>
      'Una actualización de firmware puede sobrescribir algunos presets y su EQ. Cuando puede leerlos, la app copia los 80 antes y ofrece restaurarlos al terminar.';

  @override
  String get warnCharge =>
      'Carga la batería y usa un cable USB de datos fiable.';

  @override
  String get warnDontUnplug =>
      'No desconectes, no apagues ni dejes que el ordenador se suspenda hasta que la app avise de que ha terminado (unos 2 minutos).';

  @override
  String get warnOwnRisk =>
      'Úsalo bajo tu propia responsabilidad. Es una herramienta de la comunidad, sin relación con M-VAVE.';

  @override
  String get beforeYouUpdate => 'Antes de actualizar';

  @override
  String get pedalUpToDate => 'Tu pedal está actualizado';

  @override
  String runsLatestOfficial({required String version}) {
    return 'Funciona con la $version, el firmware más reciente de M-VAVE.';
  }

  @override
  String runsFileVersion({required String version}) {
    return 'Funciona con la $version, la versión de este archivo.';
  }

  @override
  String get alreadyOnVersion => 'Ya está en esta versión';

  @override
  String get updateReady => 'Actualización lista';

  @override
  String fromVersionToVersion({required String from, required String to}) {
    return 'De la versión $from a la $to';
  }

  @override
  String get phaseBackup => 'Copiando tus presets';

  @override
  String get phasePreparing => 'Comprobando el pedal';

  @override
  String get phaseLoader => 'Enviando el cargador de actualización';

  @override
  String get phaseWaitingLoader => 'Esperando el modo de actualización';

  @override
  String get phaseFlash => 'Escribiendo el firmware';

  @override
  String get phaseRebooting => 'Esperando a que el pedal se reinicie';

  @override
  String get updating => 'Actualizando…';

  @override
  String get doNotUnplug => 'No desconectes ni apagues el pedal.';

  @override
  String get updateFinished => 'Actualización terminada';

  @override
  String get updateFailed => 'Falló la actualización';

  @override
  String get dismiss => 'Descartar';

  @override
  String get writeNewFirmwareQ => '¿Escribir el nuevo firmware?';

  @override
  String get interruptedUpdate =>
      'Una actualización interrumpida puede dejar el pedal inservible. Mantenlo conectado y encendido hasta que la app avise de que ha terminado.';

  @override
  String rebrandWarning({
    required String rebrand,
    required String family,
    required String evidence,
  }) {
    return 'Este es un $rebrand, vendido como un $family de otra marca. Esto escribe el firmware del $family: después el pedal se identifica como $family, y esta app no puede volver a poner el firmware del $rebrand. $evidence Si su hardware es distinto, el pedal puede dejar de funcionar.';
  }

  @override
  String get noUnitUpdatedYet => 'Aún no se ha actualizado ninguna unidad así.';

  @override
  String turnRebrandInto({required String rebrand, required String family}) {
    return 'Convertir mi $rebrand en un $family. Acepto que puede inutilizar el pedal.';
  }

  @override
  String get unknownPackageWarning =>
      'Este no es un paquete de firmware que la app conozca. Puede ser una versión oficial más reciente o un archivo modificado: solo se comprobó el cargador de actualización que lleva dentro. Escríbelo solo si viene del sitio de M-VAVE.';

  @override
  String get iTrustFile => 'Confío en el origen de este archivo.';

  @override
  String get iBackedUp => 'Copié mis presets y acepto el riesgo.';

  @override
  String get updateAction => 'Actualizar';

  @override
  String get presetsPartBackup => 'Los presets solo se pueden copiar en parte';

  @override
  String get presetsNoBackup => 'Los presets no se pueden copiar';

  @override
  String oldLayoutBackupHelp({required String path}) {
    return 'Este firmware guarda los presets en un formato antiguo. Se guardó una copia en bruto en:\n$path\n\nTras la actualización se pueden restaurar P01 a P79 desde ella. P80 no se puede leer en este firmware y se perderá.\n\nTodavía no se ha escrito nada en el pedal.';
  }

  @override
  String otherLayoutBackupHelp({required String path}) {
    return 'Los presets de este pedal no están en el formato del Pocket AMP, así que no se pueden restaurar en el firmware nuevo. Se guardó una copia en bruto en:\n$path\n\nTodavía no se ha escrito nada en el pedal. Si continúas, sus presets actuales pueden perderse para siempre.';
  }

  @override
  String get updateWithoutBackup => 'Actualizar sin copia';

  @override
  String get reportsExplained =>
      'Los informes ayudan a corregir fallos y muestran qué pedales se actualizan bien. Contienen el error, las últimas líneas del registro, la versión de la app, tu sistema y los nombres del pedal y del firmware. No se envía ningún preset, archivo ni nombre de usuario, y tu dirección IP no se guarda. Puedes cambiarlo más tarde con el botón del bicho de arriba.';

  @override
  String get onbWelcome => 'Te damos la bienvenida a Pocket AMP Tools';

  @override
  String get onbEdit =>
      'Edita los 80 presets de un Pocket AMP, sea cual sea la marca impresa en él, y oye cada cambio en el pedal';

  @override
  String get onbSend =>
      'Envía tus propias IR y capturas de ampli a sus slots de CAB y AMP';

  @override
  String get onbUpdate => 'Actualiza su firmware. Tus presets se copian antes';

  @override
  String get onbConnect => 'Conecta el pedal';

  @override
  String get onbCharge => 'Cárgalo y enciéndelo';

  @override
  String get onbCable =>
      'Usa un cable USB de datos. Muchos cables solo cargan, y con ellos no se encuentra el pedal';

  @override
  String get onbCloseApps =>
      'Cierra la app de M-VAVE, los DAW y las pestañas del navegador con Web MIDI: solo una app puede hablar con el pedal a la vez';

  @override
  String get onbReportsTitle => '¿Enviar informes de errores?';

  @override
  String get onbReportsWhy =>
      'Ayudan a corregir fallos y muestran qué pedales se actualizan bien';

  @override
  String get onbReportsSent =>
      'Se envía: el error, las últimas líneas del registro, la versión de la app, el sistema y los nombres del pedal y del firmware';

  @override
  String get onbReportsNever =>
      'Nunca se envía: presets, archivos ni tu nombre de usuario. Tu dirección IP no se guarda';

  @override
  String get onbReportsLater =>
      'Cámbialo más tarde con el botón del bicho de arriba';

  @override
  String pageOf({required int page, required int count}) {
    return 'Página $page de $count';
  }

  @override
  String get back => 'Atrás';

  @override
  String get start => 'Empezar';

  @override
  String get turnOnBluetooth =>
      'Activa el Bluetooth y permite \"Dispositivos cercanos\".';

  @override
  String notPairedBle({required String reason}) {
    return 'No se emparejó: $reason';
  }

  @override
  String get lookingForPocketAmp => 'Buscando un Pocket AMP cerca…';

  @override
  String get noUnpairedPedal =>
      'No hay ningún pedal sin emparejar al alcance. Enciende el pedal, mantenlo cerca y busca otra vez. Un pedal ya emparejado se encuentra con Detectar otra vez.';

  @override
  String get lookAgain => 'Buscar otra vez';

  @override
  String get newConversation => 'Nueva conversación';

  @override
  String get chooseAiService =>
      'Elige el servicio de IA, su modelo y tu clave de API para empezar.';

  @override
  String get openSettings => 'Abrir ajustes';

  @override
  String get ideaBlues => 'Haz del P01 un blues con crunch';

  @override
  String get ideaSlapback => 'Activa un delay slapback corto';

  @override
  String get ideaIrs => '¿Qué IR tengo en la biblioteca?';

  @override
  String get ideaCab => 'Pon una IR de pantalla 4x12 en un slot de CAB libre';

  @override
  String get assistantIntro =>
      'Pide un sonido, o dile qué cambiar: bloques, modelos, potenciómetros, la cadena, el EQ, los archivos de tu biblioteca. Edita el editor y, con el pedal conectado, lo oyes al instante.';

  @override
  String get declined => 'Rechazado';

  @override
  String get writesPedalMemory =>
      'Esto escribe en la memoria del pedal y no se puede deshacer desde la app.';

  @override
  String get decline => 'Rechazar';

  @override
  String get allow => 'Permitir';

  @override
  String get askTheAssistant => 'Pregunta al asistente…';

  @override
  String get stop => 'Detener';

  @override
  String get sendAction => 'Enviar';

  @override
  String get assistantSettingsSaved => 'Ajustes del asistente guardados.';

  @override
  String couldNotSaveAssistant({required String reason}) {
    return 'No se pudieron guardar los ajustes del asistente: $reason';
  }

  @override
  String get assistantCardHelp =>
      'El asistente envía tu petición y el preset a este servicio y pone su respuesta en el editor.';

  @override
  String get serviceField => 'Servicio';

  @override
  String get otherOpenAi => 'Otro (dirección compatible con OpenAI)';

  @override
  String get addressField => 'Dirección';

  @override
  String get modelField => 'Modelo';

  @override
  String get apiKeyLocal => 'Clave de API (no hace falta en este equipo)';

  @override
  String get apiKey => 'Clave de API';

  @override
  String get keyKeptPlain => 'Se guarda en este equipo, en texto plano.';

  @override
  String get autoWriteTitle => 'Escribir en el pedal sin preguntar';

  @override
  String get autoWriteHelp =>
      'Apagado: el asistente pregunta antes de enviar un archivo a un slot o escribir presets. Activo: lo hace por su cuenta; el slot que reemplaza se pierde para siempre.';

  @override
  String get getKeyAt => 'Consigue una clave en ';

  @override
  String get copyAddress => 'Copiar dirección';

  @override
  String get addressCopied => 'Dirección copiada.';

  @override
  String get logTitle => 'Registro';

  @override
  String logLines({required int count}) {
    return '$count líneas de registro';
  }

  @override
  String get copyForBugReport => 'Copiar para un informe de error';

  @override
  String get tellMeNewVersion => 'Avísame cuando salga una versión nueva';

  @override
  String updateCardHelp({required String version}) {
    return 'Tienes la versión $version. Una vez al día la app pregunta a GitHub cuál es la última versión; no se envía nada sobre ti.';
  }

  @override
  String get updBlockBluetooth =>
      'El pedal está conectado por Bluetooth. Las actualizaciones de firmware necesitan el cable USB.';

  @override
  String updBlockUnsupported({required String family}) {
    return 'Este paquete es para \"$family\", que esta herramienta no admite.';
  }

  @override
  String get updBlockLoader =>
      'El paquete lleva un cargador de actualización desconocido; se rechaza.';

  @override
  String updBlockPresetsOnly({required String family}) {
    return '\"$family\" no está en la lista de pedales confirmados como Pocket AMP. Se pueden usar sus presets, pero su firmware no se actualiza: un pedal distinto con el mismo chip quedaría inutilizado.';
  }

  @override
  String updBlockFamily({required String pedal, required String package}) {
    return 'El pedal es un \"$pedal\" pero el paquete es para \"$package\".';
  }

  @override
  String updBlockSameVersion({required String version}) {
    return 'El pedal ya funciona con la versión $version. No reinstala la versión que ya tiene.';
  }

  @override
  String get updAnotherPedal =>
      'Hay otro pedal conectado. Desconéctalo y deja solo el pedal que vas a actualizar.';

  @override
  String updIdentityNotConfirmed({
    required String expected,
    required String got,
  }) {
    return 'El pedal no confirmó su identidad (se esperaba \"$expected\", se recibió $got). Pulsa Detectar otra vez.';
  }

  @override
  String get updNothing => 'nada';

  @override
  String updWrongResult({required String result, required String expected}) {
    return 'El pedal se reinició como \"$result\", no como \"$expected\". Puede que no se aceptara el firmware nuevo; prueba la actualización otra vez.';
  }

  @override
  String get updDidNotReturn =>
      'El pedal no volvió. No lo desconectes: vuelve a conectarlo, abre esta app otra vez y ejecuta la actualización una vez más; se reanuda desde el modo de actualización.';

  @override
  String get updStoppedAfterStart =>
      'El pedal se detuvo tras leer el inicio de la actualización y no la aceptó. Su firmware no se cambió.';
}

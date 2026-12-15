// SPDX-License-Identifier: GPL-3.0-only
//
// The backends that need no Flutter plugin: what the command line and the MCP
// server run on. macOS goes through a Flutter plugin and is not here.

import 'dart:io';

import 'alsa_backend.dart';
import 'ble/ble_backend.dart';
import 'midi_backend.dart';
import 'winmm_backend.dart';

MidiBackend desktopBackend() {
  if (Platform.isLinux) {
    return CombinedBackend(AlsaBackend(), BleBackend());
  }
  if (Platform.isWindows) {
    return WinMmBackend();
  }
  throw UnsupportedError(
    'The command line and the MCP server run on Linux and Windows. On macOS '
    'use the app.',
  );
}

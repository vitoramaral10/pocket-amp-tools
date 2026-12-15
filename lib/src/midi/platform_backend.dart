// SPDX-License-Identifier: GPL-3.0-only

import 'dart:io';

import 'alsa_backend.dart';
import 'ble/android_gatt.dart';
import 'ble/ble_backend.dart';
import 'coremidi_backend.dart';
import 'midi_backend.dart';
import 'winmm_backend.dart';

/// The backend of the system the app runs on, Flutter plugins included.
MidiBackend platformBackend() {
  if (Platform.isLinux) {
    // Bluetooth was checked on a pedal only through BlueZ.
    return CombinedBackend(AlsaBackend(), BleBackend());
  }
  if (Platform.isWindows) {
    return WinMmBackend();
  }
  if (Platform.isAndroid) {
    // USB-MIDI through android.media.midi, in the same plugin as macOS.
    return CombinedBackend(
      CoreMidiBackend(),
      BleBackend(client: AndroidGattClient()),
    );
  }
  if (Platform.isMacOS) {
    return CoreMidiBackend();
  }
  throw UnsupportedError('Unsupported platform');
}

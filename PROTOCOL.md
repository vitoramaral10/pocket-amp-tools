# Pocket AMP protocol notes

What Pocket AMP Tools sends to the pedal and what it expects back, so owners and other tools can check it, and so contributors do not have to read the code first. It covers only what the code in this repository already does. If you find a mistake, [open an issue](../../issues/new/choose) with a capture.

Each item carries one of three marks, taken from the comments in the code it describes:

- **Measured**: the packet was checked on a Pocket AMP (byte by byte, or by reading the result back).
- **Traced**: copied from what the official M-EFCS app was seen to send, and reproduced.
- **Inferred**: built from the other two, or from the pedal's behaviour, and not checked on its own. Treat it with care.

The same protocol family is spoken by other M-VAVE devices that share the M-EFCS app. This document describes only the Pocket AMP (JieLi AC791N, firmware V1.05) and makes no claim about the others.

Where the code is the source, the file is named. The code wins when they differ; please say so in an issue.

## 1. Two protocols on one port

| | Used for | Framing | Code |
|---|---|---|---|
| **M-EFCS** | Presets, EQ, live edits, IR and amp uploads | `00 59 …` packets, 7-bit packed in SysEx on USB; raw over Bluetooth | `lib/src/presets/mefcs.dart` |
| **Update** | Firmware update (USB only) | `00 59 …` frames, 7-bit packed in SysEx | `lib/src/ota_protocol.dart` |

Both start a packet with `00 59`. They differ in the length field, in how the checksum is computed and in the final 7-bit group, so a frame of one is not valid for the other.

## 2. M-EFCS packets

**Measured** (`mefcs.dart`).

```
byte  0  1  2    3   4   5    6      7 ..
      00 59 cmd  len_lo len_hi 00  route  ...  checksum
```

- `cmd`: `22` write, `23` read, `21` raw erase, `00` acknowledgement.
- `len` (little endian, 16 bits) is the total length of the packet minus 7.
- `route`: `04` the preset and EQ area and the live RAM; `05` the model names, the IR/amp buffer and raw flash.
- Checksum, the last byte: `0xFF - (sum of bytes 5 .. n-2) % 256`.

### On the wire over USB

The packet is packed 7 bits at a time, least significant bits first, and wrapped in `F0 … F7`. Unlike the update protocol, M-EFCS always emits the final 7-bit group, even when no bits are pending; the pedal expects it.

### Acknowledgement

A write is answered with the 8-byte packet `00 59 00 01 00 00 00 FF`. The app waits 2 s and tries up to 3 times; a write whose duration is not measured (the store to flash) is sent once and waited for 10 s, because sending it again while the first may still be running is worse than reporting no answer.

### Reads (`cmd 23`, 15 bytes, `len` = 8)

```
00 59 23 08 00 00 04  a0 a1 a2  sel  n0 n1 n2  00 chk
                      address   selector  length
```

The answer repeats bytes 0..13 of the request, followed by the data and a checksum, so it is `14 + n + 1` bytes long. A reply is taken for the answer only if its command, route, address and length match the request. At most 128 bytes are read per request on route `04`.

| Selector | Reads |
|---|---|
| `00` | The preset and EQ area (flash, through the RAM mirror), `address` and `length` within it |
| `10` | The live RAM of the active preset: address 0, length 92, in the preset layout |

On route `05`, selector `90` reads the 20 AMP model names and `80` the 20 CAB names (address 0, length `18 01 00` = 280 = 20 × 14 bytes, the whole bank at once). **Measured** (read five times on V1.05). The first character of the first AMP name is overwritten by the pedal with the request's checksum, so it is not what is stored.

### The preset area

**Measured** for the layout of the area; see section 3 for what the bytes of a preset mean.

| Address | Size | Content |
|---|---|---|
| 0 | 80 × 92 | The 80 presets, P01 to P80 |
| 7360 | 18 | EQ table header: `PATCHEND\0EQsta\0\0\0\0` |
| 7378 | 80 × 7 | One EQ record per preset |

The app refuses an area whose header is not the one above. Pedals on older clone firmware (`PIXIE1 V0.07`) have no EQ table and answer only up to P79; the app shows those presets and never writes them back.

### Writes to the preset area (route `04`)

All **Measured**. Presets and EQ are written to a RAM mirror and made permanent by a commit.

| Packet | `len` | Layout after byte 6 (route) |
|---|---|---|
| Save Preset | `64` (107 bytes) | `addr = id × 92`, selector `00`, size `5C 00 00`, 92-byte body |
| Save EQ | `0F` (22 bytes) | `addr = 7378 + 7 × id`, selector `00`, size `07 00 00`, 7-byte record |
| Commit | `08` (15 bytes) | `addr 0`, selector `F0`, size 0: flushes presets and EQ to flash |

The app reads the written slots back and compares them with what it sent before it commits.

### Live edits (route `04`, active preset only)

All **Measured**. They change the live RAM of the preset that is on: selecting another preset or turning the pedal off brings back what is stored. Volume and EQ have no live command.

| Packet | `len` | Address | Selector | Size | Value |
|---|---|---|---|---|---|
| Load Preset | `09` | `id`, 0, 0 | `E0` | 1 | 1 |
| Toggle Block | `09` | `8 + block` | `10` | 1 | 0 or 1 |
| Change Model | `09` | `14 + block` | `10` | 1 | the model |
| Change Knob | `0A` | `20 + block × 12 + knob × 2` | `10` | 2 | 0..100 (little endian) |
| Change Routing | `0E` | 2 | `10` | 6 | the six block positions |

`block` and `knob` are positions, 0..5. After a Change Model the pedal resets that block's knobs to the new model's defaults; the app reads the live RAM again to learn them.

**Chain rule** (Measured on V1.05): a Change Routing is acknowledged but ignored unless FX and AMP (positions 0 and 1) are the first two blocks, in either order; the rest is free. Some stored presets break this (factory P26), and they still load; the app does not send a chain the pedal would ignore.

## 3. The preset body (92 bytes)

**Measured** for the offsets (they are the addresses the live commands write); the *names* of the positions are **Inferred** except MOD.

| Offset | Size | Field |
|---|---|---|
| 0 | 2 | Preset volume, 0..100, little endian |
| 2 | 6 | Signal chain: the six block positions in the order the signal goes through them |
| 8 | 6 | On/off (0 or 1) of each position |
| 14 | 6 | Model of each position |
| 20 | 72 | Six blocks of 12 bytes: six knobs, each a 16-bit little-endian value, 0..100 |

Positions, in the order of the pedal's screen: `0` FX, `1` AMP, `2` MOD, `3` DLY, `4` REV, `5` CAB. Only MOD's position was checked on a pedal. The model number is the index in the pedal's list for that block; the list in `lib/src/presets/block_models.dart` (V1.05, collected by an owner in issue #11) and the order of the knobs are **Inferred**, not yet checked against a pedal. A backup file therefore carries `modelListId`, and a file written with another list is refused instead of restoring different bytes.

### EQ record (7 bytes)

**Inferred** for the meaning; **Measured** for the accepted ranges.

| Byte | Field |
|---|---|
| 0 | EQ on, 0 or 1 |
| 1 | Position: 1 at the head of the chain, 0 at the tail |
| 2..6 | Five bands, signed 8-bit, −6..+6 (each step is 0.5 dB) |

Some stored records hold values the pedal's own editor never writes. The app keeps them as they are in backups, and does not write a record it cannot express.

## 4. IR and amp uploads

Route `05`. The IR upload is **Traced** (the official app, eight IRs, V1.05). The amp upload shares its route and steps and differs in the apply value, the slot kind and the missing naming step; it is **Inferred**.

Steps, for IR slot `n` (0..19):

1. Write the 6164-byte image (20-byte header + PCM) to the pedal's buffer in chunks, as `22` packets: `offset` (4 bytes) at byte 7, `size` (2 bytes) at byte 11, a zero, then the data. The only chunk grid seen to be accepted is six chunks of 1015 bytes and one of 74.
2. Apply the buffer to the sound: `22 09`, address 0, selector `A0`, size 1, value `02` (CAB) or `01` (AMP). Stores nothing.
3. IR only: write the header again, now with the name (offset 0, 20 bytes).
4. Copy the buffer to the slot, which writes to flash: `22 09`, byte 7 = slot, byte 8 = `01` (CAB) or `00` (AMP), selector `F0`, size 1, value 0.

The image formats:

| | Size | Header | Body |
|---|---|---|---|
| IR (CAB) | 20 + 6144 | `"CAB\0"`, a 13-character name padded with NUL to byte 17, `01`, a level byte (`32` as the official app sends it untouched; its scale is not measured) | 2048 mono samples, 24-bit PCM, 44.1 kHz |
| Amp capture (AMP) | 7548, or 7836 with a final `"BEND"` | `"NAM\0"`, a name ending in NUL up to byte 17, byte 18 = 100 | Little-endian 32-bit floats from byte 60 to byte 7544, none `inf` or `NaN` |

The chunk grid of an amp image is 1015 bytes, the last chunk shorter. The name of an amp is inside its image, so there is no naming step.

## 5. Raw flash, over Bluetooth

**Inferred.** Route `05`, selector `70`. A Save Preset on route `04` copies the whole area through an 8 KB buffer, and with Bluetooth connected the pedal answers with a refusal. The app therefore edits the area itself: it reads a 4 KB sector, changes the records, erases it and writes it back, then reads it again and compares.

| Command | Shape |
|---|---|
| Read | `23`, `len` 8: offset as `0x70000000 | offset` at byte 7 (little endian), length in bytes 11..13, up to 1024 |
| Erase | `21`, `len` 5: the sector at `0x70000000 | offset` (a multiple of 4096) |
| Write | `22`: offset as above, length in bytes 11..13 (up to 1024), the data |

The offsets are in the user area. The preset area of the two banks is `0x3C000` and `0x3E000`, each 8 KB, so four 4 KB sectors. The app reads both, writes the one that holds the presets it read (both if both do) and refuses anything outside `0x3C000..0x40000`. Between an erase and the end of its write a sector reads as `FF`: a dropped link there leaves those presets blank until the next restore. The first erase or write mutes the sound until about half a second after the last one.

## 6. Bluetooth

**Inferred**: this is what the app does and it works for owners, but it is not independently measured.

- The pedal advertises as `Pocket AMP_BLE` (the data connection). The other interface, `Pocket AMP`, is Bluetooth audio and carries no presets. A device carrying the name or the service is only used if it is already paired with this computer.
- Service `0000ae40-0000-1000-8000-00805f9b34fb`, write characteristic `…ae41…`, notify characteristic `…ae42…`.
- An M-EFCS packet is sent **as it is**, without 7-bit packing and without `F0 … F7`, in writes of at most MTU − 3 bytes. The reply arrives as notifications, which are glued back into packets by the length field at bytes 3 and 4.
- Only M-EFCS packets pass. The firmware update protocol is never sent over Bluetooth.

## 7. Firmware update (USB only)

**Traced** from the FM1 Open browser updater that M-VAVE published ([m-vave/fm1_open](https://github.com/m-vave/fm1_open), `sdk/WebUpdate.js`), then **Measured** on a Pocket AMP by updating one from V1.03 to V1.05. This section is a summary; `lib/src/ota_protocol.dart` and `lib/src/pedal_updater.dart` are the reference.

- Frame: `F0` + 7-bit pack of `[00 59 cmd len_lo len_hi 00 payload… ~sum]` + `F7`, where `~sum` is the complement of the sum of the payload. Unlike M-EFCS, the last 7-bit group is not emitted when no bits are pending.
- `0x11` returns the identity, 27 ASCII bytes: `Pocket AMP_105` (the product and `_` and the version), or `ota-Pocket AMP_103` in update mode.
- The raw message `F0 22 24 35 7F F7` arms a transfer. The pedal then asks for data with `0x30`: `[sequence, address (4 bytes), size (3 bytes)]`, and the app answers with the same eight bytes followed by the data.
- A request for address `0xE0000000` ends the loader phase and `0xF0000000` ends the flash phase. Each is answered with `success\0`, and the pedal restarts.
- The update loader (`ota.bin`) is sent only if its SHA-256 is known to the app; see "Safety checks" in the README for the other checks (package structure, product, exact pedal, no Bluetooth).

USB ids seen on Pocket AMP units are in `knownUsbIds` in `pedal_updater.dart`. The FM-1 answers the same identity query on the same chip; a name that is not on the app's list never gets a firmware update.

## 8. What the app refuses to send

`lib/src/presets/write_guard.dart` checks every packet a second time, after it is built, against the exact shapes above, and refuses anything else with `BlockedPacket`. It is the list of what this app can write:

- reads of the preset area, the live RAM, the two name banks and (over Bluetooth) the raw preset sectors;
- the writes of section 2, with the stored ranges the firmware itself keeps (volume and knobs 0..100, chain bytes below 6, on/off 0 or 1, EQ bands within ±6);
- the IR and amp uploads of section 4, only on the chunk grids seen to be accepted, and an IR buffer only with a valid `CAB` header;
- the raw erase and write of section 5, only inside the preset flash.

Model bytes are not range-checked in a stored preset, because the model lists are not confirmed and the pedal's own presets must stay restorable; a live Change Model must be a model that exists in the list.

## Keeping this in step

A change to `lib/src/presets/mefcs.dart`, `write_guard.dart`, `ir_upload.dart`, `amp_upload.dart`, `raw_flash.dart` or `lib/src/ota_protocol.dart` needs a change here. Anything not yet measured should say so. Nothing from private firmware work, custom firmware, official `.fwsc` contents or other people's unpublished notes belongs in this file.

Other projects document the same family: Tank-G's and BlackBox's notes share the M-EFCS framing and are worth cross-checking. This file is original text and copies nothing from them.

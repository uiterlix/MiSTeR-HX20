# Epson HX-20 for MiSTer

An FPGA core for the [MiSTer](https://github.com/MiSTer-devel) platform that recreates the
Epson HX-20 (1983), one of the first battery-powered laptop computers.

The HX-20 has two Hitachi HD6301 CPUs. The master runs the monitor and BASIC and drives the
keyboard and the 120×32 LCD; the slave controls the microcassette drive, the printer and the
serial port. The two talk over a serial link. This core models both CPUs, their on-chip
peripherals and the machine around them, and shows the LCD on the MiSTer's video output.

## Features

- **Both HD6301 CPUs, bus-cycle exact.** Every instruction reads and writes memory on the same
  E-clock cycle as the real chip (after Hitachi's cycle-by-cycle tables), at the original
  614.4 kHz. The on-chip timer, input capture, SCI and `SLP` behave like the real part, so
  timing-sensitive ROM code (keyboard scanning, tape loading) runs unmodified.
- **Original ROMs, unpatched.** Menu, MONITOR and BASIC (ROM set v1.1). You supply the ROMs;
  see below.
- **LCD** with its two-controller layout, scaled for HDMI/VGA, 4:3 or full screen.
- **Deck view on HDMI**: a photo of the HX-20's top deck, with the live LCD drawn into the
  photo's own LCD glass (see [Deck view](#deck-view)).
- **Real-time clock** with battery-backed registers and RAM.
- **Battery-backed RAM** in a file on the SD card: programs, variables and the clock survive
  between sessions, as on a real machine with a charged battery.
- **16 KB RAM expansion unit**, fitted by default (32 KB total, 29275 bytes free in BASIC).
  It can be removed in the OSD.
- **External cassette (`CAS1:`)**: `LOAD` and `SAVE` on WAV tape images, with rewind, wind and
  an on-screen tape counter.
- **Built-in microcassette (`CAS0:`)**: `LOAD`, `SAVE` and `WIND`, driven by the slave CPU's
  own microcassette code.
- **Piezo speaker** (`BEEP`, `SOUND`).
- **PS/2 or USB keyboard**, with a key queue so fast typing and pasted text are not dropped.

Not emulated: the dot-matrix printer, the RS-232C and serial ports, the option ROM socket and
the expansion unit's ROM sockets.

## Installation

1. Copy `releases/HX20_<date>.rbf` to `_Computer/` on the MiSTer SD card.
2. Put the ROMs in `games/HX20/` (next section).
3. Optional: copy `games/HX20/boot2.rom` to `games/HX20/` for the HDMI deck view (see
   [Deck view](#deck-view)).
4. Optional, recommended: create a battery RAM file (see [Battery RAM file](#battery-ram-file)).
5. Start **HX20** from the *Computer* menu.
6. Optional: copy `games/HX20/snake.wav` to `games/HX20/` for a game to try (see
   [Sample game: Snake](#sample-game-snake)).

### ROMs

The ROMs are copyrighted and not included. The core loads them from `games/HX20/` every time
it starts:

| File | Size | Contents |
|---|---|---|
| `boot0.rom` | 32 KB | Master CPU ROMs, `$8000`–`$FFFF` in address order |
| `boot1.rom` | 4 KB | Slave CPU ROM (the HD6301's internal mask ROM, `$F000`–`$FFFF`) |

`boot0.rom` is the four 8 KB ROM chips joined in address order. The core checks the CRC-32 of
each part and keeps both CPUs in reset until all five are present and correct:

| Part | Chip | Address | CRC-32 |
|---|---|---|---|
| BASIC ROM | M64023AB | `$8000`–`$9FFF` | `4DE0B4B6` |
| BASIC ROM | M64022AB | `$A000`–`$BFFF` | `10D6AE76` |
| Utility ROM | M64021AB | `$C000`–`$DFFF` | `26C203A1` |
| Monitor ROM | M64020AB | `$E000`–`$FFFF` | `101CB3E8` |
| Slave CPU ROM | HD6301V1 | `$F000`–`$FFFF` (slave) | `B36F5B99` |

The whole `boot0.rom` has CRC-32 `A12135A5`.

#### Where to find them

The ROMs (version 1.1, the set above) can be found online:

- Master ROMs as 8 KB binaries, named after the chips, on
  [oldpc.su's Epson ROM page](http://oldpc.su/eps/eps_roms.html) (HX-20 section). The same
  ROMs, as Intel HEX files, are on electrickery's
  [HX-20 ROM dump page](https://electrickery.nl/comp/hx20/ROMdump.html).
- The slave CPU ROM on yannis-bench's
  [HX-20 slave CPU page](https://yannis-bench.com/rom/epson-hx-20-slave-cpu), as
  `hx20_slave_b36f5b99.bin`.

To make the two files from those downloads:

```sh
cat M64023AB.rom M64022AB.rom M64021AB.rom M64020AB.rom > boot0.rom   # $8000 ... $E000
cp hx20_slave_b36f5b99.bin boot1.rom
crc32 boot0.rom boot1.rom    # a12135a5, b36f5b99
```

Copy `boot0.rom` and `boot1.rom` to `games/HX20/` on the SD card.

### First start

The HX-20 keeps its RAM alive with a battery. A core without a battery RAM file starts like a
machine whose battery has run flat: the screen shows `CTRL/@ Initialize`.

1. Press **Ctrl + Shift + 2** (CTRL and `@`).
2. The ROM asks for the date and time. Type it as `MMDDYYHHMMSS` and press Enter.
3. The ROM sizes the RAM and shows the menu: `1` MONITOR, `2` BASIC.

RAM, programs included, survives an OSD *Reset*.

### Battery RAM file

To keep RAM, programs and the clock between sessions, give the core a battery RAM file.
Create an empty 32 KB file once, for example over SSH on the MiSTer:

```sh
dd if=/dev/zero of=/media/fat/games/HX20/HX20.ram bs=1024 count=32
```

Pick it in the OSD under *Battery RAM file*. MiSTer mounts it again every time the core starts.
The core loads it when it is mounted (the machine restarts with its RAM as saved) and writes
changed parts back about once a second. An all-zero file is a flat battery, so the first start
is the CTRL/@ initialisation above.

The file is laid out like the master CPU's address space from `$0000` to `$7FFF`: the clock
chip's registers and RAM, the CPU's internal RAM, the 16 KB main RAM and the 16 KB expansion
RAM. A 16 KB file also works, but keeps only the main RAM (up to `$3FFF`).

### RAM expansion

The OSD entry *RAM expansion* chooses between **16 KB (32 KB total)**, the default, and
**None** (the stock 16 KB machine). The expansion RAM sits at `$4000`–`$7FFF`, as with the
Epson expansion unit's full-RAM setting. The ROM measures the RAM only when it initialises,
so after changing this setting do a cold start: **F7** (MENU), then **Ctrl + Shift + 2**, and
enter the date. `PRINT FRE(0)` in BASIC then shows 29275 with the expansion and 12891
without.

## Deck view

![Deck view](docs/deck_view.jpg)

With `boot2.rom` in `games/HX20/`, the HDMI output shows a photo of an HX-20's top deck
(printer, LCD, microcassette drive) at 1920×1080, and the core draws the LCD into the photo's
LCD window, 5×5 pixels per dot. The dots darken the glass of the photo itself, so the screen
has the colour of the real glass. The picture is read from the MiSTer's DDR3 memory by the
HDMI scaler; the analog (VGA) output keeps the plain screen.

Requirements:

- HDMI output of at least 1920×1080. The scaler cannot shrink the picture, so the core falls
  back to the plain screen at lower resolutions. MiSTer's default is 1280×720; for 1080p set
  `video_mode=8` in `MiSTer.ini` (copy `MiSTer_example.ini` to `MiSTer.ini` on the SD card if
  there is none). On a 4K screen, 1080p is scaled up by the screen.
- `boot2.rom`, 4.3 MB. It is loaded each time the core starts, which takes a few seconds; the
  plain screen is shown until it is in.

The OSD entry *HDMI view* switches between *Deck* and *Screen only*.

### Your own picture

`tools/make_deck.py` makes `boot2.rom` from any photo (needs Python 3 and Pillow):

```sh
python3 tools/make_deck.py photo.png boot2.rom --crop 91,0,3856,2118 --lcd 796,180 \
    --preview check.png
```

`--crop` is the part of the photo, in photo pixels, that becomes the 1920×1080 picture (16:9).
`--lcd` is where the 600×160 LCD dot area goes in that picture (x is rounded down to a
multiple of 4). `--preview` writes the picture with every dot on, to check the fit. The values
above are the ones used for the included `boot2.rom`.

## Keyboard

Letters, digits and punctuation map to the HX-20 keys in the same place. Shifted symbols
follow the HX-20's own keycaps, not the PC's: Shift + 2 gives `"`, Shift + 6 gives `&`,
Shift + 8 and 9 give `(` and `)`.

| PC key | HX-20 key |
|---|---|
| F6 | PAUSE |
| F7 | MENU |
| F8 | BREAK |
| Ctrl | CTRL |
| Tab | TAB |
| Backspace | DEL |
| Cursor left / right | cursor left / right |
| Cursor up / down | SHIFT + cursor left / right |
| `` ` `` | `:` / `*` |

The HX-20 ROM only sees a key that is down during two keyboard scans, 20 ms apart, so short
taps from a fast typist can fall between scans on a real machine. The core queues key presses
and releases (up to 64 keys) and passes each one on only after the ROM's scan has seen it, so
fast typing and pasted text arrive complete. Auto-repeat comes from the HX-20 itself.

## Cassettes

Both decks use WAV tape images: PCM, 8- or 16-bit, any number of channels, up to 48 kHz. To
use an MP3 recording, convert it first:

```sh
ffmpeg -i in.mp3 -ac 1 -ar 44100 -acodec pcm_u8 out.wav
```

The top left of the screen has a status row per deck, `CAS1:` above `CAS0:`. While a tape is
mounted the row shows its position. The motor light is green while the motor runs and red
while recording.

### External cassette (`CAS1:`)

| OSD entry | Function |
|---|---|
| *Cassette (CAS1:)* | Insert a WAV tape image. This also rewinds it. |
| *Rewind Cassette* | Back to the start of the tape |
| *Cassette Rewind 10s* / *Cassette Fast Fwd 10s* | Wind the tape |

The tape keeps its position between commands, like a real recorder; the counter shows
`C1 MM:SS/MM:SS` (position/length).

- **Loading:** mount the WAV, then `LOAD "CAS1:"` (the next program) or `LOAD "CAS1:NAME"`.
- **Saving:** MiSTer can overwrite an image but cannot make it larger, so you save onto a
  blank tape that you make once on a PC:

  ```sh
  python3 tools/make_blank_tape.py tapes.wav --minutes 10    # 22050 Hz, 8-bit, ~13 MB
  ```

  Copy it to `games/HX20/`, mount it and use `SAVE "CAS1:NAME"`. Recording starts by itself
  when BASIC writes to the tape. Several programs fit on one tape one after another; wind past
  earlier recordings first or they are overwritten, as on a real cassette. Images marked
  read-only are never written.

### Microcassette (`CAS0:`)

The OSD entry *Microcassette (CAS0:)* inserts a WAV image in the built-in microcassette drive.
It uses the same WAV formats and blank tapes as `CAS1:`. The drive is controlled from BASIC, as
on the real machine: `SAVE "CAS0:NAME"`, `LOAD "CAS0:"`, and `WIND` (rewind) or `WIND n`
(wind to tape counter `n`). It has no OSD wind entries.

The status row shows `C0 MM:SS T nnnnn`: the tape position and the HX-20's own tape counter
(`TAPCNT`). The counter runs slower than on a real machine, so its values do not match one.

## Sample game: Snake

`games/HX20/snake.wav` is a cassette with SNAKE, a game written in HD6301 machine code for
this project. Mount it in the OSD under *Cassette (CAS1:)*, then in BASIC:

```
LOAD "CAS1:SNAKE"
RUN
```

The tape takes about a minute to load. After `RUN` a BASIC loader puts the machine code in
memory (about 30 seconds, "Loading..."), checks it and shows the title screen. Press SPACE to
play.

Steer the snake to the candy (the small plus). Each candy makes the snake one segment longer
and a little faster. There are no walls: leaving the screen on one side brings the snake back
on the other. The game ends when the snake runs into itself. After a game, SPACE plays again
and Q quits; BREAK quits at any time.

| Key | Direction |
|---|---|
| A | up |
| Z | down |
| K | left |
| L | right |

## Other OSD entries

| Entry | Function |
|---|---|
| *Aspect ratio* | 4:3 or full screen (plain screen) |
| *HDMI view* | Deck view or the plain screen only (see [Deck view](#deck-view)) |
| *Reset* | Reset the whole machine (RAM is kept, as on the real reset switch) |
| *Reset CPUs* | Reset only the two CPUs |

## Building

You need Quartus Prime Lite **17.0.2** with Cyclone V support, the version MiSTer cores are
built with (no license needed). The MiSTer framework is included in `sys/`.

```sh
quartus_sh --flow compile HX20
```

The bitstream is written to `output_files/HX20.rbf`. Without a local Quartus install, the
same build runs in Docker:

```sh
docker run --rm -v "$PWD":/build -w /build theypsilon/quartus-lite-c5:17.0.2 \
    /opt/intelFPGA_lite/quartus/bin/quartus_sh --flow compile HX20
```

A build takes 10–20 minutes. No ROM files are needed to build; the bitstream contains none.

The `Jenkinsfile` runs the same build as a Jenkins pipeline on Kubernetes (one build per
branch) and archives the bitstream as `dist/HX20_<date>-<commit>.rbf`.

## Source layout

| Path | Contents |
|---|---|
| `HX20.sv` | MiSTer `emu` top level: OSD, hps_io, ROM loading, keyboard map, video, tape status rows |
| `rtl/HX20_top_mister.sv` | The machine: both CPUs, clock enables, LCD output |
| `rtl/HX20_dual_bus.sv` | The two CPU buses and the serial link between them |
| `rtl/HX20_memory_shared.sv` | Memory map, RAM and ROM, I/O ports, LCD controllers, real-time clock, cassette port |
| `rtl/cpu/hd6301/` | HD6301: the chip (`hd6301.sv`), its CPU core (`hd6301_cyc.sv`), timer and SCI |
| `rtl/hx20_tape_player.sv` | Tape deck: WAV play and record over the SD block interface |
| `rtl/hx20_microcassette.sv` | `CAS0:` drive controller, as seen from the slave CPU's port 4 |
| `rtl/hx20_key_pacer.sv` | Key queue that waits for the ROM's keyboard scans |
| `rtl/hx20_backup.sv` | Battery RAM file: load at mount, write back changes |
| `rtl/hx20_deck.sv` | Deck view: loads `boot2.rom` into DDR3, paints the LCD into it |
| `HX20.sdc` | Timing constraints for the core (multicycle paths of the CPU buses) |
| `sys/` | MiSTer framework, unmodified |
| `tools/make_blank_tape.py` | Makes blank WAV tapes to save onto |
| `tools/make_deck.py` | Makes `boot2.rom`, the deck view picture |
| `releases/` | Prebuilt bitstreams |
| `LICENSE` | GNU General Public License v3 |
| `games/HX20/snake.wav` | Sample game on a cassette image |
| `games/HX20/boot2.rom` | Deck view picture (photo of the author's HX-20) |
| `docs/` | Screenshot for this README |
| `Jenkinsfile` | CI build (Quartus in a Kubernetes pod) |

## References

- Hitachi, *8-bit Single-chip Microcomputer Data Book* (1989): HD6301 instruction timing,
  timer, SCI and `SLP`.
- Epson, *HX-20 Technical Manual* (H8290013) and *HX-20 User Manual*.
- [Epson HX-20 memory map](https://electrickery.hosting.philpem.me.uk/comp/hx20/memoryMap.html)
  (expansion unit configurations).

## License

Copyright (C) 2026 Xander Uiterlinden

This core is free software: you can redistribute it and/or modify it under the terms of the
GNU General Public License as published by the Free Software Foundation, either version 3 of
the License, or (at your option) any later version. See [LICENSE](LICENSE).

This program is distributed in the hope that it will be useful, but WITHOUT ANY WARRANTY;
without even the implied warranty of MERCHANTABILITY or FITNESS FOR A PARTICULAR PURPOSE.

The HX-20 ROMs are not part of this project and are not covered by this license. The photo in
`games/HX20/boot2.rom` and `docs/deck_view.jpg` is the author's own and is covered by it.

## Credits

The MiSTer framework in `sys/` is by Sorgelig and the MiSTer contributors, under the licences
in its file headers. Epson HX-20 is a trademark of Seiko Epson Corporation; this project is
not affiliated with Epson.

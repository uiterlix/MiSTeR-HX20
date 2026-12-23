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
- **External display** on the high-speed serial port: text (`SCREEN 1,0`) in 32×16 or 80×24,
  and graphics in four colours (`SCREEN 0,1`) or high resolution (`SCREEN 0,2`); see
  [External display](#external-display).
- **TF-20 floppy unit**: the complete unit with its own Z80, running its original ROM and
  system disk; two drives with images on the SD card (see [Floppy unit](#floppy-unit-tf-20)).
- **Piezo speaker** (`BEEP`, `SOUND`).
- **PS/2 or USB keyboard**, with a key queue so fast typing and pasted text are not dropped.

Not emulated: the dot-matrix printer, the RS-232C port, the option ROM socket and the expansion
unit's ROM sockets.

## Installation

1. Copy `releases/HX20_<date>.rbf` to `_Computer/` on the MiSTer SD card.
2. Put the ROMs in `games/HX20/` (next section).
3. Optional: copy `games/HX20/boot2.rom` to `games/HX20/` for the HDMI deck view (see
   [Deck view](#deck-view)).
4. Optional, recommended: create a battery RAM file (see [Battery RAM file](#battery-ram-file)).
5. Start **HX20** from the *Computer* menu.
6. Optional: copy `games/HX20/snake.wav` to `games/HX20/` for a game to try (see
   [Sample game: Snake](#sample-game-snake)). [Tetris](#tetris), [Pac-Man](#pac-man),
   [Rally](#rally), [Roady](#roady), [Nova](#nova), [Kmare](#kmare) and [Skoot](#skoot) are there too, on tapes (`tetris.wav`, `tetrisg.wav`,
   `pacman.wav`, `paclcd.wav`, `rally.wav`, `roady.wav`, `nova.wav`, `kmare.wav`, `skoot.wav`) and together on the floppy disk `games.img`.
   Load one at a time: `LOGIN` keeps several BASIC programs in memory, but there is room for one or two
   of these games. `OM Error` means that it is full; `NEW` in the other program areas makes room.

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

The floppy unit needs one more file, only if you use it: `boot3.rom`, the 2 KB boot ROM of the
TF-20 (CRC-32 `AF34F084`). Without it the unit stays off.

#### Where to find them

The ROMs (version 1.1, the set above) can be found online:

- Master ROMs as 8 KB binaries, named after the chips, on
  [oldpc.su's Epson ROM page](http://oldpc.su/eps/eps_roms.html) (HX-20 section). The same
  ROMs, as Intel HEX files, are on electrickery's
  [HX-20 ROM dump page](https://electrickery.nl/comp/hx20/ROMdump.html).
- The slave CPU ROM on yannis-bench's
  [HX-20 slave CPU page](https://yannis-bench.com/rom/epson-hx-20-slave-cpu), as
  `hx20_slave_b36f5b99.bin`.
- For the floppy unit, on electrickery's [TF-20 page](https://electrickery.nl/comp/tf20/): the
  boot ROM in [`TFX.zip`](https://electrickery.nl/comp/tf20/TFX.zip) and the system disk in
  [`hx20boot.zip`](https://electrickery.nl/comp/tf20/hx20boot.zip).

To make `boot0.rom` and `boot1.rom` from those downloads:

```sh
cat M64023AB.rom M64022AB.rom M64021AB.rom M64020AB.rom > boot0.rom   # $8000 ... $E000
cp hx20_slave_b36f5b99.bin boot1.rom
crc32 boot0.rom boot1.rom    # a12135a5, b36f5b99
```

Copy `boot0.rom` and `boot1.rom` to `games/HX20/` on the SD card.

The TF-20's two downloads are an Intel HEX file and an IMD disk image. This converts and checks
them (needs Python 3), and writes `boot3.rom` and `tf20_system.img`:

```sh
python3 tools/tf20_files.py TFX.zip hx20boot.zip
```

Copy these to `games/HX20/` too.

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

The plain screen draws the LCD, and the [external display](#external-display), in the same way:
the average grey of the photo's glass, dark dots, and a lighter gap between them. It is a
640×480 picture with 1280 pixels per line, which leaves room for the gaps.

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

## External display

The HX-20 can drive a second screen: a display controller on its high-speed serial port, with
a TV or monitor behind it. The OSD entry *External display* connects one:

| Setting | Screen |
|---|---|
| *Off* | Nothing connected (default): the LCD has its usual place and size, and the deck view works. `SCREEN 1,0` gives `DU Error`, as on a real HX-20. |
| *32x16* | 32 columns × 16 lines, the size of the original controllers |
| *80x24* | 80 columns × 24 lines. Not a size from the time, but the HX-20's ROM asks the display for its size, so BASIC works with it unpatched. |

The LCD moves to the top of the picture and stays live. The deck view has no room for a second
screen, so HDMI shows the plain screen while a display is connected. Changing the setting is
like swapping the controller: its screen is cleared, and BASIC needs a new `SCREEN 1,0`.

```basic
SCREEN 1,0        : REM text to the external display
WIDTH 80,50       : REM virtual screen, up to 16384 characters; the display is a window on it
SCREEN 0,0        : REM back to the LCD
```

Graphics have two modes. Text then stays on the LCD: like the original, the display shows either
text or graphics, so `SCREEN 1,1` gives `FC Error`.

| | Dots | Colours |
|---|---|---|
| `SCREEN 0,1` | 128×64 | Four: green, yellow, blue, red (0–3), or after `COLOR ,,1` white, cyan, magenta, orange |
| `SCREEN 0,2` | 128×96 | Two |

```basic
10 SCREEN 0,1:COLOR 1,0,0:GCLS     : REM yellow on green
20 LINE(0,0)-(127,95),PSET,3       : REM a red line
30 PSET(64,10):PRINT POINT(64,10)  : REM a yellow dot; prints 1 on the LCD
```

In both modes the vertical coordinate runs from 0 to 95. With 64 rows, coordinate N is on row
`2*N\3`, as Epson's BASIC manual describes.

| `SCREEN 1,0`, 80x24 | `SCREEN 0,1` | `SCREEN 0,2` |
|---|---|---|
| ![Text](screenshots/external-80x24.png) | ![Colour graphics](screenshots/graphics-colour-set0.png) | ![High resolution](screenshots/graphics-high-resolution.png) |

How true is it to the original?

- Everything goes over the serial line at 38400 baud, in Epson's EPSP protocol, driven by the
  unmodified ROMs. Printing is as slow as it was.
- Epson's command description leaves many details open. There, the display does what the
  HX-20's own LCD driver does for the same command. `sim/display/run.sh` checks this: it
  sends the same random commands to the display and to the ROM's LCD driver code, and compares
  every answer and the complete screen contents.
- The characters are the HX-20's own, read from your `boot0.rom`, national sets included. The
  real controllers had their own character generator, so the letter shapes differ.
- Text and `SCREEN 0,2` look like the core's LCD, dark dots on grey glass, by choice; the
  original had green or white on a TV. `SCREEN 0,1` has the colours of the original's video chip, a Motorola
  MC6847.
- Lines are drawn dot for dot as the ROM draws them on the LCD, which `sim/display/run.sh`
  checks as well. Epson's manuals leave some details open; the choices made are listed at the top
  of `rtl/hx20_display.sv`.

## Floppy unit (TF-20)

The TF-20 is a box with two 5¼-inch drives and a computer of its own, connected to the
high-speed serial port. The core contains that computer: the Z80 at 4 MHz with 64 KB RAM, the
floppy controller, the serial controller and the drives. The software is Epson's own.

You need the unit's boot ROM as `games/HX20/boot3.rom` (see [ROMs](#roms)) and an image of the
TF-20 system disk that came with it, `tf20_system.img`. Both are copyrighted and not included;
[Where to find them](#where-to-find-them) has links and makes them ready for use.

1. Set the OSD entry *TF-20 floppy unit* to *On*.
2. Mount the system disk (`tf20_system.img`) under *Floppy A:*, and if you like a second disk under *Floppy B:*.
3. Start BASIC from the HX-20's menu. It loads Disk BASIC from drive A: by itself.

```basic
FILES "A:"                : REM what is on the disk
LOAD "B:TETRIS.BAS",R     : REM load and run
SAVE "B:MYPROG"
FRMAT "B:"                : REM format a new disk: erases everything on it, 45 seconds
```

An image is the plain contents of a disk, 327,680 bytes: 40 cylinders × 2 sides × 16 sectors ×
256 bytes, in that order. Images in other formats (IMD, TD0) must be converted first.
`tools/make_disk.py` makes a data disk with files from your PC, and lists an image:

```sh
python3 tools/make_disk.py mydisk.img PROG1.BAS PROG2.BAS   # programs as text, or saved with ,A
python3 tools/make_disk.py --list mydisk.img
```

The user LED is on while a disk is being written; wait for it before you switch off. Turning the
unit off in the OSD is its power switch. A reset of the HX-20 does not reset it, as in reality.

How true is it to the original?

- The Z80 runs the original boot ROM and disk software, with the board's wait states. The
  drives turn at 300 rpm, and starting the motor, stepping and the sectors passing the head take
  their real time, so the unit is as slow as it was. The drives make no sound.
- An image holds only the sector contents. Things that a real disk has besides, are not kept:
  deleted-data marks, damaged sectors, other sector sizes and copy protections.
- `sim/tf20/run.sh` boots the unit with your ROM and system disk in a simulation, and does what
  the HX-20 does: load Disk BASIC, write and read back files, format a disk.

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

## Tetris

TETRIS is played on the [external display](#external-display); the LCD shows the keys. It is
written in HD6301 machine code for this project, and comes in two versions: with characters, for
both text sizes, and with colour graphics. Set *External display* to *32x16* or *80x24* (for the
graphics version they are the same), then load it from tape or disk:

| | Mount | Characters | Colour graphics |
|---|---|---|---|
| Tape | *Cassette (CAS1:)* | `tetris.wav`: `LOAD "CAS1:TETRIS",R` | `tetrisg.wav`: `LOAD "CAS1:TETRISG",R` |
| Disk | `games.img` as *Floppy B:*, with a system disk in A: | `LOAD "B:TETRIS.BAS",R` | `LOAD "B:TETRISG.BAS",R` |

A tape takes about two minutes.

| Key | |
|---|---|
| K, L or the cursor keys | left, right |
| A or cursor up | turn |
| Z or cursor down | down, one row at a time |
| SPACE | drop |
| P | pause |
| C | graphics: the other colour set |
| Q or BREAK | quit |

| Characters, 32x16 | Colour graphics |
|---|---|
| ![TETRIS with characters](screenshots/tetris-32x16.png) | ![TETRIS with graphics](screenshots/tetris-graphics-set1.png) |

One, two, three or four rows at once give 40, 100, 300 or 1200 points times the level; dropping
gives a few points as well. The level goes up every ten rows, and the pieces fall faster up to
level 10. The program sends only what changes, about 5 to 7 ms per command on the serial line, so
a real HX-20 with a display controller should manage it too (not tried). Landing bricks, full rows,
a new level and the end of the game have their sounds.

The source is in `games/tetris/`; `games/make.py` builds the BASIC programs of all games and the
disk `games.img`.

## Pac-Man

There are two versions, both written for this project: PACMAN for the
[external display](#external-display), in colour graphics, and [PACLCD](#pac-man-on-the-lcd) for the
HX-20's own LCD. For PACMAN, set *External display* to *32x16* or *80x24* (the game is the same),
then load it:

| | Mount | |
|---|---|---|
| Disk | `games.img` as *Floppy B:*, with a system disk in A: | `LOAD "B:PACMAN.BAS",R` |
| Tape | `pacman.wav` as *Cassette (CAS1:)* | `LOAD "CAS1:PACMAN",R` |

The tape takes a little over three minutes.

![PACMAN](screenshots/pacman.png)

| Key | |
|---|---|
| K, L, A, Z or the cursor keys | left, right, up, down |
| SPACE | start |
| P | pause |
| C | the other colour set |
| Q or BREAK | quit |

A direction can be given early: Pac-Man takes it at the first opening. A pill gives 10 points, a
power pill 50, and the ghosts 200, 400 and 800 while they flee. The red ghost follows Pac-Man, the
second goes for the place he is heading to, and the third turns shy when it gets near. Every
level is a little faster, and the ghosts flee for a shorter time.

In PACMAN the figures move half a cell at a time. That is not a choice of style but the speed of
the serial line: every line of dots takes 7 ms, so the game compares the old and the new picture
in memory and sends only the runs of dots that differ, about 25 per turn.

It needs an HX-20 with the 16 KB expansion, which the core has. The source is in `games/pacman/`:
`maze.txt` is the maze, and `maze.py` turns it into tables.

### Pac-Man on the LCD

PACLCD needs no external display, and so also works in the [deck view](#deck-view). Load it from
`games.img` with `LOAD "B:PACLCD.BAS",R`, or from the tape `paclcd.wav` with
`LOAD "CAS1:PACLCD",R`. The keys and the rules are the same; there is no other colour set, and only Q
quits.

![PACLCD](screenshots/pacman-lcd.png)

This one is fluid: in every picture everything moves by one dot. There are 20 pictures a second in
the first level, and more in each following one, up to 30 from the seventh on. The LCD is connected
to the CPU directly, and the program writes to its six controller chips itself instead of through
the ROM, about 50 bytes per picture. It has been played on a real HX-20 too, at 30 pictures a
second: the figures stay sharp.

The source is in `games/pacman/lcd/`: `maze.txt` and `figures.txt` are the maze and the figures,
`tables.py` turns them into tables.

The games play their sounds in the background. `games/lib/sound.asm` gives them to the slave CPU,
which plays a tone by itself, with its command `$31`: any pitch, and lengths in steps of 0.4 ms,
where BASIC's `SOUND` has steps of 0.1 s.

## Rally

A race on the LCD: overtake enough cars before the finish, and before the fuel is gone. It needs
no external display, but it does need the [RAM expansion](#ram-expansion). Load it from `games.img`
with `LOAD "B:RALLY.BAS",R`, or from the tape `rally.wav` with `LOAD "CAS1:RALLY",R`.

![RALLY](screenshots/rally.png)

| Key | |
|---|---|
| A | Faster |
| Z | Brake |
| K, L or the cursor keys | Steer |
| SPACE | Start |
| P | Pause |
| C | Engine sound off or on |
| Q | Quit |

The panel shows your place and the place to reach, the speed, the fuel (F) and the metres to the
finish of the stage. Each stage starts at place 40 and is longer than the one before, with more and
faster traffic that changes lanes more often, up to the ninth.

The fuel is limited: a full tank does not last a whole stage, and it is not filled up in between.
Drive over the hearts on the road, each gives a quarter of a tank. In later stages they are further
apart. Bends push the car outwards. Beside the road it slows down, and hitting another car, or a
post at speed, costs time and so fuel. Whoever drives slowly is overtaken.

The road is drawn anew 20 times a second, each time from the car to the horizon, with a bend as a
parabola. The program then compares the picture with what the LCD shows and sends only the bytes
that differ, about 130 of the 360. It has been played on a real HX-20 too. The source is in `games/rally/`; `test/run.sh` there lets
several simulated drivers play it.

## Roady

A road seen from above, on its side: it moves from right to left over the LCD, and shifts up and
down. Reach the end of each stage before the fuel is gone. Like RALLY it needs the
[RAM expansion](#ram-expansion), and no external display. Load it from `games.img` with
`LOAD "B:ROADY.BAS",R`, or from the tape `roady.wav` with `LOAD "CAS1:ROADY",R`.

![ROADY](screenshots/roady.png)

| Key | |
|---|---|
| A, Z | Up, down |
| L, K | Faster, brake |
| Cursor keys | The same (up and down with SHIFT) |
| SPACE | Start |
| P | Pause |
| C | Engine sound off or on |
| Q | Quit |

The panel shows the score, the speed, the fuel (F) and the metres to the end of the stage. Each
car overtaken gives 20 points, a heart 50 and a quarter of a tank, and a stage 500.

A short press on A or Z is a small step; the car goes up or down faster while the key is held.

- Touching a **car** makes both swerve: steer against it before the car reaches the edge. The
  striped ones change lanes.
- **Oil**, from the second stage on, makes the car skid too, up or down.
- The **edge** of the road and the long **trucks** cost the car, and so time and fuel.

Up to the tenth stage the road gets narrower and bends more sharply, with more trucks and oil and
fewer hearts.

It runs at 20 pictures a second, and moves the road by up to six dots in each. The road is made
once, column by column, as it comes into view, and copied to the right place for every picture, by
instructions that the program writes for itself at the start. The source is in `games/roady/`;
`test/run.sh` there lets several simulated drivers play it.

## Nova

A space ship over a world that moves from right to left. Like RALLY it needs the
[RAM expansion](#ram-expansion), and no external display. Load it from `games.img` with
`LOAD "B:NOVA.BAS",R`, or from the tape `nova.wav` with `LOAD "CAS1:NOVA",R`.

![NOVA](screenshots/nova.png)

| Key | |
|---|---|
| A, Z | Up, down |
| K, L | Left, right |
| SPACE | Start; fire, as long as it is held |
| C | Take the marked extra |
| P | Pause |
| Q | Quit |

The panel shows the score, the stage, the extras and the ships left. A capsule, which the square
ships and a complete formation of four round ones leave behind, moves the mark to the next extra:

| | |
|---|---|
| S | Speed, up to three times |
| M | Missiles, which follow the ground |
| L | Laser instead of shots; it goes through what it hits |
| O | Option: a second ship's guns, following yours; up to two |
| B | Barrier, for three hits |

An extra that cannot be had again is not shown. A new ship starts without any. There is another
ship for every 3000 points.

Stages have hills, a cave or a cave of blocks, in turn, and get harder up to the tenth. At the end
of each waits a big ship, which can only be hit through the opening in the middle.

It runs at 20 pictures a second. The source is in `games/nova/`; `test/run.sh` there lets several
simulated pilots play it.

## Kmare

A knight walks from left to right through forest, rocks and ruins, and over the bridges of rivers.
Like RALLY it needs the [RAM expansion](#ram-expansion), and no external display. Load it from
`games.img` with `LOAD "B:KMARE.BAS",R`, or from the tape `kmare.wav` with `LOAD "CAS1:KMARE",R`.

![KMARE](screenshots/kmare.png)

| Key | |
|---|---|
| A, Z | Up, down |
| K, L | Back, forward |
| SPACE | Start; shoot, as long as it is held |
| P | Pause |
| Q | Quit |

The world moves on by itself. Trees, walls, water and closed blocks do not hurt the knight, but they
push him along, and at the left edge he is lost. Monsters and their bullets do hurt.

An orb becomes another one with every arrow that hits it: a better weapon (an arrow in a circle; two
arrows, then fire, then double fire), a shield that stops five bullets, or boots to walk faster. The
panel shows the weapon after `W`, the shield after `S`, and `B` for the boots. A new knight has lost
the shield, the boots and one step of the weapon.

A block with a question mark opens after some arrows. In it is a coin, a clock that makes the monsters
stand still for a while, a star that blows them all up, or a crown: another knight. There is also
another one for every 5000 points.

At the end of each stage waits a beast, one of three in turn. The stages get harder up to the tenth.

It runs at 20 pictures a second. The source is in `games/kmare/`; `test/run.sh` there lets several
simulated players play it.

## Skoot

A puzzle with robots, after the rules of Skooter for the MSX, with boards and drawings of its own:
collect the four pieces of fruit on each of 16 sheets. Like RALLY it needs the
[RAM expansion](#ram-expansion), and no external display. Load it from `games.img` with
`LOAD "B:SKOOT.BAS",R`, or from the tape `skoot.wav` with `LOAD "CAS1:SKOOT",R`.

![SKOOT](screenshots/skoot.png)

| Key | |
|---|---|
| A, Z | Up, down |
| K, L | Left, right |
| SPACE | Start; break the block in front |
| P | Pause; A and Z then show the rest of the sheet |
| C | Give up: lose a life and start the sheet again |
| Q | Quit |

The LCD shows four of the eleven rows and follows the player. The map at the right shows the whole
sheet: the player flashes, the squares are the fruit, the slanted dots the robots, and the line at the
edge is the part in view.

| Block | Push | Break |
|---|---|---|
| Square with a dot | yes | yes |
| Square with an arrow; it moves by itself | yes | yes |
| Bricks | no | yes |
| Ring | yes | no |
| Dark square | no | no |

Small arrows on the floor carry the player and blocks along. Robots do not step on them.

The robots stand still for three seconds, wander about for three more, and then come for the player,
who is twice as fast. Some blocks have a heart in them that flies away when the block is pushed or
broken. Whoever catches it can eat robots for twelve seconds. Boxing a robot in also gives points, and
each next piece of fruit on a sheet is worth more. There is another life after every four sheets.

It runs at 25 pictures a second. The source is in `games/skoot/`; `test/run.sh` there looks for a way
through every board, plays them all like that, and lets several simulated players try it with the
robots.

## Other OSD entries

| Entry | Function |
|---|---|
| *Aspect ratio* | 4:3 or full screen (plain screen) |
| *HDMI view* | Deck view or the plain screen only (see [Deck view](#deck-view)) |
| *TF-20 floppy unit* | Power switch of the floppy unit (see [Floppy unit](#floppy-unit-tf-20)) |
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
| `rtl/hx20_lcd_video.sv` | The LCD in the plain screen, and the look of an LCD's dots |
| `rtl/hx20_display.sv` | External display: commands, text and graphics memory, characters, video |
| `rtl/epsp_device.sv` | Device side of the serial protocol (EPSP) on the high-speed serial port |
| `rtl/tf20/` | TF-20: the board (`tf20.sv`), floppy controller, serial controller, drives; Z80 (`t80/`) |
| `HX20.sdc` | Timing constraints for the core (multicycle paths of the CPU buses) |
| `sys/` | MiSTer framework, unmodified |
| `tools/make_blank_tape.py` | Makes blank WAV tapes to save onto |
| `tools/make_deck.py` | Makes `boot2.rom`, the deck view picture |
| `tools/tf20_files.py` | Makes `boot3.rom` and the TF-20 system disk image from their downloads |
| `tools/make_tape.py` | Makes a cassette from a BASIC program, and checks tapes for damaged blocks |
| `tools/make_disk.py` | Makes and lists TF-20 disk images |
| `tools/as6301.py` | HD6301 assembler, for the games |
| `sim/tf20/` | Test of the floppy unit with its original software (Verilator) |
| `games/tetris/`, `games/pacman/`, `games/rally/`, `games/roady/`, `games/nova/`, `games/kmare/`, `games/skoot/` | Sources of the games, each with a test that plays it |
| `games/lib/` | What the games share: sound, the LCD, figures, letters, and machine code as a BASIC program |
| `sim/lcd/` | Test of the LCD in the plain screen (Verilator) |
| `sim/display/` | Test of the external display against the ROM's LCD driver (Verilator) |
| `releases/` | Prebuilt bitstreams |
| `LICENSE` | GNU General Public License v3 |
| `games/HX20/snake.wav` | Sample game on a cassette image |
| `games/HX20/tetris.wav`, `tetrisg.wav` | TETRIS on cassette |
| `games/HX20/pacman.wav`, `paclcd.wav` | PACMAN and PACLCD on cassette |
| `games/HX20/rally.wav`, `roady.wav`, `nova.wav`, `kmare.wav`, `skoot.wav` | RALLY, ROADY, NOVA, KMARE and SKOOT on cassette |
| `games/HX20/games.img` | These games together on a floppy disk |
| `games/HX20/boot2.rom` | Deck view picture (photo of the author's HX-20) |
| `docs/` | Screenshot for this README |
| `Jenkinsfile` | CI build (Quartus in a Kubernetes pod) |

## References

- Hitachi, *8-bit Single-chip Microcomputer Data Book* (1989): HD6301 instruction timing,
  timer, SCI and `SLP`.
- Epson, *HX-20 Technical Manual* (H8290013) and *HX-20 User Manual*.
- [Epson HX-20 memory map](https://electrickery.hosting.philpem.me.uk/comp/hx20/memoryMap.html)
  (expansion unit configurations).
- Epson, *EPSP* protocol and *Screen Command* descriptions (1982), for the external display;
  collected on the same site.
- Epson, *HX-20 BASIC Reference Manual* and the display controller chapter (4.4) of the
  *Technical Manual*, for the graphics modes.
- Epson, *TF-20 Technical Manual*, and the schematics of its boards; data sheets of the
  µPD765A and µPD7201.
- [hex20](https://github.com/kobolt/hex20), whose HD6301 emulator runs the ROM code in
  `sim/display/` and the games in `games/tetris/test/`, `games/pacman/test/` and
  `games/pacman/lcd/`.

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
in its file headers. The Z80 in `rtl/tf20/t80/` is T80 by Daniel Wallner, MikeJ, Sorgelig and
others, under the licence in its files. Epson HX-20 is a trademark of Seiko Epson Corporation; this project is
not affiliated with Epson.

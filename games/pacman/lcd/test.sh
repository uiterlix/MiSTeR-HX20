#!/bin/sh
# Assembles the LCD version of PACMAN and plays it, several games at a time.
#   games/pacman/lcd/test.sh <hex20 source directory> [pictures per run] [seeds]
# hex20: https://github.com/kobolt/hex20 (its HD6301 core is used).
set -e
HEX20=$(cd "$1" && pwd); cd "$(dirname "$0")"; OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"; rm -f "$OUT"/log.*
python3 ../../../tools/as6301.py pacman.asm "$OUT/pacman.bin" --list "$OUT/pacman.lst"
cc -O2 -w -I"$HEX20" -o "$OUT/test_lcd" test_lcd.c "$HEX20/hd6301.c"
pids=
for s in $(seq 1 "${3:-6}"); do
    mkdir -p "$OUT/pictures$s"
    "$OUT/test_lcd" "$OUT/pacman.bin" "$OUT/pacman.lst" maze.txt figures.txt $s "${2:-20000}" "$OUT/pictures$s" > "$OUT/log.$s" 2>&1 & pids="$pids $!"
done
rc=0; for p in $pids; do wait $p || rc=1; done
cat "$OUT"/log.*; exit $rc

#!/bin/sh
# Assembles TETRIS and plays it in both screen sizes and in graphics, several games at a time.
#   games/tetris/test/run.sh <hex20 source directory> [pieces per run] [seeds]
# hex20: https://github.com/kobolt/hex20 (its HD6301 core is used).
set -e
HEX20=$(cd "$1" && pwd); cd "$(dirname "$0")"; OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"; rm -f "$OUT"/log.*
for g in 0 1; do python3 ../../../tools/as6301.py ../tetris.asm "$OUT/tetris$g.bin" --list "$OUT/tetris$g.lst" -D GFX=$g; done
cc -O2 -w -I"$HEX20" -o "$OUT/test_tetris" test_tetris.c "$HEX20/hd6301.c"
pids=
for w in 80 32 128; do for s in $(seq 1 "${3:-3}"); do
    g=0; [ $w = 128 ] && g=1; mkdir -p "$OUT/pictures$s"
    "$OUT/test_tetris" "$OUT/tetris$g.bin" "$OUT/tetris$g.lst" $w $s "${2:-3000}" "$OUT/pictures$s" > "$OUT/log.$w.$s" 2>&1 & pids="$pids $!"
done; done
rc=0; for p in $pids; do wait $p || rc=1; done
cat "$OUT"/log.*; exit $rc

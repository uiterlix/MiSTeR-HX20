#!/bin/sh
# Assembles RALLY and plays it, several drivers at a time:
#   games/rally/test/run.sh <hex20 source directory> [pictures each] [drivers]
# hex20: https://github.com/kobolt/hex20 (its HD6301 core is used).
set -e
HEX20=$(cd "$1" && pwd); cd "$(dirname "$0")"; OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"; rm -f "$OUT"/log.*
python3 ../../../tools/as6301.py ../rally.asm "$OUT/rally.bin" --list "$OUT/rally.lst"
cc -O2 -w -I"$HEX20" -o "$OUT/test_rally" test_rally.c "$HEX20/hd6301.c"
pids=
for s in $(seq 0 "$((${3:-6} - 1))"); do
    dir=; [ $s != 1 ] || { dir="$OUT/pictures"; mkdir -p "$dir"; }
    "$OUT/test_rally" "$OUT/rally.bin" "$OUT/rally.lst" "${2:-5000}" $s $dir > "$OUT/log.$s" 2>&1 & pids="$pids $!"
done
rc=0; for p in $pids; do wait $p || rc=1; done
cat "$OUT"/log.*; exit $rc

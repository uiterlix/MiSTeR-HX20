#!/bin/sh
# Assembles SKOOT, looks for a way through all its boards and plays it, several
# players at a time:
#   games/skoot/test/run.sh <hex20 source directory> [pictures each] [players]
# hex20: https://github.com/kobolt/hex20 (its HD6301 core is used).
set -e
HEX20=$(cd "$1" && pwd); cd "$(dirname "$0")"; OUT=${OUT:-$(mktemp -d)}; mkdir -p "$OUT"; rm -f "$OUT"/log.*
python3 ../tables.py
python3 ../../../tools/as6301.py ../skoot.asm "$OUT/skoot.bin" --list "$OUT/skoot.lst"
cc -O2 -w -I"$HEX20" -o "$OUT/test_skoot" test_skoot.c "$HEX20/hd6301.c"
pids=
for b in $(seq 1 16); do python3 solve.py "$OUT/keys.$b" "$b" > "$OUT/way.$b" & pids="$pids $!"; done
for p in $pids; do wait $p || { cat "$OUT"/way.*; exit 1; }; done
for b in $(seq 1 16); do cat "$OUT/keys.$b"; done > "$OUT/keys"
pids=
for s in $(seq 0 "$((${3:-6} - 1))"); do
    dir=; [ $s != 1 ] || { dir="$OUT/pictures"; mkdir -p "$dir"; }
    "$OUT/test_skoot" "$OUT/skoot.bin" "$OUT/skoot.lst" "$OUT/keys" "$([ $s = 0 ] && echo 30000 || echo "${2:-5000}")" $s $dir > "$OUT/log.$s" 2>&1 & pids="$pids $!"
done
rc=0; for p in $pids; do wait $p || rc=1; done
cat "$OUT"/log.*; exit $rc

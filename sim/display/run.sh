#!/bin/sh
# Test of the external display against the HX-20 ROM's own LCD driver.
#   sim/display/run.sh <boot0.rom> <hex20 source directory> [commands per seed] [seeds]
# Needs Verilator and the hex20 sources (https://github.com/kobolt/hex20).
set -e
ROM=$(cd "$(dirname "$1")" && pwd)/$(basename "$1"); HEX20=$(cd "$2" && pwd)
cd "$(dirname "$0")"; OUT=${OUT:-build}; mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
cc -O2 -w -I"$PWD" -I"$HEX20" -c golden.c -o "$OUT/ref_golden.o"
cc -O2 -w -I"$HEX20" -c "$HEX20/hd6301.c" -o "$OUT/ref_hd6301.o"
rm -f "$OUT/test_display"     # make does not see changes in the two objects
verilator --cc --exe --build --build-jobs 4 -O3 -Wno-fatal --public-flat-rw -DHX20_DISPLAY_TB --Mdir "$OUT" \
    --top-module hx20_display -CFLAGS "-O2 -I$PWD -Wno-everything" -MAKEFLAGS "OPT_FAST=-O2" -o test_display \
    ../../rtl/epsp_device.sv ../../rtl/hx20_display.sv \
    "$PWD/test_display.cpp" "$OUT/ref_golden.o" "$OUT/ref_hd6301.o" > "$OUT/build.log" 2>&1 || { tail -40 "$OUT/build.log"; exit 1; }
grep -E '%Warning|%Error' "$OUT/build.log" | grep -v WIDTHEXPAND || true
# One process per seed, side by side; every one must pass.
pids=
for seed in $(seq 1 "${4:-4}"); do
    mkdir -p "$OUT/seed$seed"
    "$OUT/test_display" "$ROM" "${3:-10000}" "$seed" "$OUT/seed$seed" > "$OUT/seed$seed/log" 2>&1 &
    pids="$pids $!"
done
rc=0
for p in $pids; do wait "$p" || rc=1; done
for seed in $(seq 1 "${4:-4}"); do echo "seed $seed:"; cat "$OUT/seed$seed/log"; done
exit $rc

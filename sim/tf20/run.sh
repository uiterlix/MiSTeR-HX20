#!/bin/sh
# Test of the TF-20: the real boot ROM and system disk run on the hardware
# description, and the test talks to it over the serial line as the HX-20.
#   sim/tf20/run.sh <TF-20 boot ROM, 2 KB> <system disk image, 327680 bytes>
# KHZ=50000 runs it at the core's clock instead of 10 MHz: five times slower.
# FULL=1 formats all of the disk, not eight cylinders. Needs Verilator. t80pa_ghdl.v is the Z80 of rtl/tf20/t80 converted by GHDL.
set -e
ROM=$(cd "$(dirname "$1")" && pwd)/$(basename "$1"); DISK=$(cd "$(dirname "$2")" && pwd)/$(basename "$2")
cd "$(dirname "$0")"; OUT=${OUT:-build}; mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
verilator --x-assign fast --x-initial fast --cc --exe --build --build-jobs 6 -O3 -Wno-fatal --Mdir "$OUT" --top-module tf20 \
    -GCLK_KHZ=${KHZ:-10000} -CFLAGS "-O3 -Wno-everything -DKHZ=${KHZ:-10000}" -MAKEFLAGS "OPT_FAST=-O3" -o test_tf20 $VFLAGS \
    t80pa_ghdl.v ../../rtl/tf20/tf20_drive.sv ../../rtl/tf20/upd7201.sv ../../rtl/tf20/upd765.sv ../../rtl/tf20/tf20.sv \
    "$PWD/test_tf20.cpp" > "$OUT/build.log" 2>&1 || { grep -A6 -E 'rror' "$OUT/build.log" | head -40; exit 1; }
grep -E '%Warning' "$OUT/build.log" | grep -v "t80pa_ghdl" | grep -v WIDTHEXPAND || true
# The parts run side by side; every one must pass.
pids=
for part in ${PARTS:-boot files format}; do
    mkdir -p "$OUT/$part"
    "$OUT/test_tf20" "$ROM" "$DISK" "$OUT/$part" $part > "$OUT/$part/log" 2>&1 &
    pids="$pids $!"
done
rc=0
for p in $pids; do wait "$p" || rc=1; done
for part in ${PARTS:-boot files format}; do echo "== $part"; cat "$OUT/$part/log"; done
exit $rc

#!/bin/sh
# Test of the LCD in the plain picture. Needs Verilator.   sim/lcd/run.sh
set -e
cd "$(dirname "$0")"; OUT=${OUT:-build}; mkdir -p "$OUT"; OUT=$(cd "$OUT" && pwd)
verilator --cc --exe --build -O3 -Wno-fatal --Mdir "$OUT" --top-module hx20_lcd_video -o test_lcd \
    ../../rtl/hx20_lcd_video.sv "$PWD/test_lcd.cpp" > "$OUT/build.log" 2>&1 || { tail -40 "$OUT/build.log"; exit 1; }
"$OUT/test_lcd"

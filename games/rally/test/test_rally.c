/* Plays RALLY on hex20's HD6301 core with a simulated LCD, keyboard, slave CPU
 * and clock. Every picture must reach the LCD as it was made; the cars, places,
 * fuel and stages are checked, and the time a picture takes is measured.
 *   test_rally <rally.bin> <rally.lst> <pictures> <seed> [picture directory]
 * With seed 0 the driver never steers round a car. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "hd6301.h"
#include "../../lib/lcdgame.h"
int main(int argc, char **argv) {
    lst = argv[2]; int want = atoi(argv[3]), seed = atoi(argv[4]); const char *shots = argc > 5 ? argv[5] : 0; if (getenv("BUSY")) busyfor = atoi(getenv("BUSY"));
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x4000, f); fclose(f); int buf = 0xA40 + len; memset(mem.ram + buf + 800, 0xA5, 64); rng = seed + 7;
    int a_loop = S("loop"), a_wait = S("wait"), a_pos = S("pos"), a_speed = S("speed"), a_state = S("state"), a_stage = S("stage"), a_place = S("place"), a_target = S("target"),
        a_passed = S("passed"), a_fuel = S("fuel"), a_dist = S("dist"), a_cars = S("cars"), a_seed = S("seed"), a_curve = S("curve"), a_order = S("order");
    const char *names[11] = { "loop", "play", "drive", "others", "road", "posts", "drawcars", "mycar", "show", "panel", "wait" }; int marks[11]; for (int i = 0; i < 11; i++) marks[i] = S(names[i]);
    unsigned long long part[11] = {0}, t0 = 0, sum = 0, longest = 0, s0 = 0, last = 0, seedt = seed * 977; int cur = 0, n = 0, seen = 1, late = 0, most = 0, racing = 0;
    int hz = 0, hx0 = 0, engine = 0, notes0 = 0, taken = 0, pf = 65535, heartsseen = 0, hl = 0, a_best = S("best"), a_silent = S("silent"), maxpassed = 0;
    int state = 0, stage = 0, passed = 0, crashes = 0, overs = 0, stages[100] = {0}, tries[100] = {0}, sumpl[100] = {0}, beststage = 0, lowfuel = 65535, starts = 0;
    cpu.sp = 0x04A0; cpu.pc = 0xA40; mem.ram[cpu.sp--] = 0; mem.ram[cpu.sp--] = 0x20; mem.ram[0x26] = mem.ram[0x4F] = 0x98; memset(lcd, 0x55, sizeof lcd); t = seedt;
    while (cpu.pc != 0x2000 || cpu.sp < 0x04A0) {
        int pc = cpu.pc; if (t > 1ull << 42) { puts("stuck"); return 2; }
        if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x4001; mem.ram[0x4001] = 0x39; } else if (pc == 0xFF16) { cpu.pc = 0x4001; mem.ram[0x4001] = 0x39; }
        for (int i = 0; i < 11; i++) if (pc == marks[i]) cur = i;
        if (pc == a_loop) { if (last && t - last > 120 * 256 + 2500) late++; last = t0 = t; s0 = sent; seen = 0; }
        if (pc == a_wait && !seen) {
            seen = 1; n++; sum += t - t0; if (t - t0 > longest) longest = t - t0; if (sent - s0 > most) most = sent - s0;
            for (int p = 0; p < 4; p++) for (int x = 0; x < 90; x++) CHECK(byteat(p, x) == mem.ram[buf + 200 * p + 2 + x], "picture %d: row %d column %d is not as made", n, p, x);
            int st = mem.ram[a_state], pos = (int8_t)mem.ram[a_pos], sg = mem.ram[a_stage], pl = mem.ram[a_place], tg = mem.ram[a_target];
            CHECK(st < 5 && pl >= 1 && pl <= 99 && pos >= -50 && pos <= 50 && w(a_speed) <= 1536, "state %d place %d pos %d speed %d", st, pl, pos, w(a_speed));
            if (st != state) {
                if (st == 1 && (state == 0 || state >= 3)) { tries[sg]++; CHECK(sg == (state == 3 ? stage + 1 : 1), "stage %d after %d", sg, stage); if (state != 3) { starts++; CHECK(w(a_passed) == 0, "not from 0"); } }
                if (st == 2) { crashes++; CHECK(state == 1 && w(a_speed) == 0, "crash in state %d", state); }
                if (st == 3) { stages[sg]++; sumpl[sg] += pl; CHECK(pl <= tg && w(a_dist) == 0, "stage done at place %d of %d", pl, tg); if (sg > beststage) beststage = sg; if (w(a_fuel) < lowfuel) lowfuel = w(a_fuel); }
                if (st == 4) { overs++; sumpl[sg] += pl; CHECK((w(a_dist) == 0 && pl > tg) || w(a_fuel) == 0, "over with place %d of %d, fuel %d", pl, tg, w(a_fuel)); }
                state = st; stage = sg;
            }
            if (n == 1) CHECK(w(a_best) == 0 && !mem.ram[a_silent], "best %d, silent %d at the start", w(a_best), mem.ram[a_silent]);
            if (w(a_passed) > maxpassed) maxpassed = w(a_passed); CHECK(w(a_best) <= maxpassed, "best %d of %d", w(a_best), maxpassed);
            { int f = w(a_fuel), d = f - pf; if (st == 1 && d > 0 && d < 65535 - 70 && racing > 2 && state == 1) { taken++; CHECK(d == 0x4000 - 70 || (pf < 70 && f == 0x4000) || f >= 65535 - 70, "a heart gives %d", d); } pf = f; if (mem.ram[a_cars + 27] && !hl) heartsseen++; if (hl && !mem.ram[a_cars + 27] && st == 1 && hz < 24) CHECK(abs(hx0 - pos) > 11 || d > 0, "drove through a heart at %d, %d", hx0, pos); hl = mem.ram[a_cars + 27]; hz = mem.ram[a_cars + 21]; hx0 = (int8_t)mem.ram[a_cars + 23] * 5 / 8; }
            if (st == 1) { racing++; engine += nnotes - notes0; } notes0 = nnotes;
            if (st == 1) { CHECK(w(a_passed) - passed <= 3 && (w(a_passed) >= passed || w(a_passed) == 0), "passed"); passed = w(a_passed); }
            /* the driver: full speed, to the side of the nearest car, brakes behind one it cannot avoid */
            held = 0; if (st == 0 || st == 4) held = n % 8 < 3 ? 0x10 : 0;
            if (st == 1) {
                int want_x = 0, near = 60; held = 1;
                for (int c = a_cars; c < a_cars + 21; c += 7) if (seed && mem.ram[c + 6] && mem.ram[c] < near) {
                    near = mem.ram[c]; int cx = (int8_t)mem.ram[c + 2] * 5 / 8; want_x = cx > 6 ? cx - 24 : cx < -6 ? cx + 24 : pos >= 0 ? 23 : -23;
                    if (abs(pos - cx) < 16 && near < 14 && w(a_speed) > 0x300) held = 4;
                }
                if (seed && mem.ram[a_cars + 27] && mem.ram[a_cars + 21] < 200) {      /* to the heart, unless a car is in the way */
                    int hx = (int8_t)mem.ram[a_cars + 23] * 5 / 8, free = 1; for (int c = a_cars; c < a_cars + 21; c += 7) if (mem.ram[c + 6] && mem.ram[c] < 45 && abs((int8_t)mem.ram[c + 2] * 5 / 8 - hx) < 17) free = 0;
                    if (free) want_x = hx;
                }
                if (pos > want_x + 2) held |= 2; if (pos < want_x - 2) held |= 8;
                if (rnd() % 100 < 6) held = rnd() & 15;                      /* a human hand */
                if (seed == 1 && starts == 2) held = 0x0C;                   /* once: brake until the fuel is gone */
            }
            if (n >= want) held = 0x40;
            if (shots && n % 2 == 0) picture(shots, n);
        }
        int c = step(); t += c; part[cur] += c;
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[buf + 800 + i] == 0xA5, "memory after the program changed"); CHECK(cpu.sp == 0x04A0, "stack %04X", cpu.sp);
    printf("%s seed %d: %d pictures of %.1f ms on average, %.1f at most, one every %.1f ms, %d late; waited %.0f ms for the slave\n   %d games, %d crashes, stages done:", fails ? "FAILED" : "PASSED", seed, n, sum / 614.4 / n, longest / 614.4, (t - seedt) / 614.4 / n, late, blocked / 614.4, starts, crashes);
    for (int i = 1; i <= 99; i++) if (tries[i]) printf(" %d:%d/%d (place %d)", i, stages[i], tries[i], sumpl[i] / tries[i]);
    printf("; least fuel left %d%%; %d of %d hearts; %.1f notes a second in the race\n  ", lowfuel * 100 / 65536, taken, heartsseen, engine * 20.0 / racing);
    CHECK(engine * 20.0 / racing > 4, "no engine sound"); if (fails) puts("FAILED");
    for (int i = 0; i < 10; i++) printf(" %s %.1f", names[i], part[i] / 614.4 / n); puts(" ms"); return fails != 0;
}

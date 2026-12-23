/* Plays ROADY. Every picture must reach the LCD as it was made and the road in it
 * must be the one the game goes by; crashes, bumps, hearts, fuel, points and
 * stages are checked, and the time a picture takes is measured.
 *   test_roady <roady.bin> <roady.lst> <pictures> <seed> [picture directory]
 * With seed 0 the driver keeps to the middle of the road, whatever comes. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "hd6301.h"
#include "../../lib/lcdgame.h"
int main(int argc, char **argv) {
    lst = argv[2]; int want = atoi(argv[3]), seed = atoi(argv[4]); const char *shots = argc > 5 ? argv[5] : 0; if (getenv("BUSY")) busyfor = atoi(getenv("BUSY"));
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x4000, f); fclose(f); int buf = 0xA40 + len, edge = buf + 800, memend = edge + 128 + 1024 + 4 * 226 + 88; memset(mem.ram + memend, 0xA5, 64); rng = seed + 7;
    int a_loop = S("loop"), a_wait = S("wait"), a_py = S("py"), a_speed = S("speed"), a_state = S("state"), a_stage = S("stage"), a_score = S("score"), a_best = S("best"), a_fuel = S("fuel"),
        a_dist = S("dist"), a_oth = S("others"), a_way = S("way"), a_width = S("width"), a_skid = S("skidt"), a_silent = S("silent"), a_msg = S("msg"), a_moved = S("moved");
    const char *names[9] = { "loop", "play", "drive", "traffic", "newcols", "background", "figs", "show", "panel" }; int marks[9]; for (int i = 0; i < 9; i++) marks[i] = S(names[i]);
    unsigned long long part[10] = {0}, t0 = 0, sum = 0, longest = 0, s0 = 0, last = 0, seedt = seed * 977; int cur = 0, n = 0, seen = 1, late = 0, most = 0, racing = 0, engine = 0, notes0 = 0;
    int ppy = 0, pdy = 9999, pskid = 0, steered = 0, presses = 0, state = 0, stage = 0, crashes = 0, wall = 0, truck = 0, stages[100] = {0}, tries[100] = {0}, starts = 0, pf = 65535, ps = 0, taken = 0, hearts = 0, bumps = 0, slips = 0, hit[6] = {0}, kind[6] = {0}, lowfuel = 65535, top = 0, count[6] = {0};
    cpu.sp = 0x04A0; cpu.pc = 0xA40; mem.ram[cpu.sp--] = 0; mem.ram[cpu.sp--] = 0x20; mem.ram[0x26] = mem.ram[0x4F] = 0x98; memset(lcd, 0x55, sizeof lcd); t = seedt;
    while (cpu.pc != 0x2000 || cpu.sp < 0x04A0) {
        int pc = cpu.pc; if (t > 1ull << 42) { puts("stuck"); return 2; }
        if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x7001; mem.ram[0x7001] = 0x39; } else if (pc == 0xFF16) { cpu.pc = 0x7001; mem.ram[0x7001] = 0x39; }
        for (int i = 0; i < 9; i++) if (pc == marks[i]) cur = i;
        if (pc == a_loop) { if (last && t - last > 120 * 256 + 2500) late++; last = t0 = t; s0 = sent; seen = 0; }
        if (pc == a_wait && !seen) {
            seen = 1; cur = 9; n++; sum += t - t0; if (t - t0 > longest) longest = t - t0; if (sent - s0 > most) most = sent - s0;
            int st = mem.ram[a_state], y = mem.ram[a_py], sg = mem.ram[a_stage], way = mem.ram[a_way], wd = mem.ram[a_width], sp = w(a_speed), fu = w(a_fuel), sc = w(a_score), d = fu - pf;
            #define EDGE(x) mem.ram[edge + ((way + (x)) & 127)]
            for (int p = 0; p < 4; p++) for (int x = 0; x < 90; x++) CHECK(byteat(p, x) == mem.ram[buf + 200 * p + 2 + x], "picture %d: row %d column %d is not as made", n, p, x);
            for (int x = 0; x < 90; x++) for (int k = 0; k < 2; k++) { int r = EDGE(x) + k * (wd + 1), under = x >= 8 && x < 20; for (int i = 0; i < 6; i++) if (mem.ram[a_oth + 8 * i + 6]) { int l = mem.ram[a_oth + 8 * i] - 32; if (x >= l && x < l + 20) under = 1; } if (under) continue;   /* a figure may cover it */
                CHECK(EDGE(x) + wd + 1 < 32, "road out of the picture"); if (!mem.ram[a_msg] || r / 8) CHECK(byteat(r / 8, x) >> (r & 7) & 1, "picture %d: no edge at %d, %d", n, x, r); }
            CHECK(st < 6 && y <= 25 && sp <= 1536 && wd >= 20 && wd <= 24, "state %d y %d speed %d width %d", st, y, sp, wd); CHECK(mem.ram[a_moved] <= 7, "moved %d", mem.ram[a_moved]);
            /* steering: half a dot at first, 1/8 more in each picture, 1 5/8 at most */
            int dy = w(a_py) - ppy, skid = mem.ram[a_skid];
            if (st == 1 && state == 1 && !pskid) { int m = abs(dy), more = pdy && (dy > 0) == (pdy > 0) ? abs(pdy) + 0x20 : 0x80; if (more > 0x1A0) more = 0x1A0; if (dy) { CHECK(pdy == 9999 ? m <= 0x1A0 : m == more, "steers %d after %d", dy, pdy); steered++; if (m == 0x80) presses++; } pdy = dy; } else pdy = 9999;
            ppy = w(a_py); pskid = skid;
            if (n == 1) CHECK(!w(a_best) && !mem.ram[a_silent] && st == 0, "start");
            if (sc > top) top = sc; CHECK(w(a_best) <= top, "best %d of %d", w(a_best), top);
            int inside = 1; for (int x = 10; x <= 18; x += 8) if (y <= EDGE(x) || y + 6 > EDGE(x) + wd) inside = 0;
            if (st == 1 && state == 1) CHECK(inside, "picture %d: on the edge without a crash", n);
            if (st != state) {
                if (st == 5) { if (state == 3) CHECK(sg == stage + 1, "stage"); else { CHECK(sg == 1 && sc == 0 && fu == 65535, "not from the start"); starts++; ps = 0; } tries[sg]++; }
                if (st == 1) CHECK(state == 5 || state == 2, "race after %d", state);
                if (st == 2) { crashes++; CHECK(state == 1 && sp == 0, "crash"); if (!inside) wall++; else { int by = 0; for (int i = 2; i < 6; i++) if (kind[i] == 2) by = 1; CHECK(by, "crash against nothing"); truck++; } }
                if (st == 3) { stages[sg]++; CHECK(w(a_dist) == 0 && sc - ps >= 500, "stage end at %d, %d points", w(a_dist), sc - ps); if (fu < lowfuel) lowfuel = fu; }
                if (st == 4) CHECK(fu == 0 && w(a_best) >= sc, "over with fuel %d", fu);
                state = st; stage = sg;
            }
            if (st == 1) { racing++; engine += nnotes - notes0; if (d > 0 && ps && racing > 2) { taken++; CHECK(d == 0x4000 - 70 || fu >= 65535 - 70 || fu == 0x4000, "a heart gives %d", d); } }
            notes0 = nnotes; pf = fu; ps = sc;
            int o[6][4];
            for (int i = 0; i < 6; i++) { int a = a_oth + 8 * i; o[i][0] = mem.ram[a + 6]; o[i][1] = mem.ram[a] - 32; o[i][2] = mem.ram[a + 2]; o[i][3] = w(a + 4);
                if (o[i][0] && !kind[i]) { count[o[i][0]]++; if (o[i][0] == 5) hearts++; } CHECK(o[i][0] < 6 && (!o[i][0] || o[i][2] <= wd - 6), "kind %d at %d of %d", o[i][0], o[i][2], wd);
                if (mem.ram[a + 7] && !hit[i] && o[i][0]) { if (o[i][0] == 4) slips++; else bumps++; CHECK(mem.ram[a_skid] >= 7, "no skid"); } hit[i] = mem.ram[a + 7] && o[i][0]; kind[i] = o[i][0]; }
            /* the driver */
            held = 0; if (st == 0 || st == 4) held = n % 8 < 3 ? 0x10 : 0;
            if (st == 1) {
                int bestr = wd / 2 - 3, near = 200; double bestc = 1e9; held = 8;
                if (seed) for (int r = 1; r <= wd - 8; r++) {
                    double c = abs(EDGE(14) + 1 + r - y) * 0.6 + abs(r - (wd / 2 - 3)) * 0.2; int nn = 200;
                    for (int i = 0; i < 6; i++) if (o[i][0] && !hit[i] && o[i][1] > -8) { int over = 8 - abs(o[i][2] - r); if (over > 0) { if (o[i][0] == 5) { if (o[i][1] < 85) c -= 8 + over; } else { c += over * 200.0 / (o[i][1] + 14); if (o[i][1] < nn) nn = o[i][1]; } } }
                    if (c < bestc) { bestc = c; bestr = r; near = nn; }
                }
                int goal = EDGE(22) + 1 + bestr, lo = 0, hi = 25; for (int x = 9; x <= 28; x++) { if (EDGE(x) + 3 > lo) lo = EDGE(x) + 3; if (EDGE(x) + wd - 8 < hi) hi = EDGE(x) + wd - 8; }
                if (goal < lo) goal = lo; if (goal > hi) goal = hi; if (y > goal) held |= 1; if (y < goal) held |= 4;
                if (seed && near < 40 && abs(goal - y) > 3 && sp > 0x380) held = held & 5 | 2;
                if (rnd() % 100 < 4) held = rnd() & 15;                      /* a human hand */
                if (seed == 1 && starts == 2) held = 0x02;                   /* once: stand still until the fuel is gone */
            }
            if (n >= want) held = 0x40;
            if (shots && n % 2 == 0) picture(shots, n);
        }
        int c = step(); t += c; part[cur] += c;
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed"); CHECK(cpu.sp == 0x04A0, "stack %04X", cpu.sp); CHECK(engine * 20.0 / racing > 4, "no engine sound"); CHECK(presses > 20 && steered > 3 * presses / 2, "steered %d, %d presses", steered, presses);
    printf("%s seed %d: %d pictures of %.1f ms on average, %.1f at most, one every %.1f ms, %d late; %.0f bytes to the LCD, %d at most\n   %d games, best %d, %d crashes (%d edge, %d truck), %d bumps, %d slips, %d of %d hearts; cars %d trucks %d weavers %d; stages done:",
           fails ? "FAILED" : "PASSED", seed, n, sum / 614.4 / n, longest / 614.4, (t - seedt) / 614.4 / n, late, (double)sent / n, most, starts, w(a_best), crashes, wall, truck, bumps, slips, taken, hearts, count[1], count[2], count[3]);
    for (int i = 1; i <= 99; i++) if (tries[i]) printf(" %d:%d/%d", i, stages[i], tries[i]);
    printf("; least fuel left %d%%\n  ", lowfuel * 100 / 65536);
    for (int i = 0; i < 9; i++) printf(" %s %.1f", names[i], part[i] / 614.4 / n); puts(" ms"); return fails != 0;
}

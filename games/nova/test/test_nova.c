/* Plays NOVA. Every picture must reach the LCD as it was made; the world, the
 * places of all things, hits, extras, points and stages are checked, and the time
 * a picture takes is measured.
 *   test_nova <nova.bin> <nova.lst> <pictures> <seed> [picture directory]
 * Seed 0 does not steer; 2, 6 and higher want the barrier only. From seed 3 on the pilot never runs out of ships, to see
 * the later stages. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "hd6301.h"
#include "../../lib/lcdgame.h"
const char *BOSSPIC[] = {   /* as in tables.py */
    "..........############..",
    "......######........####",
    "...####....#######.....#",
    ".###....###.....####...#",
    "##....###..........##..#",
    ".######..#########..####",
    "....##..##.......##..##.",
    ".....#..#..###....#..##.",
    "........#.#####...######",
    "........#.#####...######",
    "........#.#####...######",
    ".....#..#..###....#..##.",
    "....##..##.......##..##.",
    ".######..#########..####",
    "##....###..........##..#",
    ".###....###.....####...#",
    "...####....#######.....#",
    "......######........####",
    "..........############..",
};
static int a_way, a_roof;
static int roofat(int x) { return mem.ram[a_roof + ((mem.ram[a_way] + x) & 127)]; }
static int floorat(int x) { return mem.ram[a_roof + 128 + ((mem.ram[a_way] + x) & 127)]; }
int main(int argc, char **argv) {
    lst = argv[2]; int want = atoi(argv[3]), seed = atoi(argv[4]); const char *shots = argc > 5 ? argv[5] : 0; if (getenv("BUSY")) busyfor = atoi(getenv("BUSY"));
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x4000, f); fclose(f); int buf = 0xA40 + len, ring = buf + 800 + 256, memend = ring + 1024 + 4 * 226 + 88 + 96 + 578; a_roof = buf + 800; memset(mem.ram + memend, 0xA5, 64); rng = seed + 7;
    a_way = S("way"); int a_loop = S("loop"), a_wait = S("wait"), a_state = S("state"), a_stage = S("stage"), a_score = S("score"), a_best = S("best"), a_lives = S("lives"), a_sx = S("sx"), a_sy = S("sy"), a_inv = S("inv"), a_sel = S("sel"), a_ex = S("speedup"),
        a_foes = S("foes"), a_shots = S("shots"), a_bul = S("bullets"), a_bx = S("bossx"), a_by = S("bossy"), a_bhp = S("bosshp"), a_msg = S("msg"), a_mode = S("mode");
    const char *names[] = { "loop", "newcols", "events", "movefoes", "boss", "background", "figs", "show", "panel" }; int marks[9]; for (int i = 0; i < 9; i++) marks[i] = S(names[i]);
    unsigned long long part[10] = {0}, t0 = 0, sum = 0, longest = 0, s0 = 0, last = 0, start = seed * 977; int cur = 0, n = 0, seen = 1, late = 0, most = 0, inrow = 0, rowmax = 0, bosspics = 0, bosslate = 0;
    int st0 = 0, pv = 0, ps = 0, pn = 0, psel = 0, pbar = 0, games = 0, deaths = 0, byworld = 0, byfoe = 0, bybull = 0, saved = 0, caps = 0, took = 0, bosses = 0, gone = 0, top = 0, kills = 0, count[10] = {0}, kind[8] = {0}, done[100] = {0}, tries[100] = {0}, px = 0, py = 0, pex[5] = {0}, modes = 0, bhp = 0;
    cpu.sp = 0x04A0; cpu.pc = 0xA40; mem.ram[cpu.sp--] = 0; mem.ram[cpu.sp--] = 0x20; mem.ram[0x26] = mem.ram[0x4F] = 0x98; memset(lcd, 0x55, sizeof lcd); t = start;
    while (cpu.pc != 0x2000 || cpu.sp < 0x04A0) {
        int pc = cpu.pc; if (t > 1ull << 42) { puts("stuck"); return 2; }
        if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x7001; mem.ram[0x7001] = 0x39; } else if (pc == 0xFF16) { cpu.pc = 0x7001; mem.ram[0x7001] = 0x39; }
        for (int i = 0; i < 9; i++) if (pc == marks[i]) cur = i;
        if (pc == a_loop) { if (last && t - last > 120 * 256 + 2500) { late++; if (mem.ram[a_bx] != 255) bosslate++; if (++inrow > rowmax) rowmax = inrow; } else inrow = 0; last = t0 = t; s0 = sent; seen = 0; }
        if (pc == a_wait && !seen) {
            seen = 1; cur = 9; n++; sum += t - t0; if (t - t0 > longest) longest = t - t0; if (sent - s0 > most) most = sent - s0;
            int st = mem.ram[a_state], sg = mem.ram[a_stage], x = mem.ram[a_sx], y = mem.ram[a_sy], v = mem.ram[a_lives], sc = w(a_score), inv = mem.ram[a_inv], sel = mem.ram[a_sel], bar = mem.ram[a_ex + 4], bx = mem.ram[a_bx], by = mem.ram[a_by], hp = mem.ram[a_bhp];
            for (int p = 0; p < 4; p++) for (int c = 0; c < 90; c++) CHECK(byteat(p, c) == mem.ram[buf + 200 * p + 2 + c], "picture %d: row %d column %d is not as made", n, p, c);
            for (int c = 0; c < 90; c++) { int r = roofat(c), g = floorat(c); CHECK(r <= 8 && g >= 17 && g <= 32 && g - r >= 13, "world %d-%d", r, g); unsigned b = 0; for (int p = 0; p < 4; p++) b |= (unsigned)mem.ram[ring + 256 * p + ((mem.ram[a_way] & 127) + c)] << 8 * p;
                for (int k = 0; k < 32; k++) if (k < r || k >= g) CHECK(b >> k & 1, "picture %d: hole in the world at %d, %d", n, c, k); int stars = 0; for (int k = r; k < g; k++) stars += b >> k & 1; CHECK(stars <= 1, "%d stars", stars); }
            CHECK(st < 6 && x <= 50 && y <= 27 && v <= 5 && sel <= 5 && (bx == 255 || (bx <= 90 && bx >= 63 && by <= 13)), "state %d ship %d,%d lives %d extra %d boss %d,%d", st, x, y, v, sel, bx, by);
            if (bx != 255 && st != 3) { extern const char *BOSSPIC[]; int seen2 = 0; for (int i = 0; i < 24 && bx + i < 90; i++) for (int k = 0; k < 19; k++) if (BOSSPIC[k][i] == '#') { CHECK(mem.ram[buf + 200 * ((by + k) / 8) + 2 + bx + i] >> ((by + k) & 7) & 1 || mem.ram[a_msg], "picture %d: a hole in the boss at %d,%d", n, i, k); seen2++; } CHECK(bx > 85 || seen2 > 20, "no boss"); }
            CHECK(mem.ram[a_ex] <= 3 && mem.ram[a_ex + 1] <= 1 && mem.ram[a_ex + 2] <= 1 && mem.ram[a_ex + 3] <= 2 && bar <= 3, "extras");
            if (n == 1) CHECK(!w(a_best) && st == 0, "start"); if (sc > top) top = sc; CHECK(w(a_best) <= top, "best");
            modes |= 1 << mem.ram[a_mode]; if (bx != 255) bosspics++;
            /* what hits the ship? As drawn, or nearly: 1 dot round it. */
            int wall = 0, foe = 0, bull = 0, nf = 0; for (int c = x + 2; c <= x + 8; c += 6) if (roofat(c) > y + 1 || floorat(c) < y + 4) wall = 1;
            int fk[8], fx[8], fy[8], qx[6], qy[6];
            for (int i = 0; i < 8; i++) { int a = a_foes + 9 * i; fk[i] = mem.ram[a + 4]; fx[i] = mem.ram[a] - 32; fy[i] = mem.ram[a + 2]; CHECK(fk[i] <= 9, "kind %d", fk[i]); if (!fk[i]) { kind[i] = 0; continue; } nf++;
                CHECK(fy[i] <= 27, "foe %d at row %d", fk[i], fy[i]); if (!kind[i]) { count[fk[i]]++; CHECK(fx[i] >= 84 && fx[i] <= 90, "foe %d comes in at %d", fk[i], fx[i]); }
                else if (fk[i] != kind[i]) { CHECK(fk[i] == 9 || (fk[i] == 8 && (kind[i] == 1 || kind[i] == 7)), "%d became %d", kind[i], fk[i]); kills++; }
                if (fx[i] + 7 >= x && fx[i] <= x + 11 && fy[i] + 5 >= y && fy[i] <= y + 5) foe = 1; kind[i] = fk[i]; }
            for (int i = 0; i < 6; i++) { int a = a_bul + 8 * i; qx[i] = mem.ram[a] ? mem.ram[a] - 32 : -99; qy[i] = mem.ram[a + 2]; if (qx[i] >= -1 && qx[i] <= 90) CHECK(qy[i] < 31, "bullet at row %d", qy[i]); }
            int hit = (st == 2 && st0 == 1) || (st == 1 && st0 == 1 && bar < pbar);
            if (hit) { bull = !wall && !foe; if (st == 2) { deaths++; CHECK(v == pv - 1, "ships %d after %d", v, pv); } else saved++; if (wall) byworld++; else if (foe) byfoe++; else bybull++; CHECK(pn == 0 || pn == 1, "hit while it could not be"); }
            if (st == 1 && st0 == 1 && !inv && !pn) CHECK(!wall, "picture %d: in the ground at %d,%d and nothing happens", n, x, y);
            if (st == 1 && st0 == 1) { CHECK(abs(x - px) <= 2 && abs(y - py) <= 2, "ship jumps"); if (sel != psel && sel) { caps++; CHECK(sel == psel + 1 || (sel == 1 && psel == 5), "extra %d after %d", sel, psel); }
                if (!sel && psel) { took++; CHECK(mem.ram[a_ex + psel - 1] > pex[psel - 1], "nothing for extra %d", psel); } CHECK(sc >= ps && sc - ps <= 1200, "points %d", sc - ps); if (hp < bhp && bx != 255) CHECK(bx == 63, "boss hit too early"); }
            if (st != st0) {
                if (st == 5) { if (st0 == 3) CHECK(sg > 1, "stage"); else { games++; CHECK(sg == 1 && sc == 0 && v == 3, "not from the start"); } tries[sg]++; }
                if (st == 1) CHECK(st0 == 5 || (st0 == 2 && inv > 50 && !mem.ram[a_ex + 1]), "play after %d", st0);
                if (st == 3) { done[sg]++; if (bx == 255) gone++; else { bosses++; CHECK(sc - ps >= 1000, "boss gives %d", sc - ps); } } if (st == 4) CHECK(!v && w(a_best) >= sc, "over"); st0 = st; }
            if (seed >= 3 && st == 1 && v < 3) mem.ram[a_lives] = v = 3;
            pv = v; ps = sc; pn = inv; psel = sel; pbar = bar; px = x; py = y; bhp = hp; for (int i = 0; i < 5; i++) pex[i] = mem.ram[a_ex + i];
            /* the pilot: the best of nine directions, looking ahead */
            held = 0; if (st == 0 || st == 4) held = n % 8 < 3 ? 0x10 : 0;
            if (st == 1) { held = 0x10; if (seed) { double best = 1e18; int k0 = 0; double sp = (double[]){ .875, 1.25, 1.625, 2 }[mem.ram[a_ex]];
                static const int ks[9] = { 0, 1, 4, 2, 8, 3, 9, 6, 12 };
                for (int k = 0; k < 9; k++) { double c = k ? 0.3 : 0, X = x + mem.ram[a_sx + 1] / 256., Y = y + mem.ram[a_sy + 1] / 256.;
                    for (int j = 1; j <= 26; j++) { if (j <= 9) { if (ks[k] & 1) Y -= sp; if (ks[k] & 4) Y += sp; if (ks[k] & 2) X -= sp; if (ks[k] & 8) X += sp; if (Y < 0) Y = 0; if (Y > 27) Y = 27; if (X < 0) X = 0; if (X > 50) X = 50; } double u = 40. / (j + 3);
                        for (int q = 1; q <= 9; q += 4) if (roofat(X + q + j) >= Y || floorat(X + q + j) <= Y + 5) c += 30 * u;
                        for (int i = 0; i < 8; i++) if (fk[i] && fk[i] < 8) { double s = (double[]){ 0, 1.6, 1.25, 1, 1, 1.5, 3.5, .9 }[fk[i]], dy = fy[i] - Y; if (fk[i] == 2) dy *= .7; if (fabs(fx[i] - s * j - X - 1) < 11 && fabs(dy) < 7) c += 25 * u; }
                        for (int i = 0; i < 6; i++) if (qx[i] > -50) { double vx = (int16_t)w(a_bul + 8 * i + 4) / 256., vy = (int16_t)w(a_bul + 8 * i + 6) / 256.; if (fabs(qx[i] + vx * j - X - 5) < 6 && fabs(qy[i] + vy * j - Y - 2) < 4) c += 25 * u; } }
                    double aim = 0; for (int i = 0; i < 8; i++) { if (fk[i] == 8) aim += 3 * (fabs(fy[i] - Y) + .5 * fabs(fx[i] - 9 - X)); else if (fk[i] && fk[i] < 8 && fx[i] > X + 8) aim += .25 * fabs(fy[i] + 1 - Y); } if (bx != 255) aim += 1.2 * fabs(by + 6 - Y);
                    c += aim + .1 * fabs(X - 14); if (c < best) { best = c; k0 = ks[k]; } }
                held |= k0; if (rnd() % 100 < 3) held = rnd() & 31; }
                int *e = pex; if (n % 6 < 2 && sel && (seed == 2 || seed >= 6) ? sel == 5 && !e[4] : n % 6 < 2 && sel && ((sel == 1 && !e[0]) || (sel == 2 && !e[1]) || (sel == 3 && !e[2] && (seed & 1)) || (sel == 4 && e[3] < 2) || (sel == 5 && !e[4]))) held |= 0x80; }
            if (n >= want) held = 0x40;
            if (shots && n % 2 == 0) picture(shots, n);
        }
        int c = step(); t += c; part[cur] += c;
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed"); CHECK(cpu.sp == 0x04A0, "stack %04X", cpu.sp);
    printf("%s seed %d: %d pictures of %.1f ms on average, %.1f at most, one every %.1f ms, %d late (%d of %d with the boss), %d in a row; %.0f bytes to the LCD, %d at most\n   %d games, best %d, %d ships lost, %d saved by the barrier (%d world, %d foes, %d bullets); %d kills, %d capsules, %d extras; %d bosses, %d left; worlds %X; stages done:",
           fails ? "FAILED" : "PASSED", seed, n, sum / 614.4 / n, longest / 614.4, (t - start) / 614.4 / n, late, bosslate, bosspics, rowmax, (double)sent / n, most, games, top, deaths, saved, byworld, byfoe, bybull, kills, caps, took, bosses, gone, modes);
    for (int i = 1; i < 100; i++) if (tries[i]) printf(" %d:%d/%d", i, done[i], tries[i]);
    printf("\n   "); for (int i = 1; i < 10; i++) printf("%d ", count[i]); printf("of each kind;"); for (int i = 0; i < 9; i++) printf(" %s %.1f", names[i], part[i] / 614.4 / n); puts(" ms"); return fails != 0;
}

/* Plays KMARE. Every picture must reach the LCD as it was made; the world, the
 * places of all things, hits, orbs, blocks, points and stages are checked, and the
 * time a picture takes is measured.
 *   test_kmare <kmare.bin> <kmare.lst> <pictures> <seed> [picture directory]
 * Seed 0 does not walk. From seed 3 on the pilot never runs out of knights, to see
 * the later stages. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <math.h>
#include "hd6301.h"
#include "../../lib/lcdgame.h"
enum { BAT = 1, GHOST, SOLDIER, STATUE, SLIME, RIDER, ORB, BANG };
static int a_way, a_roof, a_blk;
static int roofat(int x) { return mem.ram[a_roof + ((mem.ram[a_way] + x) & 127)]; }
static int floorat(int x) { return mem.ram[a_roof + 128 + ((mem.ram[a_way] + x) & 127)]; }
/* the rule, apart from the program: 6 x 6 dots of the knight on free ground; ahead: columns further on */
static int stuck(int x, int y, int ahead) {
    for (int c = x + 1; c <= x + 6; c++) if (roofat(c + ahead) > y + 1 || floorat(c + ahead) < y + 7) return 1;
    for (int i = 0; i < 6; i++) { int a = a_blk + 4 * i; if (mem.ram[a] && mem.ram[a + 2] && abs(mem.ram[a] - 32 - ahead - x) < 7 && abs(mem.ram[a + 1] - y) < 7) return 1; }
    return 0;
}
int main(int argc, char **argv) {
    lst = argv[2]; int want = atoi(argv[3]), seed = atoi(argv[4]); const char *shots = argc > 5 ? argv[5] : 0; if (getenv("BUSY")) busyfor = atoi(getenv("BUSY"));
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x4000, f); fclose(f); int buf = 0xA40 + len, ring = buf + 800 + 256, memend = ring + 1024 + 4 * 226 + 88 + 96 + 578; a_roof = buf + 800; memset(mem.ram + memend, 0xA5, 64); rng = seed + 7; a_way = S("way"); a_blk = S("blocks");
    int a_loop = S("loop"), a_wait = S("wait"), a_state = S("state"), a_stage = S("stage"), a_score = S("score"), a_best = S("best"), a_lives = S("lives"), a_sx = S("sx"), a_sy = S("sy"), a_inv = S("inv"), a_wep = S("weapon"), a_frz = S("frozen"), a_scr = S("scrolled"),
        a_foes = S("foes"), a_shots = S("shots"), a_bul = S("bullets"), a_bx = S("bossx"), a_by = S("bossy"), a_bhp = S("bosshp"), a_msg = S("msg"), a_mode = S("mode"), a_next = S("nextup");
    const char *names[] = { "loop", "newcols", "events", "walk", "movefoes", "beast", "background", "figs", "show", "panel" }; int marks[10]; for (int i = 0; i < 10; i++) marks[i] = S(names[i]);
    unsigned long long part[11] = {0}, t0 = 0, sum = 0, longest = 0, s0 = 0, last = 0, start = seed * 977; int cur = 0, n = 0, seen = 1, late = 0, most = 0, inrow = 0, rowmax = 0, bosspics = 0, bosslate = 0;
    int st0 = 0, pv = 0, ps = 0, pn = 0, pwep = 0, psh = 0, pboots = 0, pfrz = 0, pway = 0, games = 0, deaths = 0, bywall = 0, byfoe = 0, bybull = 0, saved = 0, bosses = 0, gone = 0, top = 0, kills = 0, count[9] = {0}, kind[8] = {0}, done[100] = {0}, tries[100] = {0}, px = 0, py = 0, modes = 0, bhp = 0,
        nblock = 0, opened = 0, took[4] = {0}, orbs[3] = {0}, turned = 0, qs[6] = {0}, qb[6] = {0}, carried = 0, rivers = 0, crossed = 0, pfx[8] = {0}, pfy[8] = {0}, php[8] = {0};
    cpu.sp = 0x04A0; cpu.pc = 0xA40; mem.ram[cpu.sp--] = 0; mem.ram[cpu.sp--] = 0x20; mem.ram[0x26] = mem.ram[0x4F] = 0x98; memset(lcd, 0x55, sizeof lcd); t = start;
    while (cpu.pc != 0x2000 || cpu.sp < 0x04A0) {
        int pc = cpu.pc; if (t > 1ull << 42) { puts("stuck"); return 2; }
        if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x7F01; mem.ram[0x7F01] = 0x39; } else if (pc == 0xFF16) { cpu.pc = 0x7F01; mem.ram[0x7F01] = 0x39; }
        for (int i = 0; i < 10; i++) if (pc == marks[i]) cur = i;
        if (pc == a_loop) { if (last && t - last > 120 * 256 + 2500) { late++; if (mem.ram[a_bx] != 255) bosslate++; if (++inrow > rowmax) rowmax = inrow; } else inrow = 0; last = t0 = t; s0 = sent; seen = 0; }
        if (pc == a_wait && !seen) {
            seen = 1; cur = 10; n++; sum += t - t0; if (t - t0 > longest) longest = t - t0; if (sent - s0 > most) most = sent - s0;
            int st = mem.ram[a_state], sg = mem.ram[a_stage], x = mem.ram[a_sx], y = mem.ram[a_sy], v = mem.ram[a_lives], sc = w(a_score), inv = mem.ram[a_inv], wep = mem.ram[a_wep], sh = mem.ram[a_wep + 1], boots = mem.ram[a_wep + 2], frz = mem.ram[a_frz], bx = mem.ram[a_bx], by = mem.ram[a_by], hp = mem.ram[a_bhp], way = mem.ram[a_way], scr = mem.ram[a_scr];
            for (int p = 0; p < 4; p++) for (int c = 0; c < 90; c++) CHECK(byteat(p, c) == mem.ram[buf + 200 * p + 2 + c], "picture %d: row %d column %d is not as made", n, p, c);
            for (int c = 0; c < 112; c++) { int r = roofat(c), g = floorat(c); CHECK(r <= 21 && g >= 11 && g <= 32 && g - r >= 11, "world %d-%d", r, g); unsigned b = 0; for (int p = 0; p < 4; p++) b |= (unsigned)mem.ram[ring + 256 * p + ((way & 127) + c)] << 8 * p;
                if (r) CHECK(b >> (r - 1) & 1, "no edge above at %d", c); if (g < 32) CHECK(b >> g & 1, "no edge below at %d", c); }
            { int in = 0, dotsin = 0; for (int c = 0; c < 112; c++) { int r = roofat(c), g = floorat(c), fr = 0; unsigned b = 0; for (int p = 0; p < 4; p++) b |= (unsigned)mem.ram[ring + 256 * p + ((way & 127) + c)] << 8 * p; for (int k = r; k < g; k++) fr += b >> k & 1; CHECK(fr <= 1 || (fr == g - r && g - r == 11), "%d dots on the ground", fr); if (g - r > 11) for (int k = g + 1; k < 32; k++) in++, dotsin += b >> k & 1; } CHECK(in < 150 || dotsin * 12 > in, "picture %d: nothing below, %d of %d", n, dotsin, in); }
            if (n > 1) CHECK(((way - pway) & 255) == scr && scr <= 1, "picture %d: world jumps", n); if (roofat(0) + 32 - floorat(0) == 21 && roofat(1) + 32 - floorat(1) != 21) { rivers++; if (st == 1) crossed++; }
            CHECK(st < 6 && x <= 50 && y <= 24 && v <= 5 && wep <= 3 && sh <= 5 && boots <= 1 && (bx == 255 || (bx <= 90 && bx >= 63 && by <= 13)), "state %d knight %d,%d lives %d weapon %d shield %d beast %d,%d", st, x, y, v, wep, sh, bx, by);
            if (n == 1) CHECK(!w(a_best) && st == 0, "start"); if (sc > top) top = sc; CHECK(w(a_best) <= top, "best"); modes |= 1 << mem.ram[a_mode]; if (bx != 255) bosspics++;
            int foe = 0, bull = 0, fk[8], fx[8], fy[8], qx[6], qy[6];
            for (int i = 0; i < 8; i++) { int a = a_foes + 8 * i; fk[i] = mem.ram[a + 4]; fx[i] = mem.ram[a] - 32; fy[i] = mem.ram[a + 2]; CHECK(fk[i] <= 8, "kind %d", fk[i]); if (!fk[i]) { kind[i] = 0; continue; }
                CHECK(fy[i] <= 25, "foe %d at row %d", fk[i], fy[i]); if (!kind[i]) { count[fk[i]]++; CHECK((fx[i] >= 84 && fx[i] <= 90) || (fk[i] == BAT && bx == 63), "foe %d comes in at %d", fk[i], fx[i]); }
                else if (fk[i] != kind[i]) { CHECK(fk[i] == BANG && kind[i] < ORB, "%d became %d", kind[i], fk[i]); kills++; }
                else { CHECK(fx[i] <= pfx[i] && fx[i] >= pfx[i] - 4 && abs(fy[i] - pfy[i]) <= 5, "picture %d: foe %d jumps", n, fk[i]); if (frz && fk[i] < ORB) CHECK(fx[i] == pfx[i] - scr && fy[i] == pfy[i], "a frozen %d moves", fk[i]); if (fk[i] == STATUE) CHECK(fx[i] == pfx[i] - scr, "a statue walks");
                    if (fk[i] == ORB && mem.ram[a + 5] != php[i]) { turned++; CHECK(mem.ram[a + 5] == (php[i] + 1) % 3, "orb %d after %d", mem.ram[a + 5], php[i]); } }
                if ((fk[i] < ORB || (fk[i] == BANG && kind[i] != BANG)) && abs(fx[i] - x) <= 7 && abs(fy[i] - y) <= 7) foe = 1; kind[i] = fk[i]; pfx[i] = fx[i]; pfy[i] = fy[i]; php[i] = mem.ram[a + 5]; }
            for (int i = 0; i < 6; i++) { int a = a_bul + 8 * i; qx[i] = mem.ram[a] ? mem.ram[a] - 32 : -99; qy[i] = mem.ram[a + 2]; if (qx[i] >= -1) { CHECK(qx[i] <= 90 && qy[i] < 31, "bullet at %d, %d", qx[i], qy[i]); } }
            int grab = 0; for (int i = 0; i < 6; i++) { int a = a_blk + 4 * i, b = mem.ram[a], s = mem.ram[a + 2], k = mem.ram[a + 3]; if (b) { CHECK(b >= 24 && b <= 122 && k < 4 && s <= 8 && !(mem.ram[a + 1] & 7), "block"); if (!qb[i]) { nblock++; CHECK(b == 122 && s >= 4, "new block at %d, %d hits", b, s);
                        for (int c = 91; c < 97; c++) CHECK(roofat(c) <= mem.ram[a + 1] && floorat(c) >= mem.ram[a + 1] + 8, "block in the wall"); } else { CHECK(b == qb[i] - scr, "block moves %d", qb[i] - b); if (qs[i] && !s) opened++; CHECK(s <= qs[i], "block closes"); } }
                else if (qb[i] && !qs[i] && qb[i] > 25 && st == 1) { took[k]++; grab |= 1 << k; CHECK(abs(qb[i] - 32 - x) <= 9 && abs(mem.ram[a + 1] - y) <= 8, "took from afar"); } qb[i] = b; qs[i] = s; }
            if (st == 1 && st0 == 1) {
                CHECK(!stuck(x, y, 0), "picture %d: knight in the wall at %d,%d", n, x, y); CHECK(abs(x - px) <= 3 && abs(y - py) <= 2, "knight jumps"); if (x < px && !(held & 2)) carried++;
                if (!(held & 2) && x < px) CHECK(stuck(x + 1, y, 0) || stuck(x + 1, py, 0), "picture %d: carried by nothing", n);
                int up = sc - ps; CHECK(up >= 0 && up <= 1500, "points %d", up);
                if (wep > pwep) { orbs[0]++; CHECK(wep == pwep + 1, "weapon"); } if (boots > pboots) orbs[2]++; if (sh > psh) orbs[1]++; else if (sh < psh) saved++;
                if (grab & 4) CHECK(frz > 100, "the clock does nothing"); if (grab & 8) for (int i = 0; i < 8; i++) CHECK(!fk[i] || fk[i] >= ORB || fx[i] > 86, "the star leaves %d", fk[i]); if (grab & 2) CHECK(v == pv + 1 || pv == 5, "crown"); if (v > pv) CHECK(grab & 2 || w(a_next) > 5000, "a knight too many");
            }
            if (st == 2 && st0 == 1) { deaths++; CHECK(v == pv - 1, "knights %d after %d", v, pv); if (foe) byfoe++; else { for (int i = 0; i < 6; i++) if (qx[i] > -50) bull = 1; if (px <= 1 && (scr || !bull)) bywall++; else bybull++; } CHECK(pn == 0 || pn == 1 || px <= 1, "hit while he could not be"); }
            if (st != st0) {
                if (st == 5) { if (st0 == 3) CHECK(sg > 1, "stage"); else { games++; CHECK(sg == 1 && sc == 0 && v == 3 && !wep, "not from the start"); } tries[sg]++; }
                if (st == 1) CHECK(st0 == 5 || (st0 == 2 && inv > 50 && !sh && !boots && !stuck(x, y, 0)), "play after %d", st0);
                if (st == 3) { done[sg]++; if (bx == 255) gone++; else { bosses++; CHECK(sc - ps >= 1000, "beast gives %d", sc - ps); } } if (st == 4) CHECK(!v && w(a_best) >= sc, "over"); st0 = st; }
            if (seed >= 3 && st == 1 && v < 3) mem.ram[a_lives] = v = 3;
            pv = v; ps = sc; pn = inv; pwep = wep; psh = sh; pboots = boots; pfrz = frz; px = x; py = y; bhp = hp; pway = way;
            /* the pilot: the best of nine directions, looking ahead */
            held = 0; if (st == 0 || st == 4) held = n % 8 < 3 ? 0x10 : 0;
            if (st == 1) { held = 0x10; if (seed) { double best = 1e18; int k0 = 0; double sp = boots ? 1.125 : .75; static const int ks[9] = { 0, 1, 4, 2, 8, 3, 9, 6, 12 };
                for (int k = 0; k < 9; k++) { double c = k ? 0.3 : 0, X = x + mem.ram[a_sx + 1] / 256., Y = y + mem.ram[a_sy + 1] / 256.; int moving = bx == 255;
                    for (int j = 1; j <= 26; j++) { int ah = moving ? (j + scr) / 2 : 0; double u = 40. / (j + 3);
                        if (stuck(X, Y, ah)) { X -= 1; c += 3; if (X < 0) c += 3000; }
                        if (j <= 9) { double Y1 = Y, X1 = X; if (ks[k] & 1) Y1 -= sp; if (ks[k] & 4) Y1 += sp; if (ks[k] & 2) X1 -= sp; if (ks[k] & 8) X1 += sp; if (Y1 < 0) Y1 = 0; if (Y1 > 24) Y1 = 24; if (X1 < 0) X1 = 0; if (X1 > 50) X1 = 50; if (!stuck(X, Y1, ah)) Y = Y1; else c += 2; if (!stuck(X1, Y, ah)) X = X1; }
                        for (int i = 0; i < 8; i++) if (fk[i] && fk[i] < ORB) { double s = frz ? .5 : (double[]){ 0, 1.6, .9, .85, .5, 1, 2.7 }[fk[i]], dy = fy[i] - Y; if (fk[i] == BAT) dy *= .7; if (fabs(fx[i] - s * j - X) < 8 && fabs(dy) < 7.5) c += 25 * u; }
                        for (int i = 0; i < 6; i++) if (qx[i] > -50) { double vx = (int16_t)w(a_bul + 8 * i + 4) / 256., vy = (int16_t)w(a_bul + 8 * i + 6) / 256.; if (fabs(qx[i] + vx * j - X - 3) < 6 && fabs(qy[i] + vy * j - Y - 3) < 5.5) c += (sh ? 5 : 25) * u; } }
                    double aim = 0; for (int i = 0; i < 8; i++) { if (fk[i] == ORB) aim += (fx[i] > X + 6 ? .8 : 2) * (fabs(fy[i] - Y) + .4 * fabs(fx[i] - X)); else if (fk[i] && fk[i] < ORB && fx[i] > X + 8) aim += .25 * fabs(fy[i] - Y); }
                    for (int i = 0; i < 6; i++) if (qb[i] && qb[i] - 32 > X - 3) aim += (qs[i] ? .15 : 1) * (fabs(mem.ram[a_blk + 4 * i + 1] - Y) + (qs[i] ? 0 : .5 * fabs(qb[i] - 32 - X)));
                    if (bx != 255) aim += 1.2 * fabs(by + 6 - Y); else for (int q = 8; q < 50 && X + q < 110; q += 3) { double r = roofat(X + q) - Y, g = Y + 8 - floorat(X + q); if (r > 0) aim += r * .5; if (g > 0) aim += g * .5; }
                    c += aim + .12 * fabs(X - 14); if (c < best) { best = c; k0 = ks[k]; } }
                held |= k0; if (rnd() % 100 < 3) held = rnd() & 31;
                for (int i = 0; i < 8; i++) if (fk[i] == ORB && mem.ram[a_foes + 8 * i + 5] == (seed + sg) % 3 && abs(fy[i] - y) < 9) held &= ~0x10; } }
            if (n >= want) held = 0x40;
            if (shots && n % 2 == 0) picture(shots, n);
        }
        int c = step(); t += c; part[cur] += c;
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed"); CHECK(cpu.sp == 0x04A0, "stack %04X", cpu.sp);
    printf("%s seed %d: %d pictures of %.1f ms on average, %.1f at most, one every %.1f ms, %d late (%d of %d with the beast), %d in a row; %.0f bytes to the LCD, %d at most\n   %d games, best %d, %d knights lost (%d walls, %d foes, %d bullets), %d saved by the shield; %d kills; %d blocks, %d opened, taken %d coins %d crowns %d clocks %d stars; orbs %d weapon %d shield %d boots, %d turned; carried %d; %d rivers, %d while playing; %d beasts, %d left; worlds %X; stages done:",
           fails ? "FAILED" : "PASSED", seed, n, sum / 614.4 / n, longest / 614.4, (t - start) / 614.4 / n, late, bosslate, bosspics, rowmax, (double)sent / n, most, games, top, deaths, bywall, byfoe, bybull, saved, kills, nblock, opened, took[0], took[1], took[2], took[3], orbs[0], orbs[1], orbs[2], turned, carried, rivers, crossed, bosses, gone, modes);
    for (int i = 1; i < 100; i++) if (tries[i]) printf(" %d:%d/%d", i, done[i], tries[i]);
    printf("\n   "); for (int i = 1; i < 9; i++) printf("%d ", count[i]); printf("of each kind;"); for (int i = 0; i < 10; i++) printf(" %s %.1f", names[i], part[i] / 614.4 / n); puts(" ms"); return fails != 0;
}

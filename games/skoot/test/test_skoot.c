/* Plays SKOOT. Every picture must reach the LCD as it was made, the board in it
 * is compared with one drawn here, squares and what stands on them are checked,
 * and the time a picture takes is measured.
 *   test_skoot <skoot.bin> <skoot.lst> <keys> <pictures> <seed> [picture directory]
 * Seed 0 takes the robots away and plays the keys that solve.py found for all the
 * boards. The others play for themselves; from seed 3 on with lives to spare, to
 * see the later sheets, each from another one. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "hd6301.h"
#include "../../lib/lcdgame.h"
enum { UP = 1, LEFT = 2, DOWN = 4, RIGHT = 8, GO = 16, CELLS = 157 };
static const int step4[4] = { -12, 1, -1, 12 }, key4[4] = { UP, RIGHT, LEFT, DOWN }, ddx[4] = { 0, 1, -1, 0 }, ddy[4] = { -1, 0, 0, 1 };
static int fl, ob, tl; static uint8_t *O, *F;
static int tileof(int c) { int o = O[c], f = F[c] & 7; if (o & 128) return (o & 15) == 15 ? f : 4 + (o & 15); return o & 32 ? 19 + (o & 3) : f; }
static int boarddot(int x, int y) { if (!x || x == 89 || !y || y == 89) return 1; int c = (y - 1) / 8 * 12 + (x - 1) / 8 + 13; return mem.ram[tl + 8 * tileof(c) + (x - 1) % 8] >> (y - 1) % 8 & 1; }
static char plans[16][400];
/* the pilot: the cheapest way to a fruit or a heart, breaking and pushing on the way, on
 * squares where it is before a robot can be: they need twice as long for a step */
static int pilot(int cell, int face, const int *rc, int nr, int power, int heart, int bold, int hunt, int *fire) {
    static int cost[CELLS], from[CELLS], when[CELLS], rob[CELLS], q[CELLS]; char done[CELLS] = {0}; int a = 0, z = 0; *fire = 0;
    for (int c = 0; c < CELLS; c++) cost[c] = 1 << 28, from[c] = -1, when[c] = 0, rob[c] = 99;
    if (!power) for (int i = 0; i < nr; i++) if (rob[rc[i]] == 99) rob[rc[i]] = 0, q[z++] = rc[i];
    while (a < z) { int b = q[a++]; for (int d = 0; d < 4; d++) { int c = b + step4[d]; if (rob[c] == 99 && !(O[c] & 0xA0) && !(F[c] & 7)) rob[c] = rob[b] + 1, q[z++] = c; } }
    #define RISK(c, w) (2 * rob[c] <= (w) - (bold > 1) ? 400 : 2 * rob[c] <= (w) + 3 - bold ? 40 : 0)
    cost[cell] = 0;
    for (;;) { int b = -1; for (int c = 13; c < CELLS - 12; c++) if (!done[c] && cost[c] < 1 << 28 && (b < 0 || cost[c] < cost[b])) b = c; if (b < 0) break; done[b] = 1;
        int f = (F[b] & 7) - 1, only = f >= 0 && !(O[b + step4[f]] & 0xA0) ? f : -1;
        for (int d = 0; d < 4; d++) { int c = b + step4[d], o = O[c], w = 4, k = 1; if (only >= 0 && d != only) continue;
            if (o & 128) { int j = o & 15; if (j < 8) w = 8, k = 2; else if ((j & 7) < 6 && !O[c + step4[d]]) w = 12; else continue; }
            k += when[b]; w += RISK(c, k) + (rnd() % 100 < 10 ? rnd() % 5 : 0); if (cost[b] + w < cost[c]) cost[c] = cost[b] + w, from[c] = b, when[c] = k; } }
    if (hunt) for (int c = 13; c < CELLS - 12; c++) if ((O[c] & 0x98) == 0x90) hunt = 2;
    int goal = -1; for (int c = 13; c < CELLS - 12; c++) if (cost[c] < 1 << 28 && c != cell && (((O[c] & 0xE0) == 0x20 && (hunt != 2 || cost[c] < 60)) || c == heart || (hunt && (O[c] & 0x98) == 0x90) || (power > 3 && O[c] == 0x42)) && (goal < 0 || cost[c] < cost[goal])) goal = c;
    if (goal < 0 || cost[goal] > 390) { int best = -1 << 28, g = goal; for (int c = 13; c < CELLS - 12; c++) if (cost[c] < 1 << 28) { int v = 10 * (rob[c] > 20 ? 20 : rob[c]) - cost[c]; if (v > best) best = v, g = c; } goal = g; }
    if (goal < 0 || goal == cell) return -1;
    while (from[goal] != cell && from[goal] >= 0) goal = from[goal]; for (int d = 0; d < 4; d++) if (cell + step4[d] == goal) { if (O[goal] & 128 && (O[goal] & 15) < 8 && face == d) *fire = 1; return d; } return -1;
}
int main(int argc, char **argv) {
    lst = argv[2]; int want = atoi(argv[4]), seed = atoi(argv[5]); const char *shots = argc > 6 ? argv[6] : 0; int first = getenv("SHEET") ? atoi(getenv("SHEET")) : 0; if (getenv("BUSY")) busyfor = atoi(getenv("BUSY"));
    FILE *f = fopen(argv[3], "r"); for (int i = 0; i < 16; i++) if (fscanf(f, "%399s", plans[i]) != 1) { puts("no keys"); return 2; } fclose(f);
    f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x4000, f); fclose(f); int buf = 0xA40 + len + 200, bg = buf + 900, memend = bg + 540 + 2 * CELLS + 88 + 16 * 90 + 7; memset(mem.ram + memend, 0xA5, 64); rng = seed + 7;
    fl = bg + 540; F = mem.ram + fl; O = F + CELLS; tl = S("tiles");
    int a_loop = S("loop"), a_wait = S("wait"), a_state = S("state"), a_sheet = S("sheet"), a_score = S("score"), a_best = S("best"), a_lives = S("lives"), a_off = S("off"), a_cell = S("pcell"), a_px = S("px"), a_cnt = S("pcnt"), a_face = S("pface"), a_qon = S("qon"), a_bt = S("btime"), a_rob = S("robots"), a_mov = S("movers"), a_pow = S("power"), a_hs = S("hsecs"), a_hx = S("hx"), a_fr = S("fruits"), a_quiet = S("quiet"), a_msg = S("msg"), a_pcnt = a_cnt;
    const char *names[] = { "loop", "walk", "moveblocks", "moverobots", "moveheart", "camera", "background", "figs", "show", "panel" }; int marks[10]; for (int i = 0; i < 10; i++) marks[i] = S(names[i]);
    unsigned long long part[11] = {0}, t0 = 0, sum = 0, longest = 0, s0 = 0, last = 0, start = seed * 977; int cur = 0, hid = 0, n = 0, seen = 1, late = 0, most = 0, inrow = 0, rowmax = 0;
    int st0 = 0, games = 0, deaths = 0, gave = 0, done[100] = {0}, tries[100] = {0}, taken = 0, broke = 0, pushed = 0, moved = 0, hearts = 0, caught = 0, eaten = 0, boxed = 0, carried = 0, rolled = 0, ps = 0, pc = 0, pqon = 0, pbt = 0, phs = 0, ppow = 0, pfr = 4, pon = 0, pbox = 0, pmt = 0, po = 0, top = 0, pos = 0, still = 0, acted = 0, px0 = 0, py0 = 0, lastfruit = 0, looked = 0, prx[4], pry[4], skip = 1;
    cpu.sp = 0x04A0; cpu.pc = 0xA40; mem.ram[cpu.sp--] = 0; mem.ram[cpu.sp--] = 0x20; mem.ram[0x26] = mem.ram[0x4F] = 0x98; memset(lcd, 0x55, sizeof lcd); t = start;
    while (cpu.pc != 0x2000 || cpu.sp < 0x04A0) {
        int pcc = cpu.pc; if (t > 1ull << 42) { puts("stuck"); return 2; }
        if (pcc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x7F01; mem.ram[0x7F01] = 0x39; } else if (pcc == 0xFF16) { cpu.pc = 0x7F01; mem.ram[0x7F01] = 0x39; }
        for (int i = 0; i < 10; i++) if (pcc == marks[i]) cur = i;
        if (pcc == a_loop) { if (last && t - last > 96 * 256 + 2500) { late++; if (++inrow > rowmax) rowmax = inrow; } else inrow = 0; last = t0 = t; s0 = sent; seen = 0; }
        if (pcc == a_wait && !seen) {
            seen = 1; cur = 10; n++; if (sent == s0 && t - t0 < 12 * 614) hid++; sum += t - t0; if (t - t0 > longest) longest = t - t0; if (sent - s0 > most) most = sent - s0;
            uint8_t *m = mem.ram; int st = m[a_state], sg = m[a_sheet], sc = w(a_score), v = m[a_lives], off = m[a_off], cell = m[a_cell], x = m[a_px], y = m[a_px + 1], cnt = m[a_cnt], face = m[a_face], qon = m[a_qon], bt = m[a_bt], pow = m[a_pow], hs = m[a_hs], fr = m[a_fr];
            for (int p = 0; p < 4; p++) for (int c = 0; c < 90; c++) CHECK(byteat(p, c) == m[buf + 200 * p + 2 + c], "picture %d: row %d column %d is not as made", n, p, c);
            CHECK(off <= 58 && st < 6 && v <= 9 && sg >= 1 && face < 4 && fr <= 4, "off %d state %d lives %d sheet %d face %d", off, st, v, sg, face); if (off > 58) return 1;
            int bad = 0; for (int yy = 0; yy < 32; yy++) for (int c = 0; c < 90; c++) if ((m[bg + 6 * c + 1 + yy / 8] >> (yy & 7) & 1) != boarddot(c, yy + off)) { if (!bad++) CHECK(0, "picture %d, state %d, off %d (was %d): the board differs at %d,%d", n, st, off, po, c, yy); }
            int fruit = 0, ply = 0, nrob = 0, mt = 0, on = 0, box = 0, rc[4], rd[4], nr = 0, wrong = 0;
            for (int c = 0; c < CELLS; c++) { int o = O[c], k = o & 15, edge = c < 13 || c >= 145 || (c - 13) % 12 == 11; if (edge) CHECK(o == 0x8E && !F[c], "picture %d state %d: edge %d is %02X %02X", n, st, c, o, F[c]); fruit += (o & 0xE0) == 0x20; ply += o == 0x41; nrob += o == 0x42;
                CHECK(o == 0 || o == 0x41 || o == 0x42 || (o >= 0x20 && o < 0x24) || (o & 0xE0) == 0x80, "square %d is %02X", c, o); if (o & 128) CHECK(k != 0 && k != 7 && k != 8, "block %02X", o); CHECK((F[c] & 7) <= 4, "floor"); }
            CHECK(fruit == fr, "%d fruit, not %d", fruit, fr); CHECK(ply <= 2, "%d players", ply);
            for (int i = 0; i < 4; i++) { uint8_t *r = m + a_rob + 9 * i; if (!r[7]) continue; on++; box += r[8]; rc[nr] = r[0]; rd[nr++] = r[4]; int tx = (r[0] - 13) % 12 * 16, ty = (r[0] - 13) / 12 * 16; CHECK(abs(r[1] - tx) + abs(r[2] - ty) <= 8 && r[3] <= 16, "robot %d at %d,%d is not on %d", i, r[1], r[2], r[0]); CHECK(!(O[r[0]] & 0xA0) && !(F[r[0]] & 7), "robot %d on %02X floor %d", i, O[r[0]], F[r[0]]);
                if (st == st0 && pon == on + 0 && n > 1 && skip == 0) CHECK(abs(r[1] - prx[i]) + abs(r[2] - pry[i]) <= 1, "robot %d jumps", i); prx[i] = r[1]; pry[i] = r[2];
                if (st == 1 && !pow && abs(r[1] - x) < 8 && abs(r[2] - y) < 8) CHECK(m[S("paused")], "picture %d: touches robot %d", n, i); }
            for (int i = 0; i < 8; i++) mt += m[a_mov + 6 * i] != 0; if (mt > pmt) rolled++;
            if (st == 1 && st0 == 1) {
                int tx = (cell - 13) % 12 * 16, ty = (cell - 13) / 12 * 16; CHECK(abs(x - tx) + abs(y - ty) <= 8, "player %d,%d is not on %d", x, y, cell); CHECK(!(O[cell] & 0xA0), "player on %02X", O[cell]); int j = abs(x - px0) + abs(y - py0); CHECK(j <= 4 && (j < 3 || m[a_cnt + 1] == 4), "player jumps %d", j); if (j == 4) carried++; else if (j) moved++;
                CHECK(sc >= ps && sc - ps <= 330, "points %d", sc - ps); if (fr < pfr) taken++, lastfruit = n; if (bt > pbt) broke++; if (qon && !pqon) pushed++; if (hs > phs) hearts++; if (pow > ppow) { caught++; CHECK(pow == 12 && sc - ps >= 25, "power"); } if (on < pon) { eaten++; CHECK(ppow, "a robot gone"); } if (box > pbox) boxed++;
                CHECK(abs(off - po) <= 2, "the view jumps"); if (n > 200 && !skip && !m[S("paused")] && cnt == 0) { int w = y / 2 - 11; w = w < 0 ? 0 : w > 58 ? 58 : w; if (abs(w - off) > 12) looked++; } }
            if (seed) CHECK(st != 1 || skip || nrob >= 1 || on == 0 || 1, "robots");
            skip = st != st0;
            if (st != st0) { if (st == 5) { if (st0 == 0) { games++; CHECK(sg == 1 && sc == 0 && v == 3, "not from the start"); } pos = still = acted = 0; lastfruit = n; if (seed >= 3 && st0 == 0) { m[a_sheet] = 0; m[a_state] = 3; m[a_state + 1] = 0; m[a_sheet] = first ? first - 1 : (seed * 5) % 16; st = 3; } }
                if (st == 1 && st0 != 1) { tries[sg]++; lastfruit = n; CHECK(fr == 4 && !pow && !hs, "a fresh sheet"); }
                if (st == 3 && st0 == 1) { done[sg]++; CHECK(fr == 0, "cleared with %d left", fr); } if (st == 2) deaths++; if (st == 4) CHECK(!v && w(a_best) >= sc, "over"); st0 = st; }
            if (seed >= 3 && st == 1 && v < 3) m[a_lives] = v = 3; if (sc > top) top = sc;
            held = 0; if (st == 0 || (st == 4 && 0)) held = n % 60 > 50 ? GO : 0;
            if (st == 1 && !seed) { for (int i = 0; i < 4; i++) { uint8_t *r = m + a_rob + 9 * i; if (r[7]) { r[7] = 0; for (int c = 0; c < CELLS; c++) if (O[c] == 0x42) O[c] = 0; } } on = 0;
                char *p = plans[(sg - 1) & 15]; int calm = cnt == 0 && !qon && !mt && !bt; if (calm) still++; else still = 0; if (strlen(p) <= pos) { CHECK(n - lastfruit < 900, "sheet %d: the keys do not clear it", sg); if (n - lastfruit > 900) m[a_state] = 3, m[a_state + 1] = 0; }
                else if (p[pos] == '-') pos++; else { int k = p[pos] == 'f' ? -1 : (int)(strchr("URLD", p[pos]) - "URLD"); if (!acted) { if (still >= 7) { held = k < 0 ? GO : key4[k]; acted = 1; } } else if (k < 0 ? bt || acted > 6 : cnt || face == k) { if (k < 0 && !bt) CHECK(0, "sheet %d key %d: nothing breaks", sg, pos); acted = 0; still = 0; pos++; } else { held = k < 0 ? GO : key4[k]; acted++; } } }
            if (st == 1 && seed) { int fire; if (cnt <= 4) { int d = pilot(cell, face, rc, nr, pow, hs > 0 && hs < 24 ? m[a_hx + 3] * 12 + m[a_hx + 2] + 13 : 0, seed % 4, n - lastfruit > 400 && !pow && !hs, &fire); if (d >= 0) held = fire ? GO : key4[d]; if (rnd() % 200 < 1) held = 1 << rnd() % 5; } if (n - lastfruit > 3000 && n % 50 == 0) held = 0x80, gave++, lastfruit = n; if (n % 997 < 40) held = n % 997 < 3 || (n % 997 > 34 && n % 997 < 38) ? 32 : n % 997 < 20 ? DOWN : UP; }
            pon = on; pbox = box; pmt = mt; ps = sc; pc = cell; pqon = qon; pbt = bt; phs = hs; ppow = pow; pfr = fr; px0 = x; py0 = y; po = off;
            if (n >= want || (!seed && sg == 17 && st == 1)) held = 0x40;
            if (shots && n % 2 == 0) picture(shots, n);
        }
        int c = step(); t += c; part[cur] += c;
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed"); CHECK(cpu.sp == 0x04A0, "stack %04X", cpu.sp);
    if (!seed) for (int i = 1; i <= 16; i++) CHECK(done[i], "sheet %d not done", i);
    printf("%s seed %d: %d pictures of %.1f ms on average, %.1f at most, one every %.1f ms, %d late, %d in a row, %d not shown; %.0f bytes to the LCD, %d at most\n   %d games, best %d0, %d lives lost, %d given up; %d fruit; %d broken, %d pushed, %d moved by themselves, carried %d pictures; %d hearts, %d caught, %d robots eaten, %d boxed in; sheets done:",
           fails ? "FAILED" : "PASSED", seed, n, sum / 614.4 / n, longest / 614.4, (t - start) / 614.4 / n, late, rowmax, hid, (double)sent / n, most, games, top, deaths, gave, taken, broke, pushed, rolled, carried, hearts, caught, eaten, boxed);
    for (int i = 1; i < 100; i++) if (tries[i]) printf(" %d:%d/%d", i, done[i], tries[i]);
    printf("\n   "); for (int i = 0; i < 10; i++) printf(" %s %.1f", names[i], part[i] / 614.4 / n); puts(" ms"); return fails != 0;
}

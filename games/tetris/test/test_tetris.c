/* Plays TETRIS on hex20's HD6301 core and checks every move.
 *   test_tetris <tetris.bin> <tetris.lst> <80|32|128> <seed> <pieces>
 * 80 and 32 are the text screens, 128 is the version with colour graphics.
 * The display, the keyboard and the clock are simulated; the display commands
 * take the time they take on the 38400 baud line. A simple player drops the
 * pieces. For every piece an independent model says what the field, score,
 * lines and level must be, and the screen must show the field at each turn. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "hd6301.h"

static hd6301_t cpu; static mem_t mem;
static unsigned long long t;                    /* E cycles, 614.4 kHz */
static int W, H, wide, rows, fx, fy, pan, gfx;
static unsigned char dots[64][128]; static int gmode, css; static const char *shots; static int nshots;
static unsigned char scr[24][80]; static int ax, ay, curs = 1;
static int key_col = -1, key_row; static int breakkey;
static unsigned long long cmds;

uint8_t mem_read(mem_t *m, uint16_t a) {
    if (a == 0x09) return t >> 8;
    if (a == 0x0A) return t;
    if (a == 0x22 || a == 0x28) {
        int sel = m->ram[0x20], v = 0xFF;
        if (key_col >= 0 && !(sel >> key_col & 1)) { if (a == 0x22 && key_row < 8) v &= ~(1 << key_row); if (a == 0x28 && key_row >= 8) v &= ~(1 << (key_row - 8)); }
        return v;
    }
    return m->ram[a];
}
void mem_write(mem_t *m, uint16_t a, uint8_t v) { m->ram[a] = v; }

static int sym(const char *lst, const char *name) {
    static char line[400]; FILE *f = fopen(lst, "r"); size_t n = strlen(name);
    while (fgets(line, sizeof line, f)) if (strlen(line) > 18 && !strncmp(line + 18, name, n) && (line[18 + n] == ' ' || line[18 + n] == '\n')) { fclose(f); return strtol(line, 0, 16); }
    fprintf(stderr, "no %s in the listing\n", name); exit(2);
}
static int fails;
#define CHECK(c, ...) do { if (!(c)) { printf("FAIL "); printf(__VA_ARGS__); puts(""); if (++fails > 5) exit(1); } } while (0)

static void shot(const char *name) {
    static const unsigned char rgb[8][3] = { {7,255,0}, {255,255,0}, {59,8,255}, {204,0,59}, {255,255,255}, {7,227,153}, {255,28,255}, {255,129,0} };
    char fn[300]; if (!shots) return;
    snprintf(fn, sizeof fn, "%s/%s.ppm", shots, name); FILE *f = fopen(fn, "wb"); fprintf(f, "P6 512 384 255\n");
    for (int y = 0; y < 384; y++) for (int x = 0; x < 512; x++) fwrite(rgb[css << 2 | dots[y / 6][x / 4]], 1, 3, f);
    fclose(f);
}
static void show(void) { shot("failed"); if (gfx) return; for (int y = 0; y < H; y++) { for (int x = 0; x < W; x++) putchar(scr[y][x] >= 0x80 ? "|_\\/#"[scr[y][x] == 0x86 ? 0 : scr[y][x] == 0x85 ? 1 : scr[y][x] == 0x89 ? 2 : scr[y][x] == 0x8A ? 3 : 4] : scr[y][x]); putchar('\n'); } }

/* The display, as far as the program uses it; anything else is an error. (The
 * ROM passes on only the commands in its table at $D811: not $D0, cursor.) */
static int display(void) {
    uint8_t *p = mem.ram + cpu.x; int f = p[0]; cmds++;
    t += (f & 0x40) ? 2800 + (f == 0xC8 ? 8 : 0) * 160 : 5400;
    if (breakkey) {                             /* down for 0.3 s, commands fail */
        static unsigned long long up; if (!up) up = t + 184320;
        if (t < up) return 1;
    }
    switch (f) {
    case 0x84: CHECK(p[1] == 0x30, "device %02X", p[1]); break;
    case 0x85: gmode = css = 0; memset(scr, ' ', sizeof scr); ax = ay = 0; curs = 1; break;
    case 0x89: p[1] = W - 1; p[2] = H - 1; break;
    case 0x92:
        if (p[1] == 0x0C) memset(scr, ' ', sizeof scr); else if (p[1] == 0x16) curs = 1; else if (p[1] == 0x17) curs = 0;
        else CHECK(0, "character %02X", p[1]);
        break;
    case 0xCE: ax = p[1]; ay = p[2]; CHECK(ax < W && ay < H, "position %d,%d", ax, ay); break;
    case 0xCD: CHECK(p[1] >= 0x20, "character %02X", p[1]); scr[ay][ax] = p[1]; break;
    case 0x93: CHECK(p[1] == 0 && p[2] == 1, "display mode %d,%d", p[1], p[2]); gmode = 1; memset(dots, p[3] & 3, sizeof dots); break;
    case 0xCA: CHECK(gmode, "graphics command in text mode"); memset(dots, p[1] & 3, sizeof dots); break;
    case 0xCF: css = p[1]; break;
    case 0xC8: {                                /* as the ROM draws lines */
        int x = p[1] << 8 | p[2], y = p[3] << 8 | p[4], a = (p[5] << 8 | p[6]) - x, b = (p[7] << 8 | p[8]) - y;
        int sx = a < 0 ? -1 : 1, sy = b < 0 ? -1 : 1; a = abs(a); b = abs(b);
        int ymaj = b > a, maj = ymaj ? b : a, mn = ymaj ? a : b, e = maj / 2;
        CHECK(gmode, "graphics command in text mode"); CHECK(p[9] < 4, "colour %d", p[9]);
        for (int n = 0;; n++) {
            CHECK(x >= 0 && x < 128 && y >= 0 && y < 96, "dot %d,%d", x, y);
            dots[2 * y / 3][x] = p[9]; if (n == maj) break;
            e += mn; int step = e >= maj; if (step) e -= maj;
            if (ymaj || step) y += sy;
            if (!ymaj || step) x += sx;
        }
        break; }
    default: CHECK(0, "command %02X", f);
    }
    p[0] = 0xEE;                                /* the ROM's header lands here */
    return 0;
}

/* The slave CPU: byte A of a command. It answers only after the tone before. */
static unsigned long long tone_end; static int nbyte, nnotes; static unsigned long long blocked; static uint8_t note[5];
static void slave(uint8_t a) {
    if (t < tone_end) { blocked += tone_end - t; t = tone_end; }
    t += 400; note[nbyte++] = a; CHECK(note[0] == 0x31, "slave command %02X", note[0]);
    if (nbyte == 5) { int p = note[1] << 8 | note[2], d = note[3] << 8 | note[4]; nbyte = 0; nnotes++; tone_end = t + d * 256;
        CHECK(p >= 64 && p < 3000 && d > 0 && d < 2000, "note %d,%d", p, d); }
}

/* pieces, turned by the usual rules: I O T S Z J L */
static const char *shape[7] = { "....XXXX........", ".XX..XX.........", ".X..XXX.........", ".XX.XX..........", "XX...XX.........", "X...XXX.........", "..X.XXX........." };
static void piece(int k, int r, int c[4][2]) {
    int n = 0, s = k == 0 ? 4 : 3;
    for (int y = 0; y < 4; y++) for (int x = 0; x < 4; x++) if (shape[k][y * 4 + x] == 'X') {
        int a = x, b = y;
        if (k != 1) for (int i = 0; i < r; i++) { int q = s - 1 - b; b = a; a = q; }
        c[n][0] = a; c[n++][1] = b;
    }
}
static int fits(const uint8_t *b, int k, int r, int x, int y) {
    int c[4][2]; piece(k, r, c);
    for (int i = 0; i < 4; i++) { int u = c[i][0] + x, v = c[i][1] + y; if (u < 0 || u > 9 || v < 0 || v >= rows || b[v * 10 + u]) return 0; }
    return 1;
}
static int put(uint8_t *b, int k, int r, int x, int y) {
    int c[4][2], full = 0; piece(k, r, c);
    for (int i = 0; i < 4; i++) b[(c[i][1] + y) * 10 + c[i][0] + x] = gfx ? k + 1 : 1;
    for (int v = rows - 1; v >= 0; v--) { int n = 0; for (int u = 0; u < 10; u++) n += b[v * 10 + u] != 0;
        if (n == 10) { memmove(b + 10, b, v * 10); memset(b, 0, 10); full++; v++; } }
    return full;
}
static int cost(const uint8_t *b) {
    int c = 0, prev = -1;
    for (int u = 0; u < 10; u++) { int v = 0; while (v < rows && !b[v * 10 + u]) v++; int h = rows - v; c += 5 * h + h * h / 4;
        for (; v < rows; v++) if (!b[v * 10 + u]) c += 40; if (prev >= 0) c += 2 * abs(h - prev); prev = h; }
    return c;
}
static unsigned rng; static unsigned rnd(void) { rng = rng * 1103515245 + 12345; return rng >> 16 & 0x7FFF; }
static int bcd(int a, int n) { int v = 0; while (n--) { v = v * 100 + (mem.ram[a] >> 4) * 10 + (mem.ram[a] & 15); a++; } return v; }

/* One instruction; its cycles. hex20 has no DAA and leaves H alone. */
static int step(void) {
    int op = mem.ram[cpu.pc], a = cpu.a, c = cpu.c;
    if (op == 0x19) {
        int hi = a >> 4, lo = a & 15, add = 0;
        if (cpu.h || lo > 9) add = 6;
        if (c || hi > 9 || (hi > 8 && lo > 9)) add |= 0x60;
        cpu.a = a + add; cpu.c = c || a + add > 0xFF; cpu.n = cpu.a >> 7; cpu.z = !cpu.a; cpu.pc++;
        return 2;
    }
    unsigned n = cpu.counter; hd6301_execute(&cpu, &mem);
    if ((op & 0xCF) == 0x8B || (op & 0xCF) == 0x89) {        /* ADDA, ADCA */
        int ci = (op & 2) ? 0 : c, m = (uint8_t)(cpu.a - a - ci); cpu.h = (a & 15) + (m & 15) + ci > 15;
    }
    return (uint16_t)(cpu.counter - n);
}

/* graphics: the colours of a cell, as in graphics.asm */
static const char ctop[8] = { 0, 3, 1, 2, 1, 3, 1, 2 }, cbot[8] = { 0, 3, 1, 2, 3, 1, 2, 1 };
static int cell_ok(int u, int v, int val) {
    for (int y = 0; y < 3; y++) for (int x = 0; x < 4; x++)
        if (dots[1 + 3 * v + y][10 + 4 * u + x] != (x == 3 || y == 2 ? 0 : y ? cbot[val] : ctop[val])) return 0;
    return 1;
}
/* a number read from the screen's segments, or -1 */
static int number(int x, int y, int n) {
    static const char at[7][2] = { {2,0}, {4,1}, {4,4}, {2,6}, {0,4}, {0,1}, {2,3} };
    static const unsigned char seg[10] = { 0x3F, 6, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 7, 0x7F, 0x6F };
    int v = 0;
    for (; n--; x += 6) { int m = 0, d; for (int i = 0; i < 7; i++) if (dots[y + at[i][1]][x + at[i][0]]) m |= 1 << i;
        for (d = 0; d < 10 && seg[d] != m; d++); if (d == 10) return -1; v = v * 10 + d; }
    return v;
}
static int message(void) { int n = 0; for (int y = 58; y < 63; y++) for (int x = 58; x < 128; x++) n += dots[y][x] != 0; return n; }

int main(int argc, char **argv) {
    const char *lst = argv[2]; W = atoi(argv[3]); H = W == 80 ? 24 : 16; rng = atoi(argv[4]); int want = atoi(argv[5]); int sloppy = rng & 1;     /* odd seeds: plays badly after 25 lines, so games end */
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x1000, f); fclose(f);
    int memend = 0xA40 + len + 416 + (W == 128 ? 17 : 0); memset(mem.ram + memend, 0xA5, 64);
    gfx = W == 128; shots = argc > 6 ? argv[6] : 0;
    wide = W == 80; rows = wide || gfx ? 20 : 15; fx = wide ? 20 : 2; fy = wide; pan = wide ? 46 : 16;
    int a_land = sym(lst, "land"), a_spawn = sym(lst, "spawn"), a_loop = sym(lst, "p_loop"), a_wait = sym(lst, "waitgo"), board = 0xA40 + len;
    int px = sym(lst, "px"), prot = sym(lst, "prot"), ptype = sym(lst, "ptype"), next = sym(lst, "next"), score = sym(lst, "score"), lines = sym(lst, "lines"), lev = sym(lst, "levbcd"), per = sym(lst, "period"), high = sym(lst, "high");
    static const int speed[] = { 1920, 1720, 1520, 1320, 1120, 920, 720, 520, 320, 240 }, reward[] = { 0, 40, 100, 300, 1200 };
    uint8_t exp[200]; int have = 0, pieces = 0, xlines = 0, xscore = 0, xhigh = 0, xlevel = 1, games = 0, total = 0, clears[5] = {0}, seen[7] = {0}, bagn = 0;
    unsigned long long keyt = 0, landt = 0, maxgap = 0, looplast = 0; int wantr = 0, wantx = 0, planned = 0, turns = 0, drops = 0, idle = 0;
    int in_wait = 0;
    cpu.sp = 0x04A0; cpu.pc = 0xA40;
    mem.ram[cpu.sp--] = 0x00; mem.ram[cpu.sp--] = 0x20;
    mem.ram[0x20] = 0;
    for (;;) {
        int pc = cpu.pc;
        if (pc == 0x2000) break;
        if (t > (1ull << 42)) { printf("stuck at %04X\n", pc); return 2; }
        if (pc == 0xFF5E) { int c = display(); cpu.c = c; cpu.a = 0; cpu.pc = 0x2001; mem.ram[0x2001] = 0x39; }
        else if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x2001; mem.ram[0x2001] = 0x39; }
        else if (pc == 0xFF16) { cpu.pc = 0x2001; mem.ram[0x2001] = 0x39; }
        else if (pc == a_spawn) {
            if (have) {
                CHECK(!memcmp(exp, mem.ram + board, rows * 10), "field after piece %d", pieces);
                CHECK(bcd(lines, 2) == xlines % 10000, "lines %d, not %d", bcd(lines, 2), xlines);
                CHECK(bcd(lev, 1) == xlevel, "level %d, not %d", bcd(lev, 1), xlevel);
                CHECK((mem.ram[per] << 8 | mem.ram[per + 1]) == speed[xlevel > 10 ? 9 : xlevel - 1], "speed at level %d", xlevel);
            } else { games++; memset(exp, 0, sizeof exp); xlines = 0; xscore = 0; xlevel = 1; memset(seen, 0, sizeof seen); bagn = 0; }
            CHECK(bcd(score, 3) >= xscore, "score %d, less than %d", bcd(score, 3), xscore);
            have = 1; planned = 0; pieces++; total++;
            int k = mem.ram[next]; seen[k]++; if (++bagn == 7) { for (int i = 0; i < 7; i++) CHECK(seen[i] == 1, "piece %d came %d times in seven", i, seen[i]); memset(seen, 0, sizeof seen); bagn = 0; }
            if (total == want) breakkey = 1;
        } else if (pc == a_land) {
            int k = mem.ram[ptype], r = mem.ram[prot], x = (signed char)mem.ram[px], y = mem.ram[px + 1];
            CHECK(fits(exp, k, r, x, y), "piece %d landed on something", k);
            CHECK(!fits(exp, k, r, x, y + 1), "piece %d landed in the air", k);
            xscore = bcd(score, 3);
            int n = put(exp, k, r, x, y); clears[n]++;
            xscore += reward[n] * xlevel; for (int i = 0; i < n; i++) if (++xlines % 10 == 0 && xlevel < 20) xlevel++;
            have = 2;
        } else if (pc == a_loop && have && !breakkey) {
            if (looplast && t - looplast > maxgap) maxgap = t - looplast; looplast = t;
            int k = mem.ram[ptype], r = mem.ram[prot], x = (signed char)mem.ram[px], y = mem.ram[px + 1], c[4][2];
            CHECK(gfx || !curs, "cursor on during the game");
            uint8_t b[200]; memcpy(b, exp, 200); CHECK(fits(b, k, r, x, y), "piece %d outside or on something", k);
            piece(k, r, c); for (int i = 0; i < 4; i++) b[(c[i][1] + y) * 10 + c[i][0] + x] = gfx ? k + 1 : 1;
            for (int v = 0; v < rows; v++) for (int u = 0; u < 10; u++) {
                unsigned char *s = &scr[fy + v][fx + u * (wide + 1)];
                int ok = gfx ? cell_ok(u, v, b[v * 10 + u]) : b[v * 10 + u] ? (wide ? s[0] == '[' && s[1] == ']' : s[0] == 0x8C) : (s[0] == ' ' && (!wide || s[1] == ' '));
                if (!ok) { CHECK(0, "screen at row %d column %d of the field, piece %d", v, u, pieces); show(); exit(1); }
            }
            if (gfx) {
                CHECK(number(58, 19, 6) == bcd(score, 3) || have != 2, "score on the screen %d, not %d", number(58, 19, 6), bcd(score, 3));
                CHECK(number(58, 34, 6) == xhigh, "high score on the screen"); CHECK(number(58, 49, 3) == xlines % 1000, "lines on the screen");
                CHECK(number(98, 49, 2) == xlevel, "level on the screen"); CHECK(!message(), "message during the game");
                if (have == 2) have = 1;
                if (total % 100 == 60 && nshots < total) { char q[20]; sprintf(q, "game%05d", total); shot(q); nshots = total; }
            }
            if (have == 2) { char q[8]; sprintf(q, "%06d", xscore); CHECK(!memcmp(&scr[fy + 3][pan], q, 6) || bcd(score, 3) != xscore, "score shown"); have = 1; }
            if (!planned) {                     /* choose a place */
                planned = 1; idle = rnd() % 8 == 0; int best = 1 << 30;
                for (int rr = 0; rr < 4; rr++) for (int xx = -2; xx < 10; xx++) { int yy = 0; if (!fits(exp, k, rr, xx, 0)) continue; while (fits(exp, k, rr, xx, yy + 1)) yy++;
                    uint8_t q[200]; memcpy(q, exp, 200); int n = put(q, k, rr, xx, yy), v = cost(q) - (n == 4 ? 200 : n * 10); if (sloppy && xlines > 25) v = rnd();
                    if (v < best) { best = v; wantr = rr; wantx = xx; } }
            }
        } else if (pc == a_wait && !in_wait) {
            looplast = 0;
            in_wait = 1;
            shot(have ? "over" : "title");
            if (have) { CHECK(gfx ? message() > 90 : !memcmp(&scr[fy + 14][pan], "GAME OVER", 9), "no GAME OVER"); if (bcd(score, 3) > xhigh) xhigh = bcd(score, 3);
                CHECK(bcd(high, 3) == xhigh, "high score %d, not %d", bcd(high, 3), xhigh); have = 0; }
            else CHECK(gfx ? message() > 90 : !memcmp(&scr[fy + 14][pan], "PRESS SPACE", 11), "no PRESS SPACE");
        }
        if (pc == a_loop) in_wait = 0;
        /* the player: one key at a time, 20 to 110 ms down, some time between */
        if (t >= keyt) {
            if (key_col >= 0) { key_col = -1; keyt = t + 614 * (15 + rnd() % 60); }
            else if (in_wait == 1) { in_wait = 2; keyt = t + 614 * (rnd() % 3000); }
            else if (in_wait) { key_col = 6; key_row = 1; keyt = t + 614 * 60; }
            else if (have == 1 && planned && pc == a_loop) {
                int r = mem.ram[prot], x = (signed char)mem.ram[px];
                key_col = -1;
                if (r != wantr) { key_col = 2; key_row = 1; turns++; }
                else if (x != wantx) { key_col = 3; key_row = x > wantx ? 3 : 4; }
                else if (idle) { key_col = 5; key_row = 2; }
                else { key_col = 6; key_row = 1; drops++; }
                keyt = t + 614 * (20 + rnd() % 90);
            }
        }
        t += step();
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed");
    CHECK(nnotes >= 2 * total, "%d notes", nnotes); CHECK(blocked / 614.4 < 0.3 * nnotes, "waited %.0f ms for the slave", blocked / 614.4);
    CHECK(!gmode, "display left in graphics mode");
    CHECK(cpu.sp == 0x04A0, "stack %04X at the end", cpu.sp);
    printf("%s: %d columns, %d pieces, %d games, %d lines in the last, cleared 1-4: %d %d %d %d, best %d, longest turn %.0f ms, %.0f s of play, %d notes, waited %.0f ms for the slave\n",
           fails ? "FAILED" : "PASSED", W, total, games, xlines, clears[1], clears[2], clears[3], clears[4], xhigh, maxgap / 614.4, t / 614400.0, nnotes, blocked / 614.4);
    return fails != 0;
}

/* Plays PACMAN on hex20's HD6301 core and checks every turn.
 *   test_pacman <pacman.bin> <pacman.lst> <maze.txt> <seed> <turns> [picture directory]
 * The display, the slave CPU that makes the sound, the keyboard and the clock
 * are simulated, with the times of the serial lines. A simple player looks for
 * the nearest pill and avoids the ghosts. After every turn the whole screen
 * must be what the maze, the pills left and the figures' places say, every move
 * must follow the maze, and the score must follow from what was eaten. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "hd6301.h"

static hd6301_t cpu; static mem_t mem;
static unsigned long long t;                    /* E cycles, 614.4 kHz */
static unsigned char dots[64][128]; static int gmode, css; static const char *shots;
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
static int display(void) {
    uint8_t *p = mem.ram + cpu.x; int f = p[0]; cmds++;
    t += (f & 0x40) ? 2800 + (f == 0xC8 ? 8 : f == 0xC7 ? 4 : 0) * 160 : 5400;
    if (breakkey) {                             /* down for 0.3 s, commands fail */
        static unsigned long long up; if (!up) up = t + 184320;
        if (t < up) return 1;
    }
    switch (f) {
    case 0x84: CHECK(p[1] == 0x30, "device %02X", p[1]); break;
    case 0x85: gmode = css = 0; break;
    case 0x93: CHECK(p[1] == 0 && p[2] == 1, "display mode %d,%d", p[1], p[2]); gmode = 1; memset(dots, p[3] & 3, sizeof dots); break;
    case 0xCA: CHECK(gmode, "graphics command in text mode"); memset(dots, p[1] & 3, sizeof dots); break;
    case 0xCF: css = p[1]; CHECK(css < 2, "colour set %d", css); break;
    case 0xC7: CHECK(!p[1] && p[2] < 128 && !p[3] && p[4] < 96 && p[5] < 4, "dot %d,%d", p[2], p[4]); dots[2 * p[4] / 3][p[2]] = p[5]; break;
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
static FILE *music; static long prof[65536];
static void slave(uint8_t a) {
    if (t < tone_end) { blocked += tone_end - t; t = tone_end; }
    t += 400; note[nbyte++] = a; CHECK(note[0] == 0x31, "slave command %02X", note[0]);
    if (nbyte == 5) { int p = note[1] << 8 | note[2], d = note[3] << 8 | note[4]; nbyte = 0; nnotes++; tone_end = t + d * 256;
        CHECK(p >= 64 && p < 3000 && d > 0 && d < 2000, "note %d,%d", p, d); if (music) fprintf(music, "%llu %d %d\n", t, p, d); }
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

/* a number read from the screen's segments, or -1 */
static int number(int x, int y, int n) {
    static const char at[7][2] = { {2,0}, {4,1}, {4,4}, {2,6}, {0,4}, {0,1}, {2,3} };
    static const unsigned char seg[10] = { 0x3F, 6, 0x5B, 0x4F, 0x66, 0x6D, 0x7D, 7, 0x7F, 0x6F };
    int v = 0;
    for (; n--; x += 6) { int m = 0, d; for (int i = 0; i < 7; i++) if (dots[y + at[i][1]][x + at[i][0]] != 2) m |= 1 << i;
        for (d = 0; d < 10 && seg[d] != m; d++); if (d == 10) return -1; v = v * 10 + d; }
    return v;
}

enum { W = 11, H = 9 };
static char map[2 * H + 1][64];
static int open(int c, int r, int d) {          /* for Pac-Man: the door is shut */
    return d == 0 ? map[2 * r][3 * c + 1] == ' ' : d == 1 ? map[2 * r + 1][3 * c] == ' ' : d == 2 ? map[2 * r + 2][3 * c + 1] == ' ' : map[2 * r + 1][3 * c + 3] == ' ';
}
static int stepc(int c, int d) { return (c + (d == 3) - (d == 1) + W) % W; }
static int stepr(int r, int d) { return r + (d == 2) - (d == 0); }

static const char *fig[13] = {                  /* four rows of five dots */
    ".111." "11111" "11111" ".111.",
    "1...1" "11.11" "11111" ".111.",
    ".111." "..111" "..111" ".111.",
    ".111." "11111" "11.11" "1...1",
    ".111." "111.." "111.." ".111.",
    ".1.1." "11.11" "11111" ".111.",
    ".333." "31313" "33333" "33333",
    ".000." "03030" "33333" "33333",
    ".333." "31313" "00000" "00000",
    "....." "..1.." ".111." ".....",
    "....." ".1.1." "....." ".....",
    ".000." "00000" "01010" "00000",
    ".111." "11111" "10101" "11111",
};
typedef struct { int c, r, d, half, x, y, spr, vis, mode, acc, wait; } ent;
static ent E[4]; static int ents_at, pill_at;
static void readents(void) { for (int i = 0; i < 4; i++) { uint8_t *p = mem.ram + ents_at + 11 * i; ent e = { p[0], p[1], p[2], p[3], p[4], p[5], p[6], p[7], p[8], p[9], p[10] }; E[i] = e; } }
static void model(unsigned char m[64][128]) {
    memset(m, 2, 64 * 128);
    for (int r = 0; r <= H; r++) for (int c = 0; c < W; c++) { char w = map[2 * r][3 * c + 1]; if (w != ' ') for (int i = 0; i < 9; i++) if (m[7 * r][8 * c + i] != 0 && !(w == '=' && (i == 0 || i == 8))) m[7 * r][8 * c + i] = w == '='; }
    for (int r = 0; r < H; r++) for (int c = 0; c <= W; c++) if (map[2 * r + 1][3 * c] == '|') for (int i = 0; i < 8; i++) m[7 * r + i][8 * c] = 0;
    for (int r = 0; r < H; r++) for (int c = 0; c < W; c++) { int p = mem.ram[pill_at + r * W + c], x = 8 * c + 4, y = 7 * r + 3; if (p) m[y][x] = 1; if (p == 2) for (int i = 0; i < 6; i++) m[y + i / 3][x - 1 + i % 3] = 1; }
    for (int i = 0; i < 4; i++) if (E[i].vis) for (int k = 0; k < 20; k++) if (fig[E[i].spr][k] != '.') m[E[i].y + k / 5][E[i].x + k % 5] = fig[E[i].spr][k] - '0';
}

/* The player: the first step of the shortest way to a pill (or a fleeing ghost)
 * that no hunting ghost can cut off; without one, away from the ghosts. */
static int player(void) {
    int gd[H][W], q[H * W][2], n = 0; for (int r = 0; r < H; r++) for (int c = 0; c < W; c++) gd[r][c] = 99;
    for (int i = 1; i < 4; i++) if (E[i].mode == 2 || E[i].mode == 1) { int c = E[i].c, r = E[i].r; if (E[i].half) { c = stepc(c, E[i].d); r = stepr(r, E[i].d); } if (r == 4 && c >= 4 && c <= 6) { c = 5; r = 3; } if (gd[r][c]) { gd[r][c] = 0; q[n][0] = c; q[n++][1] = r; } }
    for (int i = 0; i < n; i++) for (int d = 0; d < 4; d++) if (open(q[i][0], q[i][1], d)) { int c = stepc(q[i][0], d), r = stepr(q[i][1], d); if (gd[r][c] == 99) { gd[r][c] = gd[q[i][1]][q[i][0]] + 1; q[n][0] = c; q[n++][1] = r; } }
    int pc = E[0].c, pr = E[0].r; if (E[0].half) { pc = stepc(pc, E[0].d); pr = stepr(pr, E[0].d); }
    int dist[H][W], first[H][W]; memset(dist, -1, sizeof dist); dist[pr][pc] = 0; q[0][0] = pc; q[0][1] = pr; n = 1; int safe = -1, sd = -1;
    for (int i = 0; i < n; i++) { int c = q[i][0], r = q[i][1], D = dist[r][c];
        if (i) { int good = mem.ram[pill_at + r * W + c]; for (int g = 1; g < 4; g++) if (E[g].mode == 3 && E[g].c == c && E[g].r == r) good = 1; if (good) return first[r][c]; if (gd[r][c] - D > sd) { sd = gd[r][c] - D; safe = first[r][c]; } }
        for (int d = 0; d < 4; d++) if (open(c, r, d)) { int a = stepc(c, d), b = stepr(r, d); if (dist[b][a] >= 0 || gd[b][a] <= D + 1) continue; dist[b][a] = D + 1; first[b][a] = i ? first[r][c] : d; q[n][0] = a; q[n++][1] = b; } }
    return safe >= 0 ? safe : (int)(rnd() & 3);
}

/* what was eaten since the last look, and what that is worth */
static uint8_t pills[99]; static ent P[4]; static int xscore, prize, eaten;
static void account(void) {
    for (int i = 0; i < 99; i++) if (pills[i] != mem.ram[pill_at + i]) { CHECK(!mem.ram[pill_at + i] && i == E[0].r * W + E[0].c && !E[0].half, "pill %d gone", i); xscore += pills[i] == 2 ? 50 : 10; if (pills[i] == 2) prize = 0; }
    for (int i = 1; i < 4; i++) if (P[i].mode != 4 && E[i].mode == 4) { static const int w[3] = { 200, 400, 800 }; CHECK(prize < 3 && P[i].mode == 3 || pills[E[0].r * W + E[0].c] == 2, "ghost %d eaten in mode %d", i, P[i].mode); xscore += w[prize++]; eaten++; }
}

int main(int argc, char **argv) {
    const char *lst = argv[2]; rng = atoi(argv[4]); int want = atoi(argv[5]); shots = argc > 6 ? argv[6] : 0; int clumsy = rng & 1;   /* odd seeds: plays at random now and then */
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x3000, f); fclose(f);
    f = fopen(argv[3], "r"); for (int i = 0; i < 2 * H + 1; i++) { memset(map[i], ' ', 60); char b[80]; if (!fgets(b, sizeof b, f)) return 2; memcpy(map[i], b, strcspn(b, "\n")); } fclose(f);
    if (shots) { char fn[300]; snprintf(fn, sizeof fn, "%s/music.txt", shots); music = fopen(fn, "w"); }
    pill_at = 0xA40 + len; int memend = pill_at + 99 + 256 + 14; memset(mem.ram + memend, 0xA5, 64);
    ents_at = sym(lst, "ents"); int a_wait = sym(lst, "p_wait"), a_play = sym(lst, "play"), a_go = sym(lst, "waitgo"), a_loop = sym(lst, "p_loop"), a_all = sym(lst, "nextlev"), a_die = sym(lst, "die"), a_pause = sym(lst, "pa1");
    int score = sym(lst, "score"), high = sym(lst, "high"), lives = sym(lst, "lives"), lev = sym(lst, "levbcd"), flee = sym(lst, "flee"), a_dir = sym(lst, "want");
    int turns = 0, fresh = 1, in_wait = 0, games = 0, deaths = 0, levels = 0, xhigh = 0, xlives = 3, xlev = 1, checked = 0, plan = -1, pics = 0, both = 0, paused = 0;
    unsigned long long keyt = 0, turnt = 0, sum = 0, longest = 0, c0 = 0; long hist[12] = {0}, ncmd = 0;
    cpu.sp = 0x04A0; cpu.pc = 0xA40; mem.ram[cpu.sp--] = 0x00; mem.ram[cpu.sp--] = 0x20;
    for (;;) {
        int pc = cpu.pc;
        if (pc == 0x2F00 || pc == 0x2000 && mem.ram[0x2000] == 0 && cpu.sp >= 0x04A0) break;
        if (t > (1ull << 42)) { printf("stuck at %04X\n", pc); return 2; }
        if (pc == 0xFF5E) { int c = display(); cpu.c = c; cpu.pc = 0x3001; mem.ram[0x3001] = 0x39; }
        else if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x3001; mem.ram[0x3001] = 0x39; }
        else if (pc == 0xFF16) { cpu.pc = 0x3001; mem.ram[0x3001] = 0x39; }
        else if (pc == a_play) { if (!paused) fresh = 1; in_wait = 0; }
        else if (pc == a_loop) { checked = 0; turnt = t; c0 = cmds; }
        else if (pc == a_all) { readents(); account(); fresh = 1; levels++; xlev++; CHECK(!memcmp(mem.ram + pill_at, "\0\0\0\0\0\0\0\0\0\0", 10), "level over with pills left"); }
        else if (pc == a_die) { deaths++; xlives--; if (!fresh) { readents(); account(); } }
        else if (pc == a_pause && !paused) paused = 1;
        else if (pc == a_wait && !checked && !breakkey) {
            checked = 1; turns++; paused = 0; readents();
            unsigned long long d = t - turnt; sum += d; if (d > longest) longest = d; ncmd += cmds - c0; hist[d / 614 / 40 > 11 ? 11 : d / 614 / 40]++;
            if (!fresh) {
                account();
                for (int i = 0; i < 4; i++) {   /* at most one cell a turn, through an open side */
                    int c = P[i].c, r = P[i].r, ok = c == E[i].c && r == E[i].r;
                    for (int k = 0; k < 4; k++) if ((open(c, r, k) || i && ((r == 3 && k == 2) || (r == 4 && k == 0)) && c == 5) && stepc(c, k) == E[i].c && stepr(r, k) == E[i].r) ok = 1;
                    CHECK(ok, "figure %d went from %d,%d to %d,%d", i, c, r, E[i].c, E[i].r);
                }
            } else if (in_wait == 0) fresh = 0;
            memcpy(P, E, sizeof P); memcpy(pills, mem.ram + pill_at, 99);
            for (int i = 0; i < 4; i++) {
                static const int hx[4] = { 0, -4, 0, 4 }, hy[4] = { -4, 0, 3, 0 }; ent *e = &E[i]; int x = 8 * e->c + 2 + e->half * hx[e->d], y = 7 * e->r + 2 + e->half * hy[e->d];
                int tun = x < 0 || x > 82; CHECK(e->vis == !tun && (tun || e->x == x && e->y == y), "figure %d at %d,%d, cell %d,%d", i, e->x, e->y, e->c, e->r);
                if (i && E[0].vis && e->vis && (e->mode == 1 || e->mode == 2 || e->mode == 3)) CHECK(abs(e->x - E[0].x) > 3 || abs(e->y - E[0].y) > 3, "Pac-Man and ghost %d touch", i);
                CHECK(!i || (e->mode == 4) == (e->spr == 10), "ghost %d in mode %d has figure %d", i, e->mode, e->spr);
            }
            unsigned char m[64][128]; model(m);
            for (int y = 0; y < 64; y++) for (int x = 0; x < 89; x++) if (m[y][x] != dots[y][x]) { shot("failed"); CHECK(0, "dot %d,%d is %d, not %d, turn %d", x, y, dots[y][x], m[y][x], turns); exit(1); }
            int left = 0; for (int i = 0; i < 99; i++) left += mem.ram[pill_at + i] != 0; CHECK(left == mem.ram[sym(lst, "pills")], "%d pills", left);
            CHECK(bcd(score, 3) == xscore % 1000000, "score %d, not %d", bcd(score, 3), xscore); CHECK(number(92, 14, 6) <= xscore && number(92, 14, 6) > xscore - 100, "score on the screen %d, not %d", number(92, 14, 6), xscore);
            CHECK(number(92, 29, 6) == xhigh, "high score on the screen"); CHECK(number(92, 44, 2) == xlev, "level on the screen"); CHECK(mem.ram[lives] == xlives, "lives");
            for (int i = 1; i < 3; i++) CHECK(dots[47][92 + 8 + 8 * i + 1] == (i < xlives ? 1 : 2), "lives on the screen");
            for (int y = 53; y < 64; y++) for (int x = 92; x < 128; x++) CHECK(dots[y][x] == 2, "message during the game");
            if (shots && turns % 400 == 60 && pics++ < 12) { char n[20]; sprintf(n, "turn%05d", turns); shot(n); }
            plan = player(); if (clumsy && rnd() % 6 == 0) plan = rnd() & 3;
            if (turns == want) breakkey = 1;
        } else if (pc == a_go && !in_wait) {
            in_wait = 1; if (games) { CHECK(number(92, 14, 6) == xscore, "score at the end"); CHECK(!xlives, "game over with %d lives", xlives); if (xscore > xhigh) xhigh = xscore; CHECK(bcd(high, 3) == xhigh, "high score"); shot("over"); } else shot("title");
            games++; xscore = 0; xlives = 3; xlev = 1;
        }
        if (t >= keyt) {
            if (key_col >= 0) { key_col = -1; keyt = t + 614 * (10 + rnd() % 30); }
            else if (in_wait || paused == 1) { key_col = 6; key_row = 1; keyt = t + 614 * 60; if (in_wait && pc != a_go) keyt = t; }
            else if (plan >= 0 && !breakkey) {
                static const int kc[4] = { 2, 3, 5, 3 }, kr[4] = { 1, 3, 2, 4 };
                if (rnd() % 900 == 0) { key_col = 4; key_row = 0; } else if (rnd() % 300 == 0) { key_col = 2; key_row = 3; }
                else if (mem.ram[a_dir] != plan) { key_col = kc[plan]; key_row = kr[plan]; }
                keyt = t + 614 * (25 + rnd() % 50);
            }
        }
        int n = step(); t += n;
        if (getenv("PROFILE") && !in_wait && !breakkey) prof[pc] += n;
    }
    if (getenv("PROFILE")) { static char line[400]; FILE *l = fopen(lst, "r"); int at = -1; char name[20] = ""; long c = 0; while (fgets(line, sizeof line, l)) if (strlen(line) > 18) { int a = strtol(line, 0, 16); if (line[18] > ' ' && line[18] != ';' && !strchr(line, '=') && !memchr(line + 18, '_', 8)) { if (c > 100000) printf("%7.1f ms/turn %s\n", c / 614.4 / turns, name); c = 0; sscanf(line + 18, "%15s", name); } if (a != at && a < 65536) { c += prof[a]; at = a; prof[a] = 0; } } fclose(l); }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed");
    CHECK(!gmode, "display left in graphics mode"); CHECK(cpu.sp == 0x04A0, "stack %04X at the end", cpu.sp); CHECK(nnotes > 10, "no sound");
    printf("%s: %d turns, %d games, %d deaths, %d levels, %d ghosts eaten, best %d; turn %.0f ms on average without waiting, %.1f commands, longest %.0f ms; %d notes, waited %.0f ms for the slave\n   turns by 40 ms:",
           fails ? "FAILED" : "PASSED", turns, games, deaths, levels, eaten, xhigh, sum / 614.4 / turns, (double)ncmd / turns, longest / 614.4, nnotes, blocked / 614.4);
    for (int i = 0; i < 12; i++) printf(" %ld", hist[i]); puts("");
    return fails != 0;
}

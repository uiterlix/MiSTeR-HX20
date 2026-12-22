/* Plays the LCD version of PACMAN on hex20's HD6301 core and checks every picture.
 *   test_lcd <pacman.bin> <pacman.lst> <maze.txt> <figures.txt> <seed> <pictures> [picture directory]
 * The six LCD chips, the slave CPU, the keyboard and the clock are simulated.
 * The chips insist on their protocol: eight clocks per byte, nothing while one
 * is busy. After every picture the whole LCD must be what the maze, the pills
 * left and the figures' cells say; every figure must move by single dots along
 * open ways, and the score must follow from what was eaten.
 * BUSY=n (environment): the chips are busy for n cycles after each byte. */
#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include "hd6301.h"

static hd6301_t cpu; static mem_t mem;
static unsigned long long t;                    /* E cycles, 614.4 kHz */
static int key_col = -1, key_row; static const char *shots;
#include "../test/common.h"

/* ---- the LCD: chips 1-3 above 4-6, 40 columns by two rows of bytes each */
static uint8_t lcd[6][128]; static int ptr[6], armed[6], clocks = 8, busyfor; static unsigned long long ready, sent;
static void lcdbyte(uint8_t v) {
    int ctl = mem.ram[0x26], c = (ctl & 7) - 1;
    CHECK(c >= 0 && c < 6, "LCD byte %02X for chip %d", v, c + 1); CHECK(clocks == 8, "LCD byte after %d clocks", clocks);
    clocks = 0; sent++;
    if (ctl & 8) {
        if (armed[c]) { int a = v & 0x7F; CHECK(v & 0x80 && (a & 63) < 40, "LCD address %02X", v); ptr[c] = a; armed[c] = 0; }
        else { CHECK(v == 0x64, "LCD command %02X", v); armed[c] = 1; }
    } else { CHECK((ptr[c] & 63) < 40, "LCD column %d", ptr[c]); lcd[c][ptr[c]++ & 127] = v; }
}
static int dot(int x, int y) { return lcd[y / 16 * 3 + x / 40][(y & 8 ? 64 : 0) + x % 40] >> (y & 7) & 1; }

uint8_t mem_read(mem_t *m, uint16_t a) {
    if (a == 0x09) return t >> 8;
    if (a == 0x0A) return t;
    if (a == 0x2A || a == 0x2B) { CHECK(t >= ready, "LCD clock while busy"); if (++clocks == 8) ready = t + busyfor; return 0; }
    if (a == 0x22 || a == 0x28) {
        int sel = m->ram[0x20], v = 0xFF;
        if (key_col >= 0 && !(sel >> key_col & 1)) { if (a == 0x22 && key_row < 8) v &= ~(1 << key_row); if (a == 0x28 && key_row >= 8) v &= ~(1 << (key_row - 8)); }
        if (a == 0x28 && t < ready) v &= 0x7F;
        return v;
    }
    return m->ram[a];
}
void mem_write(mem_t *m, uint16_t a, uint8_t v) {
    if (a == 0x26) { CHECK(t >= ready && clocks == 8, "LCD chip changed while busy"); CHECK((v & 0xF0) == 0x90, "LCDCTL %02X", v); }
    m->ram[a] = v; if (a == 0x2A) lcdbyte(v);
}

static void shot(const char *name) {
    char fn[300]; if (!shots) return;
    snprintf(fn, sizeof fn, "%s/%s.ppm", shots, name); FILE *f = fopen(fn, "wb"); fprintf(f, "P6 720 192 255\n");
    for (int y = 0; y < 192; y++) for (int x = 0; x < 720; x++) { int d = dot(x / 6, y / 6) && x % 6 != 5 && y % 6 != 5; unsigned char p[3] = { d ? 40 : 140, d ? 42 : 146, d ? 36 : 128 }; fwrite(p, 1, 3, f); }
    fclose(f);
}

/* ---- the maze and the figures */
enum { W = 15, H = 5, TW = 16, REC = 12 };
static char map[2 * H + 1][64], fig[17][5][6], names[17][9]; static int nfig;
static int open(int c, int r, int d) {          /* for Pac-Man: the door is shut */
    if (c == W) return r == 2 && (d & 1);
    return d == 0 ? map[2 * r][3 * c + 1] == ' ' : d == 1 ? map[2 * r + 1][3 * c] == ' ' : d == 2 ? map[2 * r + 2][3 * c + 1] == ' ' : map[2 * r + 1][3 * c + 3] == ' ';
}
static int stepc(int c, int d) { return (c + (d == 3) - (d == 1) + TW) % TW; }
static int stepr(int r, int d) { return r + (d == 2) - (d == 0); }
typedef struct { int c, r, d, half, x, y, spr, mode; } ent;
static ent E[4], P[4]; static int ents_at, pill_at;
static void readents(void) { for (int i = 0; i < 4; i++) { uint8_t *p = mem.ram + ents_at + REC * i; ent e = { p[0], p[1], p[2], p[3], (int8_t)p[4], p[5], p[6], p[7] }; E[i] = e; } }
/* where a figure must be, from its cell and the dots it has gone */
static void where(ent *e, int *x, int *y) {
    static const int dx[4] = { 0, -1, 0, 1 }, dy[4] = { -1, 0, 1, 0 };
    *x = 6 * e->c + 1; if (e->c == W && e->half && e->d == 3) *x = -5;
    *x += e->half * dx[e->d]; *y = 6 * e->r + 1 + e->half * dy[e->d];
}
static void model(unsigned char m[32][91]) {
    memset(m, 0, 32 * 91);
    for (int r = 0; r <= H; r++) for (int c = 0; c < W; c++) { char w = map[2 * r][3 * c + 1]; if (w != ' ') for (int i = 0; i < 7; i++) if (w != '=' || i % 2) m[6 * r][6 * c + i] = 1; }
    for (int r = 0; r < H; r++) for (int c = 0; c <= W; c++) if (map[2 * r + 1][3 * c] == '|') for (int i = 0; i < 7; i++) m[6 * r + i][6 * c] = 1;
    for (int r = 0; r < H; r++) for (int c = 0; c < W; c++) { int p = mem.ram[pill_at + r * TW + c], q = p == 2; if (p) for (int i = -q; i <= q; i++) for (int k = -q; k <= q; k++) m[6 * r + 3 + i][6 * c + 3 + k] = 1; }
    for (int i = 0; i < 4; i++) for (int y = 0; y < 5; y++) for (int x = 0; x < 5; x++) { int X = E[i].x + x; if (X >= 0 && X < 91) m[E[i].y + y][X] = fig[E[i].spr][y][x] == '#'; }
}
static int number(int x, int y, int n) {
    static const char *f[10] = { ".#.#.##.##.#.#.", ".#.##..#..#.###", "##...#.#.#..###", "##...#.#...###.", "#.##.####..#..#", "####..##...###.", ".###..####.####", "###..#.#..#..#.", "####.#####.####", "####.####..###." };
    int v = 0; for (; n--; x += 4) { int d; for (d = 0; d < 10; d++) { int i; for (i = 0; i < 15 && dot(x + i % 3, y + i / 3) == (f[d][i] == '#'); i++); if (i == 15) break; } if (d == 10) return -1; v = v * 10 + d; }
    return v;
}

/* The player: the first step of the shortest way to a pill (or a fleeing ghost)
 * that no hunting ghost can cut off; without one, away from the ghosts. */
static int player(void) {
    int gd[H][TW], q[H * TW][2], n = 0; for (int r = 0; r < H; r++) for (int c = 0; c < TW; c++) gd[r][c] = 99;
    for (int i = 1; i < 4; i++) if (E[i].mode == 2 || E[i].mode == 1) { int c = E[i].c, r = E[i].r; if (E[i].half) { c = stepc(c, E[i].d); r = stepr(r, E[i].d); } if (r == 2 && c >= 6 && c <= 8) { c = 7; r = 1; } if (gd[r][c]) { gd[r][c] = 0; q[n][0] = c; q[n++][1] = r; } }
    for (int i = 0; i < n; i++) for (int d = 0; d < 4; d++) if (open(q[i][0], q[i][1], d)) { int c = stepc(q[i][0], d), r = stepr(q[i][1], d); if (gd[r][c] == 99) { gd[r][c] = gd[q[i][1]][q[i][0]] + 1; q[n][0] = c; q[n++][1] = r; } }
    int pc = E[0].c, pr = E[0].r; if (E[0].half) { pc = stepc(pc, E[0].d); pr = stepr(pr, E[0].d); }
    int dist[H][TW], first[H][TW]; memset(dist, -1, sizeof dist); dist[pr][pc] = 0; q[0][0] = pc; q[0][1] = pr; n = 1; int safe = -1, sd = -1;
    for (int i = 0; i < n; i++) { int c = q[i][0], r = q[i][1], D = dist[r][c];
        if (i) { int good = mem.ram[pill_at + r * TW + c]; for (int g = 1; g < 4; g++) if (E[g].mode == 3 && E[g].c == c && E[g].r == r) good = 1; if (good) return first[r][c]; if (gd[r][c] - D > sd) { sd = gd[r][c] - D; safe = first[r][c]; } }
        for (int d = 0; d < 4; d++) if (open(c, r, d)) { int a = stepc(c, d), b = stepr(r, d); if (dist[b][a] >= 0 || gd[b][a] <= D + 1) continue; dist[b][a] = D + 1; first[b][a] = i ? first[r][c] : d; q[n][0] = a; q[n++][1] = b; } }
    return safe >= 0 ? safe : (int)(rnd() & 3);
}

static uint8_t pills[TW * H]; static int xscore, prize, eaten;
static void account(void) {
    for (int i = 0; i < TW * H; i++) if (pills[i] != mem.ram[pill_at + i]) { CHECK(!mem.ram[pill_at + i] && i == E[0].r * TW + E[0].c && !E[0].half, "pill %d gone", i); xscore += pills[i] == 2 ? 50 : 10; if (pills[i] == 2) prize = 0; }
    for (int i = 1; i < 4; i++) if (P[i].mode != 4 && E[i].mode == 4) { static const int w[3] = { 200, 400, 800 }; CHECK(prize < 3, "ghost %d eaten", i); xscore += w[prize++]; eaten++; }
    memcpy(P, E, sizeof P); memcpy(pills, mem.ram + pill_at, sizeof pills);
}

int main(int argc, char **argv) {
    const char *lst = argv[2]; rng = atoi(argv[5]); int want = atoi(argv[6]); shots = argc > 7 ? argv[7] : 0; int clumsy = rng & 1;
    if (getenv("BUSY")) busyfor = atoi(getenv("BUSY"));
    FILE *f = fopen(argv[1], "rb"); int len = fread(mem.ram + 0xA40, 1, 0x3000, f); fclose(f); char b[99];
    f = fopen(argv[3], "r"); for (int i = 0; i < 2 * H + 1; i++) { memset(map[i], ' ', 60); if (!fgets(b, sizeof b, f)) return 2; memcpy(map[i], b, strcspn(b, "\n")); } fclose(f);
    f = fopen(argv[4], "r"); for (int row = -1, k = 0; fgets(b, sizeof b, f);) { if (*b == ';') continue; if (*b == '\n') { nfig += k; k = 0; row = -1; continue; }
        int i = 0; for (char *w = strtok(b, " \n"); w; w = strtok(0, " \n"), i++) strcpy(row < 0 ? names[nfig + i] : fig[nfig + i][row], w); k = i; row++; } fclose(f);
    if (shots) { char fn[300]; snprintf(fn, sizeof fn, "%s/music.txt", shots); music = fopen(fn, "w"); }
    pill_at = 0xA40 + len; int memend = pill_at + TW * H + 960; memset(mem.ram + memend, 0xA5, 64);
    ents_at = sym(lst, "ents"); int a_wait = sym(lst, "p_wait"), a_play = sym(lst, "p_late"), a_go = sym(lst, "waitgo"), a_loop = sym(lst, "p_loop"), a_all = sym(lst, "nextlev"), a_die = sym(lst, "die"), a_pause = sym(lst, "pa1"), a_new = sym(lst, "g_life");
    int score = sym(lst, "score"), high = sym(lst, "high"), lives = sym(lst, "lives"), a_dir = sym(lst, "want"), a_pills = sym(lst, "pills");
    int per = 0, npic = 0; unsigned long long play = 0; int turns = 0, fresh = 1, in_wait = 0, games = 0, deaths = 0, levels = 0, xhigh = 0, xlives = 3, xlev = 1, checked = 1, plan = -1, pics = 0, paused = 0, quit = 0, late = 0, frames = 0;
    unsigned long long keyt = 0, turnt = 0, lastloop = 0, sum = 0, longest = 0, s0 = 0, nsent = 0, off = 0, offmax = 0;
    cpu.sp = 0x04A0; cpu.pc = 0xA40; cpu.i = 0; mem.ram[cpu.sp--] = 0x00; mem.ram[cpu.sp--] = 0x20; mem.ram[0x26] = mem.ram[0x4F] = 0x98; memset(lcd, 0x55, sizeof lcd);
    for (;;) {
        int pc = cpu.pc;
        if (pc == 0x2000 && cpu.sp >= 0x04A0) break;
        if (t > (1ull << 42)) { printf("stuck at %04X\n", pc); return 2; }
        if (pc == 0xFF19) { slave(cpu.a); cpu.c = 0; cpu.pc = 0x3001; mem.ram[0x3001] = 0x39; }
        else if (pc == 0xFF16) { cpu.pc = 0x3001; mem.ram[0x3001] = 0x39; }
        else if (pc == a_play) lastloop = 0;
        else if (pc == a_new) { fresh = 1; in_wait = 0; }
        else if (pc == a_loop) {
            if (lastloop && t - lastloop > per + 2500) late++;
            static const int ms[7] = { 120, 112, 104, 97, 91, 85, 80 }; per = 256 * ms[xlev > 7 ? 6 : xlev - 1];
            if (lastloop) { CHECK(t - lastloop > per - 2500, "picture after %.1f ms in level %d", (t - lastloop) / 614.4, xlev); play += t - lastloop; npic++; }
            frames++; lastloop = turnt = t; checked = 0; s0 = sent; paused = 0;
        }
        else if (pc == a_all) { readents(); account(); levels++; xlev++; for (int i = 0; i < TW * H; i++) CHECK(!mem.ram[pill_at + i], "level over with pills left"); }
        else if (pc == a_die) { readents(); account(); deaths++; xlives--; }
        else if (pc == a_pause && !paused) paused = 1;
        else if (pc == a_wait && !checked) {
            checked = 1; turns++; readents();
            unsigned long long d = t - turnt; sum += d; if (d > longest) longest = d; nsent += sent - s0;
            if (fresh) { fresh = 0; memcpy(P, E, sizeof P); static const uint8_t none[TW * H]; if (!memcmp(pills, none, sizeof none) || xscore == 0) memcpy(pills, mem.ram + pill_at, sizeof pills); }
            else for (int i = 0; i < 4; i++) {
                int dx = abs(E[i].x - P[i].x), dy = abs(E[i].y - P[i].y), max = i && (P[i].mode == 4 || E[i].mode == 4) ? 2 : 1;
                CHECK(dx + dy <= max || dx >= 90, "figure %d from %d,%d to %d,%d", i, P[i].x, P[i].y, E[i].x, E[i].y);
            }
            account();
            for (int i = 0; i < 4; i++) {
                ent *e = &E[i]; int x, y; where(e, &x, &y); CHECK(e->x == x && e->y == y, "figure %d at %d,%d, cell %d,%d and %d", i, e->x, e->y, e->c, e->r, e->half);
                if (e->half) CHECK(open(e->c, e->r, e->d) || i && e->c == 7 && (e->r == 1 && e->d == 2 || e->r == 2 && e->d == 0), "figure %d in a wall at cell %d,%d", i, e->c, e->r);
                if (i && e->mode && e->mode < 4) CHECK(abs(e->x - E[0].x) > 3 || abs(e->y - E[0].y) > 3, "Pac-Man and ghost %d touch", i);
                const char *k = names[e->spr]; CHECK(!i ? e->spr < 9 : e->mode == 4 ? !strcmp(k, "eyes") : e->mode == 3 ? k[0] == 'f' || k[0] == 'g' : k[0] == 'g', "figure %d in mode %d is %s", i, e->mode, k);
            }
            unsigned char m[32][91]; model(m);
            for (int y = 0; y < 32; y++) for (int x = 0; x < 91; x++) if (m[y][x] != dot(x, y)) { shot("failed"); CHECK(0, "dot %d,%d is %d, picture %d", x, y, dot(x, y), turns); exit(1); }
            int left = 0; for (int i = 0; i < TW * H; i++) left += mem.ram[pill_at + i] != 0; CHECK(left == mem.ram[a_pills], "%d pills", left);
            CHECK(bcd(score, 3) == xscore, "score %d, not %d", bcd(score, 3), xscore); CHECK(number(95, 1, 6) == xscore, "score on the LCD %d, not %d", number(95, 1, 6), xscore);
            CHECK(number(95, 9, 6) == xhigh, "high score on the LCD"); CHECK(number(111, 17, 2) == xlev, "level on the LCD"); CHECK(mem.ram[lives] == xlives, "lives");
            if (shots && turns % 1700 == 150 && pics++ < 12) { char n[20]; sprintf(n, "turn%06d", turns); shot(n); }
            plan = player(); if (clumsy && rnd() % 30 == 0) plan = rnd() & 3;
            if (turns >= want) quit = 1;
        } else if (pc == a_go && !in_wait) {
            in_wait = 1; if (games) { CHECK(!xlives, "game over with %d lives", xlives); CHECK(number(95, 1, 6) == xscore, "score at the end"); if (xscore > xhigh) xhigh = xscore; CHECK(number(95, 9, 6) == xhigh, "high score"); shot("over"); } else shot("title");
            games++; xscore = 0; xlives = 3; xlev = 1;
        }
        if (t >= keyt) {
            if (key_col >= 0) { key_col = -1; keyt = t + 614 * (10 + rnd() % 20); }
            else if (quit) { key_col = 4; key_row = 1; keyt = t + 614 * 60; }
            else if (in_wait || paused) { key_col = 6; key_row = 1; keyt = t + 614 * 60; }
            else if (plan >= 0) {
                static const int kc[4] = { 2, 3, 5, 3 }, kr[4] = { 1, 3, 2, 4 };
                if (rnd() % 900 == 0) { key_col = 4; key_row = 0; }
                else if (mem.ram[a_dir] != plan) { key_col = kc[plan]; key_row = kr[plan]; }
                keyt = t + 614 * (25 + rnd() % 30);
            }
        }
        int n = step(); t += n;
        if (cpu.i) { off += n; if (off > offmax) offmax = off; } else off = 0;
    }
    for (int i = 0; i < 64; i++) CHECK(mem.ram[memend + i] == 0xA5, "memory after the program changed");
    CHECK(cpu.sp == 0x04A0, "stack %04X at the end", cpu.sp); CHECK(nnotes > 10, "no sound"); CHECK(!cpu.i, "interrupts off at the end"); CHECK(mem.ram[0x26] == mem.ram[0x4F], "LCDCTL at the end");
    printf("%s: %d pictures, %d games, %d deaths, %d levels, %d ghosts eaten, best %d; a picture takes %.1f ms on average, %.1f at most; one every %.1f ms, %d late; %.0f bytes to the LCD; interrupts off for %.1f ms at most; %d notes, waited %.0f ms for the slave\n",
           fails ? "FAILED" : "PASSED", turns, games, deaths, levels, eaten, xhigh, sum / 614.4 / turns, longest / 614.4, play / 614.4 / npic, late, (double)nsent / turns, offmax / 614.4, nnotes, blocked / 614.4);
    return fails != 0;
}

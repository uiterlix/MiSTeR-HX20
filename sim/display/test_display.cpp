// Lockstep test of hx20_display.sv against the HX-20 ROM's own LCD driver:
// random commands go to both, to the display over its serial line, and the
// responses and the complete screen state must stay equal. Then the link
// layer's error handling, and a picture of the text screen.
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <vector>
#include <random>
#include "Vhx20_display.h"
#include "Vhx20_display___024root.h"
#include "verilated.h"
#include "golden.h"
typedef std::vector<uint8_t> bytes;
static Vhx20_display *t;
static long clks;
#define R(x) t->rootp->hx20_display__DOT__##x
static int DIV = 4;                             // clocks per ce_16x
static std::vector<uint8_t> rxq;                // bytes from the display
static int u_busy, u_cnt, u_bit, u_sr;
static void clk() {
    t->ce_16x = (clks % DIV) == 0;
    bool ce = t->ce_16x;
    t->ce_pix = clks & 1;
    t->clk = 0; t->eval(); t->clk = 1; t->eval(); clks++;
    if (ce) {                                   // the master's receiver
        if (!u_busy) { if (!t->txd) { u_busy = 1; u_cnt = 7; u_bit = 0; } }
        else if (u_cnt) u_cnt--;
        else {
            u_cnt = 15;
            if (u_bit == 0) { if (t->txd) u_busy = 0; }
            else if (u_bit < 9) u_sr = u_sr >> 1 | (t->txd ? 0x80 : 0);
            else { if (!t->txd) { puts("FAIL framing"); exit(1); } rxq.push_back(u_sr); u_busy = 0; }
            u_bit++;
        }
    }
}
static void bitn(int v) { t->rxd = v; for (int i = 0; i < 16 * DIV; i++) clk(); }
static void tx(uint8_t b) { bitn(0); for (int i = 0; i < 8; i++) bitn(b >> i & 1); bitn(1); }
static int rx(int bits = 4000) {                // next byte, or -1 on time-out
    for (long i = 0; i < (long)bits * 16 * DIV && rxq.empty(); i++) clk();
    if (rxq.empty()) return -1;
    int b = rxq.front(); rxq.erase(rxq.begin()); return b;
}
static int fails;
static void want(const char *what, int got, int exp) {
    if (got != exp) { printf("FAIL %s: got %02X, want %02X\n", what, got, exp); if (++fails > 5) exit(1); }
}
static void block(int first, const bytes &b, int last, int bad = 0) {
    uint8_t s = first; tx(first);
    for (uint8_t c : b) { tx(c); s += c; }
    if (last >= 0) { tx(last); s += last; }
    tx(uint8_t(-s + bad));
}
static void select(int did = 0x30, int exp = 6) {
    tx(4); tx(0x31); tx(did); tx(0x20); tx(5); want("select", rx(exp < 0 ? 40 : 4000), exp);
}
static bytes response(int fnc) {
    tx(4);
    int h[7], s = 0; for (int &x : h) { x = rx(); s += x; }
    want("resp SOH", h[0], 1); want("resp FMT", h[1], 1); want("resp DID", h[2], 0x20);
    want("resp SID", h[3], 0x30); want("resp FNC", h[4], fnc); want("resp HCS", s & 255, 0);
    tx(6);
    s = rx(); want("resp STX", s, 2);
    bytes r; for (int i = 0; i <= h[5]; i++) { r.push_back(rx()); s += r.back(); }
    int e = rx(); want("resp ETX", e, 3); s += e; s += rx(); want("resp CKS", s & 255, 0);
    tx(6); want("resp EOT", rx(), 4); tx(4);
    return r;
}
static bytes cmd(const bytes &p) {
    select();
    block(1, bytes{0, 0x30, 0x20, p[0], uint8_t(p.size() - 2)}, -1); want("header", rx(), 6);
    block(2, bytes(p.begin() + 1, p.end()), 3); want("text", rx(), 6);
    return p[0] & 0x40 ? bytes() : response(p[0]);
}
static void dut_state(state *s) {
    s->vw = R(vw); s->vh = R(vh); s->wx = R(wx); s->wy = R(wy); s->cx = R(cx); s->cy = R(cy); s->curs = R(cur_on);
    for (int i = 0; i < (s->vw + 1) * (s->vh + 1); i++) s->text[i] = R(text)[i];
    for (int i = 0; i <= s->vh; i++) s->cont[i] = R(cont)[i];
}
static void show(const char *n, const state &s) {
    printf("%s vw=%d vh=%d w=%d,%d c=%d,%d cur=%d\n", n, s.vw, s.vh, s.wx, s.wy, s.cx, s.cy, s.curs);
    for (int y = 0; y <= s.vh; y++) printf("%c|%.*s|\n", s.cont[y] ? '+' : ' ', s.vw + 1, s.text + y * (s.vw + 1));
}
static state g, d, before;
static void both(const bytes &p, long n) {
    uint8_t gr[256]; golden_state(&before);
    golden_cmd(p.data(), p.size(), gr);
    bytes r = cmd(p);
    golden_state(&g); dut_state(&d);
    int cells = (g.vw + 1) * (g.vh + 1);
    bool ok = g.vw == d.vw && g.vh == d.vh && g.wx == d.wx && g.wy == d.wy && g.cx == d.cx && g.cy == d.cy &&
              g.curs == d.curs && !memcmp(g.text, d.text, cells) && !memcmp(g.cont, d.cont, g.vh + 1);
    size_t nr = 0;
    switch (p[0]) { case 0x88: case 0x89: case 0x8A: case 0x8C: case 0x8E: case 0x92: nr = 2; break;
        case 0x8D: case 0x8F: nr = 1; break; case 0x91: case 0x98: nr = 4; break; case 0x97: nr = p[3]; break; }
    if (nr && (r.size() != nr || memcmp(r.data(), gr, nr))) ok = false;
    if (p[0] == 0xC7 || p[0] == 0xC8 || p[0] == 0xCA)
        for (int y = 0; y < 32; y++) for (int x = 0; x < 120; x++)
            if (golden_dots[y][x] != R(dots)[y << 7 | x]) { ok = false; printf("dot %d,%d: rom %d\n", x, y, golden_dots[y][x]); }
    if (!ok) {
        printf("FAIL command %ld:", n); for (uint8_t c : p) printf(" %02X", c);
        printf("\nresponse rom:"); for (size_t i = 0; i < nr && i < 8; i++) printf(" %02X", gr[i]);
        printf(" display:"); for (size_t i = 0; i < r.size() && i < 8; i++) printf(" %02X", r[i]); puts("");
        show("before", before); show("rom", g); show("display", d); exit(1);
    }
}
static void reset(int small, int wide) {
    t->tb_small = small; t->wide = wide; t->reset = 1; for (int i = 0; i < 20; i++) clk();
    t->reset = 0; for (int i = 0; i < 20000; i++) clk();
}
static void picture(const char *fn) {
    std::vector<uint8_t> img(1280 * 480 * 3, 12); int gx1 = 0, gy1 = 0, bad = 0;
    long area = 0;
    for (int f = 0; f < 2; f++) for (int y = 0; y < 525; y++) for (int x = 0; x < 800; x++) {
        t->hcnt = x; t->vcnt = y;
        while (true) { clk(); if (!(clks & 1)) break; }
        if (f && x < 640 && y < 480 && t->vid_area) {
            area++;
            static const uint32_t mc[8] = {0x07FF00, 0xFFFF00, 0x3B08FF, 0xCC003B, 0xFFFFFF, 0x07E399, 0xFF1CFF, 0xFF8100};
            int X = x - 2 - (t->wide && !R(gfx) ? 80 : 64), Y = y - 84;
            for (int half = 0; half < 2; half++) {          // as HX20.sv does it
                int g = half ? t->vid_gap1 : t->vid_gap0, e;
                uint32_t c = t->vid_col ? mc[t->vid_code] : !t->vid_on ? 0x8A8A85 : g & 2 ? 0x585855 : g ? 0x40403D : 0x272725;
                for (int k = 0; k < 3; k++) img[(y * 1280 + 2 * x + half) * 3 + k] = c >> (16 - 8 * k);
                if (t->vid_col || !t->vid_on) continue;
                // The gap: the last quarter of a dot of 4 x 4 steps; of a dot of two
                // lines the second line, fainter, and of one step its right half.
                if (R(gfx)) e = (X & 3) == 3 || (Y & 3) == 3 ? 2 : 0;
                else e = t->wide ? (half || (Y & 1)) : half && (X & 1) ? 2 : Y & 1;
                if ((g & 2 ? 2 : g) != e && !bad++) { gx1 = x; gy1 = y; }
            }
            if (R(gfx)) {                                   // every pixel shows its dot
                int X = x - 2 - 64, Y = y - 84, h = R(gmono) ? 4 : 6, v = 0;
                if (X >= 0 && X < 512 && Y >= 0 && Y < 384) v = R(dots)[(Y / h) << 7 | X / 4];
                if (t->vid_code != (R(css) << 2 | v) || t->vid_col == R(gmono)) { if (!bad++) { gx1 = x; gy1 = y; } }
            }
        }
    }
    want("picture area", area == (long)(t->wide && !R(gfx) ? 488 : 520) * 392, 1);
    if (bad) { printf("%d wrong pixels, first %d,%d\n", bad, gx1, gy1); want("picture", 1, 0); }
    FILE *o = fopen(fn, "wb"); fprintf(o, "P6 1280 480 255\n"); fwrite(img.data(), 1, img.size(), o); fclose(o);
}
static void print(const char *s) { for (; *s; s++) cmd({0x92, uint8_t(*s)}); }
int main(int argc, char **argv) {
    const char *rom = argv[1]; long n = argc > 2 ? atol(argv[2]) : 20000; unsigned seed = argc > 3 ? atoi(argv[3]) : 1;
    const char *dir = argc > 4 ? argv[4] : ".";
    t = new Vhx20_display; t->rxd = 1; t->enable = 1; t->rom_ready = 0;
    if (golden_init(rom)) { puts("cannot read the ROM"); return 1; }
    FILE *f = fopen(rom, "rb"); fseek(f, 0x7800, 0);
    t->reset = 1;
    for (int i = 0; i < 2048; i++) { t->rom_wr = 1; t->rom_addr = i; t->rom_data = fgetc(f); clk(); }
    t->rom_wr = 0; t->rom_ready = 1; fclose(f);
    reset(1, 0);
    cmd({0x93, 0, 2, 0});                                   // two colours, as the LCD
    // ---- lockstep
    std::mt19937 g0(seed); auto rnd = [&](int k) { return int(g0() % k); };
    bytes ctl{9, 0x1E, 0x1D, 0x1C, 0x1F, 0x10, 0x13, 4, 0x11, 1, 6, 0x12, 0x12, 0x12, 0xB, 0xC, 0x1A, 5, 8, 8, 8, 0xD, 0xA, 0xA, 0x16, 0x17, 0, 7, 0x1B};
    long i = 0;
    for (; i < n; i++) {
        if (i % 1000 == 0) {
            both({0x87, uint8_t(19 + (rnd(3) ? rnd(30) : 0)), uint8_t(3 + (rnd(3) ? rnd(12) : 0)), 0x40, 0}, i);
            // Margin 0 is left out: the ROM then lets the cursor leave the window
            // (column 255) and writes the next character 255 bytes off. The
            // display writes it at the cursor. BASIC uses margin 3.
            both({0xC3, uint8_t(1 + rnd(9))}, i); both({0xC4, uint8_t(1 + rnd(20)), uint8_t(1 + rnd(4))}, i);
            both({uint8_t(rnd(4) ? 0xC6 : 0xC5), 0}, i); both({0x92, 0x16}, i);
        }
        if (rnd(4) == 0) {                                  // graphics
            auto co = [&](int m) { int v = rnd(8) ? rnd(m) : rnd(3) ? rnd(m + 200) : rnd(4000); if (rnd(20) == 0) v = -rnd(300); return v & 0xFFFF; };
            int a = co(120), b = co(32), c = co(120), e = co(32), col = rnd(3) ? 1 + rnd(7) : 0;
            #define W(v) uint8_t((v) >> 8), uint8_t(v)
            switch (rnd(6)) {
            case 0: both({0xC7, W(a), W(b), uint8_t(col)}, i); break;
            case 1: both({0x8F, W(a), W(b)}, i); break;
            case 2: if (!rnd(10)) both({0xCA, 0}, i); break;
            default: both({0xC8, W(a), W(b), W(c), W(e), uint8_t(col)}, i);
            }
            continue;
        }
        int k = rnd(100); uint8_t w = 0x92 + (rnd(2) ? 6 : 0);
        if (k < 45) both({w, uint8_t(rnd(6) ? 0x21 + rnd(0x5E) : 0x20)}, i);
        else if (k < 80) both({w, ctl[rnd(ctl.size())]}, i);
        else if (k < 88) both({0xC2, uint8_t(rnd(52)), uint8_t(rnd(18))}, i);
        else if (k < 90) both({0xC0, uint8_t(rnd(52)), uint8_t(rnd(18))}, i);
        else if (k < 92) both({0xC9, uint8_t(rnd(g.vh + 1))}, i);
        else if (k < 94) { int c = 1 + rnd(40); both({0x97, uint8_t(rnd(20)), uint8_t(rnd(2)), uint8_t(c)}, i); }
        else { static const uint8_t q[] = {0x88, 0x89, 0x8A, 0x8C, 0x8D, 0x8E, 0x91}; bytes p(6, 0); p[0] = q[rnd(7)]; p.resize(2); both(p, i); }
    }
    printf("lockstep: %ld commands equal\n", i);
    // ---- link errors
    reset(0, 0);
    select(0x31, -1);                                       // another device: silence
    cmd({0x92, 'A'});
    select();
    block(1, {0, 0x30, 0x20, 0x92, 0}, -1, 1); want("bad header", rx(), 0x15);
    block(1, {0, 0x30, 0x20, 0x92, 0}, -1);    want("header again", rx(), 6);
    tx(5);                                     want("ENQ repeats", rx(), 6);
    block(2, {'B'}, 3, 1);                     want("bad text", rx(), 0x15);
    block(2, {'B'}, 3);                        want("text again", rx(), 6);
    { bytes r = response(0x92); want("cursor after AB", r[0], 2); }
    {   // the master refuses each block of the answer once: sent again, equal
        auto take = [&](int k) { bytes b; for (int j = 0; j < k; j++) b.push_back(rx()); return b; };
        select(); block(1, {0, 0x30, 0x20, 0x8C, 0}, -1); rx(); block(2, {0}, 3); rx(); tx(4);
        bytes h1 = take(7); tx(0x15); bytes h2 = take(7); want("answer header again", h1 == h2, 1); tx(6);
        bytes t1 = take(5); tx(0x15); bytes t2 = take(5); want("answer text again", t1 == t2, 1);
        want("answer STX", t1[0], 2); want("answer column", t1[1], 2);
        tx(6); want("answer EOT", rx(), 4); tx(4);
    }
    select(); block(1, {0, 0x30, 0x20, 0xC2, 1}, -1); rx(); tx(2); tx(5);   // stops half way
    for (int k = 0; k < 4500; k++) bitn(1);
    want("silent after stop", (int)rxq.size(), 0);
    { bytes r = cmd({0x8C, 0}); want("alive after stop", r[0], 2); }
    want("text A", R(text)[0], 'A'); want("text B", R(text)[1], 'B');
    { bytes r = cmd({0x87, 255, 255, 0, 0}); want("too large", r[0], 0xFF); r = cmd({0x88, 0}); want("size kept", r[0], 31); want("size kept", r[1], 15); }
    { bytes r = cmd({0x87, 127, 127, 0, 0}); want("128x128", r[0], 0); }
    // ---- graphics modes
    { bytes r = cmd({0x93, 1, 1, 0}); want("text and graphics refused", r[0], 0xFF); r = cmd({0x93, 0, 3, 0}); want("no mode 3", r[0], 0xFF);
      want("still text", R(gfx), 0); r = cmd({0x93, 1, 0, 0}); want("text mode", r[0], 0); }
    { bytes r = cmd({0x93, 0, 1, 6}); want("colour mode", r[0], 0); want("shown", R(gfx), 1);
      for (int k = 0; k < 16384; k++) if (R(dots)[k] != 2) { want("background", R(dots)[k], 2); break; }
      for (int y = 0; y < 96; y++) {                        // N -> 2N\3
          cmd({0xC7, 0, uint8_t(y), 0, uint8_t(y), 1}); want("row", R(dots)[(2 * y / 3) << 7 | y], 1);
          r = cmd({0x8F, 0, uint8_t(y), 0, uint8_t(y)}); want("point", r[0], 1);
      }
      r = cmd({0x8F, 0, 127, 0, 95}); want("last dot", r[0], 2); r = cmd({0x8F, 0, 0, 0, 96}); want("below", r[0], 0xFF);
      r = cmd({0x8F, 0, 128, 0, 0}); want("beside", r[0], 0xFF); r = cmd({0x8F, 1, 0, 0, 0}); want("beside", r[0], 0xFF);
      cmd({0xC8, 0, 0, 0, 3, 0, 127, 0, 3, 3}); for (int x = 0; x < 128; x++) want("line", R(dots)[2 << 7 | x], 3);
      cmd({0xCA, 3}); want("cleared", R(dots)[63 << 7 | 127], 3); }
    // ---- unplugged
    t->enable = 0; for (int k = 0; k < 100; k++) clk(); select(0x30, -1); t->enable = 1; for (int k = 0; k < 20000; k++) clk();
    // ---- pictures
    char fn[512];
    for (int m = 1; m <= 3; m++) {                          // colour, two colours, colour on the wide screen
        reset(0, m == 3);
        cmd({0x93, 0, uint8_t(m == 2 ? 2 : 1), 0}); if (m == 3) cmd({0xCF, 1});
        auto line = [&](int a, int b, int c, int e, int col) { cmd({0xC8, 0, uint8_t(a), 0, uint8_t(b), 0, uint8_t(c), 0, uint8_t(e), uint8_t(col)}); };
        line(0, 0, 127, 0, 3); line(127, 0, 127, 95, 3); line(127, 95, 0, 95, 3); line(0, 95, 0, 0, 3);
        for (int k = 0; k < 8; k++) line(10, 90, 20 + 14 * k, 8, 1 + k % 3);
        snprintf(fn, sizeof fn, "%s/graphics%d.ppm", dir, m); picture(fn);
    }
    for (int wide = 0; wide < 2; wide++) {
        reset(0, wide);
        bytes r = cmd({0x89, 0}); want("cols", r[0], wide ? 79 : 31); want("rows", r[1], wide ? 23 : 15);
        for (int c = 0x20; c < 0xA0; c++) if (c != 0x7F) cmd({0x92, uint8_t(c)});
        print("\r\n"); cmd({0xD4, 2}); print("[\\]{|}~ SET 2\r\n10 PRINT \"HELLO\"");
        for (int k = 0; k < 20000; k++) clk();
        snprintf(fn, sizeof fn, "%s/screen%d.ppm", dir, wide ? 80 : 32); picture(fn);
    }
    printf("%s, %ld clocks\n", fails ? "FAILED" : "all passed", clks);
    return fails != 0;
}

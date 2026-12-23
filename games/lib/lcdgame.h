/* For the tests of the LCD games from RALLY on: the HX-20's CPU (hex20's core) with a
 * simulated LCD, keyboard, slave CPU and clock. BUSY, if set, is how long the LCD
 * is busy after each byte, in cycles. */
static hd6301_t cpu; static mem_t mem; static unsigned long long t; static unsigned held;   /* keys down, bits of K_ */
#include "../pacman/test/common.h"
static uint8_t lcd[6][128]; static int ptr[6], armed[6], clocks = 8, busyfor; static unsigned long long ready, sent;
static void lcdbyte(uint8_t v) {
    int ctl = mem.ram[0x26], c = (ctl & 7) - 1; CHECK(c >= 0 && c < 6, "LCD byte for chip %d", c + 1); CHECK(clocks == 8, "LCD byte after %d clocks", clocks); clocks = 0; sent++;
    if (ctl & 8) { if (armed[c]) { ptr[c] = v & 127; CHECK((v & 63) < 40, "LCD address %02X", v); armed[c] = 0; } else { CHECK(v == 0x64, "LCD command %02X", v); armed[c] = 1; } }
    else { CHECK((ptr[c] & 63) < 40, "LCD column %d", ptr[c]); lcd[c][ptr[c]++ & 127] = v; }
}
static int byteat(int p, int x) { return lcd[p / 2 * 3 + x / 40][(p & 1 ? 64 : 0) + x % 40]; }
uint8_t mem_read(mem_t *m, uint16_t a) {
    static const unsigned char kc[8] = { 2, 3, 5, 3, 6, 4, 4, 2 }, kr[8] = { 1, 3, 2, 4, 1, 0, 1, 3 };
    if (a == 0x09) return t >> 8; if (a == 0x0A) return t;
    if (a == 0x2A || a == 0x2B) { CHECK(t >= ready, "LCD clock while busy"); if (++clocks == 8) ready = t + busyfor; return 0; }
    if (a == 0x22 || a == 0x28) { int v = 0xFF; if (a == 0x22) for (int i = 0; i < 8; i++) if (held >> i & 1 && !(m->ram[0x20] >> kc[i] & 1)) v &= ~(1 << kr[i]); if (a == 0x28 && t < ready) v &= 127; return v; }
    return m->ram[a];
}
void mem_write(mem_t *m, uint16_t a, uint8_t v) { if (a == 0x26) CHECK(t >= ready && clocks == 8, "LCD chip changed while busy"); m->ram[a] = v; if (a == 0x2A) lcdbyte(v); }
static const char *lst; static int S(const char *n) { return sym(lst, n); }
static int w(int a) { return mem.ram[a] << 8 | mem.ram[a + 1]; }
static void picture(const char *dir, int n) {
    char fn[300]; snprintf(fn, sizeof fn, "%s/r%05d.pgm", dir, n); FILE *o = fopen(fn, "wb"); fprintf(o, "P5 480 128 255\n");
    for (int y = 0; y < 128; y++) for (int x = 0; x < 480; x++) { int d = byteat(y / 32, x / 4) >> (y / 4 & 7) & 1; fputc(d && x % 4 != 3 && y % 4 != 3 ? 35 : 145, o); } fclose(o);
}

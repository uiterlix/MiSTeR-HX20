/* The HX-20 ROM's own LCD driver as the reference for hx20_display.sv.
 *
 * Runs the ROM's screen command routine ($D850) on hex20's HD6301 core
 * (https://github.com/kobolt/hex20, hd6301.c), with only the routines that
 * talk to the LCD hardware stubbed. */
#include <string.h>
#include <stdlib.h>
#include "hd6301.h"
#include "golden.h"

static hd6301_t cpu;
static mem_t mem;
#define PKT 0x0300

uint8_t mem_read(mem_t *m, uint16_t a) { return m->ram[a]; }
void mem_write(mem_t *m, uint16_t a, uint8_t v) { if (a < 0x8000) m->ram[a] = v; }

int golden_init(const char *rom) {
    FILE *f = fopen(rom, "rb");
    if (!f || fread(mem.ram + 0x8000, 1, 0x8000, f) != 0x8000) return -1;
    fclose(f);
    static const uint16_t stub[] = { 0xFF49, 0xFF52, 0xFF55, 0xFF58, 0xFED4 };
    for (unsigned i = 0; i < sizeof stub / sizeof *stub; i++) mem.ram[stub[i]] = 0x39;
    /* The two "draw a character at X" routines return the next position in X
     * (as at $F4D9): XGDX INCA CMPA #20 BNE CLRA INCB ANDB #3 XGDX RTS. */
    static const uint8_t next[] = { 0x18,0x4C,0x81,0x14,0x26,0x04,0x4F,0x5C,0xC4,0x03,0x18,0x39 };
    static const uint8_t jmp[] = { 0x7E, 0x21, 0x00 };
    memcpy(mem.ram + 0x2100, next, sizeof next);
    memcpy(mem.ram + 0xFF4C, jmp, 3);
    memcpy(mem.ram + 0xFF5B, jmp, 3);
    mem.ram[0x27D] = 9;                 /* scroll speed: no delay */
    return 0;
}

uint8_t golden_dots[32][120];

void golden_cmd(const uint8_t *p, int len, uint8_t *resp) {
    if (p[0] == 0xCA) { memset(golden_dots, 0, sizeof golden_dots); return; }
    memcpy(mem.ram + PKT, p, len);
    cpu.sp = 0x04A0; cpu.x = PKT; cpu.pc = 0xD850; cpu.i = 1;
    mem.ram[cpu.sp--] = 0x00; mem.ram[cpu.sp--] = 0x20;  /* return to $2000 */
    for (long n = 0; cpu.pc != 0x2000; n++) {
        /* Dots: the ROM has checked the coordinates and is about to talk to the
         * LCD controllers. Reading, it gets the dot in bit 7 of port $28. */
        uint8_t *q = mem.ram + PKT;
        if (cpu.pc == 0xD974) golden_dots[q[4]][q[2]] = q[5] != 0;
        if (cpu.pc == 0xD989) mem.ram[0x28] = golden_dots[q[4]][q[2]] << 7;
        hd6301_execute(&cpu, &mem);
        if (n > 50000000) { fprintf(stderr, "golden: stuck at %04X\n", cpu.pc); exit(2); }
    }
    memcpy(resp, mem.ram + PKT + 1, 256);
}

static int w16(int a) { return mem.ram[a] << 8 | mem.ram[a + 1]; }
void golden_state(struct state *s) {
    int base = w16(0x270), off = w16(0x274) - base;
    s->vw = mem.ram[0x276]; s->vh = mem.ram[0x277];
    s->wx = off % (s->vw + 1); s->wy = off / (s->vw + 1);
    s->cx = mem.ram[0x278]; s->cy = mem.ram[0x279];
    s->curs = (mem.ram[0x280] >> 6) & 1;
    memcpy(s->text, mem.ram + base, (s->vw + 1) * (s->vh + 1));
    for (int i = 0; i <= s->vh; i++) s->cont[i] = mem.ram[w16(0x272) + 1 + i] != 0;
}

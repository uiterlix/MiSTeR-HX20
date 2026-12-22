/* What the tests of both versions of PACMAN share: symbols of the listing, the
 * slave CPU that makes the sound, one instruction of the CPU. The including
 * file defines cpu, mem and t. */
static int sym(const char *lst, const char *name) {
    static char line[400]; FILE *f = fopen(lst, "r"); size_t n = strlen(name);
    while (fgets(line, sizeof line, f)) if (strlen(line) > 18 && !strncmp(line + 18, name, n) && (line[18 + n] == ' ' || line[18 + n] == '\n')) { fclose(f); return strtol(line, 0, 16); }
    fprintf(stderr, "no %s in the listing\n", name); exit(2);
}
static int fails;
#define CHECK(c, ...) do { if (!(c)) { printf("FAIL "); printf(__VA_ARGS__); puts(""); if (++fails > 5) exit(1); } } while (0)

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

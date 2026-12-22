// The TF-20 against its own software: boots the real ROM and system disk and
// talks to it over the serial line as the HX-20 does.
//   test_tf20 <tf20.rom> <boot disk image, 327680 bytes> <work directory> <part>
// Parts, independent of each other: boot, files, format.
#include "Vtf20.h"
#include "verilated.h"
#include <cstdio>
#include <cstdlib>
#include <cstring>
#include <string>
#include <vector>
typedef unsigned char u8;
typedef std::vector<u8> bytes;

static Vtf20 *t;
#ifndef KHZ
#define KHZ 10000                        // the clock; the core's is 50000, five times slower to simulate
#endif
static unsigned long long now;            // clocks
double sc_time_stamp() { return now * 1000.0 / KHZ; }        // $time in us
static double ms() { return now / (double)KHZ; }
static int fails;
#define CHECK(c, ...) do { if (!(c)) { fails++; printf("FAIL %s:%d ", __FILE__, __LINE__); printf(__VA_ARGS__); puts(""); } } while (0)

// ------------------------------------------------------------ the SD card
struct Drive { bytes img; int state = 0; unsigned wait = 0, pos = 0, len = 0, lba = 0; bool wr = false; int nrd = 0, nwr = 0; } drv[2];
static unsigned sd_latency = KHZ / 2;     // 0.5 ms
static int sd_owner = -1;
static void sd_model() {
    t->sd_buff_wr = 0;
    for (int d = 0; d < 2; d++) {
        Drive &x = drv[d];
        if (x.state == 0) {
            if (sd_owner < 0 && ((t->sd_rd >> d & 1) || (t->sd_wr >> d & 1))) {
                sd_owner = d; x.wr = t->sd_wr >> d & 1; x.lba = t->sd_lba[d];
                x.len = (t->sd_blk_cnt[d] + 1) * 512; x.pos = 0; x.wait = sd_latency; x.state = 1;
                (x.wr ? x.nwr : x.nrd)++;
            }
        } else if (x.state == 1) {
            if (--x.wait == 0) { x.state = 2; t->sd_ack |= 1 << d; t->sd_buff_addr = 0; x.wait = KHZ / 1250; }
        } else {                          // one byte per 0.8 us
            if (x.wait == KHZ / 2500) {
                size_t a = x.lba * 512ull + x.pos;
                if (!x.wr) { t->sd_buff_dout = a < x.img.size() ? x.img[a] : 0; t->sd_buff_wr = 1; }
                else if (a < x.img.size()) x.img[a] = t->sd_buff_din[d];
            }
            if (--x.wait == 0) {
                x.wait = KHZ / 1250;
                if (++x.pos == x.len) { x.state = 0; sd_owner = -1; t->sd_ack &= ~(1 << d); }
                else t->sd_buff_addr = x.pos;
            }
        }
    }
}

// ------------------------------------------------- the HX-20's serial port
static bytes txq, rxq; static size_t txp;
static int tb = -1, tc, tsr, rb = -1, rc, rsr;
static bool trace;
static void uart() {                       // at 16 x 38400 Hz
    if (tb < 0 && txp < txq.size()) { tsr = txq[txp++] << 1 | 0x200; tb = 0; tc = 0; }
    if (tb >= 0) { t->rxd = tsr >> tb & 1; if (++tc == 16) { tc = 0; if (++tb == 10) tb = -1; } }
    else t->rxd = 1;
    if (rb < 0) { if (!t->txd) { rb = 0; rc = 8; rsr = 0; } }
    else if (--rc == 0) {
        rc = 16;
        if (rb == 0 && t->txd) rb = -1;
        else { rsr |= t->txd << rb; if (++rb == 10) { rb = -1; if (rsr & 0x200) rxq.push_back(rsr >> 1); else printf("framing error at %.1f ms\n", ms()); } }
    }
}
static void clk() {
    static unsigned acc;
    acc += 6144; bool ce = acc >= KHZ * 10; if (ce) acc -= KHZ * 10;
    t->ce_16x = ce;
    if (ce) uart();
    sd_model();
    t->clk = 1; t->eval(); t->clk = 0; t->eval(); now++;
}
static void run(double m) { unsigned long long e = now + (unsigned long long)(m * KHZ); while (now < e) clk(); }

// -1: nothing within the time
static int get(double m) {
    unsigned long long e = now + (unsigned long long)(m * KHZ);
    while (rxq.empty()) { if (now >= e) return -1; clk(); }
    int c = rxq[0]; rxq.erase(rxq.begin()); return c;
}
static void put(const bytes &b) { txq.insert(txq.end(), b.begin(), b.end()); while (txp < txq.size() || tb >= 0) clk(); }

// The HX-20 pauses after the EOT ($F057), and the TF-20 takes no select
// without that pause (its program at 111F).
static bool select(int did, double wait) { rxq.clear(); put({4}); run(1.2); put({0x31, (u8)did, 0x20, 5}); return get(wait) == 6; }
static bool block(bytes b) { u8 s = 0; for (u8 c : b) s += c; b.push_back(-s); put(b); return get(3000) == 6; }

static bytes answer(int fnc, double wait, double t0);

// One command; the answer's data. Empty: failed.
static bytes command(int fnc, const bytes &data, double wait = 60000) {
    double t0 = ms();
    if (!select(0x31, 500)) { printf("  fnc %02X: no answer to select\n", fnc); return {}; }
    if (!block({1, 0, 0x31, 0x20, (u8)fnc, (u8)(data.size() - 1)})) { printf("  fnc %02X: header refused\n", fnc); return {}; }
    bytes x = {2}; x.insert(x.end(), data.begin(), data.end()); x.push_back(3);
    if (!block(x)) { printf("  fnc %02X: text refused\n", fnc); return {}; }
    put({4});
    return answer(fnc, wait, t0);
}

static bytes answer(int fnc, double wait, double t0) {
    bytes h; u8 s = 0;
    for (int i = 0; i < 7; i++) { int c = get(i ? 100 : wait); if (c < 0) { printf("  fnc %02X: no header, byte %d\n", fnc, i); return {}; } h.push_back(c); s += c; }
    // (An answer that follows another has the IDs swapped once more: the
    // TF-20 swaps them in place each time.)
    bool ids = (h[2] == 0x20 && h[3] == 0x31) || (h[2] == 0x31 && h[3] == 0x20);
    if (s || h[0] != 1 || h[1] != 1 || !ids || h[4] != fnc) { printf("  fnc %02X: bad header", fnc); for (u8 c : h) printf(" %02X", c); puts(""); return {}; }
    put({6});
    bytes d; s = 0; int n = h[5] + 1;
    for (int i = 0; i < n + 3; i++) { int c = get(1000); if (c < 0) { printf("  fnc %02X: text stops at %d\n", fnc, i); return {}; } d.push_back(c); s += c; }
    if (s || d[0] != 2 || d[n + 1] != 3) { printf("  fnc %02X: bad text\n", fnc); return {}; }
    put({6});
    int c = get(1000);
    CHECK(c == 4, "fnc %02X ends with %d, not EOT", fnc, c);
    if (trace) printf("  fnc %02X: %zu bytes in %.0f ms, code %02X\n", fnc, d.size() - 3, ms() - t0, d[1]);
    return bytes(d.begin() + 1, d.begin() + 1 + n);
}

static bytes load(const std::string &p) {
    bytes b; FILE *f = fopen(p.c_str(), "rb"); if (!f) { perror(p.c_str()); exit(2); }
    int c; while ((c = getc(f)) != EOF) b.push_back(c); fclose(f); return b;
}
static void save(const std::string &p, const bytes &b) { FILE *f = fopen(p.c_str(), "wb"); fwrite(b.data(), 1, b.size(), f); fclose(f); }
static bytes str(const char *s) { return bytes(s, s + strlen(s)); }
static bytes cat(bytes a, const bytes &b) { a.insert(a.end(), b.begin(), b.end()); return a; }

static void mount(int d, const bytes &img, bool ro) {
    drv[d].img = img; t->img_size = img.size(); t->img_readonly = ro; t->img_mounted = 1 << d; clk(); t->img_mounted = 0; clk();
}
static void power_on() { t->reset = 1; run(1); t->reset = 0; }
static void wait_ready(const char *what) {
    double t0 = ms();
    while (!select(0x31, 20)) if (ms() - t0 > 60000) { CHECK(0, "%s: no answer within 60 s", what); exit(1); }
    printf("%s: answers after %.0f ms\n", what, ms() - t0);
}

// A file of the image, as TFDOS lays it out: 2 KB blocks with 8-bit numbers,
// counted from cylinder 4, where the directory is.
static bytes disk_file(const bytes &img, const char *name83) {
    const size_t D = 0x8000; bytes out;
    // One entry for two 16 KB extents: byte 12 bit 0 set, the first is full.
    for (int ext = 0; ; ext++) {
        bool found = false;
        for (int e = 0; e < 64; e++) {
            const u8 *p = &img[D + 32 * e];
            bool same = p[0] == 0 && p[12] >> 1 == ext;    // bit 7 of the letters: attributes
            for (int i = 0; i < 11; i++) same &= (p[1 + i] & 0x7F) == name83[i];
            if (same) {
                found = true;
                int recs = (p[12] & 1) * 128 + p[15];
                for (int r = 0; r < recs; r++) { size_t a = D + p[16 + r / 16] * 2048 + (r % 16) * 128; out.insert(out.end(), &img[a], &img[a] + 128); }
                if (recs != 256) return out;
            }
        }
        if (!found) return out;
    }
}

int main(int argc, char **argv) {
    setvbuf(stdout, nullptr, _IOLBF, 0);
    trace = getenv("TRACE");
    if (getenv("SD_MS")) sd_latency = atof(getenv("SD_MS")) * KHZ;
    bytes rom = load(argv[1]), boot = load(argv[2]); std::string work = argv[3], part = argv[4];
    t = new Vtf20; t->rxd = 1; t->reset = 1;
    for (int i = 0; i < 2048; i++) { t->rom_wr = 1; t->rom_addr = i; t->rom_data = rom[i]; clk(); }
    t->rom_wr = 0;
    bytes boot80 = disk_file(boot, "BOOT80  SYS"), dbasic = disk_file(boot, "DBASIC  SYS");
    printf("on the disk: BOOT80.SYS %zu, DBASIC.SYS %zu bytes\n", boot80.size(), dbasic.size());

    if (part == "boot") {
    // --- without a disk it waits, and boots when one is put in
    power_on();
    run(3000);
    CHECK(!select(0x31, 100), "answers without a disk");
    mount(0, boot, false);
    wait_ready("disk put in");

    // --- what the HX-20's ROM and BOOT80 do at BASIC start
    bytes d = command(0x80, {0x80});
    CHECK(d.size() == 256 && d[0] == 0 && std::equal(d.begin() + 1, d.end(), boot80.begin()), "BOOT80 differs (%zu bytes)", d.size());
    d = command(0x81, cat(str("DBASIC  SYS"), {1, 0x7F}));
    CHECK(d.size() == 3 && d[0] == 0, "open DBASIC: %zu bytes", d.size());
    unsigned size = d.size() == 3 ? d[1] << 8 | d[2] : 0;
    bytes got;
    for (unsigned i = 0; i < (size + 127) / 128; i++) {
        d = command(0x83, {(u8)(i >> 8), (u8)i});
        if (d.size() != 131) { CHECK(0, "block %u: %zu bytes", i, d.size()); break; }
        got.insert(got.end(), d.begin() + 2, d.begin() + 130);
    }
    got.resize(size);
    printf("DBASIC loaded: %u bytes\n", size);
    save(work + "/dbasic.got", got);
    // The disk holds a relocatable file: 256-byte header, code for page 60,
    // one bit per byte that is a page number.
    unsigned bad = 0, moved = 0; int delta = -1;
    for (unsigned i = 0; i < size; i++) {
        bool rel = dbasic[256 + size + i / 8] >> (7 - i % 8) & 1; int df = (u8)(got[i] - dbasic[256 + i]);
        if (rel) { moved++; if (delta < 0) delta = df; bad += df != delta; } else bad += df != 0;
    }
    printf("relocated by %d pages, %u places\n", (signed char)delta, moved);
    CHECK(size > 4000 && bad == 0, "DBASIC: %u bytes differ", bad);

    } else { mount(0, boot, false); power_on(); wait_ready("power on"); }

    // --- files: directory, create, write, read back
    auto dir = [&](int unit) {
        std::string s; bytes q = {(u8)unit}; q.resize(12, '?');
        for (bytes r = command(0x11, q); r.size() == 33 && r[0] != 0xFF; r = command(0x12, {0})) { for (int i = 2; i < 13; i++) s += r[i] & 0x7F; s += '|'; }
        return s;
    };
    const int RECS = 140;                      // two extents
    auto rec = [&](int n, int salt) { bytes r(128); unsigned x = n * 2654435761u + salt; for (auto &c : r) { x = x * 1103515245 + 12345; c = x >> 16; } return r; };
    auto write_file = [&](int unit, const char *name, int n, int salt) {
        bytes fcb = cat({0x0B, 0x00, (u8)unit}, cat(str(name), {0}));
        // Create names no file: it is for the FCB of the open before it.
        bytes r = command(0x0F, fcb); CHECK(r.size() == 1 && r[0] == 0xFF, "%s is there already", name);
        r = command(0x16, {0x0B, 0x00}); CHECK(r.size() == 1 && r[0] != 0xFF, "create %s: %02X", name, r.size() ? r[0] : -1);
        for (int i = 0; i < n; i++) {
            r = command(0x22, cat({0x0B, 0x00}, cat(rec(i, salt), {(u8)i, (u8)(i >> 8), 0})));
            // extent, record in it, code
            if (!(r.size() == 3 && r[2] == 0)) { CHECK(0, "write record %d: %zu bytes, code %02X", i, r.size(), r.size() == 3 ? r[2] : -1); return; }
        }
        r = command(0x10, {0x0B, 0x00}); CHECK(r.size() == 1 && r[0] != 0xFF, "close %s", name);
    };
    auto check_file = [&](int unit, const char *name, int n, int salt) {
        bytes fcb = cat({0x0B, 0x00, (u8)unit}, cat(str(name), {0}));
        bytes r = command(0x0F, fcb); CHECK(r.size() == 1 && r[0] != 0xFF, "open %s", name);
        for (int i = 0; i < n; i++) {
            r = command(0x21, {0x0B, 0x00, (u8)i, (u8)(i >> 8), 0});
            if (!(r.size() == 131 && r[130] == 0 && bytes(r.begin() + 2, r.begin() + 130) == rec(i, salt))) { CHECK(0, "%s record %d differs (%zu bytes)", name, i, r.size()); return; }
        }
        command(0x10, {0x0B, 0x00});
    };
    if (part == "files") {
    std::string s = dir(1); printf("A: %s\n", s.c_str());
    CHECK(s.find("DBASIC  SYS|") != std::string::npos, "directory of A");

    double t0 = ms();
    write_file(1, "TEST    DAT", RECS, 1);
    printf("%d records written in %.0f ms\n", RECS, ms() - t0);
    run(200);
    CHECK(!t->busy, "still writing to the card");
    save(work + "/a.img", drv[0].img);
    { bytes f = disk_file(drv[0].img, "TEST    DAT"), w; for (int i = 0; i < RECS; i++) w = cat(w, rec(i, 1));
      CHECK(f == w, "TEST.DAT in the image differs (%zu bytes)", f.size()); }

    // --- power off and on: everything still there
    power_on(); wait_ready("power on");
    t0 = ms(); check_file(1, "TEST    DAT", RECS, 1);
    printf("%d records read in %.0f ms\n", RECS, ms() - t0);
    bytes r = command(0x13, cat({1}, str("TEST    DAT"))); CHECK(r.size() == 1 && r[0] != 0xFF, "delete");
    CHECK(dir(1).find("TEST") == std::string::npos, "TEST.DAT still in the directory");

    }
    if (part == "format") {
    // --- drive B: format a disk full of garbage, then use it
    bytes junk(327680); for (size_t i = 0; i < junk.size(); i++) junk[i] = i * 7 + (i >> 8);
    mount(1, junk, false);
    double t0 = ms(); bytes r = command(0x7C, {2}, 120000);
    // Cylinder (two bytes) and code after each cylinder, without being asked;
    // FFFF instead of the last cylinder's number.
    const int want = getenv("FULL") ? 40 : 8;      // the whole disk takes minutes
    int cyls = 0, code = -1;
    while (r.size() == 3) {
        int n = r[0] << 8 | r[1];
        code = r[2];
        if (code) break;
        CHECK(n == (cyls == 39 ? 0xFFFF : cyls), "cylinder %d reported as %04X", cyls, n);
        if (++cyls == want || n == 0xFFFF) break;
        r = answer(0x7C, 10000, ms());
    }
    printf("format: code %02X, %d cylinders, %.0f ms\n", code, cyls, ms() - t0);
    CHECK(code == 0 && cyls == want, "format");
    run(200);
    save(work + "/b.img", drv[1].img);
    size_t e5 = 0; for (u8 c : drv[1].img) e5 += c == 0xE5;
    for (int i = 0; i < cyls * 8192; i++) if (drv[1].img[i] != 0xE5) { CHECK(0, "byte %X of B is %02X", i, drv[1].img[i]); break; }
    printf("B: %zu of %zu bytes are E5\n", e5, drv[1].img.size());

    }
    printf("%s: %d failures, %.1f s of TF-20 time, card reads %d/%d writes %d/%d\n", fails ? "FAILED" : "PASSED", fails, ms() / 1000,
           drv[0].nrd, drv[1].nrd, drv[0].nwr, drv[1].nwr);
    return fails != 0;
}

// Test of rtl/hx20_lcd_video.sv: every pixel of the LCD in the plain picture, at
// both sizes, against a picture made here from the same random dots.
#include "Vhx20_lcd_video.h"
#include "verilated.h"
#include <cstdio>
#include <cstdlib>
int main(int argc, char **argv) {
    auto *t = new Vhx20_lcd_video; static bool dots[64][128]; int bad = 0, lit = 0;
    for (auto &r : dots) for (bool &d : r) d = rand() & 1;
    bool p1 = false, p2 = false, p3 = false;                // the RAM's three clocks
    auto clk = [&] { t->clk = 0; t->dot_on = p3; t->eval(); bool n = dots[t->dot_y][t->dot_x];
                     t->clk = 1; t->eval(); p3 = p2; p2 = p1; p1 = n; };
    for (int small = 0; small < 2; small++) {
        int X0 = small ? 200 : 80, Y0 = small ? 8 : 176, z = small ? 2 : 4, m = small ? 4 : 8;
        t->half_size = small; t->x0 = X0; t->y0 = Y0;
        for (int y = 0; y < 525; y++) for (int x = 0; x < 800; x++) {
            t->hcnt = x; t->vcnt = y; t->ce_pix = 0; clk();
            // What is on the outputs during step x belongs to step x - 2.
            int X = x - 2 - X0, Y = y - Y0;
            bool area = X >= -m && X < 120 * z + m && Y >= -m && Y < 32 * z + m;
            bool in = X >= 0 && X < 120 * z && Y >= 0 && Y < 32 * z, on = in && dots[Y / z][X / z];
            for (int half = 0; half < 2; half++) {
                int g = half ? t->gap1 : t->gap0, e;
                if (small) e = half && (X & 1) ? 2 : Y & 1; else e = (X & 3) == 3 || (Y & 3) == 3 ? 2 : 0;
                if (x >= 2 && (t->area != area || t->on != on || (on && (g & 2 ? 2 : g) != e))) if (!bad++) printf("first at %d,%d\n", x, y);
                lit += on;
            }
            t->ce_pix = 1; clk();
        }
    }
    printf("%s: %d wrong, %d lit pixels checked\n", bad ? "FAILED" : "PASSED", bad, lit);
    return bad != 0;
}

#include <stdint.h>
struct state { int vw, vh, wx, wy, cx, cy, curs; uint8_t text[16384]; uint8_t cont[256]; };
#ifdef __cplusplus
extern "C" {
#endif
int golden_init(const char *rom);
void golden_cmd(const uint8_t *p, int len, uint8_t *resp);
extern uint8_t golden_dots[32][120];            /* graphics on the LCD */
void golden_state(struct state *s);
#ifdef __cplusplus
}
#endif

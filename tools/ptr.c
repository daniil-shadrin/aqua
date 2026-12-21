#include <stdio.h>
#include <stdlib.h>
#include <string.h>
#include <unistd.h>
#include <time.h>
#include <wayland-client.h>
#include "vp.h"

static struct zwlr_virtual_pointer_manager_v1 *mgr;
static struct zwlr_virtual_pointer_v1 *vp;
static struct wl_seat *seat;

static void reg_global(void *d, struct wl_registry *r, uint32_t name, const char *iface, uint32_t ver) {
    if (!strcmp(iface, zwlr_virtual_pointer_manager_v1_interface.name)) {
        mgr = wl_registry_bind(r, name, &zwlr_virtual_pointer_manager_v1_interface, ver < 1 ? ver : 1);
    } else if (!strcmp(iface, wl_seat_interface.name) && !seat) {
        seat = wl_registry_bind(r, name, &wl_seat_interface, ver < 5 ? ver : 5);
    }
}
static void reg_remove(void *d, struct wl_registry *r, uint32_t name) {}
static const struct wl_registry_listener regl = { reg_global, reg_remove };

static uint32_t now_ms(void) {
    struct timespec ts; clock_gettime(CLOCK_MONOTONIC, &ts);
    return (uint32_t)(ts.tv_sec * 1000 + ts.tv_nsec / 1000000);
}

int main(int argc, char **argv) {
    struct wl_display *dpy = wl_display_connect(NULL);
    if (!dpy) { fprintf(stderr, "no display\n"); return 1; }
    struct wl_registry *reg = wl_display_get_registry(dpy);
    wl_registry_add_listener(reg, &regl, NULL);
    wl_display_roundtrip(dpy);
    if (!mgr) { fprintf(stderr, "no virtual pointer manager\n"); return 1; }
    vp = zwlr_virtual_pointer_manager_v1_create_virtual_pointer(mgr, seat);
    wl_display_roundtrip(dpy);

    for (int i = 1; i < argc; i++) {
        if (!strcmp(argv[i], "abs") && i + 2 < argc) {
            uint32_t x = atoi(argv[i+1]), y = atoi(argv[i+2]); i += 2;
            zwlr_virtual_pointer_v1_motion_absolute(vp, now_ms(), x, y, 1920, 1200);
            zwlr_virtual_pointer_v1_frame(vp);
        } else if (!strcmp(argv[i], "rel") && i + 2 < argc) {
            double dx = atof(argv[i+1]), dy = atof(argv[i+2]); i += 2;
            zwlr_virtual_pointer_v1_motion(vp, now_ms(), wl_fixed_from_double(dx), wl_fixed_from_double(dy));
            zwlr_virtual_pointer_v1_frame(vp);
        } else if (!strcmp(argv[i], "down")) {
            zwlr_virtual_pointer_v1_button(vp, now_ms(), 272, 1);
            zwlr_virtual_pointer_v1_frame(vp);
        } else if (!strcmp(argv[i], "up")) {
            zwlr_virtual_pointer_v1_button(vp, now_ms(), 272, 0);
            zwlr_virtual_pointer_v1_frame(vp);
        } else if (!strcmp(argv[i], "rdown")) {
            zwlr_virtual_pointer_v1_button(vp, now_ms(), 273, 1);
            zwlr_virtual_pointer_v1_frame(vp);
        } else if (!strcmp(argv[i], "rup")) {
            zwlr_virtual_pointer_v1_button(vp, now_ms(), 273, 0);
            zwlr_virtual_pointer_v1_frame(vp);
        } else if (!strcmp(argv[i], "line") && i + 6 < argc) {
            int x0 = atoi(argv[i+1]), y0 = atoi(argv[i+2]), x1 = atoi(argv[i+3]), y1 = atoi(argv[i+4]);
            int steps = atoi(argv[i+5]), sm = atoi(argv[i+6]); i += 6;
            if (steps < 1) steps = 1;
            for (int k = 1; k <= steps; k++) {
                uint32_t x = (uint32_t)(x0 + (x1 - x0) * k / steps);
                uint32_t y = (uint32_t)(y0 + (y1 - y0) * k / steps);
                zwlr_virtual_pointer_v1_motion_absolute(vp, now_ms(), x, y, 1920, 1200);
                zwlr_virtual_pointer_v1_frame(vp);
                wl_display_roundtrip(dpy);
                if (sm > 0) usleep(sm * 1000);
            }
            continue;
        } else if (!strcmp(argv[i], "sleep") && i + 1 < argc) {
            usleep(atoi(argv[++i]) * 1000);
        } else {
            fprintf(stderr, "bad arg %s\n", argv[i]); return 2;
        }
        wl_display_roundtrip(dpy);
    }
    wl_display_roundtrip(dpy);
    usleep(60000);
    wl_display_roundtrip(dpy);
    wl_display_disconnect(dpy);
    return 0;
}

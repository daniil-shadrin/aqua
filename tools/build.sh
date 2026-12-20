#!/bin/sh
# Тестовый виртуальный указатель (zwlr_virtual_pointer_v1) — двигать курсор/кликать из консоли.
# Использование: ptr abs X Y | rel DX DY | down | up | sleep MS  (последовательно)
set -e
cd "$(dirname "$0")"
gcc -O2 -o ptr ptr.c vp.c $(pkg-config --cflags --libs wayland-client)

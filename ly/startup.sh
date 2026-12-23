#!/bin/sh
# This file is executed when starting Ly (before the TTY is taken control of)
# Custom startup code can be placed in this file or the start_cmd var can be pointed to a different file


# aqua dark: палитра TTY (color0 = фон всего экрана, color7 = текст).
# Ly красит bg только внутри диалогового окна, поэтому фон tty задаётся здесь.
if [ -c /dev/tty1 ]; then
    AQUA_COLORS="26272B F07167 6FC283 E6BC6B 6C9BD9 B48EAD 63B3B3 ECEDEF 3A3C42 F07167 6FC283 E6BC6B 6C9BD9 B48EAD 63B3B3 FFFFFF"
    {
        i=0
        while [ "$i" -lt 16 ]; do
            printf "\033]P%x%s" "$i" "$(echo "$AQUA_COLORS" | cut -d ' ' -f$((i + 1)))"
            i=$((i + 1))
        done
        printf "\033[2J\033[H"
    } > /dev/tty1
fi

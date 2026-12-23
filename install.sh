#!/usr/bin/env bash
# aqua — установка / обновление темы рабочего стола (Arch + niri: waybar, fuzzel, aqua-notify, alacritty, GTK)
# Идемпотентно: можно запускать повторно после `git pull` — настройки (settings.conf) и выбранная
# тема (state.json) сохраняются, чужие конфиги не затираются (делаются бэкапы *.aqua-bak).
set -euo pipefail

REPO="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
XDG_CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
AQUA_DIR="$XDG_CFG/aqua"
BIN_DIR="$HOME/.local/bin"

say()  { printf '\033[1;34m::\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*" >&2; }

PACMAN_HINT="sudo pacman -S niri waybar fuzzel alacritty swaylock awww python-numpy python-pillow python-gobject gtk-layer-shell ttf-jetbrains-mono-nerd networkmanager wireplumber libnotify"

# ------------------------------------------------------------------ 1. зависимости --
say "Проверяю зависимости…"
missing=()
for c in niri waybar fuzzel alacritty swaylock python3 fc-cache; do
    command -v "$c" >/dev/null 2>&1 || missing+=("$c")
done
if ! command -v awww >/dev/null 2>&1 && ! command -v swww >/dev/null 2>&1; then
    missing+=("awww|swww")
fi
if ! python3 - <<'PY' 2>/dev/null
import numpy, PIL, gi
gi.require_version("Gtk", "3.0"); gi.require_version("Gdk", "3.0")
gi.require_version("GdkPixbuf", "2.0"); gi.require_version("GtkLayerShell", "0.1")
from gi.repository import Gtk, Gdk, GdkPixbuf, GtkLayerShell  # noqa
PY
then
    missing+=("python: numpy/PIL/gobject + GtkLayerShell typelib")
fi
if [ ${#missing[@]} -gt 0 ]; then
    warn "Не хватает: ${missing[*]}"
    warn "Arch: $PACMAN_HINT"
    exit 1
fi
for c in nmcli wpctl notify-send gsettings; do
    command -v "$c" >/dev/null 2>&1 || warn "нет $c — часть функций (Wi-Fi/громкость/уведомления) будет недоступна"
done
command -v bluetoothctl >/dev/null 2>&1 || warn "нет bluetoothctl (bluez-utils) — кнопка Bluetooth в контрол-центре будет недоступна"
if ! command -v sunsetr >/dev/null 2>&1 && [ ! -x "$HOME/.cargo/bin/sunsetr" ]; then
    warn "нет sunsetr — режим чтения (кнопка Night) не заработает: cargo install sunsetr"
fi

# ------------------------------------------------------------------ 2. движок темы --
say "Ставлю движок aqua в $AQUA_DIR"
mkdir -p "$AQUA_DIR"/{bin,themes,templates,tools} "$BIN_DIR"
install -m 755 "$REPO/bin/aqua" "$REPO/bin/aqua-cc" "$REPO/bin/aqua-notify" "$AQUA_DIR/bin/"
cp -f "$REPO"/themes/*.conf "$AQUA_DIR/themes/"
cp -f "$REPO"/templates/* "$AQUA_DIR/templates/"
cp -f "$REPO"/tools/* "$AQUA_DIR/tools/"
chmod +x "$AQUA_DIR/tools/build.sh"
# settings.conf (настройки blur) — при обновлении не трогаем
[ -f "$AQUA_DIR/settings.conf" ] || cp "$REPO/settings.conf" "$AQUA_DIR/settings.conf"
cp -f "$REPO/README.md" "$AQUA_DIR/README.md"
ln -sfn "$AQUA_DIR/bin/aqua" "$BIN_DIR/aqua"
install -m 755 "$REPO/bin/toggle-theme" "$BIN_DIR/toggle-theme"

# ------------------------------------------------------------------ 3. шрифты ------
say "Шрифты: Inter (в комплекте) + JetBrainsMono Nerd Font (из пакета)"
mkdir -p "$HOME/.local/share/fonts"
for f in "$REPO"/fonts/*.ttf; do
    [ -e "$HOME/.local/share/fonts/$(basename "$f")" ] || cp "$f" "$HOME/.local/share/fonts/"
done
fc-cache -f >/dev/null 2>&1 || true
if ! fc-list 2>/dev/null | grep -i "jetbrainsmono nerd font" >/dev/null; then
    warn "JetBrainsMono Nerd Font не найден (нужен для терминала и иконок): sudo pacman -S ttf-jetbrains-mono-nerd"
fi

# ------------------------------------------------------------------ 4. fontconfig ---
say "fontconfig: Inter для всего UI, JetBrainsMono — для моно"
mkdir -p "$XDG_CFG/fontconfig"
if [ -f "$XDG_CFG/fontconfig/fonts.conf" ] && ! cmp -s "$XDG_CFG/fontconfig/fonts.conf" "$REPO/extras/fonts.conf"; then
    [ -f "$XDG_CFG/fontconfig/fonts.conf.aqua-bak" ] || cp "$XDG_CFG/fontconfig/fonts.conf" "$XDG_CFG/fontconfig/fonts.conf.aqua-bak"
fi
cp -f "$REPO/extras/fonts.conf" "$XDG_CFG/fontconfig/fonts.conf"
fc-cache -f >/dev/null 2>&1 || true

# ------------------------------------------------------------------ 5. GTK ----------
say "GTK: gtk-font-name=Inter 11 (gtk-3.0 / gtk-4.0) и gsettings"
for v in 3.0 4.0; do
    d="$XDG_CFG/gtk-$v"; mkdir -p "$d"; f="$d/settings.ini"
    if [ -f "$f" ]; then
        if grep -q '^gtk-font-name=' "$f"; then
            sed -i 's/^gtk-font-name=.*/gtk-font-name=Inter 11/' "$f"
        else
            printf '\ngtk-font-name=Inter 11\n' >> "$f"
        fi
    else
        printf '[Settings]\ngtk-font-name=Inter 11\n' > "$f"
    fi
done
if command -v gsettings >/dev/null 2>&1 && gsettings get org.gnome.desktop.interface font-name >/dev/null 2>&1; then
    gsettings set org.gnome.desktop.interface font-name 'Inter 11' 2>/dev/null || true
    gsettings set org.gnome.desktop.interface document-font-name 'Inter 11' 2>/dev/null || true
    gsettings set org.gnome.desktop.interface monospace-font-name 'JetBrainsMono Nerd Font 11' 2>/dev/null || true
fi

# ------------------------------------------------------------------ 6. alacritty ---
say "alacritty: импорт темы aqua.toml"
AL_DIR="$XDG_CFG/alacritty"; mkdir -p "$AL_DIR/themes"
if [ ! -f "$AL_DIR/alacritty.toml" ]; then
    cp "$REPO/examples/alacritty.toml" "$AL_DIR/alacritty.toml"
    say "  установлен пример alacritty.toml (шрифт JetBrainsMono Nerd Font 11, импорт aqua.toml)"
elif ! grep -q "themes/aqua.toml" "$AL_DIR/alacritty.toml"; then
    warn "в $AL_DIR/alacritty.toml нет импорта темы. Добавьте в секцию [general]:"
    warn '  import = ["~/.config/alacritty/themes/aqua.toml"]'
fi

# ------------------------------------------------------------------ 7. niri config --
say "niri config: маркеры aqua, spawn-at-startup, prefer-no-csd"
python3 "$REPO/scripts/patch-niri-config.py" "$XDG_CFG/niri/config.kdl"

# ------------------------------------------------------------------ 7b. nm-applet --
if [ -f /etc/xdg/autostart/nm-applet.desktop ]; then
    say "Отключаю nm-applet в трее (Wi-Fi управляется из панели aqua-cc)"
    mkdir -p "$XDG_CFG/autostart"
    NM_DESK="$XDG_CFG/autostart/nm-applet.desktop"
    if [ ! -f "$NM_DESK" ]; then
        printf '%s\n' '[Desktop Entry]' 'Type=Application' 'Name=NetworkManager Applet' \
            'Comment=Отключено темой aqua: Wi-Fi управляется из панели aqua-cc' 'Hidden=true' > "$NM_DESK"
    fi
    pkill -x nm-applet 2>/dev/null || true
fi

# ------------------------------------------------------------------ 8. применить ---
THEME="light"
if [ -f "$AQUA_DIR/state.json" ]; then
    THEME="$(python3 -c 'import json,sys; print(json.load(open(sys.argv[1])).get("theme","light"))' "$AQUA_DIR/state.json" 2>/dev/null || echo light)"
fi
say "Применяю тему: $THEME"
if [ -x "$AQUA_DIR/bin/aqua" ]; then
    "$AQUA_DIR/bin/aqua" apply "$THEME" || warn "aqua apply завершился с ошибкой — запустите вручную: aqua apply $THEME"
fi

cat <<EOF

Готово. Что дальше:
  • перезапустить niri/войти в сессию заново (чтобы применились spawn-at-startup и конфиг niri);
  • переключение темы: кнопка-солнце/луна в правом конце бара (или: aqua toggle, aqua apply light|dark);
  • контрол-центр: наведение на пилюлю → Wi-Fi / Battery / CPU / Brightness / Volume / Microphone;
  • кнопки: Bluetooth / Saving / Night / Power; Settings: Transparency / Blur / Shadows / Accent;
  • эффекты и режимы: aqua blur|shadows|transparency|glass|power|night on|off|toggle|status;
  • обновление темы: git pull && ./install.sh.
EOF

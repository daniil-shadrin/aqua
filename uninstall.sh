#!/usr/bin/env bash
# aqua — удаление темы (осторожно: снимает только то, что ставил install.sh; niri-конфиг не трогается).
set -euo pipefail

XDG_CFG="${XDG_CONFIG_HOME:-$HOME/.config}"
AQUA_DIR="$XDG_CFG/aqua"
BIN_DIR="$HOME/.local/bin"

say() { printf '\033[1;34m::\033[0m %s\n' "$*"; }

say "Останавливаю апплет/уведомления и удаляю движок ($AQUA_DIR)"
python3 - <<'PY' || true
import os, pathlib, signal
for p in pathlib.Path("/proc").iterdir():
    if not p.name.isdigit():
        continue
    try:
        args = (p / "cmdline").read_bytes().split(b"\0")
    except OSError:
        continue
    if args and any((b"bin/aqua-cc" in a or b"bin/aqua-notify" in a) for a in args) and b"python" in args[0]:
        os.kill(int(p.name), signal.SIGTERM)
PY
rm -rf "$AQUA_DIR"

for l in aqua toggle-theme; do
    if [ -L "$BIN_DIR/$l" ] || [ -f "$BIN_DIR/$l" ]; then
        rm -f "$BIN_DIR/$l"
    fi
done

NM_DESK="$XDG_CFG/autostart/nm-applet.desktop"
if [ -f "$NM_DESK" ] && grep -q "темой aqua" "$NM_DESK" 2>/dev/null; then
    say "Возвращаю автозапуск nm-applet"
    rm -f "$NM_DESK"
fi

if [ -f "$XDG_CFG/fontconfig/fonts.conf.aqua-bak" ]; then
    say "Возвращаю прежний fontconfig (fonts.conf.aqua-bak)"
    mv "$XDG_CFG/fontconfig/fonts.conf.aqua-bak" "$XDG_CFG/fontconfig/fonts.conf"
fi
fc-cache -f >/dev/null 2>&1 || true

say "Готово. Что осталось вручную (если нужно):"
cat <<'EOF'
  • ~/.config/niri/config.kdl: удалить блоки между «// >>> aqua … // <<< aqua» и «// >>> aqua effects … // <<< aqua effects»,
    а также строки spawn-at-startup для aqua/waybar/aqua-notify, если они больше не нужны (бэкап до установки: config.kdl.aqua-bak);
  • ~/.config/waybar/{config.jsonc,style.css}, ~/.config/fuzzel/fuzzel.ini,
    ~/.config/gtk-3.0/gtk.css, ~/.config/swaylock/config, ~/.config/alacritty/themes/aqua.toml — сгенерированные файлы темы;
  • ~/.local/share/fonts/Inter*.ttf — шрифт Inter (можно оставить);
  • обои ~/.local/share/wallpapers/aqua-*.png.
EOF

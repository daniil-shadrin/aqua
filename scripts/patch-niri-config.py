#!/usr/bin/env python3
"""aqua: аккуратно дополняет ~/.config/niri/config.kdl тем, что нужно теме:

  * prefer-no-csd
  * spawn-at-startup (waybar, aqua startup-wallpaper, aqua-cc, aqua-notify, bluetooth off)
  * маркеры блока настроек внутри layout { } — // >>> aqua (managed …) … // <<< aqua
  * маркеры top-level блока эффектов в конце файла — // >>> aqua effects … // <<< aqua effects

Идемпотентно: если всё уже есть, файл не трогается. Перед первой правкой делается бэкап
config.kdl.aqua-bak; после правки конфиг проверяется `niri validate`, при ошибке правка не применяется.
"""
import re
import shutil
import subprocess
import sys
from pathlib import Path

HOME = Path.home()
AQUA = HOME / ".config/aqua"
CFG = Path(sys.argv[1]) if len(sys.argv) > 1 else HOME / ".config/niri/config.kdl"
STARTER = Path(__file__).resolve().parent.parent / "examples" / "niri-starter.kdl"
NIRI_START = "    // >>> aqua (managed by ~/.config/aqua/bin/aqua)"
EFFECT_START = "// >>> aqua effects (managed by ~/.config/aqua/bin/aqua)"


def say(msg):
    print(f"[aqua] {msg}")


def find_layout(lines):
    for i, l in enumerate(lines):
        if re.match(r"^layout\s*\{", l):
            return i
    return None


if not CFG.exists():
    if STARTER.exists():
        CFG.parent.mkdir(parents=True, exist_ok=True)
        CFG.write_text(STARTER.read_text())
        say(f"нет конфига niri — создан стартовый: {CFG}")
    else:
        print("[aqua] нет niri config.kdl — сначала создайте конфиг niri", file=sys.stderr)
        sys.exit(1)

src = CFG.read_text()
lines = src.splitlines()
changed = False

# 1) prefer-no-csd и spawn-at-startup — top-level, вставляем перед layout { (или в конец)
pre = []
spawns = [
    ('"waybar"', 'spawn-at-startup "waybar"'),
    ("startup-wallpaper", f'spawn-at-startup "{AQUA}/bin/aqua" "startup-wallpaper"'),
    ("aqua-cc", f'spawn-at-startup "{AQUA}/bin/aqua-cc"'),
    ("aqua-notify", f'spawn-at-startup "{AQUA}/bin/aqua-notify"'),
    ("bluetoothctl power off", 'spawn-at-startup "sh" "-c" "sleep 4; bluetoothctl power off"'),
]
add_spawns = []
for needle, line in spawns:
    present = any(
        needle in l and l.strip().startswith("spawn-at-startup") for l in lines
    )
    if not present:
        add_spawns.append(line)
if add_spawns:
    pre += ["// aqua session startup", *add_spawns, ""]
if not re.search(r"^prefer-no-csd\b", src, re.M):
    pre += ["prefer-no-csd", ""]
if pre:
    idx = find_layout(lines)
    if idx is not None:
        lines[idx:idx] = pre
    else:
        lines += ["", *pre]
    changed = True

# 2) маркеры блока настроек внутри layout { }
joined = "\n".join(lines)
if "// >>> aqua (managed" not in joined:
    idx = find_layout(lines)
    if idx is None:
        while lines and lines[-1] == "":
            lines.pop()
        lines += ["", "layout {", NIRI_START, "    // <<< aqua", "}"]
    else:
        lines[idx + 1:idx + 1] = [NIRI_START, "    // <<< aqua"]
    changed = True

# 3) маркеры блока эффектов — top-level, в конец файла
if EFFECT_START not in "\n".join(lines):
    while lines and lines[-1] == "":
        lines.pop()
    lines += ["", EFFECT_START, "// <<< aqua effects", ""]
    changed = True

if not changed:
    say("niri config: всё уже настроено")
    sys.exit(0)

new = "\n".join(lines).rstrip("\n") + "\n"
bak = CFG.with_suffix(CFG.suffix + ".aqua-bak")
if not bak.exists():
    shutil.copy2(CFG, bak)

probe = CFG.with_name(".aqua-install-probe.kdl")
probe.write_text(new)
try:
    r = subprocess.run(["niri", "validate", "-c", str(probe)], capture_output=True, text=True)
    ok = r.returncode == 0
    err = (r.stderr or r.stdout or "")[:700]
finally:
    probe.unlink(missing_ok=True)
if not ok:
    print("[aqua] niri validate не прошёл, конфиг не изменён:\n" + err, file=sys.stderr)
    sys.exit(1)
CFG.write_text(new)
say(f"niri config обновлён (бэкап: {bak.name})")

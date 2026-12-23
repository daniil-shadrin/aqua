# aqua — тема для niri (Arch Linux)

Светлая и тёмная темы для рабочего стола **niri** (waybar, fuzzel, mako, alacritty, GTK, swaylock):
стеклянный бар, контрол-центр по наведению на пилюлю, размытие и стеклянные фоны, обои-ленты,
единая типографика (Inter).

Всё генерируется из токенов темы (`themes/<name>.conf` → `templates/*`) движком `aqua`:
поменяли значение в `.conf` → `aqua apply <тема>` → обновились waybar/fuzzel/mako/alacritty/GTK/swaylock,
блок настроек niri и обои.

## Скриншоты

Чистый рабочий стол (по умолчанию — синий акцент):

| Тёмная тема | Светлая тема |
|---|---|
| ![desktop dark](docs/screenshots/desktop-dark.jpg) | ![desktop light](docs/screenshots/desktop-light.jpg) |

## Что внутри

- **Бар (waybar)**: плавающее стекло с размытием, пилюли рабочих столов, разделитель, часы, трей;
  справа — индикатор раскладки (`niri/language`), трей и круглая пилюля темы (солнце/луна).
- **Контрол-центр (`aqua-cc`)** — GTK3 + gtk-layer-shell, открывается наведением на пилюлю, клик по
  пилюле переключает тему light ↔ dark:
  - **Wi-Fi** (nmcli): клик/ПКМ → вид NetworkManager — переключатель радио, список сетей, подключение
    и «Отключиться»; **Battery** (sysfs: заряд · статус · здоровье `full/design`); **CPU** (загрузка из
    `/proc/stat`, дельта между замерами); **Brightness** (ползунок яркости `brightnessctl`, % из
    `/sys/class/backlight/*`); **Volume** и **Microphone** (wpctl, два ползунка
    с тумблерами mute: включённый тумблер = заглушено, при перетаскивании ползунка mute снимается,
    а громкость 0 сама включает mute; иконка во mute — приглушённая);
  - кнопки (адаптивная сетка: до 3 в строке — 1 → 100%, 2 → 50%, 3 → 33%, больше переносится на
    следующую строку; последняя кнопка списка всегда занимает отдельную строку на всю ширину
    (сейчас — Power); список `BUTTONS` в начале `bin/aqua-cc`):
    **Night** — режим чтения через `sunsetr` (плавный вход/выход),
    **Saving** — энергосбережение (гасит blur, glass, тени и прозрачность — фоны непрозрачные),
    **Bluetooth** — клик открывает вид с переключателем питания и списком устройств
    (скан, подключение/отключение, подключённое помечается),
    **Power** — меню питания: **Sleep** (sleep), **Reboot** (restart), **Shutdown** (power-off) —
    команды logind выполняются сразу, панель закрывается;
  - **Settings** (открывается по клику, плавный выезд списка из-под строки Settings): тумблеры
    **Transparency**, **Blur**, **Shadows** и строка **Accent** (свотч + поле `#RRGGBB`, Enter —
    применить; см. «Настройки»); панель и уведомления выровнены по сетке окон niri.
- **Размытие niri** (`background-effect`): waybar, fuzzel, контрол-центр и Alacritty
  (у уведомлений mako backdrop-blur отключён — иначе его прямоугольник был бы виден в зазорах и
  скруглениях между карточками; тени/радиус уведомлений остаются);
  **Glass** (`glass=on`): более прозрачные «стеклянные» фоны и светлая кромка-блик.
- **fuzzel** (центрированный лаунчер), **mako** (баннеры по центру сверху, под баром), **alacritty**, **swaylock**, **GTK3/4**.
- **Системная схема**: при смене темы переключаются `gsettings org.gnome.desktop.interface color-scheme`
  (`prefer-dark`/`default` — это видят xdg-desktop-portal, libadwaita-приложения и Firefox) и
  `gtk-application-prefer-dark-theme` в `~/.config/gtk-3.0/settings.ini` и `~/.config/gtk-4.0/settings.ini`.
- **Шрифты**: Inter — везде в UI (fontconfig-алиасы + gsettings + gtk settings.ini),
  JetBrainsMono Nerd Font — терминал и моно.
- **Обои**: генератор в движке (numpy + Pillow) — градиент, цветные ленты, мягкие засветки, зерно.
- **niri**: gaps 16, радиус окон 22, мягкие тени, спокойные рамки, фон рабочих столов/обзора под тему
  (без серой полосы при перелистывании), тени слоёв через `layer-rule shadow`.
- **Утилиты**: `tools/ptr` — клиент виртуального указателя (`zwlr_virtual_pointer_v1`) для тестов
  наведения/кликов/перетаскивания без живой мыши.

## Зависимости

Проверено на Arch Linux: niri 26.04, waybar 0.16, fuzzel 1.15, mako 1.9, alacritty 0.17, awww 0.12,
Python 3.14.

```bash
sudo pacman -S niri waybar fuzzel mako alacritty swaylock awww \
  python-numpy python-pillow python-gobject gtk-layer-shell \
  ttf-jetbrains-mono-nerd networkmanager wireplumber libnotify
```

| Пакет | Зачем |
|---|---|
| `niri` | композитор (26.04+: blur/background-effect, layer-rule shadow) |
| `waybar` | бар |
| `fuzzel` | лаунчер (Mod+D) |
| `mako` | уведомления |
| `alacritty` | терминал |
| `swaylock` | лок-скрин (конфиг генерируется темой) |
| `awww` (или `swww`) | обои; `swaybg` — запасной вариант |
| `python-numpy`, `python-pillow` | генератор обоев |
| `python-gobject`, `gtk-layer-shell` | апплет контрол-центра (GTK3) |
| `ttf-jetbrains-mono-nerd` | шрифт терминала/моно |
| `networkmanager` (`nmcli`) | Wi-Fi в контрол-центре (nm-applet в трее установщик отключает) |
| `wireplumber` (`wpctl`) | громкость |
| `libnotify` (`notify-send`) | уведомления от `aqua` |
| `fontconfig`, `gtk3`, `gdk-pixbuf2` | шрифты и рендер SVG-иконок |
| `bluez` / `bluez-utils` (`bluetoothctl`) | Bluetooth в контрол-центре (опционально) |
| `sunsetr` | режим чтения (`cargo install sunsetr`, опционально) |

Шрифт **Inter** идёт в комплекте (`fonts/Inter*.ttf`, OFL) и ставится в `~/.local/share/fonts`.
На других дистрибутивах названия пакетов отличаются — нужны те же программы/библиотеки.

## Установка

```bash
git clone https://github.com/<ваш-ник>/aqua.git ~/Projects/aqua
cd ~/Projects/aqua
./install.sh
```

`install.sh` (идемпотентный, можно запускать сколько угодно раз):

1. проверяет зависимости;
2. кладёт движок в `~/.config/aqua`, симлинк `~/.local/bin/aqua` и `toggle-theme`;
3. ставит Inter и `fontconfig`-алиасы (все семейства → Inter, моно → JetBrainsMono), бэкап старого
   `fonts.conf` → `fonts.conf.aqua-bak`;
4. выставляет `gtk-font-name=Inter 11` и gsettings;
5. создаёт/дополняет `alacritty.toml` импортом темы;
6. аккуратно дописывает в `~/.config/niri/config.kdl` нужное теме (`prefer-no-csd`,
   `spawn-at-startup waybar/aqua/aqua-cc/mako`, маркеры блоков `// >>> aqua … // <<< aqua` и
   `// >>> aqua effects … // <<< aqua effects`), с бэкапом `config.kdl.aqua-bak` и проверкой `niri validate`;
   если конфига niri нет — создаёт стартовый `examples/niri-starter.kdl`;
7. применяет текущую тему (`aqua apply`).

После первого запуска **перезайдите в сессию niri** (чтобы сработали `spawn-at-startup` и конфиг).

## Обновление

```bash
cd ~/Projects/aqua
git pull
./install.sh
```

Обновление не трогает `~/.config/aqua/settings.conf` и выбранную тему (`state.json`): после
`install.sh` применится та же тема, что была активна.

## Использование

```bash
aqua apply light|dark     # применить тему
aqua toggle               # переключить (клик по пилюле в баре делает это же)
aqua list                 # список тем
aqua current              # текущая тема
aqua reload               # перерисовать конфиги/обои и перезапустить приложения
aqua blur on|off|toggle|status
aqua glass on|off|toggle|status         # Glass: прозрачные фоны + блик на кромке
aqua shadows on|off|toggle|status       # тени окон/слоёв/бара
aqua transparency on|off|toggle|status  # прозрачность: off — непрозрачные фоны и терминал
aqua power on|off|toggle|status         # энергосбережение: гасит blur + glass + shadows
aqua accent #RRGGBB | auto | status     # акцентный цвет (auto — акцент темы по умолчанию)
aqua night on|off|toggle|status         # режим чтения (sunsetr, плавный вход/выход)
aqua setting blur_passes 4   # blur_offset / blur_noise / blur_saturation
aqua gen-wallpaper light     # перегенерировать обои темы
```

- **Контрол-центр**: наведение на пилюлю (солнце/луна) в правом конце бара; клик — смена темы.
  Лог событий апплета: `~/.cache/aqua-cc.log`.
- **Настройки** (в `~/.config/aqua/settings.conf` и в списке Settings панели):
  `blur=on|off` (размытие niri + blur-эффекты), `glass=on|off` (стеклянные фоны),
  `shadows=on|off` (тени), `transparency=on|off` (непрозрачные фоны и терминал; blur при этом
  отключается), `power=on|off` (энергосбережение), `accent=#RRGGBB` (акцентный цвет: рамка окна,
  активный воркспейс, fuzzel, mako, GTK, swaylock, панель; пусто — акцент темы),
  `blur_passes/offset/noise/saturation`.
- **Режим чтения**: кнопка Night (или `aqua night toggle`) — плавный тёплый фильтр через `sunsetr`
  (конфиг создаётся сам: 3600K, 1.2 с на вход/выход). Нужен `sunsetr` (`cargo install sunsetr`).
- **Шрифты**: UI — Inter (`fc-match sans-serif` → Inter), терминал — JetBrainsMono Nerd Font 11
  (`~/.config/alacritty/alacritty.toml`).
- **Обзор/скролл**: цвет фона рабочих столов и обзора берётся из темы (`niri_bg`), серой полосы нет.

## Структура репозитория

```
bin/aqua                    движок тем (CLI): apply/toggle/blur/…/gen-wallpaper
bin/aqua-cc                 контрол-центр (GTK3 + gtk-layer-shell)
bin/toggle-theme            обёртка для клика по пилюле
themes/light.conf|dark.conf все токены темы (цвета, геометрия, шрифты, обои)
templates/                  waybar.jsonc/css, fuzzel.ini, mako.conf, alacritty.toml.tmpl,
                            gtk.css, swaylock.conf, niri-layout.kdl
settings.conf               настройки по умолчанию (blur/glass/shadows/transparency/power, accent, blur_*)
extras/fonts.conf           fontconfig: Inter везде, JetBrainsMono для моно
fonts/                      Inter (OFL) — кладётся в ~/.local/share/fonts
examples/                   niri-starter.kdl, alacritty.toml (для чистой установки)
scripts/patch-niri-config.py идемпотентная правка niri config.kdl
tools/                      ptr — виртуальный указатель для тестов (сборка: tools/build.sh)
docs/ENGINE.md              документация движка и токенов (по-русски)
docs/screenshots/           чистый рабочий стол (desktop-dark.jpg, desktop-light.jpg)
install.sh / uninstall.sh   установка/обновление и удаление
```

## Кастомизация

- **Своя тема**: скопируйте `themes/light.conf` → `themes/<имя>.conf`, поменяйте `name`, `label` и
  нужные токены, затем `aqua apply <имя>`. `templates/*` не меняются — тема задаётся только значениями.
  Полный список токенов — в [`docs/ENGINE.md`](docs/ENGINE.md).
- **Обои** — рецепт в токенах темы: `wall_stops` (градиент), `wall_ribbons` (ленты), `wall_glow_*`
  (засветки), `wall_blur`, `wall_grain`; `aqua gen-wallpaper <тема>`.
- **Тёмная тема** — зеркало светлой по геометрии, отличается токенами (`themes/dark.conf`).

## Разработка и отладка

- Проверка конфигов: `niri validate`, `fuzzel --check-config`, GTK CSS — через
  `Gtk.CssProvider().load_from_path('~/.config/gtk-3.0/gtk.css')`.
- Наведение/клики/перетаскивание без мыши:
  `tools/build.sh && tools/ptr abs 1884 27 sleep 500 down sleep 80 up` (см. `tools/ptr.c`).
- Скриншоты: `niri msg action screenshot-screen` → `~/Pictures/Screenshots/`.

## Лицензия

- Код — MIT (см. `LICENSE`). Шрифт **Inter** — SIL Open Font License 1.1 (`fonts/LICENSE-Inter.txt`);
  **JetBrainsMono Nerd Font** ставится из пакета дистрибутива (OFL).

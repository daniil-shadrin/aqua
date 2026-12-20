# aqua — macOS-подобная тема для niri (Arch Linux)

Светлая и тёмная темы для рабочего стола **niri** (+ waybar, fuzzel, mako, alacritty, GTK, swaylock):
«жидкое стекло» с размытием, плавающий стеклянный бар, контрол-центр по наведению на пилюлю темы,
бесшовные обои-ленты в духе macOS, одна типографика (Inter) и аккуратные детали (место под пилюлю,
тень у слоёв, спокойные рамки окон).

Всё генерируется из токенов темы (`themes/<name>.conf` → `templates/*`) движком `aqua`:
поменяли значение в `.conf` → `aqua apply <тема>` → обновились waybar/fuzzel/mako/alacritty/GTK/swaylock,
блок настроек niri и обои.

## Скриншоты

| | |
|---|---|
| ![light](docs/screenshots/desktop-light.jpg) | ![dark](docs/screenshots/desktop-dark.jpg) |
| ![control center light](docs/screenshots/control-center-light.jpg) | ![control center dark](docs/screenshots/control-center-dark.jpg) |
| ![spotlight](docs/screenshots/spotlight-light.jpg) | ![notification](docs/screenshots/notification-dark.jpg) |

Обои (бесшовные по вертикали — верх и низ совпадают, стыка не видно):

![wallpaper light](docs/screenshots/wallpaper-light.jpg)
![wallpaper dark](docs/screenshots/wallpaper-dark.jpg)

## Что внутри

- **Бар (waybar)**: плавающее стекло с размытием, пилюли рабочих столов, разделитель, часы, трей;
  справа — только трей и круглая кнопка-пилюля (солнце/луна).
- **Контрол-центр (`aqua-cc`)** — апплет на GTK3 + gtk-layer-shell:
  - наведение на пилюлю → поповер с плитками: **Wi-Fi** (nmcli), **Battery** (sysfs), **Volume** (wpctl,
    горизонтальный ползунок, который тянется мышью);
  - клик по пилюле → переключение темы light ↔ dark;
  - плитки на стекле, радиусы 26/18, тень, blur, иконки — инлайн-SVG.
- **Размытие niri** (`background-effect`): waybar, fuzzel, mako, контрол-центр и окно Alacritty;
  включается/выключается: `aqua blur on|off|toggle|status` (настройки — `settings.conf`, по умолчанию on).
- **Liquid Glass** (`glass=on` в `settings.conf`, `aqua glass on|off|toggle|status`): более прозрачные
  «стеклянные» фоны и светлая кромка-блик у waybar, fuzzel, mako и контрол-центра; выключается одной командой.
- **fuzzel** в стиле Spotlight, **mako** в стиле баннеров macOS, **alacritty** с тёмной темой из дизайна,
  **swaylock**, **GTK3/4** (gtk.css).
- **Шрифты**: Inter — везде в UI (fontconfig-алиасы + gsettings + gtk settings.ini), JetBrainsMono Nerd Font —
  терминал и моно.
- **Обои**: генератор в движке (numpy + Pillow): градиент, цветные «ленты», мягкие засветки, зерно;
  `wall_seamless=1` — вертикально/горизонтально бесшовные (петля по косинусу + завёрнутые ленты + периодический блюр).
- **niri**: gaps 16, радиус окон 22, мягкие тени, спокойные рамки, цвет фона рабочих столов/обзора под тему
  (без серой полосы при перелистывании), тени слоёв через `layer-rule shadow`.
- **Утилиты**: `tools/ptr` — крошечный клиент виртуального указателя (`zwlr_virtual_pointer_v1`), чтобы
  тестировать наведение/перетаскивание без живой мыши.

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
| `ttf-jetbrains-mono-nerd` | шрифт терминала/иконок |
| `networkmanager` (`nmcli`) | имя Wi-Fi в контрол-центре |
| `wireplumber` (`wpctl`) | громкость |
| `libnotify` (`notify-send`) | уведомления от `aqua` |
| `fontconfig`, `gtk3`, `gdk-pixbuf2` | шрифты и рендер SVG-иконок |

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
6. аккуратно дописывает в `~/.config/niri/config.kdl` то, что нужно теме (`prefer-no-csd`,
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

Обновление не трогает ваши `~/.config/aqua/settings.conf` (настройки blur) и выбранную тему
(`state.json`): после `install.sh` применится та же тема, что была активна.

## Использование

```bash
aqua apply light|dark     # применить тему
aqua toggle               # переключить (клик по пилюле в баре делает это же)
aqua list                 # список тем
aqua current              # текущая тема
aqua reload               # перерисовать конфиги/обои и перезапустить приложения
aqua blur on|off|toggle|status
aqua glass on|off|toggle|status   # Liquid Glass: прозрачные фоны + блик на кромке
aqua setting blur_passes 4   # blur_offset / blur_noise / blur_saturation
aqua gen-wallpaper light     # перегенерировать обои темы
```

- **Контрол-центр**: наведение на пилюлю (солнце/луна) в правом конце бара; клик — смена темы.
  Лог событий апплета: `~/.cache/aqua-cc.log`.
- **Настройки** живут в `~/.config/aqua/settings.conf`: `blur=on|off` (размытие niri),
  `glass=on|off` (Liquid Glass), `blur_passes/offset/noise/saturation`. Выключение blur убирает `blur{}`
  и правила и возвращает непрозрачные фоны — если нужна экономия батареи.
- **Шрифты**: UI — Inter (`fc-match sans-serif` → Inter), терминал — JetBrainsMono Nerd Font 11
  (`~/.config/alacritty/alacritty.toml`).
- **Обзор/скролл**: цвет фона рабочих столов и обзора берётся из темы (`niri_bg`), серой полосы нет.

## Структура репозитория

```
bin/aqua                    движок тем (CLI): apply/toggle/blur/setting/gen-wallpaper/…
bin/aqua-cc                 контрол-центр (GTK3 + gtk-layer-shell)
bin/toggle-theme            обёртка для клика по пилюле
themes/light.conf|dark.conf все токены темы (цвета, геометрия, шрифты, обои)
templates/                  waybar.jsonc/css, fuzzel.ini, mako.conf, alacritty.toml.tmpl,
                            gtk.css, swaylock.conf, niri-layout.kdl
settings.conf               настройки размытия (blur=on|off, passes/…)
extras/fonts.conf           fontconfig: Inter везде, JetBrainsMono для моно
fonts/                      Inter (OFL) — кладётся в ~/.local/share/fonts
examples/                   niri-starter.kdl, alacritty.toml (для чистой установки)
scripts/patch-niri-config.py идемпотентная правка niri config.kdl
tools/                      ptr — виртуальный указатель для тестов (сборка: tools/build.sh)
docs/ENGINE.md              подробная документация движка и всех токенов (по-русски)
docs/screenshots/           скриншоты для README
install.sh / uninstall.sh   установка/обновление и удаление
```

## Кастомизация

- **Своя тема**: скопируйте `themes/light.conf` → `themes/<имя>.conf`, поменяйте `name`, `label` и
  нужные токены, затем `aqua apply <имя>`. `templates/*` не меняются — тема задаётся только значениями.
  Полный список токенов и отступлений от исходного дизайна — в [`docs/ENGINE.md`](docs/ENGINE.md).
- **Обои** — рецепт в токенах темы: `wall_stops` (градиент), `wall_ribbons` (ленты), `wall_glow_*`
  (засветки), `wall_blur`, `wall_grain`, `wall_seamless=1`; `aqua gen-wallpaper <тема>`.
- **Тёмная тема** — зеркало светлой по геометрии, отличается токенами (`themes/dark.conf`).

## Разработка и отладка

- Проверка конфигов: `niri validate`, `fuzzel --check-config`, GTK CSS — через
  `Gtk.CssProvider().load_from_path('~/.config/gtk-3.0/gtk.css')`.
- Наведение/клики/перетаскивание без мыши:
  `tools/build.sh && tools/ptr abs 1884 27 sleep 500 down sleep 80 up` (см. `tools/ptr.c`).
- Скриншоты: `niri msg action screenshot-screen` → `~/Pictures/Screenshots/`.

## Благодарности и лицензия

- Идеи материала и типографики вдохновлены [Apple HIG: Materials / Liquid Glass](https://developer.apple.com/design/human-interface-guidelines/materials)
  и [apple.com/os/macos](https://www.apple.com/os/macos/).
- Код — MIT (см. `LICENSE`). Шрифт **Inter** — SIL Open Font License 1.1 (`fonts/LICENSE-Inter.txt`);
  **JetBrainsMono Nerd Font** ставится из пакета дистрибутива (OFL).

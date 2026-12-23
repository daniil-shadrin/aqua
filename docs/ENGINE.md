# aqua

Тема для рабочего стола Arch Linux + niri (1920×1200 @1x): движок, темы, шаблоны и обои — свои, с нуля.

## Как устроено

```
themes/<theme>.conf ──► bin/aqua (рендер шаблонов) ──► ~/.config/waybar/config.jsonc + style.css
   (key=value)            ({{key}})                   ~/.config/fuzzel/fuzzel.ini
                                                      ~/.config/mako/config
                                                      ~/.config/alacritty/themes/aqua.toml
                                                      ~/.config/gtk-3.0/gtk.css
                                                      ~/.config/gtk-4.0/gtk.css → симлинк на gtk-3.0
                                                      ~/.config/swaylock/config
                                                      ~/.config/niri/config.kdl (блок // >>> aqua … // <<< aqua)
                                                      ~/.local/share/wallpapers/aqua-<theme>-1920x1200.png
```

Править нужно `themes/*.conf` и `templates/*`, потом `aqua reload`.
Всё перечисленное справа — генерируемые файлы.

## Команды

```sh
aqua apply light        # применить тему (после добавления тёмной: light | dark)
aqua toggle             # переключить light ↔ dark (кнопка-солнце в waybar → ~/.local/bin/toggle-theme)
aqua list · current     # список тем / текущая тема и обои
aqua reload             # перечитать текущую тему
aqua gen-wallpaper [theme]   # перегенерировать обои
```

## Тема light — «нижний» макет niri-light

| элемент | дизайн |
|---|---|
| waybar | 34 px, отступы 10 / 14 / 14, radius 16, градиент `#f2f2f6f0→#e9e9eced`, рамка `1px #c8cbd28c`, тень `0 4px 16px rgba(124,132,146,.12)`, Inter 12 / 500, padding `0 12px`, spacing 14 |
| воркспейсы | пилюли 22 px: `padding 0 9px`, radius 6, обычный — серый текст на `rgba(29,30,32,.05)`, активный — `#B8D4F4` + текст `#1D1E20` weight 600 |
| окно | gaps 16, radius 16, рамка 1 px (`#81A5D8` активная, `#C8CBD2` неактивная, `#E07A6A` urgent), тень softness 40 / spread 2 / y 18 / `#7C849238`, focus-ring off, tab-indicator 4 px |
| fuzzel | центр, 44 колонки, 8 строк, line-height 38, паддинги 16/16/12, radius 17/10, фон `#fafafaf5`, выделение `#E1E1E5`, match `#0075E8`, prompt `/ `, placeholder `Search apps…`, счётчик |
| mako | справа сверху, 368×110, outer-margin 12,14,0,0 + margin 0,0,10,0, padding 13,15, radius 14, рамка `#c8cbd2a6`, фон `#f4f4f4f2`, Inter 10, иконка 36 / radius 10 |
| терминал | фон `#211F22` (тёмный и в светлой теме), opacity 0.96, padding 20/18, курсор `#81A5D8`, своя ANSI-палитра |
| GTK 3/4 | `window_bg #F7F7FA`, `view_bg #FFFFFF`, `sidebar #EFEFF3`, `card #FFFFFF`, `popover #FAFAFA`, accent `#0075E8`, selected `#CCE0F8`, borders `#E0E1E5`, success/warning/error `#79C387/#E4BD6A/#E07A6A` |
| swaylock | фон-картинка обоев (fallback `#e2e2e7`), кольцо `#c8cbd2`, key-hl `#0075e8`, ver `#79c387`, wrong `#e07a6a`, Inter, radius 92 |
| обои | вертикальный градиент `#e2e2e7→#d4d4dc→#c4c4cc→#b9b9c2`, белая засветка сверху (55 %), сиреневая снизу справа (28 %), blur σ=90, зерно σ=2.4 |
| extra | `prefer-no-csd` в niri (без заголовков), кнопка-солнце `#custom-theme` (`#1D1E20` пилюля, глиф U+F185), дока нет — запуск только fuzzel (`Mod+D`) |

## Отступления от спека

- `swaylock: image=` указывает на `aqua-light-1920x1200.png` (в дизайне имя
  `niri-light-1920x1200.png` — наша конвенция имён).
- `opacity` терминала лежит в генерируемом `themes/aqua.toml` (импорт сливает
  `[window]`), padding и шрифты — в основном `alacritty.toml`.
- Числа часов — системная локаль `en_US` (как просил пользователь, без ru_RU);
  формат из дизайна `{:%a, %d %b %H:%M}` → «Mon, 21 Dec 01:49».
- Модуль `custom/theme` — спейсер под пилюлю (её рисует aqua-cc поверх waybar); клик по пилюле
  вызывает `~/.local/bin/toggle-theme` → `aqua toggle`; пока нет второй темы — уведомление.
## Тема dark — зеркало light

`themes/dark.conf` — та же геометрия (бар 34/r16, gaps 16, radius 16, fuzzel 44
колонки, mako 368), палитра развёрнута в тёмную: `ink #ECEDEF`, `paper #17181B`,
`surface #26272B`, `accent #0A84FF`, `accent_soft #1D3A5C` (активный воркспейс),
`border_active #3F7CC4`, `border_inactive #3A3C42`, `error #F07167`, `success #6FC283`.
Бар: градиент `#26272bf0→#1d1e22ed`, рамка `#ffffff1f`, тень `rgba(0,0,0,.35)`;
кнопка-солнце инвертирована (светлая пилюля `#ECEDEF` с тёмным глифом). Fuzzel:
фон `#26272bf7`, выделение `#3A3D45`, match/prompt `#4DA3FF`. Mako:
`#2A2B2FF5`, рамка `#ffffff1f`. Терминал `#1A1B1E` (ANSI — та же палитра, она
уже была под тёмный фон). GTK: `window #1C1D21`, `view #232428`,
`card #2B2C31`, `popover #2E3035`, `borders #3A3C42`, `selected #1D3A5C`.
Niri: рамка `#3F7CC4`/`#3A3C42`, тень softness 44 / `#00000080`. Обои: вертикальный
градиент `#2d3038→#121316`, белая засветка сверху 16 %, синяя снизу справа 26 %.
Переключение: клик по пилюле (aqua-cc) → `~/.local/bin/toggle-theme` → `aqua toggle`
или `aqua apply light|dark`.

## Сверка с макетом light.html (проход 2)

Что добавлено, чтобы совпасть с макетом (CSS `.wb-*`, `.mako-*`, `.fuzzel-*`, `.win-*`):

- **бар**: двойная кромка — рамка `rgba(200,203,210,.55)` + внутренний блик `inset 0 0 0 1px rgba(255,255,255,.65)` (`bar_highlight`); воркспейс-пилюли высотой 22 px (`ws_height`); разделитель 1×14 px `rgba(29,30,32,.12)` между воркспейсами и заголовком (`custom/sep`, `sep_color`); заголовок и часы с `letter-spacing -0.05px`; у трея `padding-left 10px` и `opacity 0.75` (цветные иконки приложений не спорят с монохромным баром).
- **иконки в стиле MD (один набор)**: громкость `F057F/F0580/F057E`, mute `F075F`; wifi `F05A9` (было `F0928` — сплошной клин), ethernet `F0200`, linked `F0318`, disconnected `F05AA`; батарея — 11 иконок контура с уровнем (`F008E, F007A…F0082, F0079`), зарядка `F0084/85`; иконка батареи серая (`battery_icon_color #888888`), процент — цветом текста (`ink`, состояния warning/critical/charging красятся CSS); кнопка темы — солнце `F05A8` (light) / луна `F0594` (dark), пилюля 18×18 (`dot_size`), глиф 11 px.
- **терминал**: padding `x=22 y=20` (как в макете, в карте было 20/18).
- **обои**: в рецепт добавлена третья засветка слева снизу (`wall_glow_side`: light `#bcb8ce @ 20%,80% 0.22`, dark `#484d68 @ 0.14`) — в CSS макета их три, в скрипте-примере было две.

## Правки после первого прогона

- Батарея: вместо 5 грубых иконок — 11 иконок MD (0–100 %, контур с уровнем) и
  отдельный размер текста (`battery_text_size=12px`); иконка в `format` обёрнута
  в `<span font_size="15000">`, чтобы значок был 15 px, а «67%» — 12 px.
- Кнопка темы: глиф `U+F185` в JetBrainsMono NF выглядел как шестерёнка с кривой
  заливкой («значок настроек») — заменён на `U+F05A8` (аккуратное солнце).
- Тёмная тема сделана вручную по светлой (токены и геометрия зеркалированы).

## Проверка

```sh
niri validate
fuzzel --check-config; echo $?
aqua current
pgrep -a waybar
```

## Контрол-центр aqua-cc (вместо иконок статуса)

Иконки громкости/wifi/батареи из waybar убраны. `modules-right` = `["tray", "custom/theme"]`, где
`custom/theme` — прозрачный спейсер 18×18 px (место под пилюлю). Всё остальное рисует апплет
`~/.config/aqua/bin/aqua-cc` (python3 + GTK3 + gtk-layer-shell, запускается из `spawn-at-startup` и
поднимается `aqua apply`, если не запущен):

- **пилюля** (layer `aqua-pill`, 26×26: top 14, right 23 → круг 18 px на x 1875..1893: отступ 11 px от трея и 11 px от правого края бара) — с солнцем (light)
  или луной (dark, ключ темы `cc_icon=sun|moon`), при наведении подсвечивается акцентом;
- **наведение на пилюлю** → под баром открывается панель (layer `aqua-cc`, top 52, right 26 — правый край ровно по правому краю пилюли, ширина 300):
  `Wi-Fi · <SSID> · <сигнал>%` (`nmcli`, при отсутствии wifi — ethernet/disconnected),
  `Battery · <NN>% · <Charging/Discharging>` (`/sys/class/power_supply/BAT*`),
  `Volume` с горизонтальным ползунком (0–100, `wpctl get-volume/set-volume @DEFAULT_AUDIO_SINK@`,
  при движении снимается mute); данные обновляются каждые 2 с, пока панель открыта; панель закрывается
  через 0.26 с после ухода курсора (если он не перешёл на саму панель);
- **клик по пилюле** → `~/.local/bin/toggle-theme` (`aqua toggle`);
- цвета берутся из текущей темы (`mk_bg`/`mk_bg_blur`, `ink`, `ink_secondary`, `accent`, `dot_bg`, `dot_fg`);
  апплет следит за `state.json`/`settings.conf` и сам перекрашивается при смене темы/блюра;
  `AQUA_CC_SHOW=1` — показать панель сразу при старте (для скриншотов/отладки);
- niri: `layer-rule` для `^aqua-cc$` — тень (всегда, цвет `shadow_cool`, `geometry-corner-radius 16`) и
  `blur true; xray false` при `blur=on`;
- иконки в панели — инлайн-SVG (wifi, battery, speaker, sun/moon), не зависят от шрифтов;
- нюансы GTK, из-за которых панель «пропадала» при работе с ползунком (уже исправлено):
  * `GtkScale` рисует в собственном под-окне, поэтому при наведении на слайдер `Gtk.EventBox` панели
    получает `leave-notify` → теперь выход на дочерний виджет отличается по `event.detail`
    (`Gdk.NotifyType.INFERIOR`) / перекрывается grace-таймером 260 мс, а enter/motion на самом `scale`
    тоже поднимают `panel_hover`;
  * во время перетаскивания флаг `interacting` (button-press/release на `scale`) запрещает скрытие,
    даже если курсор вышел за панель (Wayland implicit grab продолжает слать события слайдеру);
  * отладка: события апплет пишет в `~/.cache/aqua-cc.log` (enter/leave/hide-check/scale press/release).
- проверить hover/клик без живой мыши: `~/.config/aqua/tools/ptr` (маленький C-клиент `zwlr_virtual_pointer_v1`,
  niri его поддерживает; сборка — `tools/build.sh`): `ptr abs X Y`, `ptr down/up`, `ptr sleep MS`.

## Шрифт Inter везде

- `~/.config/fontconfig/fonts.conf`: `sans-serif`, `Adwaita Sans`, `Cantarell`, `DejaVu Sans`, `Noto Sans`,
  `Ubuntu` → prefer Inter; `monospace` → JetBrainsMono Nerd Font;
- `~/.config/gtk-3.0/settings.ini` и `gtk-4.0/settings.ini`: `gtk-font-name=Inter 11`;
- `gsettings` org.gnome.desktop.interface: font-name / document-font-name `Inter 11`,
  monospace-font-name `JetBrainsMono Nerd Font 11`;
- waybar/fuzzel/mako уже Inter из тем, терминал — JetBrainsMono.

## Размытие (niri background-effect) и настройки

`~/.config/aqua/settings.conf`:

```conf
blur=on            # on | off — размытие niri (экономия батареи: off)
blur_passes=3
blur_offset=3.0
blur_noise=0.02
blur_saturation=1.5
```

- `aqua blur on|off|toggle|status`, `aqua setting blur_passes 4` (и другие параметры).
- При `blur=on` в `config.kdl` (top-level блок `// >>> aqua effects … // <<< aqua effects`) пишутся
  `blur { passes … offset … noise … saturation … }` и правила: `waybar` (blur, xray по умолчанию — размывает
  обои), `launcher`, `notifications` и `aqua-cc` (blur + `xray false` — размывается то, что реально под панелью),
  окно `Alacritty` (blur, xray). Стекло прозрачнее: токены `*_blur` — bar 72 %, fuzzel 77 % (light) / 84 % (dark),
  mako 80 / 86 %.
- При `blur=off`: в конфиг пишется `blur { off }`, правила убираются, фоны возвращаются к непрозрачным
  (bar 94/93 %, fuzzel 96 %, mako 95 %).
- `blur_passes` ↑ = мягче, но дороже; `blur_offset` ↑ = глаже без доп. затрат (следить за артефактами).

## Стекло, скругления и тени (pass 8, 21.12)

Что внедрено (всё через токены тем — любую часть можно откатить значением в `themes/<name>.conf`):

- **Обои-ленты** (`wall_style=ribbons`, ключ `wall_ribbons="y0,amp,freq,phase,thick,strength,#hex;…"`):
  генератор в `gen_wallpaper()` рисует синусоидальные цветные полосы поверх базового градиента, затем блюр
  (`wall_blur` 22 light / 36 dark — при 40+ ленты расплываются в кашу) и зерно. Light: пастельные
  синий→фиолетовый→розовый→персик на белом; Dark: тёмно-синий фон + синие/фиолетовые/маджента/коралловые ленты.
  Пустые `wall_glow_side/bottom` отключают радиальные засветки (в `gen_wallpaper` они скипаются).
- **Окна niri**: `niri_radius=22` (было 16) — теперь рисуется aqua в `effects_block()` (`window-rule
  { geometry-corner-radius …; clip-to-geometry true }`), статичный window-rule из `config.kdl` удалён.
  Тени мягче: light `softness 52 spread 6 y 20 #5f68802b`, dark `56/6/20 #0000007a`. Рамки спокойнее:
  light active `#9cbce4` / inactive `#cdd0d6`, dark active `#466a9b` / inactive `#3a3c42`.
- **Тени слоёв** в `effects_block()` (всегда, даже при `blur=off`): `layer-rule shadow { on; softness; spread;
  offset; color shadow_cool }` + `geometry-corner-radius` для `^launcher$` (= `fz_radius`), `^notifications$`
  (= `mk_radius`) и `^aqua-cc$` (26) — как у уведомлений, лаунчера и панели контрол-центра.
- **fuzzel (лаунчер)**: `fz_width=46`, `fz_lines=7`, `fz_radius=22`, `fz_sel_radius=12`,
  `fz_hpad=18`, `fz_vpad=12`, `fz_ipad=10`; фон светлее/стекляннее (`fz_bg_blur` light `#f6f6f8c8`,
  dark `#26272bd4`), рамка — тонкая (alpha ~0.4), выделение нейтральное (`#e3e4e8` / `#3a3d45`).
  В fuzzel 1.15 **нет** опции `icon-size` (есть только `icons-enabled`, `icon-theme`) — `--check-config` её
  отвергает, не добавлять.
- **mako → баннер уведомлений**: `mk_width=380`, `mk_radius=20`, `mk_padding=14,16`, `mk_icon_size=40`,
  `mk_icon_radius=11`, `mk_max_visible=3`, отступы `mk_outer_margin=13,14,0,0`, `mk_margin=0,0,12,0`,
  `mk_font=Inter 10.5`; в шаблоне `mako.conf` добавлено `format=<b>%s</b>\n%b` (жирный заголовок).
- **Контрол-центр (aqua-cc)**: панель — радиус 26, `padding 12`, внутренний блик по верхней кромке
  (`box-shadow: inset 0 1px 0 rim`), внутри две «плитки» `.tile` (радиус 18, фон: light `rgba(255,255,255,.62)`,
  dark `rgba(255,255,255,.075)`): верхняя — Wi-Fi и Battery, нижняя — Volume (заголовок + проценты, ниже
  иконка динамика 20 px и ползунок: дорожка 8 px, ручка 20 px). Иконки — SVG 20 px, зазор иконка↔ползунок 14 px
  + `margin_start/end 4px` (ручка на 0 % больше не наезжает на иконку). Тень слоя — в `effects_block()`
  (радиус 26, softness 40, spread 8, y 14).
- **waybar**: рамка бара чуть мягче (`bar_border` light `#b9bcc570`, dark `#ffffff1c`).

В README — скриншоты чистого рабочего стола (`docs/screenshots/desktop-dark.jpg`, `desktop-light.jpg`).

## Отзывчивость ползунка громкости (pass 9)

Симптом: ползунок «лагал» при перетаскивании. Причина была не в fps (в десктопе нет ограничения 30 fps —
композитор и GTK рисуют с обычной частотой), а в блокировке GTK-потока:
- на каждое событие `value-changed` синхронно вызывался `wpctl set-volume` (~19 мс на процесс) и при
  необходимости `set-mute` — при перетаскивании события идут каждые 8–16 мс, очередь копилась;
- каждые 2 с таймер обновления делал синхронные `nmcli` (33–58 мс) и `wpctl get-volume` (~18 мс) прямо в
  GTK-потоке → подтормаживания, а заодно мог перезаписать положение ползунка во время перетаскивания;
- SVG-иконка динамика заново растрировалась на каждом событии.

Исправлено в `bin/aqua-cc`:
- `value-changed` → только мгновенное обновление подписи и иконки из кэша; отправка громкости — debounce 45 мс
  и `subprocess.Popen` (не блокирует);
- сбор данных (nmcli/wpctl/sysfs) — в фоновом потоке, применение через `GLib.idle_add`;
- иконки (wifi/battery/volume/pill) растрируются один раз при смене темы и кэшируются (battery — по уровню);
- пока тянется ползунок (`interacting`), фоновые обновления не трогают положение ползунка;
- на отпускании ручки отложенное значение досылается сразу.

Замер после фикса: 29 быстрых движений (15 мс шаг) — суммарный оверхед 115 мс на весь жест, CPU апплета ~90 мс
(≈3 мс на событие), громкость доезжает точно до позиции ручки. Потребление не выросло — наоборот, ушла
блокирующая работа из UI-потока; blur-настройки не менялись.

## Проверка батареи и шрифтов (pass 10)

**Батарея (idle, 15 с, 12 vCPU, blur on):**
- наши процессы: waybar 0.0–0.9 % ядра, aqua-cc (python3) 0.12 %, mako 0 %, awww-daemon 0 %, xdg-portal 0 %;
- niri: ~7.2 % одного ядра при `blur=off`, ~8.5–11.9 % при `blur=on` (в VM рендер софтовый, llvmpipe) —
  блюр добавляет ~1.5–4 п.п. одного ядра (≈0.15–0.3 % всего CPU из 12 ядер); отключается `aqua blur off`;
- основное CPU едят не темы: Electron (UI Hermes) ~47 % ядра (три процесса), hermes ~15 %, Firefox ~7 %.
Итог: наш стек на расход батареи практически не влияет.

**Шрифты (всё Inter, кроме терминала):**
- `~/.config/fontconfig/fonts.conf`: в Inter переопределены `sans-serif`, `system-ui`, `ui-sans-serif`,
  `Adwaita Sans`, `Cantarell`, `DejaVu Sans`, `Noto Sans`, `Ubuntu`, `Arial`, `Liberation Sans`, `Helvetica`,
  `Helvetica Neue`, `Nimbus Sans`, `Segoe UI`, `Roboto`, `Tahoma`, `Verdana`, а также serif-группа
  (`serif`, `Times New Roman`, `Times`, `Georgia`, `Noto Serif`, `Liberation Serif`); моно-семейства
  (`monospace`, `DejaVu Sans Mono`, `Liberation Mono`, `Consolas`, `Courier New`, `Noto Sans Mono`, `Fira Code`,
  `Source Code Pro`) → JetBrainsMono Nerd Font; Noto Color Emoji остаётся в fallback-цепочке;
- gsettings (`font-name`/`document-font-name`/`monospace-font-name`), gtk-3.0/gtk-4.0 `settings.ini`
  (`gtk-font-name=Inter 11`), waybar/fuzzel/mako/swaylock — Inter; GTK CSS без своей font-family (наследует);
- терминал не трогали: alacritty `[font.normal] family = "JetBrainsMono Nerd Font"` size 11.

## Цвет фона рабочих столов и обзора (pass 12)

Серая полоса между рабочими столами при прокрутке (и серый фон в обзоре) — это `layout { background-color }` и
`overview { backdrop-color }` niri (дефолт `#262626`); при `transparent` в layout в зазоре видны обои, но в обзоре
получается чёрный фон, поэтому полосу просто покрасили в тон системы токеном `niri_bg`:
- light: `#e6e9f3` (светлый серо-голубой в тон верхней части обоев), dark: `#0a0d1a` (глубокий синий из обоев);
- `niri-layout.kdl`: `background-color "{{niri_bg}}"`; `effects_block()`: `overview { backdrop-color "<niri_bg>" }`;
- проверено: середина прокрутки и фон обзора = цвет токена (в dark `(10,13,26)`), в обеих темах смотрится в тон.

## Glass (pass 13)

`settings.conf`: ключ **`glass=on|off`** (по умолчанию `on`) — более прозрачные «стеклянные» фоны
и светлая кромка-блик; CLI: `aqua glass on|off|toggle|status` (как `aqua blur`, дёргает `aqua apply` + уведомление).
`glass` можно менять независимо от `blur`, но эффект рассчитан на работу с размытием.

Что делает `glass=on` — в `tokens()` ПОВЕРХ `*_blur` подставляются токены темы `*_glass`:
- waybar: `bar_bg_glass` (сильно прозрачный градиент с верхним бликом), `bar_border_glass`
  (светлая кромка-«спека»), `bar_highlight_glass` (ярче внутренняя подсветка);
- fuzzel: `fz_bg_glass` (alpha ~0.66 dark / ~0.71 light) + `fz_border_glass` (белая кромка);
- mako: `mk_bg_glass` + `mk_border_glass`;
- контрол-центр (`aqua-cc`): в `build_css()` берутся `mk_bg_glass`/`mk_border_glass`, плитки прозрачнее
  (light `rgba(255,255,255,.45)`, dark `rgba(255,255,255,.06)`), верхний блик ярче; апплет сам
  перекрашивается при смене `settings.conf` (следит за mtime в `watch()`).

`glass=off` возвращает прежние поверхности (`*_blur` при `blur=on`, иначе исходные `*_bg`).
Значения (light / dark):
```
bar_bg_glass       linear-gradient(180deg, #ffffff9e, #f3f4f98a 55%, #e9ebf27d) / linear-gradient(180deg, #3d414d9e, #22242c94 55%, #191b228f)
bar_border_glass   #ffffffa6 / #ffffff38          bar_highlight_glass  rgba(255,255,255,0.85) / rgba(255,255,255,0.16)
fz_bg_glass        #f8f8fbb5 / #1e2027ab         fz_border_glass      #ffffffd9 / #ffffff4d
mk_bg_glass        #f4f4f4bd / #23252cad         mk_border_glass      #ffffffc2 / #ffffff42
```

## Контрол-центр 2.0 (pass 14)

**Настройки (`settings.conf`)**: добавлены `shadows=on|off` (тени окон/слоёв/бара) и `power=on|off`
(режим энергосбережения). `effective(st)` в движке считает действующие режимы: `power=on` гасит
`blur`, `shadows` и `glass`; `glass` работает только при действующем `blur`. CLI (унифицировано для
`blur|glass|shadows|power`): `aqua <ключ> on|off|toggle|status` (применяет тему и шлёт одно уведомление;
`apply` вызывается с `notify=False`, чтобы не было дубля «Theme reloaded»).
- `tokens()`: при `shadows=off` → `bar_shadow` = нулевой box-shadow и токен `niri_shadow_block="off"`;
  шаблон `niri-layout.kdl` пишет `shadow { {{niri_shadow_block}} }`.
- `effects_block()`: при `shadows=off` не выводит `layer-rule shadow` для launcher/notifications/aqua-cc;
  при `power=on` — как при `blur=off` + без теней.
- **Режим чтения**: `aqua night on|off|toggle|status` — через [sunsetr](https://github.com/psi4j/sunsetr)
  (`cargo install sunsetr`). Конфиг `~/.config/sunsetr/sunsetr.toml` создаётся автоматически
  (`DEFAULT_SUNSETR_TOML`: backend wayland, transition_mode static, smoothing=true, startup/shutdown 1.2 c,
  3600K/95%): `on` → `sunsetr -b` (плавный вход), `off` → `sunsetr stop` (плавный выход). niri поддерживает
  `zwlr_gamma_control_manager_v1`.
- **Раскладка**: в waybar — встроенный модуль `niri/language` (`"format": "{short}"`), слева от трея,
  стиль `#language` в `waybar.css` (пилюля в цвете воркспейсов). Событийный (без опроса).
- **aqua-cc**: Gtk.Stack из трёх видов + главный вид:
  * статус-плитка: Wi-Fi (ПКМ → вид NetworkManager: переключатель `nmcli radio wifi`, список сетей
    `nmcli dev wifi list`, подключение/«Отключиться», подсказки/ошибки через notify-send), Battery;
  * Volume (как раньше);
  * **группа кнопок** `BUTTONS` (в начале файла aqua-cc: `{id,label,icon}`, адаптивная сетка до 4 в строке —
    1 → 100 %, 2 → 50 %, 3 → 33 %, 4 → 25 %, дальше перенос; сейчас Night / Saving / Bluetooth):
    Night → `aqua night toggle`; Saving → `aqua power toggle`; Bluetooth → клик `bluetoothctl power on|off`,
    наведение (350 мс) → вид Bluetooth: скан (`bluetoothctl --timeout 3 scan on` в фоне раз в ~5 с),
    список устройств (до 8), клик — connect/disconnect, подключённое помечено;
  * **Settings** внизу — раскрывается при наведении (Gtk.Revealer, 400 мс грейс): Blur (управляет blur+glass)
    и Shadows — `Gtk.Switch` → `aqua blur|shadows on|off`;
  * клик по пилюле — смена темы; наведение на пилюлю всегда открывает главный вид;
  * курсор-pointer на всех кликабельных элементах (`Gdk.Window.set_cursor` на realize);
  * нюансы GTK (важно при доработке): смена вида под курсором вызывает `leave` от скрытых EventBox —
    игнорируем `leave` с `w.get_mapped()==False`; `Gtk.Switch` внутри раскрывающегося списка сам шлёт
    enter/leave — подключён и к `on_settings_enter/leave`; фон-слой панели не получает enter, пока курсор
    не двинется — поэтому `panel_hover` держится за счёт игнора скрытых.

## pass 15 — раскладка/бары и контрол-центр v3 (надёжный ввод)

- waybar: `bar_spacing=10` (было 14) в обеих темах — отступы от вертикального разграничителя
  (`#custom-sep`) и вокруг модулей чуть плотнее; `#language` — вертикальные отступы
  `padding: 4px 7px`, `min-height: 0`, `border-radius: 7px` (пилюля больше не обжимает текст).
- aqua-cc: **один GdkWindow ввода на всю панель** (EventBox), наведение/клики — ручным
  hit-testing (`add_hit(widget, on_click=, on_enter=, on_leave=, hover=, cursor=)`;
  `hit_at(x,y)` через `widget.translate_coordinates()` → (x,y) без ok + `get_allocation()`).
  Причина: `Gtk.Stack` и `Gtk.Revealer` на GTK3/Wayland создают дочерние GdkWindow-подповерхности
  (у Revealer `has_window=True`), которые перехватывают указатель у окна ввода (leave с detail
  NONLINEAR, `raise_()` не помогает) → панель «не водится курсором» и закрывается.
  Поэтому: виды (main/wifi/bt) — обычные Box + show/hide; список Settings — Box + show_all/hide;
  переключатели — свои CSS-виджеты `.tgl/.tgl-knob` (вместо Gtk.Switch, у него своё окно);
  курсор — `GdkWindow.set_cursor(pointer|None)` на окне ввода; hover-класс `.hover` — вручную.
  Gtk.Scale сохраняет своё окно (проверено), его enter/leave только держат панель открытой.
- Защита от ресайза: `views_box.set_size_request(-1, высота главного вида)` (окно не схлопывается
  при смене вида — курсор не выпадает из поверхности) + `_guard_resize(450 мс)` — leave от `panel_ev`
  в это окно игнорируется (композитор шлёт leave при изменении размера окна под курсором).
- Bluetooth-скан — отдельным потоком (`bluetoothctl --timeout 3 scan on`), сбор данных в `_gather`
  читает кэш `bluetoothctl devices` (без 3-секундной блокировки).
- `tools/ptr`: добавлены `rdown/rup` (ПКМ, button 273) и `line x0 y0 x1 y1 steps ms` (плавное
  движение — проверка наведения без «телепортов»).
- Проверено: плавный проход курсором по всей панели (75 motion, без закрытий), hover на кнопках/
  строках/переключателях, клики Night (sunsetr вкл/выкл), Saving (power, 7↔0 layer-rule),
  Settings (Blur/Shadows: blur=off→3, shadows=off→4 правила), ПКМ по Wi-Fi → вид NM → «‹» обратно,
  наведение на Bluetooth → список устройств → «‹».

## pass 16 — тумблеры, Bluetooth-кнопка, уведомления под панелью

- **Тумблеры (`.tgl`)**: в `Gtk.Box` `halign` не перемещает ребёнка → в `set_toggle()` ползунок
  перекладывается: `box.remove(knob)` + `pack_end` (вкл) / `pack_start` (выкл) + `knob.show()`
  (цвет `.on` и позиция едут вместе).
- **Bluetooth-кнопка**: наведение больше НЕ открывает вид (только подсветка `.hover`); клик открывает
  вид `bt` (внутри — переключатель питания и список устройств). Пустая плитка списка скрывается:
  `bt_listbox.hide()` когда BT выключен или устройств ещё нет (подсказка «Bluetooth выключен» /
  «Поиск устройств…» без полоски-плитки); в Wi-Fi виде так же `wifi_listbox.hide()` при выключенном радио.
- **mako**: `layer=top` + `outer-margin=52,14,0,0` — уведомления теперь под баром и ПОД overlay-панелью
  (раньше `layer=overlay` поверх панели перехватывали указатель: курсор, заходя на тост, закрывал панель
  и не давал нажать переключатель; заодно тосты больше не закрывают бар/трей).
- **Панель**: ввод перенесён на само окно панели (EventBox-подповерхность убрана совсем); в
  `on_panel_leave` leave с `detail==3` и координатами строго внутри окна трактуется как «указатель над
  оверлеем поверх панели / слайдером» → панель остаётся открытой (+ watchdog 0.7 с, если курсор так и не
  вернулся). `_base_height` (276) считается после первых данных, когда иконки уже отрисованы, и
  `views_box` не даёт окну сжиматься меньше главного вида.

## pass 17 — отступы панели и уведомлений наравне с окнами

- Ориентир — сетка окон niri: `gaps 16`, окно начинается под баром (`top 10 + height 34 + gaps 16 = 60`),
  справа/слева/снизу по 16 px (окно занимает x 16…1904, y 60…1184 на 1920×1200).
- `aqua-cc`: `layer_window("aqua-cc", 0, 0, 60, 16)` — top 60, right 16 (было 52, 26).
- `mako`: `mk_outer_margin=60,16,0,0` в обеих темах (было 52,14) — уведомления по тем же направляющим,
  что панель и окна. Пилюля в waybar остаётся на своём месте (выровнена по трею).

### pass 17a — поправка: mako margin top 16 (а не 60)

mako теперь в слое `top`, а waybar в том же слое выставляет exclusive zone (10 + 34 = 44 px) →
композитор сдвигает surface уведомления вниз на 44 px. Поэтому `mk_outer_margin=16,16,0,0`:
видимый верх тоста = 44 + 16 = 60, вровень с верхом окна и панелью (панель в слое `overlay`,
её strut бара не сдвигает — у неё margin top 60). Шаблон `mako.conf` снова содержит `height={{mk_height}}`.

## pass 18 — «панель иногда не скрывается»

Причины и фикс:
- `_guard_resize()` (450 мс после смены вида/настроек/списков) **молча игнорировал** leave, если курсор
  уходил с панели в это окно → панель оставалась висеть до следующего взаимодействия.
- Однократный `_overlap_watch` мог «сгореть» вхолостую (перевход + повторный leave) и не назначить
  новую проверку → тоже зависание.
- Теперь: любой «отложенный» leave (detail==3 с координатами внутри окна ЛИБО активный resize-guard)
  запускает **опросный watchdog** (`_overlap_watch`: проверка каждые 150 мс, скрытие если с последнего
  события указателя на панели прошло ≥ 0.35 с → `panel_hover=False` + `schedule_hide`), который
  отменяется при enter/motion (`_stop_overlap_watch`) и останавливается при скрытии.
  Обычный уход без detail 3 по-прежнему прячет сразу (260 мс).
- Проверено: курсор стоит на панели/в раскрытых настройках 2–2.5 с — не скрывается; быстрый увод
  (в т.ч. в пределах 450 мс после клика Bluetooth) — скрывается через ~0.5–0.6 с.

## pass 19 — настройки открываются только по клику

- Hover-раскрытие Settings убрано: у шапки только `on_click` (`on_settings_header_click` →
  `_open_settings()` / `_collapse_settings()`), hover остаётся лишь подсветкой `.gear.hover`.
- Убран и hover-keep-open у строк-тумблеров и контента списка (`on_settings_enter/leave`,
  `settings_hover`, `settings_close_src` удалены). Список остаётся открытым, пока пользователь сам не
  кликнет по Settings или панель не скроется (при скрытии — `_collapse_settings()`, при повторном
  наведении на пилюлю — тоже свёрнут).

## pass 20 — «Transparency» в настройках панели

- Новый ключ `transparency=on|off` (по умолчанию on) в `settings.conf`, CLI
  `aqua transparency on|off|toggle|status` (в общей группе blur/glass/shadows/power), исключён из
  `aqua setting`.
- `effective(st)` теперь 5 значений: `(blur, glass, shadows, power, transparency)`;
  при `transparency=off` → `blur=False`, `glass=False` (непрозрачным фонам blur не нужен, экономия CPU),
  тени остаются по своему переключателю.
- `tokens()` при выключенной прозрачности: `bar_bg`, `fz_bg`, `mk_bg` → все hex-цвета в alpha ff
  (функция `opaque()`, понимает и `linear-gradient(...)`), `term_opacity=1.0` (alacritty непрозрачный).
- `effects_block()`: blur-правила и `blur { off }` считаются по effective → при transparency=off
  niri получает `blur { off }` и только shadow layer-rule (3 шт.).
- aqua-cc: в списке Settings третья строка **Transparency** (`.tgl`, `set_setting("transparency", on)`);
  `build_css()` при `transparency=off` рисует панель полностью непрозрачной (`rgba(mk_bg, 1.0)`).

## pass 21 — оптимизация энергопотребления (без изменений дизайна)

Аудит (замер по /proc, % одного ядра; 12 ядер, llvmpipe):
- `aqua-cc`: скрытая панель ~0.0–0.07 %, открытая (непрерывный опрос) 0.42–0.87 % → 0.27 %;
- waybar < 0.05 %, mako 0, awww-daemon 0; движок `aqua` работает только по вызову;
- niri ~7.5–8 % (софтверный композитинг llvmpipe + постоянно перерисовывающиеся окна; blur on/off в пределах шума);
- основное потребление системы — electron/hermes/firefox, не тема.

Что сделано в коде темы (внешний вид не менялся):
- `night_running()` — без форка `pgrep`: быстрый скан `/proc/*/comm` (сырые os-вызовы, ~7 мс) и кэш (раз в 3 тика);
- `bluetoothctl show` — раз в 3 тика (7.5 с), всегда свежий в виде Bluetooth;
- `nmcli`/`wpctl` — свежие при открытии панели, после действий (`_after`) и отпускании ползунка; в главном
  виде дальше опрос раз в 4 тика (10 с), в виде Wi-Fi — каждый тик;
- тики: refresh 2.0→2.5 с (только при открытой панели), watch 1.0→1.5 с;
- UI: `set_label` только при изменении текста, иконки/класс `.active` кнопок — только при смене состояния,
  `set_toggle` — no-op при том же значении, SVG-иконки растрируются один раз;
- движок уже кэширует: обои по `wall_sig` (не перегенерируются), запись файлов только при изменении,
  перезапуск waybar/mako только если что-то поменялось.

## pass 22 — центрирование воркспейсов, отступы раскладки, ползунок громкости

- **Воркспейсы (waybar)**: текст был прижат влево из-за дефолтного `min-width` waybar у `#workspaces button`
  (пустое место справа) и `xalign=0` у label. GTK CSS `text-align` не поддерживает (невалидное свойство
  ломает весь stylesheet waybar!). Решение: `#workspaces button { min-width: 0; }` — кнопка
  = текст + равные поля, `ws_padding` 9→13 px (ширина пилюли та же, цифра ровно по центру; проверено
  замером: отступы слева/справа 14/14 px).
- **Раскладка `#language`**: пилюля по высоте как у воркспейсов — `margin: 6px 2px 6px 0; min-height: 22px;
  padding: 0 8px;` (отступы сверху/снизу).
- **Ползунок громкости**: `Gtk.Scale` криво мапит клик: значение→позиция считается по полной ширине
  дорожки (`kx = L + v·W`), а клик→значение — по `W−2·slider` (кноб уезжал от курсора: левее слева,
  правее справа). Заменён своим составным ползунком на `Gtk.Fixed` (CSS-боксы `.strack/.shigh/.sknob`,
  без Cairo): `v = (x − tx − r)/(W − 2r)`, центр кноба `= r + v·(W − 2r)` — кноб всегда точно под
  курсором (проверено кликами/драгом: смещение ≤ 0.5 px). `Gtk.Overlay` не подошёл — его overlay-дети
  создают дочерние GdkWindow и перехватывают указатель (leave detail 2). Драг обрабатывается на окне
  панели (`on_panel_release`, motion при `interacting`), отпускание/уход — завершают драг и шлют
  финальное значение в `wpctl`.

## pass 23 — одинаковая ширина пилюль воркспейсов

- Цифры Inter пропорциональные: «1» уже «2», пилюли различались на ~2 px. В `#workspaces button`
  добавлено `font-feature-settings: "tnum"` (табличные цифры — GTK CSS это поддерживает, проверено:
  waybar без ошибок, обе пилюли ровно по 36 px при 12 px шрифте, отступы 15/15).
- Фиксированную ширину «с запасом под 2 цифры» сделать без потери центрирования нельзя: waybar-кнопка
  рисует label с `xalign=0`, а GTK CSS не умеет `text-align` (невалидное свойство ломает весь стиль);
  при `min-width` больше текста текст съезжает влево. Поэтому `min-width: 0` + tnum: 1–9 одинаковые,
  10+ — шире естественным образом.

## pass 24 — акцентный цвет в настройках

- Новый ключ `settings.conf`: `accent=#RRGGBB` (пусто = акцент темы по умолчанию: dark #0A84FF, light #0075E8).
  CLI: `aqua accent #RRGGBB | auto | status` (также работает `aqua setting accent '#RRGGBB'`).
- Движок (`tokens()`): при заданном `accent` пересчитывает все акцент-зависимые токены от базового accent
  темы: `accent` (напрямую), `accent_soft`/`ws_active_bg` (смесь с фоном — полупрозрачная пилюля
  активного воркспейса), `niri_border_active` (приглушённая рамка окна), `niri_tab_active`,
  `fz_prompt_color`/`fz_selection_match`, `mk_progress` (alpha сохраняется), `gtk_accent_bg`/`gtk_accent`,
  `sw_ring_clear`/`sw_key_hl`, `border_active`, `accent_soft` (курсор/выделение alacritty).
  Формула: каждый токен раскладывается как `mix(A0, база, t)` (база — белый/чёрный/surface/paper по МНК,
  ошибка ≤16); `accent+суффикс` сохраняет альфу. При `accent=` (auto) файлы байт-в-байт совпадают с
  дефолтным видом (проверено `cmp` для waybar/niri).
- aqua-cc: в списке Settings новая строка **Accent** — цветной свотч (16×16 RGBA-пиксбуф со скруглением,
  без Cairo) и поле ввода `#RRGGBB` (Enter → `aqua accent`). Панель получила
  `KeyboardMode.ON_DEMAND` (клик по полю даёт ввод с клавиатуры); поле/свотч обновляются при смене
  акцента из CLI. Акцент в апплете (тумблеры, кнопки, ползунок, hover пилюли) берётся из
  `read_theme()` с учётом override.

## pass 25 — ползунок громкости при первом открытии

- `GtkWidget::size-allocate` вызывается до того, как GTK сохранит new allocation → внутри обработчика
  `get_allocated_width()` ещё старый (0), поэтому `_slider_sync()` выходил по `W <= 20` и дорожка/заливка
  оставались нулевой ширины до первого изменения громкости. Фикс: в обработчике передаём размеры из
  сигнала (`a.width/a.height`), плюс `idle`-синк после `show_panel` и синк в каждом `_apply_data`.

## pass 26 — курсор терминала следует за акцентом

- `term_cursor` и `term_selection` (alacritty) не входили в список accent-зависимых токенов и оставались
  синими при смене акцента. Добавлены в `follow()`: при заданном `accent` курсор = светлый оттенок акцента
  (`mix(accent, #FFFFFF, ~0.40)`), выделение — приглушённый акцент; при `auto` — исходные значения темы
  (#6fb0f2 / #33455c для dark).

## pass 27 — строка Blur выезжает из-под Transparency

- Порядок в Settings: **Transparency → Blur → Shadows → Accent**. Blur находится в клип-контейнере
  `Gtk.ScrolledWindow` (policy EXTERNAL, без скроллбаров, `min_content_height 0`), высота которого
  анимируется (9 шагов × 16 мс, ease-out cubic) от 0 до natural-высоты строки и обратно.
  При `transparency=off` контейнер скрыт (строки Blur нет и лишнего зазора нет); при включении
  строка «выезжает» из-под Transparency, при выключении — уезжает.
- Окна клип-контейнера делаются сквозными для указателя (`Gdk.Window.set_pass_through(True)` по всему
  дереву окон), поэтому клики/ховер по Blur по-прежнему ловит окно панели; в `hit_at` область строки
  дополнительно обрезается видимой высотой клипа (`hit["clip"]`).
- При открытии настроек видимость строки синкается мгновенно (`_sync_blur_row`), анимация — только
  по клику тумблера Transparency (`on_transparency_toggle`). На время анимации продлевается
  `_guard_resize`, панель не схлопывается и не закрывается.

## pass 28 — blur не включается сам при включении прозрачности

- `aqua transparency on|off|toggle` теперь всегда сбрасывает `blur=off` в settings.conf (при любом
  переключении прозрачности). Скрытая строка Blur раньше хранила blur=on, и после возврата
  прозрачности blur мгновенно включался; теперь при включении Transparency строка Blur выезжает
  выключенной, включать её нужно вручную. Проверено: blur on → transparency off (blur=off) →
  transparency on (blur=off, `blur {{ off }}` в niri; возврат blur on — снова blur-блок).

## pass 29 — ревизия состояний, оптимизация, полная проверка

- **Движок (`aqua`) — единая точка изменения настроек**: добавлены `notify(msg)` и
  `save_settings(changes, notify_text=None, niri_only=False)` (чтение → изменение → запись →
  apply/только niri → баннер). На них переведены флаги blur/glass/shadows/power/transparency
  (с правилом «transparency сбрасывает blur»), `aqua accent`, `aqua setting` (числовые параметры —
  `niri_only`; `accent` через `setting` теперь отклоняется с подсказкой `aqua accent`).
- **Апплет (`aqua-cc`)**:
  - `apply_theme()` кэширует результат `build_css()` (CssProvider перезагружается только при реальном
    изменении CSS — переключение blur/shadows больше не перечитывает и не перекрашивает всё дерево) и
    ключ набора иконок `(theme, ink, ink_secondary, accent)` (SVG-пиксбуфы не перерисовываются зря).
  - `_slider_sync()` кэширует геометрию `(W, H, kx)` — на каждом 2.5-секундном тике не дёргает
    relayout `Gtk.Fixed`; дубль вызова в `_apply_data` убран.
  - Все вызовы движка из апплета идут через `_engine(*args, after=...)` (лог, async, `_after`);
    `read_theme(settings=None)` не парсит `settings.conf` дважды; `watch()` читает настройки один раз.
  - `on_transparency_toggle` сразу синкает тумблер Blur в off (движок сбрасывает `blur=off`) — нет
    мигания «on» до обновления данных.
  - Удалено неиспользуемое состояние (`self.updating`).
- **Проверено** (матрица): темы light/dark; blur off/on; shadows off/on (4↔7 layer-rule); power
  on/off (0↔7); transparency off/on + сброс blur; glass; accent set/auto (waybar/alacritty/fuzzel/mako/
  gtk/swaylock/niri); `setting blur_passes`; отказы валидации (`setting accent`, неизвестный ключ);
  `waybar` CSS без ошибок; `niri validate`; UI-потоки панели (Blur вкл/выкл, Transparency off→on с
  выездом Blur-строки и blur=off, обратно); ползунок (клик 1750 → 0.48, драг до 1830 → 0.84);
  переключение темы кликом по пилюле (dark↔light↔dark). CPU: апплет 0.00% в покое, 0.25% при открытой
  панели; waybar 0.12%.

## pass 30 — ползунок микрофона, тумблеры mute, чистка трея

- **Громкость**: плитка Volume теперь содержит две группы — `Volume` (sink) и `Microphone` (source,
  `@DEFAULT_AUDIO_SOURCE@`). В заголовке каждой: подпись, значение (`45%` или `Muted`) и тумблер
  `.tgl` (включён = заглушено, акцентный цвет); при mute иконка меняется на перечёркнутую
  (`vol_mute` / новый `mic_mute`), подпись — `Muted`. Клик по тумблеру — `wpctl set-mute <target> 1|0`;
  перетаскивание/клик по ползунку — `wpctl set-volume` + авто-снятие mute. При отсутствии источника
  строка Microphone скрывается (`mic_ok`).
- Ползунки обобщены: `self.sliders = {"out": {...}, "mic": {...}}` (виджеты `Gtk.Fixed`
  `fx/track/hl/knob`, `val`, `target`, `pending`, `timer`; `self._drag_key` — какой тащат); прежняя
  сетевая логика `_slider_sync(key)`, `_slider_from_ptr(key)`, `_flush_volume(key)`, `on_mute_toggle(key)`.
  Кэш геометрии `geom` заменён на `w/kx` (переставляем детей `Gtk.Fixed` на каждом синке — иначе после
  первого layout кнобы/дорожки могли остаться в позиции 0) + `map-event` → `_slider_sync_idle`
  (форс-переукладка после показа).
- **Исправлен регресс**: иконка динамика не добавлялась в строку ползунка ещё с pass 22 (потерялась при
  замене Gtk.Scale) — теперь иконки есть у обеих строк (20 px, spacing 14).
- **Трей / NetworkManager**: иконка в трее была не модулем waybar, а `nm-applet`, который автозапускался
  юнитом `app-nm\x2dapplet@autostart.service` (systemd-xdg-autostart-generator из
  `/etc/xdg/autostart/nm-applet.desktop`) — поэтому она возвращалась после перезапуска. Отключено:
  `~/.config/autostart/nm-applet.desktop` с `Hidden=true`, процесс остановлен, после `daemon-reload`
  юнит исчез. `install.sh` делает то же самое (`pkill -x nm-applet` + файл), `uninstall.sh` убирает файл.
  Wi-Fi по-прежнему управляется из панели через `nmcli`.

## pass 31 — mute: приглушённая иконка и авто-mute при 0

- В `_build_icons()` иконки `vol_mute` и `mic_mute` теперь рисуются цветом `ink_secondary` (вместо
  `ink`) — в mute иконка заметно темнее/серее обычной (проверено визуально: перечёркнутый микрофон
  серый, динамик без mute — белый).
- `set_volume()`: при `v == 0` вместе с `set-volume` шлётся `wpctl set-mute <target> 1` (при `v > 0` —
  `0`). `_flush_volume()` синкает локальное состояние: громкость 0 → тумблер mute включается сам,
  подпись `Muted`, приглушённая иконка; поднятие громкости выше 0 → mute снимается автоматически.
  Проверено: клик в 0 по Volume → `Volume: 0.00 [MUTED]`, клик на 44% → `Volume: 0.44` (без mute);
  то же для Microphone.

## pass 32 — без задержки надписи Muted

- Причина задержки: при отпускании ползунка на 0 `_slider_from_ptr()` перерисовывал подпись в `0%`
  (muted=False), а `_flush_volume()` видел, что `vol_muted` уже True, и пропускал обновление подписи —
  «Muted» возвращался только со следующим тиком `_apply_data` (до 2.5 с). Теперь при драге значение 0
  сразу показывается как `Muted` (`_show_volume(key, pct, pct == 0)`), а `_flush_volume()` всегда
  синкает подпись/иконку с фактическим состоянием mute. Проверено: клик/драг в 0 → `Volume: 0.00 [MUTED]`,
  подпись `Muted` и приглушённая иконка сразу.

## pass 33 — 0% = Muted при первом открытии, мелкий шрифт, компактные тумблеры

- `_apply_data()`: действующий mute = `wpctl [MUTED]` **или** громкость 0% (для Volume и Microphone):
  при первом открытии панели с громкостью 0 (даже без флага MUTED у wpctl) подпись сразу `Muted`,
  тумблер включён, иконка приглушённая. Проверено: `wpctl get-volume` = `Volume: 0.00` →
  панель показывает `Muted` и ON.
- Заголовки Volume/Microphone: новые классы `.vol-lbl` (10.5 px, sub) и `.vol-num` (12 px, value)
  вместо `.sub`/`.value` (11/13.5 px) — шрифт в этих местах меньше.
- Тумблеры во всей панели (Settings + громкость/микрофон): `.tgl` 40×22 → 32×18, `.tgl-knob`
  18×18 → 14×14 (margin 2) — компактнее и аккуратнее.

## pass 34 — оптимизация рантайма и чистка

- **aqua-cc**:
  - `_after()` — один общий отложенный refresh-таймер (предыдущий отменяется) вместо накопления
    параллельных таймеров после серии кликов;
  - `_apply_data()` больше не парсит `ink` каждый тик — только при изменении батареи;
  - `icons_key` без `accent`: смена акцента больше не перерисовывает SVG-иконки (акцент влияет только
    на CSS, пилюля/иконки от него не зависят);
  - `_slider_sync()` кэширует полную укладку `(W, H, kx)` и пропускает `Gtk.Fixed.move()` для mapped
    виджета, если геометрия не изменилась (сброс кэша на map/показ и `apply_theme`);
  - в `_flush_volume()` тумблер mute синкается всегда (после поднятия громкости с 0 он сразу гаснет,
    не дожидаясь тика).
- **aqua (движок)**:
  - скан `/proc` без fork (`proc_pids(comm)`, `proc_has_cmd(substr)`) вместо `pgrep` в `ensure_cc()`,
    `night` (`status/toggle`), `set_wallpaper()` (`*-daemon`/`swaybg`);
  - `read_settings()` кэшируется по `st_mtime_ns`, `write_settings()` обновляет кэш — один прогон
    `apply()` читает settings.conf один раз вместо 3–4;
  - `send_notify(msg, ms, title)` — единый хелпер (убраны `notify-send`-плечи и мёртвая переменная в
    `toggle()`);
  - удалён кэш-мусор `~/.config/aqua/bin/__pycache__`.
- **Проверка**: `engine_test` — 25/25 ok (темы, blur/shadows/power/transparency/glass/accent, setting,
  waybar CSS, niri validate); `aqua night status`, `gen-wallpaper` (кэш), `reload`; UI: панель, слайдер
  (клик 0 → Muted, подъём → 55% и тумблер сразу off), mute-тумблеры, настройки; CPU: апплет 0.00% в
  покое, ~0.38% с открытой панелью. Никаких новых зависимостей.

## pass 35 — плавный выезд настроек, кнопки по 3, меню питания

- **Анимация списка настроек**: `settings_content` обёрнут в такой же клип-контейнер
  (`Gtk.ScrolledWindow`, policy EXTERNAL, `min_content_height 0`, окна `set_pass_through`), как строка
  Blur. `_open_settings()` показывает клип с высоты 0 и анимирует до natural-высоты контента
  (`_animate_settings`: 12 шагов × 16 мс, ease-out cubic); `_collapse_settings()` анимирует обратно и
  скрывает контент по завершении. При скрытии панели/сворачивании из пилюли — мгновенно
  (`animate=False`). Логическое состояние — `self.settings_open` (раньше `_settings_open()` смотрел на
  видимость виджета, что ломало бы клики во время закрывающей анимации). Хиты строк настроек
  обрезаются видимой высотой `settings_clip` (в `hit_at` для потомков `settings_content`).
  В CSS: `scrolledwindow, scrolledwindow viewport { background: transparent; border: none; }`.
  Проверено: Transparency и Shadows в списке кликаются через клип (тумблеры переключаются),
  закрытие/повторное открытие работают, при уходе курсора панель скрывается и список сбрасывается.
- **Сетка кнопок — максимум 3 в строке**: `BUTTONS` режется по 3 (`range(0, len(BUTTONS), 3)`);
  адаптация: 1 кнопка → 100%, 2 → 50%, 3 → 33%. Комментарий в начале `bin/aqua-cc` обновлён.
- **Меню питания**: новая кнопка `Power` (`{"id":"pwr","label":"Power","icon":"power"}`, иконка
  `icon_power`) занимает вторую строку (1 кнопка → на всю ширину) и открывает вид `power`
  (`build_power_view`) — строки **Sleep** / **Reboot** / **Shutdown** с пояснениями; `do_power(action)`
  запускает `systemctl <action>` в фоне (suspend / reboot / poweroff; ошибка → notify-send), панель
  скрывается. На активной локальной wayland-сессии logind разрешает эти действия без пароля
  (проверено `pkcheck --action-id org.freedesktop.login1.*` — allowed).

## pass 36 — transition у hover-эффектов, Power всегда 100%

- CSS-переходы (GTK3 CSS `transition`) добавлены ко всем hover/active-элементам панели:
  `.pill` (фон), `.btn` (фон) и `.lbl` (цвет), `.gear`, `.netrow` и `.title`, `.tgl` (фон),
  `entry` (фон/рамка), `.tgl-knob` (margin). Подсветка/снятие ховера теперь плавные (~140 мс).
- Сетка кнопок: последняя кнопка `BUTTONS` всегда выводится отдельной строкой на всю ширину
  (100%), остальные режутся по 3 (1 → 100%, 2 → 50%, 3 → 33%). Сейчас: Night/Saving/Bluetooth в
  первом ряду, Power — второй ряд во всю ширину. Если добавить кнопки перед Power, они пойдут в
  обычную адаптивную сетку, Power останется последним и на 100%.

## pass 37 — здоровье батареи в строке Battery

- `read_battery()` теперь возвращает `(cap, status, health)`: здоровье = `charge_full / charge_full_design`
  (или `energy_full / energy_full_design`), округлённое до процентов; на этой машине 4621000/5145000 → 90%.
- `_apply_data()` показывает `47% · Discharging · 90% health` (если `health` нет — как раньше, без хвоста);
  ключ кэша `_cur_bat` включает health. Проверено визуально: строка целиком помещается в плитке.

## pass 38 — оптимизация опроса и движка, чистка

- **aqua-cc**:
  - батарея: каталог `BAT*` в sysfs кэшируется (glob один раз), здоровье (`full/design`) считается один раз
    и кэшируется — на каждый 2.5-секундный тик остаётся 2 чтения `capacity/status` вместо 6+glob;
  - `read_settings()` кэшируется по `st_mtime_ns` (как в движке) — не перечитывает файл на каждом тике
    и в `watch()`;
  - опрос сети/громкости: `wpctl` (sink+source) — не чаще раза в 4 тика (~10 с) в любом виде, свежие
    чтения после действий (`_after`) и при смене вида (`set_view` сбрасывает кэши);
  - в видах `bt`/`power` сетевые команды (`nmcli`) не запускаются — сеть там не отображается;
  - в виде `wifi` подключённая сеть берётся из уже полученного `nm_wifi_list()` — второй
    `nmcli dev wifi` не запускается; при отсутствии активной сети проверяется только проводное
    (`_nm_dev_status()`), без повторного скана Wi-Fi;
  - в виде `power` не опрашиваются `night` (скан /proc) и `bluetoothctl show`.
  - CPU: апплет 0.00% в покое, ~0.12% с открытой панелью (было ~0.38%).
- **aqua (движок)**: `apply()` различает изменения шаблонов и только niri-блока: при изменении только
  niri-конфига (`blur/shadows/power/transparency`-эффекты) `reload_apps()` (SIGUSR2 waybar + makoctl)
  не вызывается — niri сам перечитывает `config.kdl`; уведомление «Theme reloaded» при `notify=True`
  отправляется отдельно.
- **Проверка**: `engine_test` 16/16 ok; UI — main (Battery `46% · Discharging · 90% health`), Wi-Fi вид
  со списком, назад, Power вид; ошибок в stderr нет. `~/.config/aqua/bin/__pycache__` удалён.

## pass 39 — энергосбережение гасит прозрачность; ползунок микрофона при первом открытии

- **Saving (power=on) теперь отключает и прозрачность**: `effective()` в движке и апплете —
  `transparency = (transparency == "on") and not power` (как и для blur). Итог при `aqua power on`:
  waybar/fuzzel/панель непрозрачные (`#26272bff`), alacritty `opacity = 1.0`, `blur { off }`, 0 layer-rule,
  тени off. В панели: тумблер Transparency показывает выкл (клик игнорируется — `transparency locked by
  power saving`), строка Blur скрыта (`_sync_blur_row` смотрит на действующую прозрачность, синк при
  смене `self._tr_eff` в `_apply_data`). При `power off` всё возвращается (свойства прозрачности не
  сбрасываются, в отличие от blur при переключении Transparency).
- **Ползунок микрофона после ребута**: если при старте `wpctl` ещё не отдал sink/source (PipeWire не
  готов), `_vol_cached` хранил `None` и группа Microphone оставалась скрытой до 10-секундного тика.
  Теперь `_gather` перечитывает громкость каждый тик, пока значение `None`; при появлении источника
  (`mic_ok` False→True) сбрасывается укладка ползунка (`lay/w/kx`) и `_slider_sync_idle` перекладывает
  дорожку/кноб после allocation. Проверено: сразу после перезапуска апплета при первом открытии панели
  у Microphone видны дорожка, заливка и кноб.

## pass 40 — уведомления слева от открытой панели (mako mode)

- В `templates/mako.conf` добавлена секция `[mode=panel]` с `outer-margin={{mk_outer_margin_panel}}`;
  новый токен тем `mk_outer_margin_panel=16,328,0,0` (top 16; right 16 + панель 300 + зазор 12) —
  в этом режиме уведомления прижаты левее панели (правый край 1592, панель с 1604, зазор 12 px),
  верх выровнен по панели/бару.
- `aqua-cc`: `mako_panel(on)` — `makoctl mode -a panel` при `show_panel()` и `-r panel` при скрытии
  панели (обычное закрытие, клик по пилюле, меню Power); вызовы неблокирующие (`Popen`). Mako
  применяет режим к уже висящим уведомлениям сразу (они переезжают влево/обратно), новые тоже
  наследуют текущий режим. В `makoctl mode` при открытой панели: `default panel`, после закрытия:
  `default`.
- Проверено: тестовое уведомление при закрытой панели справа (как раньше), при открытой — слева от
  панели с зазором 12 px, не перекрывается; после ухода курсора возвращается вправо.

## pass 41 — уведомления под панелью, с учётом её высоты

- Режим mako `panel` теперь уводит уведомления **под панель**, а не влево. `[mode=panel]` в
  `templates/mako.conf` получает `outer-margin={{mk_outer_margin}}` по умолчанию (токен
  `mk_outer_margin_panel` из тем удалён), а `aqua-cc` при открытой панели сам патчит в
  `~/.config/mako/config` строку `outer-margin=` в секции `[mode=panel]`:
  `top = h_панели + 28` (панель: top 60; нижний край 60+h; у mako действующий top = outer-margin +
  strut waybar 44; зазор 12 px), right 16 — правый край совпадает с панелью.
- Пересчёт динамический: `_mako_geom_apply()` вешается на `size-allocate` окна панели с debounce
  160 мс (после анимаций настроек/Blur, смены вида, смены высоты) — конфиг переписывается и
  `makoctl reload` только если `top` изменился; при открытии — через 60 мс после show. При скрытии
  панели `makoctl mode -r panel` возвращает уведомления в правый верхний угол. Если движок
  перегенерировал mako-config при открытой панели (`apply_theme`), позиция перепатчивается заново.
- Проверено: main-панель (h=420) → `outer-margin=448,16,0,0` (уведомление сразу под панелью, зазор
  12 px, правый край на одной линии); настройки открыты (h=546) → `574,16,0,0`, уведомление уехало
  ниже; настройки закрыты → снова `448`; панель скрыта → режим снят, уведомление вверху справа.

## pass 42 — уведомления без «кадра сверху» при открытии панели

- Раньше при открытии панели режим `panel` включался сразу (с прежним `outer-margin`), и только через
  ~60 мс конфиг перепатчивался под высоту панели → на мгновение уведомление оставалось вверху.
  Теперь `mako_panel(True)` лишь ставит `_mako_pending`: режим включается в первом `size-allocate`
  окна панели строго после того, как `_mako_geom_apply(initial=True)` прописал `outer-margin` под
  фактическую высоту, выполнил `makoctl reload` (синхронно) и затем `makoctl mode -a panel`
  (синхронно) — промежуточного положения сверху нет. Последующие ресайзы — по-прежнему debounce 160 мс
  и `reload` только при изменении `top`; скрытие — `mode -r panel` и сброс флагов.
- Проверено: конфиг и режим `default panel` уже применены в первые ~120 мс после наведения на пилюлю
  (`outer-margin=448,16,0,0`), после скрытия — `default`. Статический метод `_makoctl(..., sync=)`
  без лишних `Popen`-обёрток; мёртвого кода/неиспользуемых импортов нет.

## pass 43 — уведомления снова слева от панели, мгновенный возврат

- Вернули статический режим mako `panel` слева от панели: в темы возвращён токен
  `mk_outer_margin_panel=16,328,0,0` (top 16; right 16 + панель 300 + зазор 12), в
  `templates/mako.conf` — `[mode=panel] outer-margin={{mk_outer_margin_panel}}`.
- Из `aqua-cc` удалён весь код динамического пересчёта под высоту (`_mako_geom_*`,
  `_schedule_mako_geom`, `_on_panel_alloc`, `_mako_pending`, перепатчивание конфига в `apply_theme`) —
  снова проще и без записи файла на каждый ресайз.
- Переключение режима синхронное (`makoctl mode -a|-r panel`, `sync=True`): при открытии панели
  уведомления сразу уезжают левее (правый край 1592, панель с 1604, зазор 12 px), при скрытии панели
  (обычное закрытие, клик по пилюле, Power) — сразу возвращаются в правый верхний угол. На старте
  апплета режим `panel` сбрасывается (`mode -r panel` на случай залипшего состояния с прошлой сессии).
- Проверено: закрытая панель — `makoctl mode` = `default`, уведомление справа; открытая — `default
  panel`, уведомление слева от панели с зазором; после ухода — снова `default`.

## pass 44 — прозрачные зазоры между уведомлениями

- Причина «контейнера» вокруг нескольких уведомлений: niri-правило `layer-rule match
  namespace="^notifications$"` с `background-effect { blur true }` размывало обои по всему
  прямоугольнику слоя mako — включая прозрачный 12-пиксельный зазор между карточками и прозрачные
  скруглённые углы; разница с неразмытыми обоями выглядела как прямоугольник другого цвета.
  Проверено: с `blur off` (или `xray true`) цвет зазора совпадал с обоями.
- Из `effects_block()` убрано blur-правило для `^notifications$` (тени и `geometry-corner-radius`
  остались). Зазор и углы теперь полностью прозрачны (пиксели зазора = пиксели обоев: (22,25,54) vs
  (19,24,53)), карточки — полупрозрачный тёмный фон `#23252cad` без backdrop-blur, текст читается.
  Layer-rule при blur+shadows on: 6 (3 blur: waybar/launcher/aqua-cc + 3 shadow).

## pass 45 — уведомления по центру сверху

- Mako: `mk_anchor=top-center`, `mk_outer_margin=16,0,0,0` (top 16 → видимый верх 60, как у бара/панели;
  горизонтальные поля 0 → честный центр: карточка 380 px, x 770..1150, центр 960). `width=380` без
  изменений.
- Вся логика режима `panel` (уведомления влево от панели) удалена: секция `[mode=panel]` из
  `templates/mako.conf`, токен `mk_outer_margin_panel` из тем, `mako_panel`/`_makoctl` и их вызовы из
  `aqua-cc`. Уведомления всегда по центру сверху и с панелью не пересекаются.
- Проверено: 2 уведомления — bbox по центру (x 770..1150, центр 960), верх 60; `makoctl mode` = `default`.

## pass 46 — чистка мёртвых токенов тем и финальная оптимизация

- Из `themes/light.conf` и `themes/dark.conf` удалены 20 неиспользуемых токенов (остались от старых
  версий панели/бара): `surface_bar/launcher/notif/terminal`, `selection_row`, `icon_color`,
  `battery_color/icon_color/text_size`, `dot_glyph/padding/radius/font_size`, `bar_bg_blur`, `fz_bg_blur`,
  `bar_bg_glass`, `bar_border_glass`, `bar_highlight_glass`, `fz_bg_glass`, `fz_border_glass`.
  Используемые апплетом (`dot_bg`, `dot_fg`, `cc_icon`, `mk_bg_glass`, `mk_border_glass`) и шаблонами
  (`icon_size`, `success`) оставлены. Темы: 236 → 214 строк каждая.
- Проверено: `aqua apply light`/`dark`, `niri validate`, waybar CSS без ошибок, `makoctl reload` ок,
  `fuzzel --check-config`, панель визуально без изменений (все элементы на месте).
- Статическая проверка `aqua`/`aqua-cc`: неиспользуемых функций, импортов и «мёртвых» self-атрибутов нет
  (после удаления mako-режима `panel` от него не осталось следов). `~/.config/aqua/bin/__pycache__`
  удалён; в репозитории только нужные файлы (34), рабочее дерево чистое.

## pass 47 — загрузка CPU в панели

- В статус-плитку после Battery добавлена строка **CPU** (`_row("CPU")`, иконка `icon_cpu` — чип) со
  значением вида `5%`.
- `read_cpu()` читает первую строку `/proc/stat` (idle+iowait vs total):
  - если с прошлого замера прошло < 8 с (обычный тик 2.5 с) — дельта считается мгновенно, без
    дополнительных чтений;
  - если замера нет или он устарел (первое открытие панели/после долгой паузы) — короткий замер 120 мс
    в фоновом потоке `_gather` (UI не блокируется), затем дельта;
  - значение ограничивается 0–100%, при отсутствии данных показывается `…`.
- Хранится в `_CPU = {last, ts}` (модульно) и в `d["cpu"]`; в `_apply_data` обновляется только при
  изменении строки (`_cur_cpu`), иконка `cpu` строится в `_build_icons` из `ink` темы (автоматически
  обновляется при смене темы).
- Проверено: строка `CPU 5%` отображается после Battery, выровнена как Wi-Fi/Battery; статическая
  проверка — неиспользуемых функций/импортов/атрибутов нет; `__pycache__` удалён.

## pass 48 — плавное появление панели; часы без секунд; скруглённый тултип

- **Плавное появление панели**: на `self.outer` (класс `.panel`) повешен свой `Gtk.CssProvider`
  (приоритет APPLICATION+1); `_panel_fade_in()` перед `panel_win.show()` ставит `.panel { opacity: 0 }`
  и 11 кадрами по 15 мс (~165 мс) поднимает opacity до 1 по ease-out cubic `1-(1-t)^3`; по сигналу
  `hide` окна `_panel_fade_stop()` снимает таймер и возвращает opacity 1. Проверено на замедленной
  копии: в середине анимации фон панели светлее (смешан с обоями), в конце — обычный цвет.
- **Часы**: из `clock` в `templates/waybar.jsonc` удалён `format-alt` (`{:%H:%M:%S · …}`) — клик по
  часам больше не показывает секунды (они не обновлялись, интервал 60 с); токен `clock_format_alt`
  удалён из обеих тем. Тултип с календарём по наведению остался.
- **Тултип календаря**: в `templates/waybar.css` добавлено `window { background-color: transparent; }`
  — окно тултипа прозрачное, скруглённые углы рисует сам `tooltip` (radius 10), чёрных острых углов
  вокруг нет. Главного окна бара это не касается (`window#waybar` с id-селектором задаёт свой фон).
  Проверено в тёмной и светлой темах на светлых обоях: углы скруглённые, без чёрного прямоугольника;
  waybar CSS — 0 ошибок.

## pass 49 — клик по часам оставляет календарь открытым

- Убрав `format-alt` в pass 48, клик по часам стал закрывать тултип-календарь (waybar скрывает
  tooltip по клику; раньше клик переключал alt-формат и тултип оставался). Теперь `format-alt` снова
  задан, но равен основному `format` (`"format-alt": "{{clock_format}}"`) — секунды не показываются,
  а клик по часам оставляет/показывает календарь.
- Проверено: наведение — тултип-календарь виден (2546 px заливки), клик — тултип остаётся (2558 px),
  время в баре без секунд.

## pass 50 — тултип календаря: фон на внутренний box (окно/decoration прозрачные)

- В GTK3 тултип — это `GtkTooltipWindow` (CSD-окно, CSS-узел `tooltip`); при наведении у окна/его
  `decoration` мог рисоваться чёрный прямоугольный фон, из-за чего за скруглёнными углами
  появлялись чёрные острые углы (при клике — другой путь отрисовки — углов не было).
- Теперь `tooltip` (окно) и `decoration`, а также `window` — полностью прозрачные
  (`background: transparent; border: none; padding: 0; box-shadow: none`), а фон `{{surface_raised}}`,
  рамка 1px, `border-radius: 10px` и `padding: 6px 9px` перенесены на внутренний `tooltip box`
  (обычный дочерний виджет, не CSD-окно). Геометрия тултипа и внешний вид не изменились
  (календарь того же размера, скругление 10, тёмный фон в dark / светлый в light).
- Проверено: waybar CSS — 0 ошибок; hover и click — одинаковый аккуратный скруглённый тултип,
  углы чистые, текст календаря читается.

## pass 51 — выезд панели вместо opacity-фейда

- CSS-фейд через `opacity` на `.panel` (pass 48) в GTK3 на контейнере выглядел «слоями»: перезагрузка
  CSS-провайдера каждые 15 мс перестраивала стили всего поддерева, и прозрачность применялась к
  элементам по отдельности. Заменено на честный выезд окна: `GtkLayerShell.set_margin(TOP)` от 44 до 60
  (16 px вниз, из-под бара), 7 кадров × 16 мс, ease-out cubic; по `hide` маргин сбрасывается в 60.
  Провайдер/opacity убраны.
- Проверено на замедленной копии (база 120, выезд 40 px): панель реально меняет margin top на лету
  (верх панели ~98 при базе 120); на обычной скорости открытие, клики/виды и скрытие работают,
  ошибок нет.

## pass 52 — плавное скрытие панели

- Панель теперь так же плавно уезжает вверх: `_hide_panel()` вместо мгновенного `hide()` запускает
  `_panel_slide_out()` — margin top от текущего значения до 44 (16 px под бар), 7 кадров × 16 мс,
  ease-in (`t²`), и по завершении `_finish_hide()` (hide окна + сброс вида в main + свёртка настроек).
  Если курсор вернулся на пилюлю во время уезда, `_panel_slide_in()` отменяет slide-out и поднимает
  панель обратно с текущего margin (без рывка). Обычное скрытие (hide-check), клик по пилюле —
  через `_hide_panel()`; Power-меню по-прежнему скрывает панель мгновенно (система уходит в сон/ребут).
- Проверено (замедленная копия, лог margin): появление 44→50→54→57→59→60; скрытие
  60→60→59→57→55→52→48→44 → hide; повторный вход во время уезда отменяет скрытие, панель остаётся;
  ошибок в stderr нет.

## pass 53 — оптимизация апплета: быстрее, легче, меньше лишней работы

- **Кэш hit-теста**: `hit_at()` больше не вызывает `translate_coordinates`/`get_allocation` для каждого
  хита на каждое движение мыши — прямоугольники считаются один раз на поколение раскладки
  (`_hitgen`, `_hit_rect`), кэш сбрасывается на `size-allocate` панели, `set_view`, `show_panel`,
  `_finish_hide`, `clear_hits`. Движение по панели: ~8.5–9.5% → ~7.6% ядра на непрерывном зигзаге
  (остальное — отрисовка hover-переходов GTK).
- **Один фоновый поток** вместо создания нового на каждый refresh: `_worker_loop` ждёт
  `threading.Event`, `refresh()` только будит его.
- **Один таймер** вместо двух: `watch()` (1.5 с) заодно запускает периодический refresh, пока панель
  открыта (если с прошлого ≥2.3 с); отдельный `tick()` на 2.5 с удалён. В простое — 0 тиков CPU за 10 с
  (0.00%), с открытой панелью ~0.30%.
- **Wi-Fi вид**: `nmcli radio`/`nmcli dev wifi` (скан) теперь раз в 4 тика (~12 с), а не каждые 2.5 с;
  свежее чтение — при входе в вид и после действий (`_wifi_cached` сбрасывается в `set_view`/`_after`/
  `show_panel`).
- **Bluetooth вид**: скан устройств раз в 15 с вместо 5 с.
- Проверено: клики/ховеры (Settings open/close, слайдер Volume → 0.49, Wi-Fi вид и назад, BT вид и
  назад), периодический refresh при открытой панели (CPU 4% → 13% под двумя `yes`, затем обратно);
  статическая проверка — мёртвого кода/импортов/атрибутов нет; stderr пуст.

## pass 54 — ползунок яркости под CPU

- В статус-плитке после строки CPU добавлен блок **Brightness**: подпись + процент и ползунок
  (иконка-солнце `icon_sun`, тот же составной слайдер `.strack/.shigh/.sknob`, что у громкости).
- Чтение: `read_brightness()` — `% = brightness / max_brightness` из `/sys/class/backlight/*`
  (каталог ищется один раз, `_BL`; в sysfs `amdgpu_bl1`). Каждый тик, дёшево (два tiny-файла);
  при отсутствии подсветки блок скрывается (`_bri_ok_prev`).
- Запись: `set_brightness()` → `brightnessctl set N%` (Popen без ожидания); при перетаскивании —
  тот же throttle 45 мс через `_flush_volume("bri")`; значение и кнопка/лейбл обновляются в
  `_slider_from_ptr` / `_apply_data` (кэш текста `_cur_bri_txt`, иконка из `icons["bri"]`).
- Проверено: в панели `Brightness 100%`, клик по дорожке в середину → `brightnessctl` 49 % (sysfs
  32112/65535), лог `slider press bri` / `slider release`; возврат `brightnessctl set 100%` — лейбл
  обновляется периодическим refresh; stderr пуст.

## pass 55 — лёгкий старт движка и уборка

- `bin/aqua`: тяжёлые модули `json`, `hashlib`, `shutil` импортируются лениво — только в функциях, где
  нужны (`read_state`/`write_state`, `wall_sig`, `wallpaper_daemon`, ветка `night`). Старт CLI:
  `aqua blur status` 93 → 78 мс, `aqua apply dark` 105 → 98 мс (замер min из 4).
- Проверено: `aqua current/list/night status/blur status/setting blur_passes 3` — rc=0; `apply dark`
  ок; `niri validate` — valid; waybar CSS — 0 ошибок; state.json валиден, тема dark.
- Уборка: удалены временные артефакты тестов (`/tmp/*.bak`, тест-скрипты, логи), из скретча удалено
  303 тестовых изображения (~188 МБ), старая копия `aqua-cc-v3.py`, `__pycache__`; в
  `~/.config/aqua` и репозитории лишних файлов нет. Апплет: простой 0.00–0.10% ядра, панель открыта
  ~0.20–0.30%, RSS ~83 МБ.

## pass 56 — системная тёмная/светлая тема для приложений

- `apply()` теперь вызывает `set_desktop_scheme(theme == "dark")`:
  - `gsettings set org.gnome.desktop.interface color-scheme prefer-dark|default` — это читают
    xdg-desktop-portal (`org.freedesktop.appearance color-scheme`), libadwaita-приложения и Firefox;
  - в `~/.config/gtk-3.0/settings.ini` и `~/.config/gtk-4.0/settings.ini` обновляется
    `gtk-application-prefer-dark-theme=1|0` (напрямую читают GTK3/GTK4-приложения; `gtk-theme-name`
    остаётся `Adwaita`, тёмный вариант включается флагом);
  - gsettings вызывается только при смене схемы (в `state.json` ключ `scheme_dark`), settings.ini —
    через `write_atomic` (без записи, если не изменилось).
- Проверено: `aqua apply dark` → gsettings `prefer-dark`, settings.ini `=1` в обоих, портал
  `org.freedesktop.appearance color-scheme` = 1, GTK3 `Gtk.Settings gtk-application-prefer-dark-theme`
  = True; `aqua apply light` → gsettings `default`, settings.ini `=0`, портал = 0, GTK3 = False;
  `state.json` хранит `scheme_dark`. Текущая тема возвращена на light.

## pass 57 — ровная круглая тень у кноба ползунка

- Причина «кривых» теней: `.sknob` использовал CSS `border-radius: 999px` + `box-shadow`, а GTK3
  рисовал тень от квадратного бокса — вокруг круга проступали серые квадратные углы.
- Кноб теперь — `Gtk.Image` с готовым pixbuf `make_knob()` (28×28, суперсэмплинг 3×3): белый круг
  r=10 и мягкая круглая тень (смещение 1.2 px вниз, 26%, плавное smoothstep-спадение R−0.8…R+3.2),
  без CSS box-shadow; правило `.sknob` удалено.
- Ползунок: `Gtk.Fixed` стал 206×28 (было 206×20), кноб ставится в `kx − 14, (H − 28) // 2` —
  центр кноба по-прежнему точно в `kx` (r=10, формула клика не изменилась).
- Проверено: превью кноба — ровный круг с мягкой тенью без углов; панель — кнобы Brightness/Volume/
  Microphone чистые; клик по Brightness (1700 → 12 %) срабатывает, `slider press bri`/`release` в логе,
  значение восстановлено; stderr пуст.

## pass 58 — строка Wi‑Fi в капсуле

- `wifi_row` получил класс `.capsule`: фон `cap_bg` (светлая: rgba(255,255,255,0.80), тёмная:
  rgba(255,255,255,0.08)), рамка `rgba(ink, 0.10)`, `border-radius: 999px`, `padding: 8px 12px`,
  transition 140 мс. Наведение (`hover=True` у hit + `.capsule.hover`): фон `cap_hover` (светлая 1.0,
  тёмная 0.15) и акцентная рамка `rgba(acc, 0.45)` — видно, что элемент кликабельный; курсор pointer.
- Капсула живёт внутри статус-плитки; клик по-прежнему открывает Wi‑Fi вид (`hit` на всей ширине
  строки), проверено: клик → `wifi row click 1` / `view -> wifi`, назад → `view -> main`.
- Проверено визуально (светлая тема): ровная капсула с мягкой рамкой, hover-подсветка и акцентная
  рамка, текст и иконка выровнены; stderr пуст.

## pass 59 — скругление капсулы как у кнопок; шрифт статус-строк как у процента яркости

- `.capsule`: `border-radius: 999px` → `12px` (как `.btn`), остальное без изменений (padding 8×12,
  фон/рамка/hover-акцент).
- Строки Wi‑Fi/Battery/CPU (`_row`) используют новые классы `.st-sub` / `.st-val`:
  `font-size: 12px; font-weight: 600` (как `.vol-num` у «50%» в Brightness); заголовок цветом `sub`,
  значение — `ink`. Общие `.sub`/`.value` (Settings, заголовки видов) не тронуты.
- Проверено визуально: капсула со скруглением 12, строки Wi‑Fi/Battery/CPU по размеру/весу совпадают
  с «50%», hover-рамка акцентная; stderr пуст.

## pass 60 — порядок кнопок: Bluetooth, Saving, Night, Power

- `BUTTONS`: `[bt, power(Saving), night, pwr(Power)]` — в строке 3 кнопки: **Bluetooth**, **Saving**,
  **Night**; ниже **Power** на всю ширину (последняя всегда 100%).

## pass 61 — полная оптимизация без изменения дизайна

- **Движок `aqua`**: кэш `state.json` по `st_mtime_ns` (`_STATE_CACHE`, как у settings.conf) — `apply()`
  больше не парсит state 3–4 раза за вызов; `write_state` сразу обновляет кэш. Сгенерированные
  конфиги (waybar css/jsonc, fuzzel, mako, alacritty, niri, gtk.css, swaylock) до/после оптимизации
  побайтово идентичны (sha1 совпали) — дизайн не изменился.
- **Апплет — без опроса в простое**: таймер `watch()` (1.5 с) заменён на inotify-монитор каталога
  `~/.config/aqua` через `Gio.File.monitor_directory` (события по `state.json`/`settings.conf`,
  debounce 120 мс → `_apply_config_change()`: перечитать тему/настройки, `apply_theme()`, при
  открытой панели `refresh()`). Реакция на смену темы/настроек — ~0.15–0.25 с (было до 1.5 с),
  в простое — 0 таймеров и 0 тиков CPU за 10 с. Если Gio-монитор недоступен — fallback на `watch()`.
- **Периодический refresh** — отдельный таймер `_refresh_tick` (2.5 с), который стартует в
  `show_panel()` и останавливается при скрытии (`_finish_hide`, hide-сигнал); при скрытой панели
  не работает вовсе.
- **Проверка**: при `aqua apply dark` пилюля в баре за ~0.45 с становится «луной» (монитор сработал);
  с открытой панелью и двумя `yes` CPU в панели показывает 18 % (refresh жив); idle 0 тиков/10 с,
  открытая панель ~0.4 % ядра; `niri validate` valid, waybar CSS 0 ошибок, статическая проверка —
  мёртвого кода/импортов/атрибутов нет; дизайн-файлы не изменились.


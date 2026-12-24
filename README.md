# aqua

Светлая и тёмная темы для рабочего стола **niri** (Arch Linux): waybar, fuzzel, aqua-notify (уведомления), alacritty,
swaylock, GTK3/4 и контрол-центр `aqua-cc`. Всё генерируется из `themes/<name>.conf` через
`templates/` движком `aqua`: меняешь токен → `aqua apply <тема>` → обновляются все конфиги и обои.

## Установка

```bash
git clone <repo> aqua && cd aqua
./install.sh          # идемпотентно; settings.conf и выбранная тема сохраняются
./uninstall.sh        # снять установленное
```

Зависимости (Arch): `niri waybar fuzzel alacritty swaylock awww python-numpy python-pillow
python-gobject gtk-layer-shell ttf-jetbrains-mono-nerd networkmanager wireplumber libnotify`
(опционально: `bluez-utils` для Bluetooth, `brightnessctl` для яркости, `sunsetr` для Night).

## Управление

- **Тема**: пилюля-солнце/луна в баре или `aqua toggle`, `aqua apply light|dark`.
  Системная схема для приложений (Firefox, порталы, libadwaita) переключается вместе с темой.
- **Акцент**: `aqua accent #RRGGBB` (или строка Accent в Settings) перекрашивает UI и обои — палитра
  обоев (градиент, засветки, ленты) поворачивается по оттенку акцента, сохраняя исходный рисунок,
  насыщенность и геометрию; пустое поле Accent возвращает стандартный синий, `aqua accent auto` — авто.
  Активный воркспейс и выбранная строка fuzzel тоже красятся в акцент (текст подбирается по контрасту).
  Отдельная строка Wall colors с тумблером переключает палитру обоев: выкл — оттенки акцента, вкл — разные цвета,
  сгенерированные вокруг оттенка акцента (`aqua setting wall_palette mono|multi`).
- **Контрол-центр**: наведение на пилюлю → панель; клик по пилюле — смена темы.
  Wi‑Fi (клик/ПКМ — список сетей), Battery, CPU, Brightness, Volume и Microphone (с mute),
  кнопки Bluetooth, Saving, Night; кнопка Power — справа от Wi-Fi вверху; Settings — Transparency, Blur, Glass, Shadows, Accent, Wall colors.
- **Blur**: backdrop-размытие (`aqua blur on|off` или тумблер Blur в Settings) — только размывает фон
  за баром, панелью, fuzzel и Alacritty; не включает и не выключает Glass.
- **Стекло (glass)**: отдельный слой (`aqua glass on|off` или тумблер Glass в Settings) —
  бар, панель и уведомления становятся прозрачнее, кромка светлее. Не зависит от Blur: можно включить
  стекло без размытия или размытие без стекла; отключается при Transparency off / Power saving.
- **Окно часов**: наведение на часы в центре бара — окно с текущим временем, датой и календарём; месяцы
  листаются стрелками ‹ › с плавной каруселью или свайпом/скроллом двумя пальцами; при наведении на день —
  номер недели, дата и день года.
- **Уведомления**: `aqua-notify` (свой демон уведомлений) — карточки под баром в стиле панели
  (стекло, рамка 2px, радиус 20), плавное появление/скрытие прозрачностью (160 мс), действия по клику,
  таймауты и пауза при наведении; стекло/прозрачность следуют настройкам.
- **Команды**: `aqua blur|shadows|transparency|glass|power|night on|off|toggle|status`,
  `aqua accent #RRGGBB|auto|status`, `aqua setting wall_palette mono|multi`,
  `aqua setting blur_passes|blur_offset|blur_noise|blur_saturation N`.

## Структура

- `bin/aqua` — движок тем; `bin/aqua-cc` — контрол-центр; `bin/aqua-notify` — уведомления;
  `bin/toggle-theme` — переключатель темы.
- `themes/` — `light.conf`, `dark.conf`; `templates/` — шаблоны конфигов; `settings.conf` — настройки эффектов.
- `fonts/` — Inter; `extras/fonts.conf`; `examples/` — alacritty и стартовый niri-конфиг;
  `scripts/patch-niri-config.py`; `tools/` — `ptr` (виртуальный указатель для тестов).
- `ly/` — отдельная статичная тёмная тема экрана входа ly (конфиг, палитра TTY, ASCII-логотип Arch).

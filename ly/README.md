# ly — статичная тёмная тема в стиле aqua

Отдельная настройка экрана входа `ly` (TUI): цвета тёмной темы aqua, ASCII-логотип Arch
и палитра TTY. Не связано с движком aqua и не переключается вместе с темой — ly
не поддерживает динамическую подмену конфига.

- `config.ini` — `/etc/ly/config.ini`
- `startup.sh` — `/etc/ly/startup.sh`, задаёт палитру TTY (фон всего экрана; `bg` в ly красит только окно)
- `ly-logo.dur` — `/etc/ly/ly-logo.dur`, ASCII-логотип Arch (top-center)

Установка:

```bash
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" cp -n /etc/ly/config.ini /etc/ly/config.ini.aqua-bak
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" cp -n /etc/ly/startup.sh /etc/ly/startup.sh.aqua-bak
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" install -m 644 ly/config.ini /etc/ly/config.ini
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" install -m 644 ly/ly-logo.dur /etc/ly/ly-logo.dur
SUDO_ASKPASS="$__hermes_sudo_dir/a" sudo "${__hermes_sudo_o[@]}" install -m 755 ly/startup.sh /etc/ly/startup.sh
```

Изменения применяются при следующем запуске ly (выход из сеанса / перезагрузка).

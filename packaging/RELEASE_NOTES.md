ICE — плавный браузер на Chromium (CEF 154) с горизонтальными вкладками и глубокой кастомизацией.
ICE is a smooth Chromium (CEF 154) browser with horizontal tabs and deep customization.

## Установка / Install

### Windows (x64)
- **`ICE-…-windows-x64-setup.exe`** — установщик. По умолчанию ставит только для текущего пользователя, права администратора не нужны. Создаёт ярлык в меню «Пуск».
- **`ICE-…-windows-x64-portable.zip`** — портативная версия: распакуйте и запустите `ice.exe`.

> Установщик не подписан, поэтому Windows SmartScreen может предупредить: «Подробнее» → «Выполнить в любом случае».
> The installer is unsigned: in SmartScreen click "More info" → "Run anyway".

### Linux (x86_64)
- **`ICE-…-x86_64.AppImage`** — один файл: `chmod +x ICE-*.AppImage && ./ICE-*.AppImage`.
- **`ice-…-linux-x86_64.tar.gz`** — установка как приложения (ярлык в меню, иконка):
  ```bash
  tar xf ice-*-linux-x86_64.tar.gz && cd ice-*-linux-x86_64 && ./install.sh
  ```
  `./install.sh --uninstall` удаляет. `sudo ./install.sh --system` ставит в `/opt/ice` для всех пользователей.

## Настройка / Customization
`ice://settings`, `~/.config/ice/config.toml` (Windows: `%APPDATA%\ICE\config.toml`), свои темы и `user.css` — см. README.

## ICE 0.1.4

- Исправлены и добавлены удалённые поисковые подсказки в адресной строке для Google и DuckDuckGo.
- Fixed remote URL-bar search suggestions for Google and DuckDuckGo.

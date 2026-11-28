# 📘 Руководство пользователя SmartPhoto

**SmartPhoto** — персональный фотосервер и просмотрщик для роутеров Keenetic с USB-накопителями и средой Entware.

---

## 1. Начало работы

### Шаг 1: Подключение USB-накопителя к Keenetic
1. Подключите USB-флешку или внешний HDD/SSD к USB-порту роутера Keenetic.
2. В веб-интерфейсе роутера Keenetic (в разделе «Сетевые диски и USB») убедитесь, что диск смонтирован.
3. По умолчанию в Entware точка монтирования находится в `/tmp/mnt/` (например, `/tmp/mnt/DISK_NAME/Photos`).

### Шаг 2: Установка SmartPhoto
Выполните через SSH-консоль роутера:
```bash
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s smart-photo
```

### Шаг 3: Открытие веб-интерфейса
Откройте браузер и перейдите по адресу:
👉 `http://192.168.1.1:8003`

---

## 2. Настройка папки с фото и кэша

Перейдите на вкладку **⚙️ Настройки**:
1. **Папка с фотографиями**: укажите путь к каталогу с вашими фото на USB-диске (например: `/tmp/mnt/USB_DRIVE/DCIM` или `/tmp/mnt/USB_DRIVE/Photos`).
2. **Размещение кэша**:
   - *В корне папки с фото (`.smartphoto/thumbs`)*: рекомендуется! Миниатюры сохраняются прямо на флешке, не расходуют память роутера и не пересоздаются при перезагрузках.
   - *Пользовательский путь*: можно указать конкретную папку (например `/opt/var/cache/smart-photo`).
3. **Потоки генерации миниатюр (CPU Throttle)**:
   - Для роутеров с MIPS процессором (Viva, Extra, Speedster, Omni, Giga) рекомендуется **1-2 потока**.
   - Для Hero, Titan, Ultra, Peak можно установить **2-4 потока**.
4. Нажмите **«Сохранить»**.

---

## 3. Использование фотопросмотрщика

### Бесконечная фотолента (Infinite Timeline)
- Фотографии автоматически выстраиваются в хронологическом порядке сверху вниз от самых свежих к старым.
- При прокрутке страницы вниз новые фотографии подгружаются автоматически без задержек.
- При прокрутке на экране отображаются липкие заголовки с датой съёмки.

### Полноэкранный просмотрщик (Lightbox)
- Клик по любой фотографии открывает её в полноэкранном режиме с затемнением фона.
- **Масштабирование**: крутите колёсико мыши или нажимайте кнопки `+` и `-` для детального изучения фото.
- **Панорамирование**: зажмите левую кнопку мыши на увеличенном фото и перемещайте его.
- **Поворот**: кнопка поворота или клавиша позволяет повернуть снимок на 90 градусов.
- **Слайд-шоу**: нажмите кнопку `Play` или клавишу `Пробел`, чтобы включить автоматический показ слайдов.
- **Сведения о снимке (EXIF)**: нажмите кнопку `(i)` или клавишу `I` на клавиатуре. Откроется боковая панель с параметрами камеры (выдержка, ISO, диафрагма, модель объектива) и GPS-координатами с кнопкой перехода на карту.

### Горячие клавиши:
- `Влево` / `Вправо` — предыдущее / следующее фото.
- `Esc` — закрыть полноэкранный режим.
- `Пробел` — включить / выключить слайд-шоу.
- `I` — открыть / скрыть панель параметров EXIF.
- `+` / `-` — увеличить / уменьшить фото.
- `0` — сбросить масштаб на 100%.

---

## 4. Управление службой на роутере через SSH

```bash
# Запуск службы
/opt/etc/init.d/S99smart-photo start

# Остановка службы
/opt/etc/init.d/S99smart-photo stop

# Перезапуск службы
/opt/etc/init.d/S99smart-photo restart

# Проверка статуса и логов
/opt/etc/init.d/S99smart-photo check
```

---

## 5. SmartPhoto Desktop для Windows и Linux

**SmartPhoto Desktop** — нативное приложение для ПК без внешних зависимостей (Pure Go, `CGO_ENABLED=0`). Работает как локальная галерея и системный просмотрщик фото/видео/360° (`.insv`, `.insp`, `.heic`, RAW) и как клиент-ускоритель для роутера Keenetic (единая лента ПК + роутер, фоновая автовыгрузка, мастер импорта USB/SD, многопоточный PowerBoost и распознавание лиц).

### Скачивание
- **Windows 10 / 11 (x64)**: [`smart-photo-desktop.exe`](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop.exe)
- **Linux x86_64 (Ubuntu, Debian, Linux Mint, Fedora, Arch, Manjaro, openSUSE)**: [`smart-photo-desktop-linux-amd64`](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop-linux-amd64)
- **Linux ARM64 (Raspberry Pi 4/5, ARM-ПК)**: [`smart-photo-desktop-linux-arm64`](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop-linux-arm64)

---

### Установка и запуск на Windows 10 / 11

1. Скачайте [`smart-photo-desktop.exe`](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop.exe) и поместите в удобную папку (например, `C:\Program Files\SmartPhoto\` или в папку пользователя).
2. Запустите файл. Если появится предупреждение **Windows SmartScreen** («Система Windows защитила ваш компьютер»), нажмите **«Подробнее» → «Выполнить в любом случае»**.
3. Приложение откроется в отдельном окне и свернёт значок управления в **системный трей** (рядом с часами).
4. **Регистрация системным просмотрщиком**: нажмите в интерфейсе **Настройки → Общие → Сделать системным просмотровщиком** (или кликните соответствующий пункт в меню трея), затем выберите SmartPhoto в «Приложениях по умолчанию».
5. **Автозапуск с Windows**: включите переключатель автозапуска в настройках Desktop — приложение будет стартовать свернутым в трей (`--tray`).
6. **Подключение к роутеру**: в **Настройки → Общие** укажите адрес сервера SmartPhoto на роутере (например, `http://192.168.1.1:8003` или `http://192.168.1.1:18003`) и Sync-токен (или 6-значный PIN).

---

### Установка и запуск на Linux (Ubuntu, Debian, Mint, Fedora, Arch, openSUSE, Raspberry Pi)

#### Способ 1: Быстрая установка в 1 команду (рекомендуется)
Скрипт автоматически определит архитектуру (`amd64` / `arm64`), установит `smart-photo-desktop` в `~/.local/bin/`, скачает `ffmpeg-mini` в `~/.local/share/SmartPhoto/bin/`, создаст ярлык в меню приложений и зарегистрирует ассоциации файлов:
```bash
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install-desktop.sh | sh
```

#### Способ 2: Ручная установка
```bash
# Для x86_64 (amd64):
curl -fsSL https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop-linux-amd64 -o smart-photo-desktop
# Или для ARM64:
# curl -fsSL https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop-linux-arm64 -o smart-photo-desktop

chmod +x smart-photo-desktop
./smart-photo-desktop --register   # (опционально) регистрация MIME-ассоциаций просмотрщика
./smart-photo-desktop
```

#### Особенности работы на Linux
- **Окно приложения**: SmartPhoto Desktop автоматически открывается в режиме окна приложения (`--app`) через установленный `chromium`, `google-chrome`, `microsoft-edge` или `brave-browser`; если ни один из них не найден, откроется браузер по умолчанию.
- **Файловые ассоциации (XDG MIME)**: после `--register` создаётся файл `~/.local/share/applications/smartphoto-viewer.desktop` — можно назначать SmartPhoto просмотрщиком по умолчанию для фото, видео и 360°-панорам.
- **Автозапуск при входе в систему**: создайте файл `~/.config/autostart/smartphoto-desktop.desktop`:
  ```ini
  [Desktop Entry]
  Type=Application
  Name=SmartPhoto Desktop
  Exec=/home/USER/.local/bin/smart-photo-desktop --tray
  X-GNOME-Autostart-enabled=true
  ```

---

### FFmpeg и FFmpeg-mini на Desktop (автозагрузка и ручная установка)

Для создания видеопревью, извлечения кадров и перекодирования на лету SmartPhoto Desktop использует две утилиты, не требующие прав администратора или `root`:

| Утилита | Назначение | Куда сохраняется | Как устанавливается |
| :--- | :--- | :--- | :--- |
| **`ffmpeg-mini`** (~1.8 МБ) | Быстрые превью видео (1 поток, без зависимостей) | Windows: `%APPDATA%\SmartPhoto\bin\ffmpeg-mini.exe`<br>Linux: `~/.local/share/SmartPhoto/bin/ffmpeg-mini` | **Автоматически** скачивается в фоне при первом запуске Desktop (или кнопкой в Настройках) |
| **Полный `ffmpeg`** | Потоковое HLS-транскодирование на лету, редкие видеокодеки, WebP/RAW фоллбэк | Windows: `%APPDATA%\SmartPhoto\bin\ffmpeg.exe`<br>Linux: `~/.local/share/SmartPhoto/bin/ffmpeg` | В 1 клик в **Настройки → Общие → «Установить полный FFmpeg»** (скачивается статическая сборка без прав admin/root) |

Прямые ссылки на `ffmpeg-mini` (если нужно скачать вручную):
- Windows x64: [`ffmpeg-mini-windows-amd64.exe`](https://github.com/snakelair/Keenetic/raw/main/bin/ffmpeg-mini-windows-amd64.exe)
- Linux x64: [`ffmpeg-mini-linux-amd64`](https://github.com/snakelair/Keenetic/raw/main/bin/ffmpeg-mini-linux-amd64)
- Linux ARM64: [`ffmpeg-mini-linux-arm64`](https://github.com/snakelair/Keenetic/raw/main/bin/ffmpeg-mini-linux-arm64)

Команды для альтернативной системной установки полного `ffmpeg`:
- **Windows**: `winget install Gyan.FFmpeg`
- **Ubuntu / Debian / Linux Mint / Raspberry Pi OS**: `sudo apt update && sudo apt install -y ffmpeg`
- **Fedora**: `sudo dnf install -y ffmpeg`
- **Arch Linux / Manjaro**: `sudo pacman -S --noconfirm ffmpeg`
- **openSUSE**: `sudo zypper install -y ffmpeg`

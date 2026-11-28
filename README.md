# ⚡ Snakelair Keenetic Entware OPKG Repository

**Snakelair Keenetic Entware OPKG Repository** — репозиторий пакетов **OPKG** для роутеров **Keenetic** с установленной средой **Entware**.

---

## 📦 Доступные пакеты в репозитории

### 1. 🛠️ `smart-utils` (v1.0.43)
**Универсальный веб-комбайн системного администрирования и управления роутером Keenetic:**
- **Двухпанельный файловый менеджер:** классический интерфейс в стиле Total Commander, горячие клавиши F3–F10, полноэкранный редактор конфигов с подсветкой синтаксиса, архиватор (tar.gz/zip), смена прав доступа (chmod) и Drag-and-Drop загрузка файлов прямо в браузер.
- **Два веб-терминала:**
  - **Терминал CLI:** прямое управление командной строкой KeeneticOS (`ndmc` / `(config)>`).
  - **Терминал SSH:** доступ к сессии Linux / Entware Shell (`/opt/bin/sh`, `/opt/bin/bash`) с полной поддержкой цветов и горячих клавиш.
- **Менеджер пакетов OPKG:** каталог репозиториев/фидов, каталог популярных репозиториев с живым поиском и описанием дочерних пакетов, установка, удаление, обновление пакетов и вывод логов в реальном времени.
- **Анализатор системы и CPU:** графики нагрузки процессора, ядер, памяти, Swap, дисков и сетевого трафика в реальном времени, а также интерактивная таблица процессов (`top`/`htop`) с сортировкой и управлением сигналами (SIGTERM/SIGKILL).
- **Резервное копирование и восстановление:** экспорт/импорт списка пакетов OPKG, создание и откат архивов конфигураций `/opt/etc/`.
- **Логирование:** безопасное логирование в оперативную память (RAM `/tmp/smart-utils.log`) без износа flash-накопителя.
- **Веб-интерфейс:** `http://192.168.1.1:8001` (или IP вашего роутера)
- [📘 **Руководство пользователя Smart-Utils (smart_utils_user_guide.md)**](smart_utils_user_guide.md)

---

### 2. ⚡ `smart-route` (v1.1.0)
**Системный сервис автономного обхода блокировок, динамической многоинтерфейсной маршрутизации (Failover Relay), встроенного DNS-прокси и аппаратной разгрузки ядра для роутеров Keenetic (KeeneticOS 5.2 / 4.x):**
- **Автономный обход блокировок и бесшовный Failover:** автоматический перехват сбойных TCP-соединений (таймаут, RST, 16 КБ-блокировки ТСПУ/DPI, геоблокировки `403`/`451`) и мгновенное переключение на уже настроенные на роутере интерфейсы (WireGuard, AmneziaWG, OpenVPN, SSTP, `tun*`, резервный WAN/4G) без обрыва соединения; стратегии `Priority`/`Race`, приоритетный SLD-пробинг и L7 `MicroProbe`.
- **Живые политики KeeneticOS (5.2 / 4.x) и аппаратный Fastpath:** чтение политик маршрутизации напрямую из RAM, строгая изоляция политик с Drag-and-Drop управлением приоритетами и клиентами, выгрузка выученных IP/подсетей в `ipset` и таблицы маршрутизации (`proto 188`) с аппаратным оффлоадом (~0% нагрузки CPU) и поддержкой HTTP/3 (QUIC) через VPN.
- **Встроенный DNS-прокси и аппаратная блокировка трафика:** DoH/DoT/UDP аплинки с маршрутизацией по зонам и интерфейсам, режимы `dns_override` (`:53`) и `iptables_hijack` (`53 → 530`, включая входящие VPN-серверы и локальный форвардинг в `ndnproxy`), DNSBL/AdGuard фильтры, блокировка устройств и ресурсов по расписанию (Firewall) и интерфейс BlackHole.
- **Опциональные списки ресурсов и диагностика:** ручные и онлайн-списки доменов/подсетей (включая каталог v2fly) для принудительного направления трафика в нужный интерфейс (отключены по умолчанию — обход работает автономно), детальный тест маршрута по политикам (Probe), сетевой инспектор и защита от OOM-Killer (`7–15 МБ RAM`).
- **Автономный веб-интерфейс (Vue 3, 13 языков):** `http://192.168.1.1:8002` (или IP вашего роутера)
- [📘 **Полное руководство пользователя Smart-Route (smart_route_user_guide.md)**](smart_route_user_guide.md)

---

### 3. 📷 `smart-photo` (v1.1.1)
**Персональный домашний фотосервер в стиле Google Photos прямо на роутере Keenetic для подключенных USB-накопителей:**
- Бесконечная лента фотохроники (Infinite Scroll) с быстрым отображением и фильтрацией по медиатипам.
- Сканирование и просмотр фото, видео, камерных RAW, Live/Motion Photos и 360°-панорам (`.insp`, `.insv`, GPano) с USB-накопителей.
- Мгновенная генерация и кэширование миниатюр/4K-превью на лету, HLS-транскодирование несовместимых видео и субтитры (`.srt` → WebVTT).
- Полноэкранный просмотрщик (Lightbox) с зумом, слайд-шоу, 360°-плеером и EXIF/GPS-данными.
- Автоматическая группировка по датам, папкам, альбомам, поездкам и распознавание лиц (совместный анализ ПК + смартфон).
- **Веб-интерфейс:** `http://192.168.1.1:8003`
- [📷 **Руководство пользователя Smart-Photo (smart_photo_USER_GUIDE.md)**](smart_photo_USER_GUIDE.md) • [💻 **Настольный клиент Desktop (Windows и Linux)**](#-настольное-приложение-smartphoto-desktop-windows-и-linux)

---

### 4. 🛡️ `smart-vpn` (v1.0.144)
**Единый веб-центр управления всеми типами VPN-соединений и антицензурными ядрами для роутеров Keenetic:**
- **Родные туннели KeeneticOS:** WireGuard, SSTP, OpenVPN, IPsec с асинхронным опросом и кэшированием статусов.
- **Поддержка AmneziaWG (AWG 2.0 / 3.0):** полное управление обфускацией (Jc, Jmin/Jmax, S1-S4, H1-H4), пресеты «Анти-ТСПУ» и вычисление публичных ключей Curve25519.
- **Стелс-протокол QuakeLive-VPN:** игровой VPN на базе id Tech 3 NetChan со скорбордом игроков, защитой от зондирования и генерацией токенов.
- **Подсистема Sing-Box:** визуальный конструктор с 7 вкладками (VLESS Reality, ShadowTLS v3, Trojan), CPU Watchdog и валидатор конфигураций.
- **Развертывание на VPS по SSH:** автоматическая настройка удаленного сервера в один клик с выбором веб-порта.
- **Веб-интерфейс:** `http://192.168.1.1:8004` (или IP вашего роутера)
- [🛡️ **Руководство пользователя Smart-VPN (USER_GUIDE.md)**](https://github.com/snakelair/SmartVpn/blob/main/USER_GUIDE.md)

---

### 5. 🎮 `ql-vpn` (v1.0.144)
**Высокоскоростной стелс-туннель нового поколения на базе протокола id Tech 3 NetChan (Quake Live):**
- **100% маскировка сетевого трафика:** пакеты неотличимы от реального сетевого мультиплеера Quake Live, устойчивы к анализу ТСПУ и сигнатурным блокировкам DPI.
- **Поддержка платформ:** Linux VPS (сервер / шлюз) и Windows (клиент с системным треем и GUI).
- **Сверхнизкий пинг:** прямое UDP-туннелирование, аппаратное шифрование AES-128-GCM и ChaCha20-Poly1305.
- **Автономный веб-центр управления:** веб-интерфейс (:8005) для мониторинга игроков, генерации токенов `qlvpn://`, замера задержки и управления маршрутизацией.
- **Встроенная система самообновления:** автоматическое обновление бинарника и службы в один клик прямо из веб-интерфейса.
- **Веб-интерфейс:** `https://<ip-сервера>:8005`
- [🎮 **Руководство пользователя QuakeLive-VPN (ql_vpn_user_guide.md)**](ql_vpn_user_guide.md) — установка, архитектура и детальная карта файлов на VPS

---

### 6. 📹 `smart-nvr` (v1.0.4)
**Высокопроизводительный шлюз видеонаблюдения и веб-центр для регистраторов Hiseeu / Xiongmai, камер iCSee, Hikvision и ONVIF (Profile S, G, T, M):**
- **Проксирование живого видео и архива:** безопасный доступ к камерам и NVR из внешней сети через интернет (KeenDNS, VPN, WAN) без прямого проброса портов.
- **0% перекодирования (Zero Transcoding):** процессор роутера не нагружается декодированием — аппаратное воспроизведение H.264/H.265 выполняется на клиенте.
- **Полная совместимость с Hikvision:** нативная обработка тревог и детекции движения через ISAPI alertStream, поддержка режима «Всегда Basic на RTSP» для обхода несовместимостей парсера FFmpeg.
- **Интеллектуальные подписки ONVIF (Profile S/G/T/M):** переиспользование PullPoint подписок с периодическим `Renew` и освобождением слотов через `Unsubscribe`.
- **Автопоиск камер в сети (Network Discovery):** сканирование домашней сети за 1.5 сек с определением моделей, серийных номеров и добавлением в 1 клик.
- **Интерактивный архив (Playback) и автономная запись NVR:** 24-часовая временная шкала с полосами записи, встроенный плеер, прямое скачивание видеоотрезков и запись 24/7 / по движению на USB.
- **PTZ-управление:** поворот, наклон и зум для поворотных камер прямо из браузера.
- **Сверхнизкое потребление ресурсов:** всего 12–18 МБ RAM, логирование в RAM (`/tmp/smart-nvr.log`), детальная диагностика кодов FFmpeg (127, 8, 145).
- **Веб-интерфейс:** `http://172.16.1.1:8006` (или IP вашего роутера)
- [📘 **Руководство пользователя SmartNVR (smart_nvr_user_guide.md)**](smart_nvr_user_guide.md)

---

## 🚀 Быстрая установка

### 1. Автоматическая установка (в одну команду):

Подключитесь к роутеру (или VPS) по SSH и выполните:

```bash
# Интерактивное меню установки всех компонентов экосистемы:
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh

# Или прямая установка конкретного пакета:
# Установить Smart-Utils (Веб-панель, Терминалы, Файловый менеджер, OPKG):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s smart-utils

# Установить Smart-Route (Маршрутизация и обход блокировок):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s smart-route

# Установить Smart-Photo (Персональная фотогалерея на USB):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s smart-photo

# Установить Smart-VPN (WireGuard, AWG, Sing-box, QuakeLive-VPN на роутер):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s smart-vpn

# Установить SmartNVR (Шлюз видеонаблюдения Hiseeu/iCSee и веб-центр NVR):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s smart-nvr

# Установить QuakeLive-VPN Server (на Linux VPS / удаленный сервер):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install-qlvpn.sh | bash
# или через универсальный установщик:
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install.sh | sh -s ql-vpn
```

---

### 2. Ручное подключение репозитория OPKG:

Создайте конфигурационный файл репозитория в `/opt/etc/opkg/snakelair.conf`:

```bash
ARCH=$(opkg print-architecture 2>/dev/null | grep -v 'all' | sort -k3 -n | tail -1 | awk '{print $2}')
[ -z "$ARCH" ] && ARCH=$(uname -m | sed 's/aarch64/aarch64-3.10/' | sed 's/armv7l/armv7-3.2/' | sed 's/mips$/mips-3.4/' | sed 's/mipsel/mipsel-3.4/')
echo "src/gz snakelair https://raw.githubusercontent.com/snakelair/Keenetic/main/entware/${ARCH}" > /opt/etc/opkg/snakelair.conf

# Обновите список пакетов и установите нужные сервисы:
opkg update
opkg install smart-utils
opkg install smart-route
opkg install smart-photo
opkg install smart-vpn
opkg install smart-nvr
```

---

## 🔄 Обновление пакетов

```bash
opkg update && opkg upgrade smart-utils smart-route smart-photo smart-vpn smart-nvr
```

---

## 🗑️ Полное удаление пакетов и репозитория

### 1. Автоматическое удаление в одну команду:

```bash
# Интерактивное меню удаления:
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh

# Быстрое удаление конкретного пакета (с очисткой службы, правил и конфигов):
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh -s smart-utils
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh -s smart-route
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh -s smart-photo
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh -s smart-vpn
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh -s ql-vpn

# Полное удаление ВСЕХ пакетов Snakelair и отключение репозитория OPKG:
curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/uninstall.sh | sh -s all
```

---

### 2. Ручное удаление через SSH-консоль:

<details>
<summary><b>🛠️ Пошаговые команды ручного удаления для каждого пакета</b></summary>

#### Удаление `smart-utils`:
```bash
/opt/etc/init.d/S99smart-utils stop
killall -9 smart-utils 2>/dev/null
opkg remove smart-utils --force-remove --force-depends
rm -f /opt/etc/init.d/S99smart-utils /tmp/smart-utils.log /opt/var/log/smart-utils.log
rm -rf /opt/etc/smart-utils
```

#### Удаление `smart-route`:
```bash
/opt/etc/init.d/S99smart-route stop
killall -9 smart-route 2>/dev/null
opkg remove smart-route --force-remove --force-depends
rm -f /opt/etc/init.d/S99smart-route /opt/etc/ndm/netfilter.d/01-smartroute.sh /tmp/smart-route.log /opt/var/log/smart-route.log /tmp/sr_ndm_dirty
rm -rf /opt/etc/smart-route
# Сброс правил iptables/ip6tables, таблиц маршрутизации и ipset:
for t in $(seq 110 142) 188; do ip rule del lookup "$t" 2>/dev/null; ip route flush table "$t" 2>/dev/null; done
ip route flush table 254 proto 188 2>/dev/null
for t in $(ip rule show 2>/dev/null | awk '/lookup/ {print $NF}'); do case "$t" in 4[0-9][0-9][0-9]) ip route flush table "$t" proto 188 2>/dev/null;; esac; done
for ch in SMART_ROUTE_PREROUTING SMART_ROUTE_DNS SMART_ROUTE_BLOCK_NAT; do iptables -t nat -D PREROUTING -j "$ch" 2>/dev/null; iptables -t nat -F "$ch" 2>/dev/null; iptables -t nat -X "$ch" 2>/dev/null; done
iptables -t nat -D POSTROUTING -j SMART_ROUTE_POSTROUTING 2>/dev/null; iptables -t nat -F SMART_ROUTE_POSTROUTING 2>/dev/null; iptables -t nat -X SMART_ROUTE_POSTROUTING 2>/dev/null
for ch in SMART_ROUTE_MANGLE SMART_ROUTE_BLOCK_MANGLE; do iptables -t mangle -D PREROUTING -j "$ch" 2>/dev/null; iptables -t mangle -F "$ch" 2>/dev/null; iptables -t mangle -X "$ch" 2>/dev/null; done
for ch in SMART_ROUTE_FORWARD SMART_ROUTE_BLOCK; do iptables -t filter -D FORWARD -j "$ch" 2>/dev/null; iptables -t filter -F "$ch" 2>/dev/null; iptables -t filter -X "$ch" 2>/dev/null; done
iptables -t filter -D INPUT -j SMART_ROUTE_DNS 2>/dev/null; iptables -t filter -F SMART_ROUTE_DNS 2>/dev/null; iptables -t filter -X SMART_ROUTE_DNS 2>/dev/null
for s in $(ipset list -n 2>/dev/null | grep -E '^sr_|^sr_blk_'); do ipset flush "$s"; ipset destroy "$s"; done
```

#### Удаление `smart-photo`:
```bash
/opt/etc/init.d/S99smart-photo stop
killall -9 smart-photo 2>/dev/null
opkg remove smart-photo --force-remove --force-depends
rm -f /opt/etc/init.d/S99smart-photo /tmp/smart-photo.log /opt/var/log/smart-photo.log
rm -rf /opt/etc/smart-photo /opt/var/cache/smart-photo
```

#### Удаление `smart-vpn`:
```bash
/opt/etc/init.d/S99smart-vpn stop
killall -9 smart-vpn sing-box awg 2>/dev/null
opkg remove smart-vpn --force-remove --force-depends
rm -f /opt/etc/init.d/S99smart-vpn /tmp/smart-vpn.log /opt/var/log/smart-vpn.log
rm -rf /opt/etc/smart-vpn
```

#### Удаление `ql-vpn` (QuakeLive-VPN Server на Linux VPS):
```bash
systemctl stop ql-vpn && systemctl disable ql-vpn
killall -9 ql-vpn 2>/dev/null
rm -f /usr/local/bin/ql-vpn /etc/systemd/system/ql-vpn.service /etc/sysctl.d/99-qlvpn.conf
rm -rf /etc/ql-vpn
systemctl daemon-reload
```

#### Полное отключение репозитория OPKG:
```bash
rm -f /opt/etc/opkg/snakelair.conf /opt/etc/opkg/keenetic.conf /opt/var/opkg-lists/snakelair /opt/var/opkg-lists/keenetic-custom
opkg update
```

</details>

---

## 🌐 Соответствие моделей Keenetic и архитектур

| Архитектура | Модели роутеров Keenetic |
| :--- | :--- |
| **`mipsel-3.4`** | Viva, Extra, Speedster, Giga (KN-1010/1011), Omni, Skipper, Air, Buddy |
| **`armv7-3.2`** | Hero (KN-1011/KN-1012), Titan (KN-1810), Giant (KN-2610), Ultra (KN-1810) |
| **`aarch64-3.10`** | Peak (KN-2710), Ultra (KN-1811), Titan (KN-1812), Hero 4G+ (KN-2311) |
| **`x86_64`** | x86 Entware / Виртуальные машины |
| **`mips-3.4`** | Giga SE (KN-2410), Keenetic MIPS Big-Endian (QCA9563/QCA9558) |


---

## 📱 Приложения для Android и Android TV

Для быстрой установки отсканируйте QR-код камерой смартфона или перейдите по прямой ссылке на APK:

| Приложение | Описание | Скачать APK | QR-код для камеры |
| :--- | :--- | :---: | :---: |
| **🎮 QuakeLive-VPN** | Игровой стелс-клиент для Android со сверхнизким пингом и защитой от DPI | [QuakeLiveVPN.apk](https://github.com/snakelair/Keenetic/raw/main/apk/QuakeLiveVPN.apk) | <img src="https://api.qrserver.com/v1/create-qr-code/?size=140x140&data=https://github.com/snakelair/Keenetic/raw/main/apk/QuakeLiveVPN.apk" width="140" alt="QR QuakeLive-VPN" /> |
| **📸 SmartPhotoSync** | Фоновая автосинхронизация фото и видео со смартфона на USB-накопитель роутера | [SmartPhotoAndroid.apk](https://github.com/snakelair/Keenetic/raw/main/apk/SmartPhotoAndroid.apk) | <img src="https://api.qrserver.com/v1/create-qr-code/?size=140x140&data=https://github.com/snakelair/Keenetic/raw/main/apk/SmartPhotoAndroid.apk" width="140" alt="QR SmartPhotoSync" /> |
| **📺 SmartPhotoTV** | Фотогалерея и медиаплеер для смарт-телевизоров и приставок Android TV с пультом ДУ | [SmartPhotoTV.apk](https://github.com/snakelair/Keenetic/raw/main/apk/SmartPhotoTV.apk) | <img src="https://api.qrserver.com/v1/create-qr-code/?size=140x140&data=https://github.com/snakelair/Keenetic/raw/main/apk/SmartPhotoTV.apk" width="140" alt="QR SmartPhotoTV" /> |

---

## 💻 Настольное приложение SmartPhoto Desktop (Windows и Linux)

Нативный клиент и системный просмотрщик (Pure Go, `CGO_ENABLED=0`) с единой лентой ПК + роутер, фоновой автовыгрузкой папок, мастером импорта с USB/SD-карт, 360°-плеером (`.insv`/`.insp`) и многопоточным ускорением PowerBoost (генерация превью и распознавание лиц).

| Платформа | Клиент SmartPhoto Desktop | Вспомогательный `ffmpeg-mini` (докачивается автоматически) |
| :--- | :--- | :--- |
| **🪟 Windows 10 / 11 (x64)** | [smart-photo-desktop.exe](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop.exe) | [ffmpeg-mini-windows-amd64.exe](https://github.com/snakelair/Keenetic/raw/main/bin/ffmpeg-mini-windows-amd64.exe) |
| **🐧 Linux x86_64 (Ubuntu, Debian, Mint, Fedora, Arch, openSUSE)** | [smart-photo-desktop-linux-amd64](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop-linux-amd64) | [ffmpeg-mini-linux-amd64](https://github.com/snakelair/Keenetic/raw/main/bin/ffmpeg-mini-linux-amd64) |
| **🐧 Linux ARM64 (Raspberry Pi 4/5, ARM-ПК)** | [smart-photo-desktop-linux-arm64](https://github.com/snakelair/Keenetic/raw/main/bin/smart-photo-desktop-linux-arm64) | [ffmpeg-mini-linux-arm64](https://github.com/snakelair/Keenetic/raw/main/bin/ffmpeg-mini-linux-arm64) |

### Быстрая установка Desktop
- **Windows**: скачайте и запустите `smart-photo-desktop.exe` (при запросе SmartScreen нажмите *«Подробнее» → «Выполнить в любом случае»*). При первом старте `ffmpeg-mini` загрузится автоматически в `%APPDATA%\SmartPhoto\bin`. Полный `ffmpeg` при необходимости устанавливается в 1 клик в **Настройки → Общие**.
- **Linux** (установка бинарника, `ffmpeg-mini`, ярлыка в меню и MIME-ассоциаций в 1 команду):
  ```bash
  curl -sSL https://raw.githubusercontent.com/snakelair/Keenetic/main/install-desktop.sh | sh
  ```
- Подробная инструкция для Windows и Linux (трей, автозапуск, ассоциации файлов, ручная установка FFmpeg): [smart_photo_USER_GUIDE.md](smart_photo_USER_GUIDE.md#5-smartphoto-desktop-%D0%B4%D0%BB%D1%8F-windows-%D0%B8-linux).

---

## 💬 Сообщество и обратная связь

- 📢 **Telegram-сообщество и обновления:** [t.me/SmartKeenetic](https://t.me/SmartKeenetic)
- 💬 **Тема обсуждения на форуме Keenetic:** [Приложения Smart-Utils, Smart-Route, Smart-Photo](https://forum.keenetic.ru/topic/30698-%D0%BF%D1%80%D0%B8%D0%BB%D0%BE%D0%B6%D0%B5%D0%BD%D0%B8%D1%8F-smart-utils-smart-route-smart-photo-snakelair-keenetic-entware-opkg-repository/)
- 🐞 **Трекер багрепортов и предложений:** [github.com/snakelair/Keenetic/issues](https://github.com/snakelair/Keenetic/issues)
- 💻 **Исходный код Smart-Utils:** [github.com/snakelair/SmartUtils](https://github.com/snakelair/SmartUtils)
- 💻 **Исходный код Smart-Route:** [github.com/snakelair/SmartRoute](https://github.com/snakelair/SmartRoute)



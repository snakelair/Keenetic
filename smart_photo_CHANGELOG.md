# 📦 SmartPhoto Changelog

## [1.1.1] - 2026-11-28

### Поддержка 360°/RAW/Live Photos, HLS, обновлённый раздел «Люди» и Desktop Federation/Viewer
- Поддержка 360°-фото (включая `.insp`), камерных RAW, Live/Motion Photos, субтитров и быстрых 4K-превью.
- Воспроизведение несовместимых видео на ТВ и в браузерах через перекодирование на лету (при наличии FFmpeg) и пометки HDR/кодеков.
- Обновлённый раздел «Люди»: чёткие портреты лиц, предложения объединения дубликатов, режим «Лица / Фото», выбор обложки и исключение лишних фото.
- Сворачиваемые секции в «Обзоре», мгновенная синхронизация «Избранного» и совместный анализ фото с ПК и телефона без затирания результатов.
- В Desktop-приложении появилась единая лента для папок ПК и роутера, фоновая автовыгрузка выбранных папок и мастер импорта с USB/SD-карт.
- Автоматическая помощь ПК роутеру с превью и распознаванием лиц, автозапуск в трее Windows и работа в одном окне без дубликатов.
- Новый просмотрщик Desktop с 360°-плеером (включая `.insv` и LRV), обновлённой панелью видео, EXIF-панелью, «Открыть с помощью» и показом в папке.

## [1.1.0] - 2026-11-25

### Оптимизация памяти, поддержка HEIC/360°/INSV, фоновые превью и безопасность
- **Оптимизация памяти**: плоский `photoStore` без указателей, компактные SHA-1 множества, потоковая работа с индексом/Sync/AI и очистка пустых персон/нулевых векторов (снижение кучи на 86k фото ~в 3.5×).
- **Поддержка форматов**: нативный pure-Go HEIC/HEIF (включая 10-bit и EXIF/GPS), превью для HEVC-видео, поддержка 360°/Insta360 `.insv` и WebGL 360°-плеер.
- **Фоновые превью**: опциональная фоновая генерация миниатюр с защитой от перегрузки роутера.
- **Безопасность и Smart TV**: E2E-шифрование Cloud Pairing v2 (AES-256-GCM), CSRF-защита и rate-limit PIN.
- **Стабильность и Desktop**: атомарные файловые операции, устранение гонок при индексации/удалении, доработки Desktop-клиента и удаление устаревшего `hybrid`-режима.

## [1.0.175] - 2026-10-17

### Remove CHANGELOG from binary, pre-compress static web assets to gzip, and add threshold sync.Pool gzip middleware
- Remove CHANGELOG from binary, pre-compress static web assets to gzip, and add threshold sync.Pool gzip middleware

## [1.0.174] - 2026-10-16

### Fix Android showreel flickering, mobile audio unlock, and add floating/Back-button exit
- Fix Android showreel flickering, mobile audio unlock, and add floating/Back-button exit

## [1.0.173] - 2026-10-16

### Showreel: limit max 2 videos per batch, preload photos before scene start, add Chill 10s mode, and configure random infinite 15% volume music
- Showreel: limit max 2 videos per batch, preload photos before scene start, add Chill 10s mode, and configure random infinite 15% volume music

## [1.0.172] - 2026-10-16

### Enlarge showreel cards, streamline HUD controls, and improve media quality with random skips
- Enlarge showreel cards, streamline HUD controls, and improve media quality with random skips

## [1.0.171] - 2026-10-15

### Stream showreel media in strict novelty order and fix 3D viewport positioning
- Stream showreel media in strict novelty order and fix 3D viewport positioning

## [1.0.170] - 2026-10-15

### Fix collection photos in 3D showreel and embed tracker.chiptune.su player
- Fix collection photos in 3D showreel and embed tracker.chiptune.su player

## [1.0.169] - 2026-10-15

### Rewrite logo showreel with 6 3D choreographies, audio synth, and particle physics
- Rewrite logo showreel with 6 3D choreographies, audio synth, and particle physics

## [1.0.168] - 2026-10-15

### Enlarge screensaver to large modern canvases with Ken Burns, zoom and fade
- Enlarge screensaver to large modern canvases with Ken Burns, zoom and fade

## [1.0.167] - 2026-10-15

### Upgrade screensaver to fast-paced 3D collage with photoflashes, flips, fans and stacking
- Upgrade screensaver to fast-paced 3D collage with photoflashes, flips, fans and stacking

## [1.0.166] - 2026-10-15

### Add dynamic cinematic photo and video slideshow on logo triple-click
- Add dynamic cinematic photo and video slideshow on logo triple-click

## [1.0.165] - 2026-10-15

### Устранение ложного успеха обновления в Web UI и надежная доставка OPKG-пакетов через Entware
- Устранение ложного успеха обновления в Web UI и надежная доставка OPKG-пакетов через Entware

## [1.0.164] - 2026-10-15

### Устранение дублирования фотографий в фотоленте (гонка запросов app.js, дедупликация DOM и корней медиатеки)
- Устранение дублирования фотографий в фотоленте (гонка запросов app.js, дедупликация DOM и корней медиатеки)

## [1.0.163] - 2026-10-12

### Переименование кнопки в 'Сохранить' и дублирование внизу раздела настроек
- Переименование кнопки в 'Сохранить' и дублирование внизу раздела настроек

## [1.0.162] - 2026-10-12

### feat: auto-detect and recover stalled unmounted USB storage in KeeneticOS and System Doctor
- feat: auto-detect and recover stalled unmounted USB storage in KeeneticOS and System Doctor

## [1.0.161] - 2026-09-29

### PWA header: remove frame counter subtitle and rename slideshow button to Слайдшоу
- PWA header: remove frame counter subtitle and rename slideshow button to Слайдшоу

## [1.0.160] - 2026-09-29

### PWA: dynamically place loader below actual header bottom bounds
- PWA: dynamically place loader below actual header bottom bounds

## [1.0.159] - 2026-09-29

### PWA: lower loader position further down below header bar
- PWA: lower loader position further down below header bar

## [1.0.158] - 2026-09-29

### Ensure PWA loader is always above HUD, correctly positioned, and force-bust PWA SW cache
- Ensure PWA loader is always above HUD, correctly positioned, and force-bust PWA SW cache

## [1.0.157] - 2026-09-29

### Fix PWA loader visibility: z-index, positioning below header, and bust PWA cache
- Fix PWA loader visibility: z-index, positioning below header, and bust PWA cache

## [1.0.156] - 2026-09-29

### Original photo loader: clean spinner on transparent background without text
- Original photo loader: clean spinner on transparent background without text

## [1.0.155] - 2026-09-29

### Open photo preview in full size with top-right loader in Web and PWA
- Open photo preview in full size with top-right loader in Web and PWA

## [1.0.154] - 2026-09-29

### Prioritize external KeenDNS domain for client connections and config
- Prioritize external KeenDNS domain for client connections and config

## [1.0.153] - 2026-09-29

### Fix 6-digit pairing: router DNS resolution via 127.0.0.1:53 and direct server pairing fallback
- Fix 6-digit pairing: router DNS resolution via 127.0.0.1:53 and direct server pairing fallback

## [1.0.152] - 2026-09-28

### Устранение дублирующих цветовых кружков в нижней панели PWA
- Устранение дублирующих цветовых кружков в нижней панели PWA

## [1.0.151] - 2026-09-28

### Borderless online status dot in mobile view
- Borderless online status dot in mobile view

## [1.0.150] - 2026-09-28

### Compact CPU and RAM process metrics badge in mobile view
- Compact CPU and RAM process metrics badge in mobile view

## [1.0.149] - 2026-09-28

### Fix first-start chiptune freeze and add favorites priority with depth dispersion
- Fix first-start chiptune freeze and add favorites priority with depth dispersion

## [1.0.148] - 2026-09-28

### UI: pinch-to-zoom on mobile, hide zoom buttons on mobile, fix EXIF contrast, simplify delete text
- UI: pinch-to-zoom on mobile, hide zoom buttons on mobile, fix EXIF contrast, simplify delete text

## [1.0.147] - 2026-09-28

### UI: display settings subtabs as icons on mobile without horizontal scroll
- UI: display settings subtabs as icons on mobile without horizontal scroll

## [1.0.146] - 2026-09-28

### UI: compact time, level and category tags in diagnostics logs on mobile
- UI: compact time, level and category tags in diagnostics logs on mobile

## [1.0.145] - 2026-09-28

### UI: move lightbox photo counter to second line under controls on mobile
- UI: move lightbox photo counter to second line under controls on mobile

## [1.0.144] - 2026-09-28

### UI: show storage initialization progress on startup and scroll to top on menu selection
- UI: show storage initialization progress on startup and scroll to top on menu selection

## [1.0.143] - 2026-09-28

### UI: mobile icon-only app menu with auto-hide and top slide-in
- UI: mobile icon-only app menu with auto-hide and top slide-in

## [1.0.142] - 2026-09-28

### UI: center floating scroll-to-top button at bottom
- UI: center floating scroll-to-top button at bottom

## [1.0.141] - 2026-09-28

### UI: hide scrollbars in lightbox and fullscreen modes
- UI: hide scrollbars in lightbox and fullscreen modes

## [1.0.140] - 2026-09-28

### UI: fullscreen lightbox edge-to-edge photo, auto-hiding overlaid controls on mouse inactivity
- UI: fullscreen lightbox edge-to-edge photo, auto-hiding overlaid controls on mouse inactivity

## [1.0.139] - 2026-09-28

### UI & Config: remove analysis tab, always enable companion API, rename SmartPhotoSync to SmartPhoto (Android), align settings before donate
- UI & Config: remove analysis tab, always enable companion API, rename SmartPhotoSync to SmartPhoto (Android), align settings before donate

## [1.0.138] - 2026-09-28

### UI: sync & clients tabs refactoring, delete without archive, lightbox space fullscreen/slideshow, wheel min zoom 1.0
- UI: sync & clients tabs refactoring, delete without archive, lightbox space fullscreen/slideshow, wheel min zoom 1.0

## [1.0.137] - 2026-09-28

### Auth: allow any username with password; Settings: remove duplicate bottom save buttons; AI: keep local Pure Go heuristics always enabled
- Auth: allow any username with password; Settings: remove duplicate bottom save buttons; AI: keep local Pure Go heuristics always enabled

## [1.0.136] - 2026-09-28

### Move Indexing from main navigation menu to Settings subtab after Folders
- Move Indexing from main navigation menu to Settings subtab after Folders

## [1.0.135] - 2026-09-28

### Header: match theme button height to 28px; Explore: reorder blocks (Люди, Путешествия, Места, Категории) and rename to 'Категории и сцены'
- Header: match theme button height to 28px; Explore: reorder blocks (Люди, Путешествия, Места, Категории) and rename to 'Категории и сцены'

## [1.0.134] - 2026-09-28

### Restructure Settings into 7 sub-tabs, move Clients and Diagnostics from main nav, remove theme toggle from settings
- Restructure Settings into 7 sub-tabs, move Clients and Diagnostics from main nav, remove theme toggle from settings

## [1.0.133] - 2026-09-28

### Header: keep only Telegram icon, remove Forum and Bug report links
- Header: keep only Telegram icon, remove Forum and Bug report links

## [1.0.132] - 2026-09-28

### Refine trip title naming to omit country name fallback when specific cities exist
- Refine trip title naming to omit country name fallback when specific cities exist

## [1.0.131] - 2026-09-28

### Filter out local errands (<75km) from trips by distance to base locations
- Filter out local errands (<75km) from trips by distance to base locations

## [1.0.130] - 2026-09-28

### Style system logs and terminal cleanly for light theme
- Style system logs and terminal cleanly for light theme

## [1.0.129] - 2026-09-28

### Rename albums section to 'Папки и Альбомы', adaptively insert 1-2 months in scrubber, fix month labels in light theme
- Rename albums section to 'Папки и Альбомы', adaptively insert 1-2 months in scrubber, fix month labels in light theme

## [1.0.128] - 2026-09-28

### Add Chrome/Windows H.265 setup instructions with 1-click copy to unsupported video modal
- Add Chrome/Windows H.265 setup instructions with 1-click copy to unsupported video modal

## [1.0.127] - 2026-09-28

### Handle unsupported video codecs (HEVC), fix video container sizing and add high-res poster
- Handle unsupported video codecs (HEVC), fix video container sizing and add high-res poster

## [1.0.126] - 2026-09-28

### Fix timeline lightbox infinite navigation past first batch and counter display
- Fix timeline lightbox infinite navigation past first batch and counter display

## [1.0.125] - 2026-09-28

### Fix daemon crash: add missing idx.mu.Lock in IndexSingleFile called by sync diff
- Fix daemon crash: add missing idx.mu.Lock in IndexSingleFile called by sync diff

## [1.0.124] - 2026-09-28

### Fix badge count contrast on active nav tab in light theme
- Fix badge count contrast on active nav tab in light theme

## [1.0.123] - 2026-09-28

### Refine light theme: brighten Grid / Tree view switcher
- Refine light theme: brighten Grid / Tree view switcher

## [1.0.122] - 2026-09-28

### Refine light theme: brighten scroll-top button, folder tree, base city info, diagnostics, settings, clients and donate tabs
- Refine light theme: brighten scroll-top button, folder tree, base city info, diagnostics, settings, clients and donate tabs

## [1.0.121] - 2026-09-28

### Add light theme and theme switcher with dark default
- Add light theme and theme switcher with dark default

## [1.0.120] - 2026-09-28

### Fix Nekrasovka Moscow base city, seasonal dacha detection and AI scan 100pct flash
- Fix Nekrasovka Moscow base city, seasonal dacha detection and AI scan 100pct flash

## [1.0.119] - 2026-09-28

### Support changing base cities over photo timeline with scan progress indicator and details spoiler
- Support changing base cities over photo timeline with scan progress indicator and details spoiler

## [1.0.118] - 2026-09-28

### Add Cancel button in Settings when changes are made
- Add Cancel button in Settings when changes are made

## [1.0.117] - 2026-09-28

### Use short unit abbreviations MB, GB in status metrics
- Use short unit abbreviations MB, GB in status metrics

## [1.0.116] - 2026-09-28

### Rename Smart-Photo to SmartPhoto across project keeping Keenetic package as smart-photo
- Rename Smart-Photo to SmartPhoto across project keeping Keenetic package as smart-photo

## [1.0.115] - 2026-09-28

### Clarify photo collection size label in status metrics
- Clarify photo collection size label in status metrics

## [1.0.114] - 2026-09-28

### Add AI progress bar and round photo disk size to MB, GB, TB
- Add AI progress bar and round photo disk size to MB, GB, TB

## [1.0.113] - 2026-09-28

### Mobile UI optimization and remove PWA button from mobile header
- Mobile UI optimization and remove PWA button from mobile header

## [1.0.112] - 2026-09-28

### Accurate SSD detection and drive partition label priority
- Accurate SSD detection and drive partition label priority

## [1.0.111] - 2026-09-27

### perf(web): add real-time stats refresh and optimize scrubber tick re-renders
- perf(web): add real-time stats refresh and optimize scrubber tick re-renders

## [1.0.110] - 2026-09-27

### feat(timeline): display central month labels (нояб., авг., май) on scrubber for large year gaps
- feat(timeline): display central month labels (нояб., авг., май) on scrubber for large year gaps

## [1.0.109] - 2026-09-27

### feat(pwa): implement infinite scroll and spatial nav pagination in timeline
- feat(pwa): implement infinite scroll and spatial nav pagination in timeline

## [1.0.108] - 2026-09-27

### fix: prevent UI freeze on settings save, normalize paths, duplicate save button at top
- fix: prevent UI freeze on settings save, normalize paths, duplicate save button at top

## [1.0.107] - 2026-09-27

### perf: clean camera names null bytes, finalize low-RAM optimizations
- perf: clean camera names null bytes, finalize low-RAM optimizations

## [1.0.106] - 2026-09-27

### perf: deep RAM reduction (compact EXIF, slice binary search, eliminate sidecar maps)
- perf: deep RAM reduction (compact EXIF, slice binary search, eliminate sidecar maps)

## [1.0.105] - 2026-09-27

### ui: update PWA and web branding with gradient Photo matching SmartNVR
- ui: update PWA and web branding with gradient Photo matching SmartNVR

## [1.0.104] - 2026-09-27

### ui: update PWA and web branding with gradient Photo matching SmartNVR
- ui: update PWA and web branding with gradient Photo matching SmartNVR

## [1.0.103] - 2026-09-27

### perf: 3-level RAM reduction (GOGC=25, dynamic directory, compact AIStore, lazy EXIF)
- perf: 3-level RAM reduction (GOGC=25, dynamic directory, compact AIStore, lazy EXIF)

## [1.0.102] - 2026-09-27

### feat: restore document detection heuristic, brand header SmartPhoto with gradient Photo
- feat: restore document detection heuristic, brand header SmartPhoto with gradient Photo

## [1.0.101] - 2026-09-27

### fix: resolve Poryadino photo clustering to Zvenigorod, tighten city radius and add Moscow region towns
- fix: resolve Poryadino photo clustering to Zvenigorod, tighten city radius and add Moscow region towns

## [1.0.100] - 2026-09-27

### feat: remove GIST scene heuristics, keep scene categories empty on router
- feat: remove GIST scene heuristics, keep scene categories empty on router

## [1.0.99] - 2026-09-27

### fix: strict screen detection and continuous horizon filters for beach, landscape and mountain
- fix: strict screen detection and continuous horizon filters for beach, landscape and mountain

## [1.0.98] - 2026-09-27

### feat: Oliva-Torralba GIST scene classifier for nature, city, beach, indoor, mountain, documents
- feat: Oliva-Torralba GIST scene classifier for nature, city, beach, indoor, mountain, documents

## [1.0.97] - 2026-09-27

### fix: core facial region skin validation to reject objects on wooden boards, raise portrait threshold to 40%
- fix: core facial region skin validation to reject objects on wooden boards, raise portrait threshold to 40%

## [1.0.96] - 2026-09-27

### fix: filter pareidolia non-faces on hardware/meters, increase portrait face size threshold to 35%
- fix: filter pareidolia non-faces on hardware/meters, increase portrait face size threshold to 35%

## [1.0.95] - 2026-09-27

### feat: pigo face detection for people and portrait, add photo category, reset categories
- feat: pigo face detection for people and portrait, add photo category, reset categories

## [1.0.94] - 2026-09-27

### fix: remove /opt and /tmp quick root chips in folder picker
- fix: remove /opt and /tmp quick root chips in folder picker

## [1.0.93] - 2026-09-27

### fix: exact HDD drive detection, Keenetic friendly names in folder picker, pure numbers for CPU/RAM
- fix: exact HDD drive detection, Keenetic friendly names in folder picker, pure numbers for CPU/RAM

## [1.0.92] - 2026-09-27

### feat: unified status, process metrics badge, drive info in picker/settings, sync pros-cons
- feat: unified status, process metrics badge, drive info in picker/settings, sync pros-cons

## [1.0.91] - 2026-09-27

### fix: video thumbnail fast-seek, pwa server status ellipsis and offline label
- fix: video thumbnail fast-seek, pwa server status ellipsis and offline label

## [1.0.90] - 2026-09-27

### fix(pwa): unified photo and video player with seamless sequential navigation
- fix(pwa): unified photo and video player with seamless sequential navigation

## [1.0.89] - 2026-09-27

### fix(pwa): guarantee photo loader hides upon load via CSS and style rules
- fix(pwa): guarantee photo loader hides upon load via CSS and style rules

## [1.0.88] - 2026-09-27

### feat(pwa): add trips section, pin photo viewer header and footer, fix navigation
- feat(pwa): add trips section, pin photo viewer header and footer, fix navigation

## [1.0.87] - 2026-09-27

### feat(pwa): tree folder view, preloading, video fix, layout and navigation improvements
- feat(pwa): tree folder view, preloading, video fix, layout and navigation improvements

## [1.0.86] - 2026-09-27

### fix(pwa): fix slideshow-layer nesting, network-first sw, arrow navigation and mouse click viewing
- fix(pwa): fix slideshow-layer nesting, network-first sw, arrow navigation and mouse click viewing

## [1.0.85] - 2026-09-27

### fix: reset delete confirmation on page reload F5 via in-memory state
- fix: reset delete confirmation on page reload F5 via in-memory state

## [1.0.84] - 2026-09-27

### feat: optimistic delete, enter key confirm, video controls cleanup, pwa navigation and mouse improvements
- feat: optimistic delete, enter key confirm, video controls cleanup, pwa navigation and mouse improvements

## [1.0.83] - 2026-09-27

### feat(viewer): video loader with controls, file path display in lightbox and PWA
- feat(viewer): video loader with controls, file path display in lightbox and PWA

## [1.0.82] - 2026-09-27

### feat(pwa): add photo delete button, confirmation modal and 7-day trash notice in PWA
- feat(pwa): add photo delete button, confirmation modal and 7-day trash notice in PWA

## [1.0.81] - 2026-09-27

### feat(gallery): 7-day trash retention, deletion confirmation and re-sync protection
- feat(gallery): 7-day trash retention, deletion confirmation and re-sync protection

## [1.0.80] - 2026-09-27

### feat(web): background full-quality photo preloading, cache headers and PWA header link
- feat(web): background full-quality photo preloading, cache headers and PWA header link

## [1.0.79] - 2026-09-27

### feat(sync): dual LAN/WAN pairing, TV-optimized PIN flows, organizer layout and clean UI
- feat(sync): dual LAN/WAN pairing, TV-optimized PIN flows, organizer layout and clean UI

## [1.0.78] - 2026-09-27

### Настройки: автодетект потоков CPU, исключение подпапок и масок, очистка памяти и автоперескан, выключение companion API по умолчанию
- Настройки: автодетект потоков CPU, исключение подпапок и масок, очистка памяти и автоперескан, выключение companion API по умолчанию

## [1.0.77] - 2026-09-18

### Smart-Sync Upload Init Deduplication & Client Status Alignment
- **Возврат ID существующего фото в Smart-Sync (`/api/v1/sync/upload/init`)**:
  - При обнаружении дубликата или уже загруженного файла в коллекцию эндпоинт `upload/init` возвращает актуальный `photo_id`, позволяя мобильному клиенту мгновенно связать локальный элемент с серверным объектом.
- **Синхронизация статусов с мобильным клиентом SmartPhotoSync (`v1.0.16`)**:
  - Полная поддержка мгновенной отметки файлов из `diffResp.upToDate` как синхронизированных (`SYNCED`) на мобильном устройстве.

## [1.0.76] - 2026-09-18

### Smart-Sync Router I/O Throttling & Priority Phone Camera Ingestion
- **Оптимизация сверки Smart-Sync (`/api/v1/sync/diff`) на роутере**:
  - Устранено лавинообразное порождение горутин при обнаружении совпадений на USB-диске роутера: индексация новых совпадений объединена в фоновую последовательную очередь, предотвращая перегрузку CPU и памяти роутера.
- **Поддержка приоритетного сканирования мобильного клиента**:
  - Обеспечена полная совместимость с мгновенным локальным приоритетом камеры SmartPhotoSync (`v1.0.14`).

## [1.0.75] - 2026-09-16

### Updated HYBRID Demoscene 64K Build Integration
- **Обновлена сборка демо-плеера HYBRID (`hybrid.html`)**:
  - Интегрирована обновленная версия 64K FastTracker II XM аудио/шейдерного движка Quazar/Sanxion из проекта Demo2.
  - Сохранена полная совместимость с потоковой подачей фото и видео (`feedMedia`, `feedPhotos`, `feedVideos`) и закрытием по клавише `[ESC]`.

## [1.0.74] - 2026-09-16

### Dynamic Photo & Video Streaming into .HYBRID. Demoscene Atelier
- **Интеграция HYBRID Demoscene с живой подгрузкой медиа**:
  - Встроен ультралегковесный 64K WebGL-рендерер `hybrid.html` (FastTracker II 10-канальный XM-движок Quazar/Sanxion) вместо статического `debris.html`.
  - Реализован API подбрасывания фото и видео из медиатеки SmartPhoto на лету:
    1. Прямые вызовы функций iframe: `feedMedia()`, `feedPhotos()`, `feedVideos()`, `addMedia()`.
    2. Безопасные междоменные сообщения: `postMessage({ type: 'feedMedia', items: [...] })`.
    3. Поддержка Drag & Drop: прямое перетаскивание любых изображений и видеороликов на экран демки.
  - Автоматическая передача текущих фото и видео из ленты галереи при запуске пасхалки.

## [1.0.73] - 2026-09-15

### Demoscene Easter Egg: Farbrausch .debris. (FR-041)
- **Интерактивная пасхалка при клике по логотипу**:
  - Реализован запуск культового рендерера демосцены Farbrausch (.debris. / FR-041) с 16-канальным S3M аудио-трекером (`debris.html`) в стиле SmartUtils.
  - Активация по 5 быстрым кликам по логотипу или названию SmartPhoto с динамической пружинящей анимацией и поворотом логотипа.
  - Полноэкранный Glassmorphism-оверлей с навигационной шапкой, кнопкой выхода `[ESC]` и обработкой закрытия по клавише Escape как из родительского окна, так и изнутри iframe.

## [1.0.72] - 2026-09-14

### Sync API High-Performance Compression & Collection Catalog Delivery
- **Gzip-компрессия на порту синхронизации (`internal/syncapi`)**:
  - Внедрен `gzipMiddleware` для сервиса синхронизации (порт 18089). Ответы эндпоинта `/api/v1/albums` сжаты с 2.1 МБ до ~120 КБ (в 18 раз!), а `/api/v1/folders` — с 230 КБ до ~20 КБ.
  - Полностью устранены обрывы соединений (`SSLHandshakeException: connection closed`) при прохождении через облачные KeenDNS-туннели (`netcraze.link`).
- **Кэширование дерева папок (`cachedFolderTree`)**:
  - Иерархическое дерево папок теперь строится один раз во время фоновой индексации и кэшируется в оперативной памяти роутера.
  - Запрос `/api/v1/folders` отдается за 0.001 мс без повторного обхода 85 000 фото и без нагрузки на CPU роутера.
- **Единый сжатый каталог коллекций (`/api/v1/sync/catalog` и `CompactDatabase`)**:
  - Структура `CompactDatabase` расширена полями `Albums`, `FolderTree`, `Trips`, `Places` и `Categories`.
  - Зарегистрирован быстрый эндпоинт `/api/v1/sync/catalog`, отдающий все альбомы, папки, путешествия, места и категории в одном легком Gzip-пакете (<40 КБ) за 100 мс.

## [1.0.71] - 2026-09-14

### Desktop Environment Adaptation: Windows 10/11 Default Apps & Linux MIME Visibility Filtering
- **Адаптивная видимость десктопных разделов настроек**:
  - Разделы «Системный просмотровщик фото/видео» и «Связка Desktop и роутера Keenetic» теперь отображаются **исключительно** в окружениях, поддерживающих десктопную интеграцию: **Windows 10/11 Default Apps** и **Linux Desktop MIME** (`.desktop` / `xdg-mime`), а также в приложении `SmartPhoto Desktop`.
  - На роутерах Keenetic, OpenWrt и серверах без графического интерфейса десктопные разделы автоматически скрываются, сохраняя панель управления роутером чистой и ориентированной на сетевые задачи.
  - Реализован метод `desktop.IsViewerSupported(isDesktop)` и `system.IsKeenetic()`, определяющие наличие XDG/MIME окружения, графической сессии и типа платформы.
  - Эндпоинт `GET /api/system/associations` теперь возвращает флаги `is_supported`, `system_name`, `is_desktop` и `is_keenetic`.
- **Контекстные рекомендации FFmpeg и KeenDNS**:
  - Блок с разъяснением преимуществ FFmpeg-mini («Потребление RAM в 10 раз меньше...») активируется только на роутерах Keenetic.
  - Для Desktop систем отображается специальная подсказка с рекомендациями по использованию встроенного FFmpeg-mini или системного FFmpeg с аппаратным ускорением GPU.
  - Элементы KeenDNS (проверка статуса, публикация прокси) активны только на поддерживаемых роутерах Keenetic.
- **Интеграция SmartPhoto Desktop во вкладку «Клиенты»**:
  - Во вкладку «Клиенты и интеграция со SmartPhoto» добавлена официальная карточка настольного приложения SmartPhoto Desktop для Windows, Linux и macOS с описанием технологии PowerBoost, системного просмотрщика и прямой работы с NAS.

## [1.0.70] - 2026-09-14

### Desktop Enhancements: FFmpeg Installation, Max Workers, Router Integration & System Media Viewer
- **Установка FFmpeg-mini и полного FFmpeg на Desktop (Windows, Linux, macOS)**:
  - Добавлена поддержка установки как легковесного `FFmpeg-mini`, так и полного пакета `FFmpeg` в десктопном режиме.
  - Расширены пути поиска и автодетекции: директория исполняемого файла, подкаталог `bin/`, `%APPDATA%\SmartPhoto\bin`, `%LOCALAPPDATA%\Microsoft\WinGet\Links`, пути scoop/choco.
  - Установка в 1 клик через веб-интерфейс: для `mini` — автокопирование из сборки дистрибутива или компиляция из `cmd/ffmpeg-mini`; для `system` — автоматическая установка через Windows Package Manager (`winget`), `apt-get` или `brew`.
  - Сборщик `build_desktop.bat` теперь автоматически компилирует `ffmpeg-mini` для всех целевых платформ рядом с приложением.
- **Потоки фоновой обработки по умолчанию на максимум (`runtime.NumCPU()`, до 32 потоков)**:
  - Верхний лимит параллельных воркеров расширен с 8 до 32 потоков.
  - При запуске SmartPhoto Desktop автоматически выставляет `MaxConcurrentWorkers = runtime.NumCPU()`, полностью утилизируя многоядерные процессоры ПК для быстрой генерации превью и AI.
  - В настройках веб-интерфейса селектор потоков расширен вариантами 8, 16, 24, 32 потока.
- **Связка Desktop и роутера Keenetic (UI, API проверки и пошаговые инструкции)**:
  - Добавлена карточка управления связкой в настройках с селектором режимов (Прямой доступ через SMB/сетевой диск `\\172.16.1.1\photos`, Smart-Sync REST API, Автономный режим).
  - Эндпоинт `POST /api/desktop/router/test`: проверка доступности роутера, пинга (мс), валидации токена авторизации и отображение количества фото в медиатеке роутера.
  - Подробное иллюстрированное руководство, объясняющее преимущество прямого доступа через общую папку роутера (Desktop берет на себя тяжелую нагрузку на 32 потоках, а роутер отдает готовое с 0% CPU).
- **Регистрация в системе как просмотровщик фото и видео по умолчанию**:
  - Полная поддержка Windows 10/11 Default Apps framework: ветка `Capabilities\FileAssociations`, регистрация в `RegisteredApplications` и `Classes\Applications\smart-photo-desktop.exe`.
  - Регистрация всех популярных форматов фото (`.jpg`, `.jpeg`, `.png`, `.webp`, `.heic`, `.heif`, `.bmp`, `.gif`, `.tif`) и видео (`.mp4`, `.mov`, `.mkv`, `.avi`, `.webm`, `.3gp`).
  - Мгновенное обновление оболочки Windows через нативный вызов `SHChangeNotify(SHCNE_ASSOCCHANGED)`.
  - Поддержка ассоциаций Linux FreeDesktop (`.desktop` и `xdg-mime`).
  - Быстрое управление из контекстного меню системного трея («Сделать системным просмотровщиком») и из карточки в веб-интерфейсе.
- **Пиксель-перфект иконка в трее Windows, 100% идентичная веб-интерфейсу и favicon**:
  - Математически точная векторная геометрия из `favicon.svg` (диагональный градиент `#1f6feb -> #38d39f`, сквиркл `rx=5.5`, камера Lucide).
  - Многослойный ICO с набором разрешений `[16, 20, 24, 32, 48, 64, 256]` px.
  - DPI-aware выбор системного размера (`SM_CXSMICON`) и прямое создание дескриптора HICON в оперативной памяти через `CreateIconFromResourceEx` из сглаженного PNG нужного масштаба, полностью исключающее артефакты интерполяции и размытия.

## [1.0.69] - 2026-09-14

### Автоматическая раскладка по шаблону (Auto-Organizer) & Защита от дубликатов синхронизации
- **Сортировка и раскладка медиафайлов по шаблону даты (Auto-Organizer)**:
  - Возможность автоматического распределения файлов из папок загрузки (например, `Mobile`) по настраиваемым шаблонам (например, `"yyyy год/yyyy-MM-dd"`).
  - Поддержка множества источников («Может быть много Откуда»): гибкая настройка неограниченного числа независимых правил раскладки с собственными исходными и целевыми папками.
  - Поддержка богатого набора токенов форматирования: `yyyy`, `yy`, `MMMM` (полный месяц по-русски, напр. «Сентябрь»), `MMM` («сен»), `MM` («09»), `dd`, `d`, а также произвольного текста и разделителей.
  - Поддержка действий `move` (перемещение с безопасной очисткой пустых папок) и `copy` (копирование).
  - Атомарный кросс-файловый перенос `AtomicMoveFile`: безопасная обработка границ разделов и смонтированных USB-дисков (`EXDEV`) с записью во временный файл и верификацией перед удалением источника.
  - Разрешение конфликтов имён: автоматическое присвоение суффиксов (`photo_1.jpg`) при несовпадении содержимого с сохранением оригиналов.
  - **Выключено по умолчанию** (`enable_auto_organize: false`): строгое соблюдение требований безопасности роутера и сохранности данных пользователя.
- **Универсальная защита от повторной загрузки дубликатов (Universal Deduplication)**:
  - Устранение циклов «перемещение и повторная синхронизация»: Smart-Sync API сверяет файлы по всей коллекции (`FindExistingPhoto`, `FindDuplicateByDiskFile`). Если файл был перемещен в другую папку или архив, синхронизация распознает его как `UpToDate`, предотвращая повторные загрузки.
  - Мгновенная $O(1)$ фильтрация кандидатов в RAM по точному размеру файла в байтах с последующей быстрой сверкой заголовков первых/последних 4KB без нагрузки на CPU и диск роутера.
- **Интерактивный Web UI & REST API в Настройках**:
  - Новый раздел в «Настройках»: «📁 Автоматическая сортировка и раскладка по шаблону (Auto-Organizer)».
  - Удобный редактор правил с быстрым выбором готовых шаблонов дат («чипы» пресетов), выбором действий, триггеров и интеграцией с диалогом обзора папок роутера (`/api/system/browse`).
  - Режим безопасного предпросмотра (Dry-Run): детальный отчет о найденных файлах, путях назначения, статусах («К перемещению», «Дубликат в коллекции», «Конфликт имени»).
  - Запуск раскладки на лету с подтверждением, моментальным уведомлением и авто-переиндексацией галереи.
  - Новые REST API эндпоинты: `GET/POST /api/organize/rules`, `POST/DELETE /api/organize/rule`, `POST /api/organize/preview`, `POST /api/organize/run`.

## [1.0.68] - 2026-09-14

### Full-Fledged Windows Desktop GUI, Native System Tray & Embedded Application Resources
- **Полноценное GUI-приложение без окна консоли и сервера**:
  - Бинарный файл `smart-photo-desktop.exe` компилируется с флагом подсистемы `-H windowsgui`, полностью исключая появление черного окна терминала при запуске.
  - В бинарный файл встроены официальные Windows-ресурсы (`.syso`): фирменная иконка SmartPhoto высокого разрешения (256x256), манифест Windows GUI (поддержка масштабирования DPI, темы и визуальные стили Windows 10/11), название и метаданные продукта.
  - В проводнике Windows (Explorer), панели задач и при переключении окон по Alt-Tab отображается нативная иконка приложения вместо стандартного значка.
- **Запуск в виде автономного окна приложения (App Mode)**:
  - Вместо открытия ссылки во вкладке общего браузера приложение запускается в отдельном нативном окне приложения без адресной строки, навигации и закладок (`--app=...`) с изолированным профилем данных (`AppProfile`).
- **Нативный системный трей Windows (Pure Go Win32 API, `CGO_ENABLED=0`)**:
  - Цикл обработки сообщений Win32 привязан к потоку операционной системы (`runtime.LockOSThread()`), гарантируя надежную доставку системных событий.
  - Загрузка иконки высокого разрешения напрямую из встроенных ресурсов PE-модуля.
  - Контекстное меню по правому клику: Открыть SmartPhoto, статус роутера, принудительная синхронизация, пауза/возобновление фонового анализа, безопасный выход.
  - Корректное скрытие контекстного меню при клике в любое место экрана (`PostMessage(hWnd, WM_NULL, 0, 0)`).
  - Чистое закрытие приложения: выбор пункта «Выход» в трее корректно останавливает фоновый HTTP-сервер, сохраняет кэш индекса на диск и сразу удаляет значок из системного трея (`NIM_DELETE`).
- **Улучшение процесса сборки (`build.bat`)**:
  - В интерактивное меню `build.bat` добавлен пункт `[9] Build Windows Desktop GUI Client [smart-photo-desktop.exe]`.

## [1.0.67] - 2026-09-14

### Pure Classification Tagging on Router & Delegation of Person Recognition to Desktop
- **Отказ от попыток распознавания конкретных людей на слабом CPU роутера**:
  - Алгоритм анализа на роутере переведен в режим чистой классификации: кадры с людьми получают тег `people` (и `portrait` при портретной ориентации) без генерации фиктивных лиц и боксов.
  - Устранено слепое автокластерирование (`autoClusterPersonsLocked`), разбивавшее случайные фото на пустые карточки `Персона 1..22`.
  - Из хранилища `people.json` автоматически вычищены все фиктивные карточки `Персона X`, созданные прежним эвристическим алгоритмом роутера.
- **Эксклюзивное распознавание персон в SmartPhoto Desktop**:
  - Полноценное распознавание лиц, сопоставление эмбеддингов и именование персон закреплено исключительно за настольным приложением **SmartPhoto Desktop** с синхронизацией результатов на роутер через API (`POST /api/ai/faces`).
  - В веб-интерфейсе в разделе «Люди» добавлена прямая кнопка быстрого перехода «👥 Показать все фото с людьми», фильтрующая медиатеку по тегу `people`.

## [1.0.66] - 2026-09-14

### Multi-Day Vacation Clustering & Cross-Directory Trip Consolidation
- **Единая кластеризация многодневных отпусков и путешествий без GPS**:
  - Устранено дробление многодневных поездок на множество разрозненных 1-дневных мини-путешествий (например, «Мини-путешествие в Анталью» 62, 175, 92, 163 фото объединено в единое полноценное «✈️ Путешествие в Анталью 2013 Сентябрь» на 493 фото и 5 дней).
  - Хронологическая кластеризация по временным интервалам: фото из смежных папок (например, `2013-09-13 Турция`, `2013-09-14 Турция`, `2013-09-15 Турция`, `2013-09-16 Турция`, `2013-09-17 Турция`) с разрывом между кадрами $\le 96$ часов (4 дня) объединяются в единое путешествие.
  - Поддержка одиночных завершающих кадров (день выезда с 1-2 фото больше не теряется, а включается в общий отпуск).
  - Для поездок по России: объединение одного города с интервалом $\le 96$ч, и автопутешествий/туров между разными городами России с интервалом $\le 48$ч.
  - Автоматическое объединение с перекрывающимися GPS-поездками (`overlap deduplication`).
  - Фильтрация аномальных выбросов времени (сбои часов камеры, например 2001 год в папке 2007 года) с защитой от многолетних ложных интервалов.
- **Автономное определение путешествий по папкам**:
  - Анализ путешествий по каталогам (Pass 6) теперь выполняется безусловно, даже если в медиатеке нет GPS-координат или домашний город пользователя еще не определен.

## [1.0.65] - 2026-09-14

### Native Windows System Tray, Standalone App Window & Pure GUI Mode
- **Полноценное GUI-приложение без окна консоли**:
  - Бинарный файл `smart-photo-desktop.exe` переведен на подсистему `windowsgui` (`-ldflags "-H windowsgui"`), благодаря чему при запуске больше не появляется черное окно терминала/сервера.
- **Запуск в виде автономного окна приложения (App Mode)**:
  - Вместо открытия новой вкладки в общем браузере SmartPhoto Desktop запускается как полноценное отдельное нативное окно приложения (без адресной строки, навигационных панелей, закладок и лишних вкладок) с собственным изолированным профилем (`AppProfile`).
- **Нативный значок в системном трее Windows**:
  - Реализован системный трей на базе Win32 API (`Shell_NotifyIconW`), работающий на чистом Go (`CGO_ENABLED=0`).
  - Поддержка всплывающего контекстного меню по правому клику мыши (Открыть интерфейс, Статус роутера, Синхронизация, Пауза/Возобновление AI, Выход).
  - Разворачивание/фокусировка окна приложения по одиночному или двойному клику левой кнопкой мыши по значку в трее.
  - Динамическое обновление подсказки при наведении курсора (статус роутера, объем медиатеки).
- **Официальная иконка приложения**:
  - Добавлен генератор иконки SmartPhoto в формате Windows ICO (`internal/desktop/icon.go`).

### Explore Trip Filtering, Active State & Instant Photo View Fix
- **Мгновенный просмотр фотографий путешествий по клику на чип (Explore Trips & Quick Filters)**:
  - Устранена проблема отсутствия фотографий при клике на чип поездки («✈️ Мини-путешествие в Санкт-Петербург 2004 Август 57»):
    - Функция `filterByTrip` теперь автоматически очищает все конфликтующие параметры поиска (остаточные фильтры по году, строке поиска, камере, персонам), гарантируя выдачу всех 100% фотографий поездки.
    - Добавлен плавный автоматический скролл экрана (`scrollIntoView`) к блоку результатов, исключая иллюзию пустого экрана при скрытом за пределами видимости блоке результатов.
    - Лимит возвращаемых фото в режиме поездок расширен до 1000, обеспечивая загрузку полного фотоальбома поездки.
  - **Индикация активного состояния и переключение фильтра**:
    - Добавлена визуальная подсветка активного чипа (`.trip-chip.active`, `.place-chip.active`, `.person-chip-card.active`, `.category-chip.active`) с неоновым свечением и рамкой.
    - Повторный клик по активному чипу теперь мягко сбрасывает фильтр (toggle off).
  - **Информативная панель результатов и прямое открытие как альбома**:
    - В шапке результатов отображается заголовок поездки, даты проведения, количество дней и счетчик фото.
    - Добавлена кнопка «📂 Открыть как альбом», переводящая просмотр поездки в полноэкранный режим альбомов.
    - На каждом чипе поездки добавлена кнопка быстрого перехода в альбом (`📂`), позволяющая в 1 клик открыть альбом без перехода к поиску.
    - Аналогичная изоляция фильтров, авто-скролл и переключение привязаны к персонам, местам и умным категориям.
  - Добавлено экранирование идентификаторов поездок (`encodeURIComponent`) при обращении к API.

## [1.0.64] - 2026-09-14

### Timeline Upward Infinite Scroll, Clear FFmpeg-mini/System Status, Extended Destination Clustering (Yaroslavl Weekend Trips)
- **Бесшовный скролл фотоленты вверх из архива (Upward Infinite Scroll & Date Jumps)**:
  - При переходе к любой архивной дате через скруббер (например, 2022 год) реализована автоматическая подгрузка более новых фотографий (`loadPrecedingPhotos`) при прокрутке вверх.
  - Сохранение абсолютной позиции скролла при вставке элементов (`window.scrollTo({ top: prevScroll + heightDiff, behavior: 'instant' })`) без визуальных скачков экрана.
  - Добавлен адаптивный баннер архива с кнопками «▲ Загрузить выше» и «⬆️ К новым фото».
  - Добавлена плавающая кнопка быстрого возврата к самым новым фотографиям в ленте.
- **Индикация и управление FFmpeg / FFmpeg-mini**:
  - Четкое разделение и отображение активного обработчика видео: «⚡ FFmpeg-mini активен (Рекомендуется, 1.1 МБ, 1 поток, 0% CPU)», «🎬 Полный FFmpeg активен (Entware, 40 МБ libffmpeg)», «🖼️ Pure Go режим (без FFmpeg)».
  - Добавлены чипы статуса `[Установлен]` / `[Не установлен]` для каждого обработчика прямо в переключателе настроек.
  - Добавлен вывод информативного блока с текстом ошибки, если установка через opkg завершилась с ошибкой.
  - Мгновенное переключение режимов обработки видео без перезапуска сервиса.
- **Расширенная детекция путешествий по городам и объединение папок (Ярославль и др.)**:
  - Добавлен полный каталог городов (~120 городов России и мира) и динамическое подключение базы городов офлайн-геокодера.
  - Кластеризация снимков без GPS по временному интервалу (gap $\le 72$ ч) объединяет разбитые папки одного выезда (например, «2022-12-03 Ярославль» и «2022-12-04 Ярославль») в единое 2-дневное мини-путешествие: «✈️ Мини-путешествие в Ярославль 2022 Декабрь».
  - Устранена ошибка преждевременного выхода при отсутствии GPS-координат.

### SmartPhoto Desktop (GUI) Architecture & Multi-Platform Client (Win, Linux, Mac)
- **Архитектура и мультиплатформенный клиент SmartPhoto Desktop**:
  - Спроектировано и реализовано настольное приложение для Windows, Linux и macOS (`cmd/smart-photo-desktop`).
  - Поддержка трех режимов запуска: полноэкранная веб-галерея, легковесный просмотрщик фото (`--viewer <path>`), фоновый агент в системном трее (`--tray`) и пакетный процессор (`--powerboost`).
- **Бесконфликтный совместный доступ к архиву на NAS (Direct NAS Sharing & Power Boost)**:
  - Введены переносимые детерминированные идентификаторы фотографий (`root::rel_path`), обеспечивающие 100% совпадение ID и кэша превью между роутером (Keenetic) и настольным ПК.
  - Атомарная запись превью и метаданных через временные файлы и атомарный `os.Rename`.
  - Добавлена кооперативная неблокирующая аренда хранилища (`.smartphoto.lock`) с автосбросом устаревших блокировок.
  - **PowerBoost**: ПК задействует все ядра CPU (до 16 потоков) для генерации превью и нейросетевого AI-анализа с сохранением прямо в общую папку NAS; роутер подхватывает готовый результат с **0% нагрузки на CPU роутера**.
- **Полноценный системный просмотрщик фото (Viewer Mode)**:
  - Мгновенный запуск (< 200 мс) с аппаратным масштабированием, поворотом и навигацией колесом мыши/стрелками.
  - Информационная панель EXIF (камера, фокусное расстояние, диафрагма, выдержка, ISO).
  - Быстрые действия: «📁 Включить папку в медиатеку» (автоматическое добавление в `photos_dirs`), «🚀 Загрузить в роутер» (чанковая загрузка через Smart-Sync REST API) и «🖼 В галерею SmartPhoto».
- **Автообнаружение внешних накопителей (USB/SD) и структурная заливка**:
  - Монитор монтирования съемных накопителей (`USBWatcher`) для Windows, Linux и macOS.
  - Раскладка файлов по структуре «Год / Дата» (`YYYY/YYYY-MM-DD`), помесячно или по событиям.
  - Предварительная дедупликация (пропуск файлов, уже существующих в архиве или на роутере, по размеру, хэшу и EXIF).
- **Управление из системного трея (System Tray Integration)**:
  - Индикация статуса подключения к роутеру, количества фото и активности задач.
  - Меню быстрого открытия, принудительной синхронизации, паузы фонового AI-анализа и безопасного выхода.
- **Интеграция в операционные системы**:
  - Регистрация в реестре Windows (`HKCU\Software\Classes\SmartPhoto.Viewer`) и Linux (`.desktop` / `xdg-mime`).
  - Добавлены скрипты сборки `build_desktop.bat` и конфигурация Wails `desktop/wails.json`.

---
> 📜 **Архив предыдущих версий (v1.0.0 — v1.0.63)** доступен в [CHANGELOG_ARCHIVE.md](CHANGELOG_ARCHIVE.md).

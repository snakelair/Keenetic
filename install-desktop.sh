#!/bin/sh
set -e

BASE_URL="https://raw.githubusercontent.com/snakelair/Keenetic/main/bin"
RAW_ARCH=$(uname -m 2>/dev/null || echo "x86_64")

case "$RAW_ARCH" in
  x86_64|amd64)
    GO_ARCH="amd64"
    ;;
  aarch64|arm64)
    GO_ARCH="arm64"
    ;;
  *)
    echo "[ERROR] Неподдерживаемая архитектура Linux: $RAW_ARCH (поддерживаются x86_64/amd64 и aarch64/arm64)." >&2
    exit 1
    ;;
esac

BIN_DIR="${HOME}/.local/bin"
SUPPORT_BIN_DIR="${HOME}/.local/share/SmartPhoto/bin"
APPS_DIR="${HOME}/.local/share/applications"

mkdir -p "$BIN_DIR" "$SUPPORT_BIN_DIR" "$APPS_DIR"

DESKTOP_BIN="${BIN_DIR}/smart-photo-desktop"
MINI_BIN="${SUPPORT_BIN_DIR}/ffmpeg-mini"
DESKTOP_URL="${BASE_URL}/smart-photo-desktop-linux-${GO_ARCH}"
MINI_URL="${BASE_URL}/ffmpeg-mini-linux-${GO_ARCH}"

download_file() {
  url="$1"
  dst="$2"
  tmp="${dst}.tmp"
  rm -f "$tmp"
  if command -v curl >/dev/null 2>&1; then
    curl -fsSL "$url" -o "$tmp"
  elif command -v wget >/dev/null 2>&1; then
    wget -qO "$tmp" "$url"
  else
    echo "[ERROR] Требуется curl или wget для скачивания." >&2
    exit 1
  fi
  chmod 0755 "$tmp"
  mv -f "$tmp" "$dst"
}

echo "======================================================================"
echo "  SmartPhoto Desktop Installer for Linux (${GO_ARCH})"
echo "======================================================================"
echo "[1/4] Скачивание SmartPhoto Desktop (${DESKTOP_URL})..."
download_file "$DESKTOP_URL" "$DESKTOP_BIN"

echo "[2/4] Скачивание FFmpeg-mini (${MINI_URL})..."
download_file "$MINI_URL" "$MINI_BIN"

echo "[3/4] Создание ярлыка в меню приложений..."
cat > "${APPS_DIR}/smartphoto-desktop.desktop" <<EOF
[Desktop Entry]
Name=SmartPhoto
Comment=Персональная фотогалерея, 360°-просмотрщик и PowerBoost для Keenetic
Exec="${DESKTOP_BIN}"
Icon=image-x-generic
Terminal=false
Type=Application
Categories=Graphics;Photography;Viewer;
StartupNotify=true
EOF

if command -v update-desktop-database >/dev/null 2>&1; then
  update-desktop-database "$APPS_DIR" >/dev/null 2>&1 || true
fi

echo "[4/4] Регистрация файловых ассоциаций просмотрщика..."
"$DESKTOP_BIN" --register >/dev/null 2>&1 || true

echo ""
echo "[OK] SmartPhoto Desktop установлен!"
echo "  Исполняемый файл: ${DESKTOP_BIN}"
echo "  FFmpeg-mini:      ${MINI_BIN}"
echo "  Запуск:           ${DESKTOP_BIN}  (или через меню приложений «SmartPhoto»)"

case ":${PATH}:" in
  *":${BIN_DIR}:"*) ;;
  *)
    echo ""
    echo "[NOTE] Добавьте ${BIN_DIR} в PATH, чтобы запускать командой smart-photo-desktop:"
    echo "  export PATH=\"\$HOME/.local/bin:\$PATH\""
    ;;
esac

if ! command -v ffmpeg >/dev/null 2>&1; then
  echo ""
  echo "[TIP] Для HLS-транскодирования видео на лету можно установить полный FFmpeg"
  echo "      в 1 клик в Настройках SmartPhoto или командой:"
  if command -v apt >/dev/null 2>&1; then
    echo "  sudo apt update && sudo apt install -y ffmpeg"
  elif command -v dnf >/dev/null 2>&1; then
    echo "  sudo dnf install -y ffmpeg"
  elif command -v pacman >/dev/null 2>&1; then
    echo "  sudo pacman -S --noconfirm ffmpeg"
  elif command -v zypper >/dev/null 2>&1; then
    echo "  sudo zypper install -y ffmpeg"
  fi
fi

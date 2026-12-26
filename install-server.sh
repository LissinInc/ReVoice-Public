#!/usr/bin/env bash
# ReVoice — установка сервера в один клик (Debian/Ubuntu VPS).
# Запуск:  curl -fsSL https://raw.githubusercontent.com/LissinInc/ReVoice-Public/main/install-server.sh | bash
# Повторный запуск = обновление (скачает последний сервер из релизов и перезапустит).
set -euo pipefail

REPO=LissinInc/ReVoice-Public
DIR=/opt/revoice
PORT=9000

SUDO=""
if [ "$(id -u)" != 0 ]; then SUDO="sudo"; fi

say() { echo; echo "== $*"; }

say "Обновляем систему"
$SUDO apt-get update -qq
for p in curl ca-certificates unzip; do
  command -v "$p" >/dev/null 2>&1 || $SUDO apt-get install -y -qq "$p"
done

say "Проверяем Node.js (нужен 20+)"
if ! command -v node >/dev/null 2>&1 || [ "$(node -p 'process.versions.node.split(".")[0]')" -lt 20 ]; then
  curl -fsSL https://deb.nodesource.com/setup_20.x | $SUDO -E bash -
  $SUDO apt-get install -y -qq nodejs
fi

say "Скачиваем последний сервер из релизов"
URL=$(curl -fsSL "https://api.github.com/repos/$REPO/releases/latest" \
  | grep -o '"browser_download_url":"[^"]*revoice-server[^"]*\.zip"' \
  | head -1 | sed 's/.*"browser_download_url":"//; s/"$//')
if [ -z "$URL" ]; then
  echo "Не нашёл архив сервера в релизах $REPO" >&2
  exit 1
fi
curl -fsSL "$URL" -o /tmp/revoice-server.zip
$SUDO rm -rf "$DIR"
$SUDO mkdir -p "$DIR"
$SUDO unzip -q -o /tmp/revoice-server.zip -d "$DIR"
rm -f /tmp/revoice-server.zip

say "Устанавливаем зависимости"
cd "$DIR"
$SUDO npm install --omit=dev --silent --no-audit --no-fund

NODE_BIN="$(command -v node)"
say "Создаём systemd-сервис revoice"
$SUDO tee /etc/systemd/system/revoice.service >/dev/null <<EOF
[Unit]
Description=ReVoice signaling server
After=network.target

[Service]
WorkingDirectory=$DIR
ExecStart=$NODE_BIN dist/index.js
Restart=always

[Install]
WantedBy=multi-user.target
EOF

$SUDO systemctl daemon-reload
$SUDO systemctl enable --now revoice
$SUDO systemctl restart revoice

if command -v ufw >/dev/null 2>&1 && ufw status | grep -q '^Status: active'; then
  say "Открываем порт $PORT в ufw"
  $SUDO ufw allow "$PORT"/tcp >/dev/null
fi

IP="$(hostname -I 2>/dev/null | awk '{print $1}')"
echo
echo "Готово! Сервер работает и запустится сам после перезагрузки."
echo "Адрес в приложении: ws://${IP:-<IP сервера>}:$PORT"

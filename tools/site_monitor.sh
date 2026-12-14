#!/bin/bash
# Проверяет сайты и шлёт сообщение в Telegram, когда сайт упал / поднялся.
# Токен и chat id берутся из tools/.env.local. Запускается через launchd каждые 5 минут.
DIR="$(cd "$(dirname "$0")" && pwd)"
set -a; . "$DIR/.env.local"; set +a
STATE="$HOME/.kapiras_monitor"
mkdir -p "$STATE"

send() {
  curl -s -m 20 "https://api.telegram.org/bot${TELEGRAM_BOT_TOKEN}/sendMessage" \
    --data-urlencode "chat_id=${TELEGRAM_CHAT_ID}" --data-urlencode "text=$1" >/dev/null
}

for url in "https://kapiras.app/" "https://kapiras.app/app/"; do
  key=$(echo "$url" | tr -c 'a-zA-Z0-9' '_')
  code=000
  for try in 1 2 3; do   # 3 попытки, чтобы не пугать случайным сбоем
    code=$(curl -s -o /dev/null -m 20 -L -w "%{http_code}" "$url")
    [ "$code" = 200 ] && break
    sleep 10
  done
  if [ "$code" = 200 ]; then
    if [ -f "$STATE/$key.down" ]; then
      rm "$STATE/$key.down"; send "✅ $url снова открывается"
    fi
  else
    if [ ! -f "$STATE/$key.down" ]; then
      touch "$STATE/$key.down"; send "🔴 $url не открывается (код $code)"
    fi
  fi
done

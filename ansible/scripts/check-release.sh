#!/usr/bin/env bash
set -euo pipefail

application_url="${1:-}"

if [[ -z "$application_url" ]]; then
  echo "Использование: bash scripts/check-release.sh https://example.com" >&2
  exit 2
fi

case "$application_url" in
  http://*|https://*) ;;
  *)
    echo "Ошибка: адрес должен начинаться с http:// или https://" >&2
    exit 2
    ;;
esac

login_url="${application_url%/}/login"

for ((attempt = 1; attempt <= 12; attempt++)); do
  echo "Попытка ${attempt}/12: ${login_url}"

  if http_status="$(
    curl --disable \
      --silent \
      --show-error \
      --fail \
      --connect-timeout 5 \
      --max-time 10 \
      --output /dev/null \
      --write-out '%{http_code}' \
      "$login_url"
  )"; then
    if [[ "$http_status" == "200" ]]; then
      echo "Выпуск доступен: HTTP 200"
      exit 0
    fi
  fi

  echo "Проверка не прошла, HTTP: ${http_status:-не получен}" >&2

  if ((attempt < 12)); then
    sleep 5
  fi
done

echo "Ошибка: приложение не вернуло HTTP 200 за 12 попыток" >&2
exit 1
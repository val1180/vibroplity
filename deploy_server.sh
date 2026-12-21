#!/bin/bash
# Деплой vibroplity.by на сервер CRM (93.125.18.77) — НЕ на sites-legacy: отдельный IP от trambovka.by
# (владелец 25.10). Сборка локально (Node >= 22.12, Astro), на сервер — только dist.
# На сервере сайт лежит в /srv/static/vibroplity/site; tg_config.php там свой — не стирать.
set -euo pipefail
cd "$(dirname "$0")"
# Не монтируем host node_modules в Linux-контейнер: это ломает native-зависимости на macOS.
npm ci --no-audit --no-fund
npm run build
rsync -rltz --delete --exclude 'yandex_????????????????.html' --exclude 'google*.html' --exclude '/????????????????????????????????.txt' --exclude tg_config.php --exclude crm_leads.log dist/ root@93.125.18.77:/srv/static/vibroplity/site/
curl -s -o /dev/null -w "https://vibroplity.by/ → %{http_code}\n" https://vibroplity.by/

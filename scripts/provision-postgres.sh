#!/usr/bin/env sh
set -eu

if [ -f .env ]; then
  set -a
  . ./.env
  set +a
fi

: "${STARTLINE_DB_PASSWORD:?Set STARTLINE_DB_PASSWORD in .env before provisioning Startline}"

docker compose exec -T postgres psql \
  -v ON_ERROR_STOP=1 \
  -U admin_user \
  -d database \
  -v startline_db_password="$STARTLINE_DB_PASSWORD" \
  -f /dev/stdin < postgres/provision/startline.sql

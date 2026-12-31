#!/usr/bin/env sh
set -e

PORT="${PORT:-80}"

# Bind Apache to Vercel's runtime PORT (defaults to 80)
sed -ri -e "s/Listen [0-9]+/Listen ${PORT}/g" /etc/apache2/ports.conf
sed -ri -e "s/:[0-9]+>/:${PORT}>/g" /etc/apache2/sites-available/*.conf

# Run pending database migrations on startup using unpooled Postgres URL when available
MIGRATE_URL="${DATABASE_URL_UNPOOLED:-$DATABASE_URL}"
if [ -n "$MIGRATE_URL" ]; then
  DB_URL="$MIGRATE_URL" php artisan migrate --force || echo "Warning: migration step failed" >&2
fi

exec apache2-foreground

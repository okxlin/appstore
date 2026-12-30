#!/bin/sh
set -eu
umask 077

# Keep both keys with the app data across container and image changes.
keys=/app/localdata/dory.keys
if [ ! -e "$keys" ]; then
    tmp=$(mktemp /app/localdata/.keys.XXXXXX)
    trap 'rm -f "$tmp"' EXIT
    openssl rand -hex 32 > "$tmp"
    openssl rand -base64 32 >> "$tmp"
    ln "$tmp" "$keys"
    rm "$tmp"
    trap - EXIT
fi
{
    read -r BETTER_AUTH_SECRET
    read -r DS_SECRET_KEY
} < "$keys"
test "${#BETTER_AUTH_SECRET}" -eq 64
test "${#DS_SECRET_KEY}" -eq 44
export BETTER_AUTH_SECRET DS_SECRET_KEY

# Encode individual credentials before assembling the PostgreSQL URI.
DATABASE_URL=$(node -e '
    const { DB_USER, DB_PASSWORD, DB_HOST, DB_PORT, DB_NAME } = process.env;
    const user = encodeURIComponent(DB_USER);
    const password = encodeURIComponent(DB_PASSWORD);
    console.log(`postgresql://${user}:${password}@${DB_HOST}:${DB_PORT}/${encodeURIComponent(DB_NAME)}`);
')
export DATABASE_URL
unset DB_USER DB_PASSWORD DB_HOST DB_PORT DB_NAME

node dist-scripts/bootstrap.mjs
exec node apps/web/server.js

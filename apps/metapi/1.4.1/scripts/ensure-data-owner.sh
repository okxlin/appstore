#!/usr/bin/env bash
set -euo pipefail

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

[[ "$(id -u)" == "0" ]] || fail "APP_DATA_DIR ownership setup must run as root"
SCRIPT_DIR="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")" && pwd -P)"
APP_INSTALL_DIR="$(cd -- "${SCRIPT_DIR}/.." && pwd -P)"
APP_VERSION_DIR="$APP_INSTALL_DIR"
# 1Panel does not export .env values to lifecycle scripts; parse only this path value.
if [[ -z "${APP_DATA_DIR:-}" && -f "$APP_INSTALL_DIR/.env" ]]; then
  while IFS= read -r line || [[ -n "$line" ]]; do
    line="${line%$'\r'}"
    [[ "$line" =~ ^[[:space:]]*APP_DATA_DIR[[:space:]]*= ]] || continue

    value="${line#*=}"
    value="${value#"${value%%[![:space:]]*}"}"
    value="${value%"${value##*[![:space:]]}"}"
    first_char="${value:0:1}"
    last_char="${value: -1}"
    if [[ "$first_char" == "\"" || "$first_char" == "'" ]]; then
      [[ "$last_char" == "$first_char" ]] || fail "APP_DATA_DIR in .env has unmatched quotes"
      value="${value:1:${#value}-2}"
      [[ "$value" != *"$first_char"* ]] || fail "APP_DATA_DIR in .env uses unsupported quoting"
      case "$value" in
        *\\*) fail "APP_DATA_DIR in .env uses unsupported escaping" ;;
      esac
    else
      value="${value%%[[:space:]]#*}"
      value="${value%"${value##*[![:space:]]}"}"
      [[ "$value" != \#* ]] || value=""
    fi
    [[ "$value" != *'$'* ]] || fail "APP_DATA_DIR in .env must be a literal path"
    APP_DATA_DIR="$value"
    break
  done < "$APP_INSTALL_DIR/.env"
fi
APP_DATA_DIR="${APP_DATA_DIR:-./data}"
[[ -n "$APP_DATA_DIR" ]] || fail "APP_DATA_DIR must not be empty"
mkdir -p -- "$APP_DATA_DIR"
APP_DATA_DIR="$(cd -- "$APP_DATA_DIR" && pwd -P)"
CURRENT_DIR="$(pwd -P)"

case "$APP_DATA_DIR" in
  /|/bin|/boot|/dev|/etc|/home|/home/*|/lib|/lib64|/media|/mnt|/opt|/proc|/root|/root/*|/run|/sbin|/srv|/sys|/tmp|/usr|/var|/workspace)
    fail "APP_DATA_DIR must name a dedicated application data directory"
    ;;
esac
case "$CURRENT_DIR" in
  "$APP_DATA_DIR"|"$APP_DATA_DIR"/*)
    fail "APP_DATA_DIR must not be the current directory or one of its parents"
    ;;
esac
case "$APP_VERSION_DIR" in
  "$APP_DATA_DIR"|"$APP_DATA_DIR"/*)
    fail "APP_DATA_DIR must not contain application files"
    ;;
esac

find "$APP_DATA_DIR" -xdev -exec chown -h 1000:1000 {} +

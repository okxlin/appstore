#!/usr/bin/env bash
set -euo pipefail
PATH=/usr/local/sbin:/usr/local/bin:/usr/sbin:/usr/bin:/sbin:/bin
export PATH

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
ENV_FILE="${ENV_FILE:-$ROOT_DIR/.env}"

read_env_value() {
  local key="$1"
  [[ -f "$ENV_FILE" ]] || return 0
  local value
  value="$(sed -n "s/^${key}=//p" "$ENV_FILE" | tail -n 1)"
  case "$value" in
    \"*\") value="${value#\"}"; value="${value%\"}" ;;
    \'*\') value="${value#\'}"; value="${value%\'}" ;;
  esac
  printf '%s\n' "$value"
}

configured_value() {
  local key="$1"
  local default_value="$2"
  local value
  value="${!key:-}"
  if [[ -z "$value" ]]; then
    value="$(read_env_value "$key")"
  fi
  printf '%s\n' "${value:-$default_value}"
}

resolve_app_path() {
  local key="$1"
  local raw="$2"
  local clean candidate resolved current part
  local -a parts=()
  case "$raw" in
    ""|/*|.|..|../*|*/../*|*/..) echo "unsafe ${key} path" >&2; return 1 ;;
  esac
  if [[ "$raw" =~ [[:cntrl:]] ]]; then
    echo "unsafe ${key} path" >&2
    return 1
  fi
  clean="${raw#./}"
  [[ -n "$clean" ]] || { echo "unsafe ${key} path" >&2; return 1; }
  command -v realpath >/dev/null 2>&1 || { echo "realpath is required" >&2; return 1; }
  candidate="$ROOT_DIR/$clean"
  resolved="$(realpath -m -- "$candidate")" || { echo "unsafe ${key} path" >&2; return 1; }
  case "$resolved" in
    "$ROOT_DIR"/*) ;;
    *) echo "unsafe ${key} path" >&2; return 1 ;;
  esac
  current="$ROOT_DIR"
  IFS='/' read -r -a parts <<< "$clean"
  for part in "${parts[@]}"; do
    [[ -z "$part" || "$part" == "." ]] && continue
    current="$current/$part"
    if [[ -L "$current" ]]; then
      echo "unsafe ${key} path" >&2
      return 1
    fi
  done
  printf '%s\n' "$resolved"
}

APP_DATA_DIR_VALUE="$(configured_value "APP_DATA_DIR" "./data")"
[[ -n "$APP_DATA_DIR_VALUE" &&
  "$APP_DATA_DIR_VALUE" != /* &&
  "$APP_DATA_DIR_VALUE" != . &&
  "$APP_DATA_DIR_VALUE" != .. &&
  "$APP_DATA_DIR_VALUE" != ../* &&
  "$APP_DATA_DIR_VALUE" != */../* &&
  "$APP_DATA_DIR_VALUE" != */.. &&
  ! "$APP_DATA_DIR_VALUE" =~ [[:cntrl:]] ]] || {
  echo "unsafe APP_DATA_DIR path" >&2
  exit 1
}
command -v realpath >/dev/null 2>&1 || { echo "realpath is required" >&2; exit 1; }
APP_DATA_DIR_CANONICAL="$(realpath -m -- "$ROOT_DIR/${APP_DATA_DIR_VALUE#./}")" || {
  echo "unsafe APP_DATA_DIR path" >&2
  exit 1
}
[[ "$APP_DATA_DIR_CANONICAL" == "$ROOT_DIR/"* ]] || {
  echo "unsafe APP_DATA_DIR path" >&2
  exit 1
}
APP_DATA_DIR_RELATIVE="${APP_DATA_DIR_CANONICAL#"$ROOT_DIR"/}"
DATA_DIR="$(resolve_app_path "APP_DATA_DIR" "$APP_DATA_DIR_RELATIVE")"
mkdir -p -- "$DATA_DIR"
[[ "$(resolve_app_path "APP_DATA_DIR" "$APP_DATA_DIR_RELATIVE")" == "$DATA_DIR" ]] || {
  echo "unsafe APP_DATA_DIR path" >&2
  exit 1
}
chmod 0700 -- "$DATA_DIR"
chown -R --no-dereference 1001:1001 -- "$DATA_DIR"

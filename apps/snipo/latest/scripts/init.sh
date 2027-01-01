#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd -P)"
APP_ROOT_DIR="$(dirname "$ROOT_DIR")"
ENV_FILE="${ENV_FILE:-${ROOT_DIR}/.env}"

fail() {
  printf '%s\n' "$1" >&2
  exit 1
}

strip_matching_quotes() {
  local value="$1"

  if [[ ${#value} -ge 2 ]]; then
    if [[ "${value:0:1}" == '"' && "${value: -1}" == '"' ]]; then
      value="${value:1:${#value}-2}"
    elif [[ "${value:0:1}" == "'" && "${value: -1}" == "'" ]]; then
      value="${value:1:${#value}-2}"
    fi
  fi
  printf '%s\n' "$value"
}

read_env_value() {
  local key="$1"
  local value=""

  if [[ -f "$ENV_FILE" ]]; then
    value="$(grep -E "^${key}=" "$ENV_FILE" | tail -n 1 | cut -d '=' -f 2- || true)"
  fi
  value="${value%$'\r'}"
  strip_matching_quotes "$value"
}

set_env_value() {
  local key="$1"
  local value="$2"
  local temp_file

  temp_file="$(mktemp "${ENV_FILE}.tmp.XXXXXX")"
  awk -v key="$key" -v value="$value" '
    BEGIN { updated = 0 }
    $0 ~ ("^" key "=") {
      if (!updated) {
        print key "=" value
        updated = 1
      }
      next
    }
    { print }
    END {
      if (!updated) print key "=" value
    }
  ' "$ENV_FILE" >"$temp_file"
  chmod 600 "$temp_file"
  mv -f -- "$temp_file" "$ENV_FILE"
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

[[ -f "$ENV_FILE" ]] || fail "Environment file not found: ${ENV_FILE}"
[[ ! -L "$ENV_FILE" ]] || fail "Environment file must not be a symbolic link"
[[ "$(id -u)" -eq 0 ]] || fail "Snipo init must run as root"

DATA_DIR_RAW="${APP_DATA_DIR:-$(read_env_value APP_DATA_DIR)}"
DATA_DIR_RAW="${DATA_DIR_RAW:-./data}"

if printf '%s' "$DATA_DIR_RAW" | LC_ALL=C grep -Eq '[$#\\"]|[[:cntrl:]]'; then
  fail "APP_DATA_DIR contains unsupported dotenv characters"
fi

RETAINED_ROOT="${APP_ROOT_DIR}/retained-data"

if printf '%s' "$DATA_DIR_RAW" | grep -q '^/'; then
  DATA_DIR_RAW="$(realpath -m -- "$DATA_DIR_RAW")"
  ROOT_DIR=""
  DATA_DIR_ABS="$(resolve_app_path APP_DATA_DIR "${DATA_DIR_RAW#/}")"
  [[ -d "$DATA_DIR_ABS" ]] || fail "An absolute APP_DATA_DIR must already exist as a directory"
else
  [[ ! -L "$RETAINED_ROOT" ]] || fail "The retained data root must not be a symbolic link"
  CONTAINER_NAME_VALUE="$(read_env_value CONTAINER_NAME)"
  [[ "$CONTAINER_NAME_VALUE" =~ ^[A-Za-z0-9._-]+$ ]] || \
    fail "CONTAINER_NAME contains unsupported characters"

  RETAINED_INSTANCE_ROOT="${RETAINED_ROOT}/${CONTAINER_NAME_VALUE}"
  [[ ! -L "$RETAINED_INSTANCE_ROOT" ]] || fail "The retained instance root must not be a symbolic link"
  ROOT_DIR="$RETAINED_INSTANCE_ROOT"
  DATA_DIR_ABS="$(resolve_app_path APP_DATA_DIR "$DATA_DIR_RAW")"
  if [[ -e "$DATA_DIR_ABS" && ! -d "$DATA_DIR_ABS" ]]; then
    fail "APP_DATA_DIR must be a directory"
  fi
  if [[ ! -e "$DATA_DIR_ABS" ]]; then
    install -d -m 0750 -- "$DATA_DIR_ABS"
    [[ "$(resolve_app_path APP_DATA_DIR "$DATA_DIR_RAW")" == "$DATA_DIR_ABS" ]] || \
      fail "APP_DATA_DIR changed during initialization"
    chown 1000:1000 -- "$DATA_DIR_ABS"
  fi

fi

if printf '%s' "$DATA_DIR_ABS" | LC_ALL=C grep -Eq '[$#\\"]|[[:cntrl:]]'; then
  fail "APP_DATA_DIR resolves to a path with unsupported dotenv characters"
fi
[[ "$(stat -c '%u:%g' "$DATA_DIR_ABS")" == "1000:1000" ]] || \
  fail "APP_DATA_DIR must be owned by UID/GID 1000:1000"
set_env_value APP_DATA_DIR "\"${DATA_DIR_ABS}\""

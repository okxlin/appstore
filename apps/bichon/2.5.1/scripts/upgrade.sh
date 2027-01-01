#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd -P)"
APP_DIR="$(cd "$SCRIPT_DIR/.." && pwd -P)"
ROOT_DIR="$APP_DIR"
ENV_FILE="${ENV_FILE:-$APP_DIR/.env}"
ADMIN_IMAGE="rustmailer/bichon:2.3.0"

read_env_value() {
  local key="$1"
  local value
  [[ -f "$ENV_FILE" ]] || return 0
  value="$(sed -n "s/^${key}=//p" "$ENV_FILE" | tail -n 1)"
  value="${value%$'\r'}"
  case "$value" in
    \"*\") value="${value#\"}"; value="${value%\"}" ;;
    \'*\') value="${value#\'}"; value="${value%\'}" ;;
  esac
  printf '%s\n' "$value"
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

"$SCRIPT_DIR/init.sh"

APP_DATA_DIR="${APP_DATA_DIR:-$(read_env_value APP_DATA_DIR)}"
APP_DATA_DIR="${APP_DATA_DIR:-./data}"
DATA_DIR="$APP_DATA_DIR"
APP_ROOT_DIR="$ROOT_DIR"
ABSOLUTE_DATA_DIR=0
if test "$DATA_DIR" != "${DATA_DIR#/}"; then
  ABSOLUTE_DATA_DIR=1
  DATA_DIR="${DATA_DIR#/}"
  ROOT_DIR=""
fi
RESOLVED_DATA_DIR="$(resolve_app_path APP_DATA_DIR "$DATA_DIR")"
ROOT_DIR="$APP_ROOT_DIR"
[[ -d "$RESOLVED_DATA_DIR" ]] || {
  printf 'APP_DATA_DIR does not exist: %s\n' "$RESOLVED_DATA_DIR" >&2
  exit 1
}
if [[ "$ABSOLUTE_DATA_DIR" == 1 ]]; then
  [[ "$(stat -c '%u:%g' -- "$RESOLVED_DATA_DIR")" == '1000:1000' ]] || {
    printf 'Absolute APP_DATA_DIR must be owned by UID/GID 1000:1000\n' >&2
    exit 1
  }
fi

docker_args=(docker run --rm --network none --user 1000:1000 --mount "type=bind,source=$RESOLVED_DATA_DIR,target=/data" --env BICHON_ROOT_DIR=/data)
if [[ -n "${BICHON_INDEX_DIR:-$(read_env_value BICHON_INDEX_DIR)}" ]]; then
  docker_args+=(--env "BICHON_INDEX_DIR=${BICHON_INDEX_DIR:-$(read_env_value BICHON_INDEX_DIR)}")
fi

storage_state() {
  "${docker_args[@]}" --entrypoint sh "$ADMIN_IMAGE" -c '
    set -eu
    root=/data
    storage="$root/bichon-storage"
    version=0
    if [ -f "$root/STORAGE_VERSION" ]; then
      version="$(cat "$root/STORAGE_VERSION")"
    fi
    case "$version" in
      ""|*[!0-9]*) echo INVALID; exit 0 ;;
    esac
    if [ -d "$storage/blobs" ]; then
      if [ "$version" -ge 2 ]; then echo CURRENT; else echo PARTIAL; fi
    elif [ -d "$storage" ]; then
      if [ "$version" -lt 2 ]; then echo LEGACY; else echo INVALID; fi
    elif [ "$version" -eq 0 ]; then
      echo CLEAN
    else
      echo INVALID
    fi
  '
}

state="$(storage_state)"
case "$state" in
  CLEAN|CURRENT)
    ;;
  LEGACY)
    if ! command -v script >/dev/null 2>&1; then
      printf 'The util-linux script command is required for the Bichon v1 storage migration\n' >&2
      exit 1
    fi

    printf -v admin_command '%q ' "${docker_args[@]}" --interactive --tty --entrypoint bichon-admin "$ADMIN_IMAGE"
    {
      sleep 0.2
      printf '\033[B\033[B\r'
      sleep 0.2
      printf '/data\r'
      sleep 0.2
      printf '\r'
      sleep 0.2
      printf '\r'
      sleep 0.2
      printf '\r'
    } | script -qefc "$admin_command" /dev/null

    state="$(storage_state)"
    if [[ "$state" != CURRENT ]]; then
      printf 'Bichon v1 storage migration did not reach storage version 2 (state: %s)\n' "$state" >&2
      exit 1
    fi
    ;;
  *)
    printf 'Unrecognized or incomplete Bichon storage layout (state: %s); refusing to start the upgraded app\n' "$state" >&2
    exit 1
    ;;
esac

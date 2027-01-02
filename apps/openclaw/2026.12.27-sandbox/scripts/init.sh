#!/bin/bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd -P)"
COMPOSE_FILE="$ROOT_DIR/docker-compose.yml"
if docker compose version >/dev/null 2>&1; then
  COMPOSE_CMD=(docker compose -f "$COMPOSE_FILE" --project-directory "$ROOT_DIR")
elif docker-compose version >/dev/null 2>&1; then
  COMPOSE_CMD=(docker-compose -f "$COMPOSE_FILE" --project-directory "$ROOT_DIR")
else
  echo "Docker Compose is not available" >&2
  exit 1
fi

read_env_value() {
  local key="$1" fallback="$2" line="" value=""
  if [ -f "$ROOT_DIR/.env" ]; then
    while IFS= read -r line || [ -n "$line" ]; do
      case "$line" in
        "$key"=*) value="${line#*=}"; break ;;
      esac
    done < "$ROOT_DIR/.env"
  fi
  value="${value%$'\r'}"
  case "$value" in
    \"*\") value="${value:1:-1}" ;;
    \'*\') value="${value:1:-1}" ;;
  esac
  printf '%s' "${value:-$fallback}"
}

resolve_path() {
  local key="$1" raw="$2" clean candidate resolved current part
  local -a parts=()
  if [[ "$raw" =~ [[:cntrl:]] ]]; then
    echo "unsafe ${key} path" >&2
    return 1
  fi
  if [[ "$raw" == /* ]]; then
    resolved="$(realpath -e -- "$raw")" || { echo "unsafe ${key} path" >&2; return 1; }
    case "$resolved" in
      /|/proc|/proc/*|/sys|/sys/*|/dev|/dev/*)
        echo "unsafe ${key} path" >&2
        return 1
        ;;
    esac
    [[ -d "$resolved" ]] || { echo "custom ${key} path must already exist" >&2; return 1; }
    printf '%s' "$resolved"
    return 0
  fi
  clean="${raw#./}"
  case "$clean" in
    ""|.|..|../*|*/../*|*/..)
      echo "unsafe ${key} path" >&2
      return 1
      ;;
  esac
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
  printf '%s' "$resolved"
}

prepare_data_dir() {
  local path="$1"
  case "$path" in
    "$ROOT_DIR"/*)
      mkdir -p -- "$path"
      chown 1000:1000 -- "$path"
      ;;
    *)
      [[ -d "$path" ]] || { echo "custom data path must already exist" >&2; return 1; }
      ;;
  esac
}

CONFIG_DIR="$(resolve_path OPENCLAW_CONFIG_DIR "$(read_env_value OPENCLAW_CONFIG_DIR ./data/conf)")"
WORKSPACE_DIR="$(resolve_path OPENCLAW_WORKSPACE_DIR "$(read_env_value OPENCLAW_WORKSPACE_DIR ./data/workspace)")"
BIND="$(read_env_value OPENCLAW_GATEWAY_BIND lan)"
CONFIG_FILE="$CONFIG_DIR/openclaw.json"

prepare_data_dir "$CONFIG_DIR"
prepare_data_dir "$WORKSPACE_DIR"
if [[ -L "$CONFIG_FILE" ]]; then
  echo "unsafe OPENCLAW_CONFIG_DIR/openclaw.json symlink" >&2
  exit 1
fi

if [ ! -s "$CONFIG_FILE" ]; then
  SERVICES="$("${COMPOSE_CMD[@]}" config --services)"
  SERVICE_NAME=""
  SERVICE_COUNT=0
  while IFS= read -r COMPOSE_SERVICE; do
    [ -n "$COMPOSE_SERVICE" ] || continue
    SERVICE_NAME="$COMPOSE_SERVICE"
    SERVICE_COUNT=$((SERVICE_COUNT + 1))
  done <<< "$SERVICES"
  if [ "$SERVICE_COUNT" -ne 1 ]; then
    echo "Expected exactly one Compose service, found ${SERVICE_COUNT}" >&2
    exit 1
  fi

  echo "==> Initialize missing OpenClaw configuration"
  "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
    node dist/index.js onboard --mode local --no-install-daemon --non-interactive --accept-risk --auth-choice skip --skip-health
  "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
    node dist/index.js config set gateway.mode local
  "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
    node dist/index.js config set gateway.bind "$BIND"

  if grep -q "DOCKER_SOCK_PATH" "$COMPOSE_FILE"; then
    "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
      node dist/index.js config set agents.defaults.sandbox.mode non-main
    "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
      node dist/index.js config set agents.defaults.sandbox.scope agent
    "${COMPOSE_CMD[@]}" run --rm "$SERVICE_NAME" \
      node dist/index.js config set agents.defaults.sandbox.workspaceAccess none
  fi
fi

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

[[ -f "$ENV_FILE" ]] || fail "Environment file not found: ${ENV_FILE}"
[[ ! -L "$ENV_FILE" ]] || fail "Environment file must not be a symbolic link"
[[ "$(id -u)" -eq 0 ]] || fail "HitKeep upgrade migration must run as root"
command -v docker >/dev/null 2>&1 || fail "Docker CLI is required to migrate the legacy HitKeep database volume"

DATA_DIR_RAW="${HITKEEP_DATA_DIR:-$(read_env_value HITKEEP_DATA_DIR)}"
DATA_DIR_RAW="$(strip_matching_quotes "${DATA_DIR_RAW:-./data}")"
[[ -n "$DATA_DIR_RAW" ]] || fail "HITKEEP_DATA_DIR must not be empty"

if [[ "$DATA_DIR_RAW" = /* ]]; then
  [[ ! -L "$DATA_DIR_RAW" ]] || fail "HITKEEP_DATA_DIR must not be a symbolic link"
  DATA_DIR_ABS="$(realpath -m -- "$DATA_DIR_RAW")"
  [[ "$DATA_DIR_ABS" != "/" ]] || fail "HITKEEP_DATA_DIR must not be the filesystem root"
else
  CONTAINER_NAME_VALUE="${CONTAINER_NAME:-$(read_env_value CONTAINER_NAME)}"
  [[ "$CONTAINER_NAME_VALUE" =~ ^[A-Za-z0-9._-]+$ ]] || \
    fail "CONTAINER_NAME contains unsupported characters"

  RETAINED_ROOT="${APP_ROOT_DIR}/retained-data"
  [[ ! -L "$RETAINED_ROOT" ]] || fail "The retained data root must not be a symbolic link"
  RETAINED_INSTANCE_ROOT="${RETAINED_ROOT}/${CONTAINER_NAME_VALUE}"
  [[ ! -L "$RETAINED_INSTANCE_ROOT" ]] || fail "The retained instance root must not be a symbolic link"
  DATA_DIR_PATH="${RETAINED_INSTANCE_ROOT}/${DATA_DIR_RAW#./}"
  [[ ! -L "$DATA_DIR_PATH" ]] || fail "HITKEEP_DATA_DIR must not be a symbolic link"
  RETAINED_INSTANCE_ABS="$(realpath -m -- "$RETAINED_INSTANCE_ROOT")"
  DATA_DIR_ABS="$(realpath -m -- "$DATA_DIR_PATH")"
  case "$DATA_DIR_ABS" in
    "${RETAINED_INSTANCE_ABS}"/*) ;;
    *) fail "Relative HITKEEP_DATA_DIR must remain inside the isolated retained-data directory" ;;
  esac
fi

if [[ -e "$DATA_DIR_ABS" && ! -d "$DATA_DIR_ABS" ]]; then
  fail "HITKEEP_DATA_DIR must be a directory"
fi
if [[ ! -e "$DATA_DIR_ABS" ]]; then
  install -d -m 0750 -- "$DATA_DIR_ABS"
  chown 65532:65532 -- "$DATA_DIR_ABS"
fi
[[ "$(stat -c '%u:%g' "$DATA_DIR_ABS")" == "65532:65532" ]] || \
  fail "HITKEEP_DATA_DIR must be owned by UID/GID 65532:65532"

DB_DIR="${DATA_DIR_ABS}/database"
[[ ! -L "$DB_DIR" ]] || fail "HitKeep database directory must not be a symbolic link"
[[ ! -L "${DB_DIR}/hitkeep.db" ]] || fail "HitKeep database file must not be a symbolic link"
if [[ -e "$DB_DIR" && ! -d "$DB_DIR" ]]; then
  fail "HitKeep database path must be a directory"
fi
if [[ -f "${DB_DIR}/hitkeep.db" ]]; then
  printf 'HitKeep database is already present at %s; keeping it.\n' "$DB_DIR"
  exit 0
fi

if [[ -d "$DB_DIR" ]] && [[ -n "$(find "$DB_DIR" -mindepth 1 -maxdepth 1 -print -quit)" ]]; then
  fail "HitKeep database directory is non-empty but has no hitkeep.db; refusing to overwrite it"
fi

inspect_volume_mountpoint() {
  local volume_name="$1"
  local mountpoint

  [[ "$volume_name" =~ ^[A-Za-z0-9][A-Za-z0-9_.-]*$ ]] || \
    fail "Invalid HITKEEP_LEGACY_VOLUME name"
  mountpoint="$(docker volume inspect --format '{{.Mountpoint}}' "$volume_name")" || \
    fail "Unable to inspect the selected legacy Docker volume"
  [[ -n "$mountpoint" && "$mountpoint" = /* ]] || \
    fail "Legacy Docker volume mountpoint is unavailable on this host; database migration was not performed"
  mountpoint="$(realpath -e -- "$mountpoint")" || \
    fail "Unable to resolve the legacy Docker volume mountpoint"
  case "$mountpoint" in
    "${DOCKER_ROOT_ABS}"/volumes/*/_data) ;;
    *) fail "Legacy Docker volume mountpoint is outside Docker's volume storage root" ;;
  esac
  printf '%s\n' "$mountpoint"
}

resolve_volume_mountpoint() {
  local mountpoint

  mountpoint="$(inspect_volume_mountpoint "$1")" || exit 1
  [[ -f "${mountpoint}/hitkeep.db" && ! -L "${mountpoint}/hitkeep.db" ]] || \
    fail "Selected legacy Docker volume does not contain a regular hitkeep.db file"
  printf '%s\n' "$mountpoint"
}

DOCKER_ROOT="$(docker info --format '{{.DockerRootDir}}')" || \
  fail "Unable to read Docker's data root for the HitKeep database migration"
[[ -n "$DOCKER_ROOT" && "$DOCKER_ROOT" = /* ]] || \
  fail "Docker returned an invalid data root"
DOCKER_ROOT_ABS="$(realpath -e -- "$DOCKER_ROOT")" || \
  fail "Docker's data root is not accessible to the HitKeep upgrade hook"

LEGACY_VOLUME="${HITKEEP_LEGACY_VOLUME:-$(read_env_value HITKEEP_LEGACY_VOLUME)}"
LEGACY_MOUNTPOINT=""
if [[ -n "$LEGACY_VOLUME" ]]; then
  LEGACY_MOUNTPOINT="$(resolve_volume_mountpoint "$LEGACY_VOLUME")"
else
  VOLUME_LIST="$(docker volume ls --quiet --filter dangling=true --filter label=com.docker.volume.anonymous)" || \
    fail "Unable to list anonymous Docker volumes for the HitKeep database migration"
  mapfile -t ANONYMOUS_VOLUMES <<< "$VOLUME_LIST"
  LEGACY_CANDIDATE_NAMES=()
  LEGACY_CANDIDATE_MOUNTPOINTS=()
  for volume_name in "${ANONYMOUS_VOLUMES[@]}"; do
    [[ -n "$volume_name" ]] || continue
    mountpoint="$(inspect_volume_mountpoint "$volume_name")" || exit 1
    if [[ -f "${mountpoint}/hitkeep.db" && ! -L "${mountpoint}/hitkeep.db" ]]; then
      LEGACY_CANDIDATE_NAMES+=("$volume_name")
      LEGACY_CANDIDATE_MOUNTPOINTS+=("$mountpoint")
    fi
  done

  if (( ${#LEGACY_CANDIDATE_NAMES[@]} > 1 )); then
    printf 'Multiple anonymous volumes contain a HitKeep database:\n' >&2
    printf '  %s\n' "${LEGACY_CANDIDATE_NAMES[@]}" >&2
    fail "Set HITKEEP_LEGACY_VOLUME to the correct volume in the upgrade form and retry"
  elif (( ${#LEGACY_CANDIDATE_NAMES[@]} == 1 )); then
    LEGACY_VOLUME="${LEGACY_CANDIDATE_NAMES[0]}"
    LEGACY_MOUNTPOINT="${LEGACY_CANDIDATE_MOUNTPOINTS[0]}"
  fi
fi

if [[ -z "$LEGACY_MOUNTPOINT" ]]; then
  install -d -m 0750 -- "$DB_DIR"
  chown 65532:65532 -- "$DB_DIR"
  printf 'No legacy HitKeep database volume was found; created an empty database directory at %s.\n' "$DB_DIR"
  exit 0
fi

if [[ -d "$DB_DIR" ]]; then
  rmdir -- "$DB_DIR" || fail "HitKeep database directory is not empty; refusing to replace it"
fi

SOURCE_SIZE="$(du -sb -- "$LEGACY_MOUNTPOINT" | awk '{print $1}')" || \
  fail "Unable to measure the legacy HitKeep database volume"
AVAILABLE_SIZE="$(df --output=avail -B1 "$DATA_DIR_ABS" | tail -n 1 | tr -d ' ')" || \
  fail "Unable to check free space for the HitKeep database migration"
[[ "$SOURCE_SIZE" =~ ^[0-9]+$ && "$AVAILABLE_SIZE" =~ ^[0-9]+$ ]] || \
  fail "Unable to verify free space for the HitKeep database migration"
(( AVAILABLE_SIZE >= SOURCE_SIZE )) || \
  fail "Insufficient free space to copy the legacy HitKeep database; old volume remains intact"

STAGE_DIR="$(mktemp -d "${DATA_DIR_ABS}/.hitkeep-db-migration.XXXXXX")" || \
  fail "Unable to create a temporary HitKeep database migration directory"
cleanup_stage() {
  if [[ -n "${STAGE_DIR:-}" && -d "$STAGE_DIR" && ! -L "$STAGE_DIR" ]]; then
    rm -rf -- "$STAGE_DIR"
  fi
}
trap cleanup_stage EXIT

cp -a -- "${LEGACY_MOUNTPOINT}/." "${STAGE_DIR}/" || \
  fail "Unable to copy the legacy HitKeep database; the original Docker volume remains intact"
[[ -f "${STAGE_DIR}/hitkeep.db" && ! -L "${STAGE_DIR}/hitkeep.db" ]] || \
  fail "Copied HitKeep database is missing; the original Docker volume remains intact"
SOURCE_SHA256="$(sha256sum -- "${LEGACY_MOUNTPOINT}/hitkeep.db" | awk '{print $1}')"
COPIED_SHA256="$(sha256sum -- "${STAGE_DIR}/hitkeep.db" | awk '{print $1}')"
[[ "$SOURCE_SHA256" == "$COPIED_SHA256" ]] || \
  fail "Copied HitKeep database checksum mismatch; the original Docker volume remains intact"

chown 65532:65532 -- "$STAGE_DIR"
mv -- "$STAGE_DIR" "$DB_DIR"
STAGE_DIR=""
printf 'Migrated HitKeep database from Docker volume %s to %s; the old volume was retained.\n' \
  "$LEGACY_VOLUME" "$DB_DIR"

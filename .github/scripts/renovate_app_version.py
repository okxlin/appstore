#!/usr/bin/env python3
from __future__ import annotations

import argparse
import fnmatch
import json
import re
import subprocess
import sys
from pathlib import Path, PurePosixPath
from typing import Any, NamedTuple

import yaml


class VersionSelection(NamedTuple):
    service: str
    version: str
    changed_services: list[str]
    reason: str


def services(compose: dict[str, Any]) -> dict[str, dict[str, Any]]:
    raw_services = compose.get("services")
    if not isinstance(raw_services, dict):
        raise ValueError("compose services must be a mapping")
    return {
        str(name): value
        for name, value in raw_services.items()
        if isinstance(value, dict)
    }


def image_tag(image: object) -> str:
    value = str(image or "").strip()
    if not value:
        return ""
    value = value.split("@", 1)[0].strip()
    slash = value.rfind("/")
    colon = value.rfind(":")
    if colon <= slash:
        return ""
    tag = value[colon + 1 :].strip()
    return tag[1:] if tag.startswith("v") else tag


def is_numeric_version_directory(version: str) -> bool:
    return re.fullmatch(r"\d+(?:\.\d+)*", version) is not None


def version_directory_suffix(version: str) -> str | None:
    match = re.fullmatch(
        r"\d+(?:\.\d+)*(?:-(?P<suffix>[A-Za-z0-9][A-Za-z0-9.-]*))?",
        version,
    )
    if match is None:
        return None
    suffix = match.group("suffix") or ""
    if re.search(r"(^|[.-])(?:alpha|beta|rc)(?:[.-]|\d|$)", suffix, re.IGNORECASE):
        return None
    return suffix


def renovate_excludes_version_directory(app: str, version: str, config: dict[str, Any]) -> bool:
    compose_path = f"apps/{app}/{version}/docker-compose.yml"
    for pattern in config.get("ignorePaths", []):
        if isinstance(pattern, str) and fnmatch.fnmatchcase(compose_path, pattern):
            return True

    for rule in config.get("packageRules", []):
        if not isinstance(rule, dict) or rule.get("enabled") is not False:
            continue
        file_patterns = rule.get("matchFileNames")
        if not isinstance(file_patterns, list):
            continue
        # Package-scoped disables (for example, sidecar-only exclusions) do
        # not make the entire version directory a retained historical track.
        if any(key.startswith("match") and key != "matchFileNames" for key in rule):
            continue
        if any(
            isinstance(pattern, str) and fnmatch.fnmatchcase(compose_path, pattern)
            for pattern in file_patterns
        ):
            return True
    return False


def renovate_allowed_version_tracks(app: str, version: str, config: dict[str, Any]) -> frozenset[str]:
    compose_path = f"apps/{app}/{version}/docker-compose.yml"
    tracks = {
        json.dumps(
            {
                "allowedVersions": rule["allowedVersions"],
                "matches": {
                    key: value for key, value in rule.items() if key.startswith("match")
                },
            },
            sort_keys=True,
        )
        for rule in config.get("packageRules", [])
        if isinstance(rule, dict)
        and isinstance(rule.get("allowedVersions"), str)
        and isinstance(rule.get("matchFileNames"), list)
        and any(
            isinstance(pattern, str) and fnmatch.fnmatchcase(compose_path, pattern)
            for pattern in rule["matchFileNames"]
        )
    }
    return frozenset(tracks)


def equivalent_package_trees(
    app: str,
    old_version: str,
    new_version: str,
    repo_root: Path,
) -> bool:
    if any(
        not segment or segment in {".", ".."} or "/" in segment or "\\" in segment
        for segment in (app, old_version, new_version)
    ):
        return False

    root = repo_root.resolve()
    app_root = (root / "apps" / app).resolve()
    if app_root != root / "apps" / app or not app_root.is_dir():
        return False

    def snapshot(version: str) -> dict[str, bytes] | None:
        directory = app_root / version
        if directory.is_symlink() or not directory.is_dir():
            return None
        files: dict[str, bytes] = {}
        for path in directory.rglob("*"):
            if path.is_symlink():
                return None
            if path.is_file():
                relative = path.relative_to(directory).as_posix()
                if relative == "docker-compose.yml":
                    continue
                files[relative] = path.read_bytes()
        return files

    old_tree = snapshot(old_version)
    new_tree = snapshot(new_version)

    def compose_without_service_images(version: str) -> dict[str, Any] | None:
        path = app_root / version / "docker-compose.yml"
        if path.is_symlink() or not path.is_file():
            return None
        try:
            document = yaml.safe_load(path.read_text(encoding="utf-8"))
        except (OSError, UnicodeError, yaml.YAMLError):
            return None
        if not isinstance(document, dict):
            return None
        compose_services = document.get("services")
        if not isinstance(compose_services, dict) or not compose_services:
            return None
        for service in compose_services.values():
            if not isinstance(service, dict):
                return None
            service.pop("image", None)
        return document

    old_compose = compose_without_service_images(old_version)
    new_compose = compose_without_service_images(new_version)
    return (
        old_tree is not None
        and new_tree is not None
        and old_tree == new_tree
        and old_compose is not None
        and new_compose is not None
        and old_compose == new_compose
    )


def should_prune_source_version_directory(
    app: str,
    old_version: str,
    new_version: str,
    config: dict[str, Any],
    repo_root: Path | None = None,
) -> bool:
    old_suffix = version_directory_suffix(old_version)
    new_suffix = version_directory_suffix(new_version)
    if old_suffix is None or new_suffix is None:
        return False
    if (
        renovate_excludes_version_directory(app, old_version, config)
        or renovate_excludes_version_directory(app, new_version, config)
    ):
        return False

    old_tracks = renovate_allowed_version_tracks(app, old_version, config)
    new_tracks = renovate_allowed_version_tracks(app, new_version, config)
    if old_tracks != new_tracks and (old_tracks or new_tracks):
        return False

    if repo_root is not None:
        existing_target = Path(repo_root) / "apps" / app / new_version
        if existing_target.exists() or existing_target.is_symlink():
            return equivalent_package_trees(app, old_version, new_version, repo_root)

    if old_suffix == new_suffix:
        return True
    return repo_root is not None and equivalent_package_trees(
        app, old_version, new_version, repo_root
    )


def select_target_version(
    app: str,
    base_compose: dict[str, Any],
    head_compose: dict[str, Any],
    primary_policy: dict[str, list[str]],
) -> VersionSelection:
    base_services = services(base_compose)
    head_services = services(head_compose)
    service_names = sorted(set(base_services) | set(head_services))
    changed = [
        name
        for name in service_names
        if base_services.get(name, {}).get("image") != head_services.get(name, {}).get("image")
    ]
    if not changed:
        return VersionSelection("", "", [], "no service image changed")

    service_count = max(len(base_services), len(head_services))
    if service_count == 1:
        candidates = changed
    else:
        primary_services = primary_policy.get(app) or []
        if not primary_services:
            return VersionSelection("", "", changed, "multi-service compose has no primary service mapping")
        candidates = [name for name in primary_services if name in changed]
        if not candidates:
            return VersionSelection("", "", changed, "multi-service compose changed only auxiliary services")

    versions: dict[str, str] = {}
    for service in candidates:
        tag = image_tag(head_services.get(service, {}).get("image"))
        if not tag:
            raise ValueError(f"changed primary service has no usable image tag: {service}")
        versions[service] = tag

    unique_versions = sorted(set(versions.values()))
    if len(unique_versions) != 1:
        detail = ", ".join(f"{service}={version}" for service, version in versions.items())
        raise ValueError(f"changed primary services have different target tags: {detail}")

    return VersionSelection(candidates[0], unique_versions[0], changed, "primary service image changed")


def load_yaml_text(text: str, label: str) -> dict[str, Any]:
    payload = yaml.safe_load(text) or {}
    if not isinstance(payload, dict):
        raise ValueError(f"{label} must decode to a mapping")
    return payload


def git_show(ref: str, path: str) -> str:
    result = subprocess.run(
        ["git", "show", f"{ref}:{path}"],
        check=False,
        text=True,
        capture_output=True,
    )
    if result.returncode != 0:
        raise RuntimeError(result.stderr.strip() or result.stdout.strip() or f"unable to read {path} at {ref}")
    return result.stdout


def git_rename_source(ref: str, path: str) -> str | None:
    result = subprocess.run(
        [
            "git",
            "diff",
            "--find-renames",
            "--name-status",
            "-z",
            "--diff-filter=R",
            ref,
            "HEAD",
        ],
        check=False,
        text=True,
        capture_output=True,
    )
    if result.returncode != 0:
        detail = result.stderr.strip() or result.stdout.strip()
        raise RuntimeError(detail or f"unable to compare {ref} with HEAD")

    fields = result.stdout.split("\0")
    if fields and fields[-1] == "":
        fields.pop()
    if len(fields) % 3 != 0:
        raise RuntimeError("unable to parse renamed paths from git diff")

    matches = [
        source
        for status, source, target in zip(fields[0::3], fields[1::3], fields[2::3])
        if status.startswith("R") and target == path
    ]
    if len(matches) > 1:
        raise RuntimeError(f"multiple rename sources found for {path}")
    return matches[0] if matches else None


def validate_historical_compose_path(app: str, raw_path: str) -> str:
    path = PurePosixPath(raw_path)
    expected_app_dir = PurePosixPath("apps") / app
    if path.name != "docker-compose.yml" or path.parent.parent != expected_app_dir:
        raise ValueError(f"historical compose path must be inside {expected_app_dir}/<version>")
    return path.as_posix()


def load_base_compose_text(base_ref: str, compose_path: str, app: str) -> str:
    try:
        return git_show(base_ref, compose_path)
    except RuntimeError:
        rename_source = git_rename_source(base_ref, compose_path)
        if rename_source is None:
            raise
        historical_path = validate_historical_compose_path(app, rename_source)
        return git_show(base_ref, historical_path)


def validate_compose_path(app: str, old_version: str, raw_path: str) -> str:
    path = PurePosixPath(raw_path)
    expected_parent = PurePosixPath("apps") / app / old_version
    if path.name != "docker-compose.yml" or path.parent != expected_parent:
        raise ValueError(f"compose path must be {expected_parent}/docker-compose.yml")
    return path.as_posix()


def main() -> int:
    parser = argparse.ArgumentParser(description="Select the app version from the changed primary service image.")
    parser.add_argument("--app", required=True)
    parser.add_argument("--old-version", required=True)
    parser.add_argument("--compose")
    parser.add_argument("--base-ref")
    parser.add_argument("--policy-file")
    parser.add_argument("--target-version")
    parser.add_argument("--renovate-config")
    parser.add_argument("--check-prune-source", action="store_true")
    args = parser.parse_args()

    if args.check_prune_source:
        if not args.target_version or not args.renovate_config:
            parser.error("--check-prune-source requires --target-version and --renovate-config")
        config_payload = json.loads(Path(args.renovate_config).read_text(encoding="utf-8"))
        if not isinstance(config_payload, dict):
            raise ValueError("Renovate config must decode to an object")
        print(
            "true"
            if should_prune_source_version_directory(
                args.app,
                args.old_version,
                args.target_version,
                config_payload,
                repo_root=Path.cwd(),
            )
            else "false"
        )
        return 0

    if not args.compose or not args.base_ref or not args.policy_file:
        parser.error("version selection requires --compose, --base-ref, and --policy-file")

    compose_path = validate_compose_path(args.app, args.old_version, args.compose)
    head_compose = load_yaml_text(Path(compose_path).read_text(encoding="utf-8"), "head compose")
    base_compose = load_yaml_text(
        load_base_compose_text(args.base_ref, compose_path, args.app),
        "base compose",
    )
    policy_payload = json.loads(Path(args.policy_file).read_text(encoding="utf-8"))
    if not isinstance(policy_payload, dict):
        raise ValueError("primary service policy must decode to an object")
    primary_policy = {
        str(app): [str(service) for service in configured]
        for app, configured in policy_payload.items()
        if isinstance(configured, list)
    }

    selection = select_target_version(args.app, base_compose, head_compose, primary_policy)
    if not selection.version:
        print(f"skip: {selection.reason}; changed={','.join(selection.changed_services)}", file=sys.stderr)
        return 0
    print(selection.version)
    return 0


if __name__ == "__main__":
    raise SystemExit(main())

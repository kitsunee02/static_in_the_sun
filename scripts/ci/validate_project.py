#!/usr/bin/env python3
"""Small standard-library checks for manifests and project structure."""

import json
from pathlib import Path
import sys

ROOT = Path(__file__).resolve().parents[2]
REQUIRED = [
    "project.godot",
    "export_presets.cfg",
    "content/series.json",
    "content/episodes/catalog.json",
    ".github/workflows/validate.yml",
]

def read_json(relative: str):
    path = ROOT / relative
    with path.open("r", encoding="utf-8") as handle:
        return json.load(handle)

def main() -> int:
    errors = []

    for relative in REQUIRED:
        if not (ROOT / relative).is_file():
            errors.append(f"Missing required file: {relative}")

    try:
        series = read_json("content/series.json")
        catalog = read_json("content/episodes/catalog.json")
        if series.get("series_id") != "static_in_the_sun":
            errors.append("Unexpected series_id in content/series.json")

        seen = set()
        for entry in catalog.get("episodes", []):
            episode_id = entry.get("id", "")
            if not episode_id or episode_id in seen:
                errors.append(f"Missing or duplicate episode ID: {episode_id!r}")
                continue
            seen.add(episode_id)
            manifest_path = entry.get("manifest", "")
            prefix = "res://"
            if not manifest_path.startswith(prefix):
                errors.append(f"Manifest path must start with res://: {manifest_path}")
                continue
            relative = manifest_path[len(prefix):]
            manifest_file = ROOT / relative
            if not manifest_file.is_file():
                errors.append(f"Episode manifest not found: {manifest_path}")
                continue
            with manifest_file.open("r", encoding="utf-8") as handle:
                manifest = json.load(handle)
            if manifest.get("id") != episode_id:
                errors.append(f"Manifest ID does not match catalogue: {episode_id}")

    except (OSError, json.JSONDecodeError, AttributeError) as exc:
        errors.append(f"Could not validate metadata: {exc}")

    if errors:
        print("Project validation failed:")
        for error in errors:
            print(f" - {error}")
        return 1

    print("Project metadata and required-file checks passed.")
    return 0

if __name__ == "__main__":
    sys.exit(main())

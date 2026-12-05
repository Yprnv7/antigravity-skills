#!/usr/bin/env bash
set -euo pipefail

SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TARGET_DIR="${ANTIGRAVITY_CONFIG_DIR:-$HOME/.gemini/config}"

mkdir -p "$TARGET_DIR/skills" "$TARGET_DIR/rules"

echo "[1/3] Copying skills and rules to $TARGET_DIR..."
cp -R "$SCRIPT_DIR/skills/." "$TARGET_DIR/skills/"
cp -R "$SCRIPT_DIR/rules/." "$TARGET_DIR/rules/"

echo "[2/3] Merging plugin and sidecar registry into config.json..."
python3 - <<'PY' "$SCRIPT_DIR/plugins-and-sidecars-config.json" "$TARGET_DIR/config.json"
import json, pathlib, sys
src_path, dst_path = pathlib.Path(sys.argv[1]), pathlib.Path(sys.argv[2])
src = json.loads(src_path.read_text(encoding="utf-8"))
dst = json.loads(dst_path.read_text(encoding="utf-8")) if dst_path.exists() else {}
for section in ("plugins", "sidecars"):
    if section in src:
        dst.setdefault(section, {})
        dst[section].update(src[section])
dst_path.write_text(json.dumps(dst, indent=2) + "\n", encoding="utf-8")
PY

echo "[3/3] Done. Restart Antigravity to load updated skills and rules."

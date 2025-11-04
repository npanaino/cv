#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$REPO_ROOT"

TARGET_DIR=${1:-rendercv_output}

if [ -d "$TARGET_DIR" ]; then
  echo "[clean] Removing $TARGET_DIR"
  rm -rf "$TARGET_DIR"
else
  echo "[clean] Nothing to remove (missing $TARGET_DIR)"
fi

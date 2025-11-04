#!/usr/bin/env bash
set -euo pipefail

REPO_ROOT=$(cd "$(dirname "$0")/.." && pwd)
cd "$REPO_ROOT"

RENDERCV=".venv/bin/rendercv"
if [ ! -x "$RENDERCV" ]; then
  echo "[render] rendercv CLI not found at $RENDERCV. Run scripts/setup_env.sh first." >&2
  exit 1
fi

OUTPUT_DIR_ES=${1:-rendercv_output/es}
OUTPUT_DIR_EN=${2:-rendercv_output/en}

mkdir -p "$OUTPUT_DIR_ES" "$OUTPUT_DIR_EN"

echo "[render] Rendering Spanish CV into $OUTPUT_DIR_ES"
"$RENDERCV" render Nicolas_Panaino_CV.yaml -o "$OUTPUT_DIR_ES"

echo "[render] Rendering English CV into $OUTPUT_DIR_EN"
"$RENDERCV" render Nicolas_Panaino_CV_en.yaml -o "$OUTPUT_DIR_EN"

echo "[render] All CVs rendered successfully"

#!/usr/bin/env bash
set -euo pipefail

echo "[setup] Working directory: $(pwd)"
if [ ! -d .venv ]; then
  echo "[setup] Creating virtual environment in .venv"
  python3 -m venv .venv
fi

PY_BIN=".venv/bin/python"
PIP_BIN=".venv/bin/pip"

if [ ! -x "$PY_BIN" ]; then
  echo "[setup] Virtual environment creation failed (missing $PY_BIN)" >&2
  exit 1
fi

echo "[setup] Upgrading pip"
"$PY_BIN" -m pip install --upgrade pip

echo "[setup] Installing RenderCV (full extras)"
"$PIP_BIN" install "rendercv[full]"

echo "[setup] Done"

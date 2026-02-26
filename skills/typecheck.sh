#!/usr/bin/env bash
set -euo pipefail

echo "[typecheck] starting"

if [[ -n "${SKILL_TYPECHECK_CMD:-}" ]]; then
  echo "[typecheck] running override command from SKILL_TYPECHECK_CMD"
  bash -lc "${SKILL_TYPECHECK_CMD}"
  echo "[typecheck] completed"
  exit 0
fi

if [[ -f "pyproject.toml" || -f "requirements-dev.txt" || -f "requirements.txt" ]]; then
  echo "[typecheck] skipped: Python typecheck not configured yet"
  echo "[typecheck] TODO: add mypy (or pyright) and wire command"
  exit 0
fi

if [[ -f "package.json" ]] && command -v npm >/dev/null 2>&1 && npm run -s | grep -q "^  typecheck$"; then
  echo "[typecheck] running: npm run -s typecheck"
  npm run -s typecheck
  echo "[typecheck] completed"
  exit 0
fi

echo "[typecheck] skipped: no typecheck configured yet"
echo "[typecheck] TODO: set SKILL_TYPECHECK_CMD or add a package script"
exit 0

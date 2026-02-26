#!/usr/bin/env bash
set -euo pipefail

echo "[doc_check] starting"

if [[ ! -f "docs/index.md" ]]; then
  echo "[doc_check] error: docs/index.md is required" >&2
  exit 1
fi

echo "[doc_check] policy: fix-me markers are not allowed in tracked docs/scripts"
needle="FIX""ME"
if grep -R -n --include="*.md" --include="*.sh" --exclude="doc_check.sh" "${needle}" docs skills AGENTS.md ARCHITECTURE.md >/tmp/doc_check_fixme.txt; then
  echo "[doc_check] error: found forbidden fix-me entries:" >&2
  cat /tmp/doc_check_fixme.txt >&2
  exit 1
fi

todo_count="$(grep -R -n --include="*.md" --include="*.sh" "TODO" docs skills AGENTS.md ARCHITECTURE.md | wc -l | tr -d ' ')"
echo "[doc_check] TODO count: ${todo_count} (allowed during bootstrap)"

echo "[doc_check] link check: lightweight placeholder"
echo "[doc_check] TODO: add strict broken-link checker once link format policy is finalized"

echo "[doc_check] completed"

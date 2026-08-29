#!/usr/bin/env bash
set -euo pipefail

if command -v lid-awake >/dev/null 2>&1; then
  lid-awake uninstall || true
elif [[ -x "${HOME}/.local/bin/lid-awake" ]]; then
  "${HOME}/.local/bin/lid-awake" uninstall || true
fi

rm -f "${HOME}/.local/bin/lid-awake"
echo "Removed ~/.local/bin/lid-awake"

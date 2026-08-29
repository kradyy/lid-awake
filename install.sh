#!/usr/bin/env bash
# Install lid-awake to ~/.local/bin and allow passwordless lid-close sleep toggles.
set -euo pipefail

if [[ "$(uname -s)" != "Darwin" ]]; then
  echo "lid-awake only works on macOS." >&2
  exit 1
fi

BIN_DIR="${HOME}/.local/bin"
mkdir -p "$BIN_DIR"

REPO_RAW="https://raw.githubusercontent.com/kradyy/lid-awake/main/bin/lid-awake"
SCRIPT_PATH=""

if [[ -n "${BASH_SOURCE[0]:-}" && -f "${BASH_SOURCE[0]}" ]]; then
  ROOT="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
  if [[ -f "${ROOT}/bin/lid-awake" ]]; then
    SCRIPT_PATH="${ROOT}/bin/lid-awake"
  fi
fi

if [[ -n "$SCRIPT_PATH" ]]; then
  cp "$SCRIPT_PATH" "${BIN_DIR}/lid-awake"
else
  curl -fsSL "$REPO_RAW" -o "${BIN_DIR}/lid-awake"
fi

chmod +x "${BIN_DIR}/lid-awake"

if ! command -v lid-awake >/dev/null 2>&1; then
  if ! grep -q 'export PATH=.*\.local/bin' "${HOME}/.zshrc" 2>/dev/null; then
    echo 'export PATH="$HOME/.local/bin:$PATH"' >> "${HOME}/.zshrc"
    echo "Added ~/.local/bin to PATH in ~/.zshrc"
  fi
  export PATH="${BIN_DIR}:$PATH"
fi

"${BIN_DIR}/lid-awake" install

echo
echo "Ready. Examples:"
echo "  lid-awake 2h"
echo "  lid-awake on"
echo "  lid-awake off"

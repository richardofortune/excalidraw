#!/usr/bin/env bash
# Start the Excalidraw dev server (http://localhost:3001)
set -euo pipefail
cd "$(dirname "$0")"

# pnpm is installed via nvm; load it if it's not already on PATH
if ! command -v pnpm >/dev/null; then
  source "${NVM_DIR:-$HOME/.nvm}/nvm.sh"
fi

[ -d node_modules ] || pnpm install
exec pnpm start "$@"

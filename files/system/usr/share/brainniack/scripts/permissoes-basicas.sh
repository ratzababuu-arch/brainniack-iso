#!/usr/bin/env bash
# Permissoes 700/600 nos lugares certos (idempotente, sem sudo).
set -euo pipefail
chmod 700 "$HOME" 2>/dev/null || true
for d in "$HOME/.ssh" "$HOME/.config/brainniack-janela" "$HOME/Brainniack-Agente"; do
  [ -d "$d" ] && chmod 700 "$d"
done
find "$HOME/.ssh" -maxdepth 1 -type f ! -name '*.pub' -exec chmod 600 {} + 2>/dev/null || true
find "$HOME" -maxdepth 3 -name '*.kdbx' -exec chmod 600 {} + 2>/dev/null || true
echo "Permissoes basicas aplicadas (home/.ssh 700, chaves/cofre 600)."

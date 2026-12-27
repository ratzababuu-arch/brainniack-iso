#!/usr/bin/env bash
# Abre a Brainniack Janela se estiver em ~/Aplicativos ou no PATH.
set -euo pipefail
for c in "$HOME/Aplicativos/brainniack-janela" "$HOME/Aplicativos/Brainniack-Janela.AppImage" "$(command -v brainniack-janela || true)"; do
  [ -n "$c" ] && [ -x "$c" ] && exec "$c"
done
notify-send "Brainniack Janela" "Não encontrada em ~/Aplicativos. Veja blujust primeiro-uso." 2>/dev/null || echo "Brainniack Janela não encontrada em ~/Aplicativos."

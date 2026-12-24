#!/usr/bin/env bash
# Manifesto declarativo do setup: imprime o que a imagem declara
# (Flatpaks preinstall e receitas) para conferência. Somente leitura.
set -euo pipefail
echo "== Flatpaks declarados (preinstall.d) =="
for f in /etc/flatpak/preinstall.d/*.preinstall; do
  [ -e "$f" ] || { echo "nenhum arquivo preinstall.d"; break; }
  echo "-- $f"; cat "$f"
done
echo
echo "== Receitas blujust Brainniack =="
ls /usr/share/bluebuild/justfiles/*brainniack* 2>/dev/null || echo "nenhuma encontrada"

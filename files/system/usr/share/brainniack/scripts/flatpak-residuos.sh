#!/usr/bin/env bash
# Lista resíduos de Flatpak (dados de apps desinstalados). SOMENTE LEITURA:
# não apaga nada. Para limpar, use o Warehouse ou apague manualmente
# depois de conferir a lista. Receita inspirada no LinuxToys, reimplementada.
set -euo pipefail
base="${XDG_DATA_HOME:-$HOME/.local/share}/flatpak/app"
if [ ! -d "$base" ]; then echo "Sem diretório de dados Flatpak: $base"; exit 0; fi
installed=""
if command -v flatpak >/dev/null 2>&1; then
  installed="$(flatpak list --app --columns=application 2>/dev/null || true)"
fi
found=0
for dir in "$base"/*/; do
  [ -d "$dir" ] || continue
  app="$(basename "$dir")"
  if ! printf '%s\n' "$installed" | grep -qx "$app"; then
    size="$(du -sh "$dir" 2>/dev/null | cut -f1)"
    echo "resíduo: $app  ($size)  $dir"
    found=1
  fi
done
[ "$found" -eq 0 ] && echo "Nenhum resíduo de Flatpak encontrado."
echo
echo "Nada foi apagado. Confira antes de remover qualquer pasta."

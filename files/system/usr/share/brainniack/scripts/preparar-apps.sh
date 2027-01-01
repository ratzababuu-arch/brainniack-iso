#!/usr/bin/env bash
# Apps prontos v4: PDFcraft pinado + Showtime padrao.
# Showtime 46.3.2 (build Brainniack) baixa do Drive pelo endereco direto
# (drive.usercontent; o uc?export devolve pagina HTML) com SHA-256
# conferido antes de instalar, igual ao PDFcraft.
set -euo pipefail
/usr/share/brainniack/scripts/instalar-pdfcraft.sh
mkdir -p "$HOME/Aplicativos"
showtime="$HOME/Aplicativos/gnome-showtime-46.3.2-x86_64.AppImage"
sha="96024f1b2c0b1338b960d7a32e7c88e9cb4c001311c08b5ea51be866b2ea5f99"
if [ -f "$showtime" ] && echo "$sha  $showtime" | sha256sum -c - >/dev/null 2>&1; then
  echo "Showtime ja instalado e checksum OK."
else
  echo "Baixando Showtime 46.3.2 (~58 MB)..."
  tmp="$(mktemp -d)"
  curl -fL -o "$tmp/showtime.AppImage" \
    "https://drive.usercontent.google.com/download?id=1TESPLZdiTcfy4-HONLB6sM85sfSbY3aY&export=download&confirm=t"
  echo "$sha  $tmp/showtime.AppImage" | sha256sum -c -
  install -m755 "$tmp/showtime.AppImage" "$showtime"
  echo "Showtime instalado em $showtime (checksum OK)."
fi
/usr/share/brainniack/scripts/configurar-showtime.sh
echo "Brainniack Janela ja vem na imagem: Super+Shift+B."

#!/usr/bin/env bash
# Apps prontos v4: PDFcraft pinado + Showtime padrao (se AppImage presente).
set -euo pipefail
/usr/share/brainniack/scripts/instalar-pdfcraft.sh
if ls "$HOME"/Aplicativos/*[Ss]howtime*.AppImage >/dev/null 2>&1; then
  /usr/share/brainniack/scripts/configurar-showtime.sh
else
  echo "Showtime: copie o AppImage (58 MB, build Brainniack) para ~/Aplicativos"
  echo "e rode de novo: blujust preparar-apps  (nao embutido na imagem por tamanho;"
  echo "atualizacao semanal nao deve carregar binario grande parado)."
fi
echo "Brainniack Janela ja vem na imagem: Super+Shift+B."

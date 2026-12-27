#!/usr/bin/env bash
# OCR de região: captura área da tela, reconhece texto pt e copia.
set -euo pipefail
tmp="$(mktemp --suffix=.png)"; trap 'rm -f "$tmp"' EXIT
if command -v gnome-screenshot >/dev/null; then
  gnome-screenshot -a -f "$tmp"
else
  notify-send "OCR" "gnome-screenshot não encontrado" 2>/dev/null || true; exit 1
fi
texto="$(tesseract "$tmp" stdout -l por 2>/dev/null || tesseract "$tmp" stdout 2>/dev/null)"
[ -n "$texto" ] || { notify-send "OCR" "Nenhum texto reconhecido" 2>/dev/null || true; exit 0; }
printf '%s' "$texto" | wl-copy 2>/dev/null || printf '%s' "$texto" > "$HOME/ocr-ultimo.txt"
notify-send "OCR" "Texto copiado para a área de transferência" 2>/dev/null || true

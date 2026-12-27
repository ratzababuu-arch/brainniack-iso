#!/usr/bin/env bash
# PDFcraft 0.23.2 oficial pinado, SHA-256 conferido antes de instalar.
set -euo pipefail
ver="0.23.2"; file="pdfcraft-${ver}-linux-x86_64.AppImage"
base="https://github.com/storytold/pdfcraft/releases/download/v${ver}"
mkdir -p "$HOME/Aplicativos"; cd "$(mktemp -d)"
echo "Baixando $file (~144 MB)..."
curl -fL -o "$file" "$base/$file"
curl -fL -o SHA256SUMS.txt "$base/SHA256SUMS.txt"
grep " $file\$" SHA256SUMS.txt | sha256sum -c -
install -m755 "$file" "$HOME/Aplicativos/$file"
echo "Instalado em ~/Aplicativos/$file (checksum OK). Teste a abertura:"
echo "  ~/Aplicativos/$file"

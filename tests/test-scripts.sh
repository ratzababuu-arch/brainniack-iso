#!/usr/bin/env bash
# Testes simples dos scripts somente-leitura em ambiente temporário.
set -euo pipefail
cd "$(dirname "$0")/.."
S=files/system/usr/share/brainniack/scripts
tmp="$(mktemp -d)"
trap 'rm -rf "$tmp"' EXIT
mkdir -p "$tmp/flatpak/app/com.exemplo.Residuo" "$tmp/Aplicativos"
touch "$tmp/Aplicativos/teste.AppImage"
echo "--- flatpak-residuos (deve listar o resíduo e não apagar) ---"
XDG_DATA_HOME="$tmp" HOME="$tmp" bash "$S/flatpak-residuos.sh" | tee "$tmp/out.txt"
grep -q "com.exemplo.Residuo" "$tmp/out.txt"
[ -d "$tmp/flatpak/app/com.exemplo.Residuo" ] || { echo "FALHA: apagou resíduo"; exit 1; }
echo "--- instalados ---"
HOME="$tmp" bash "$S/instalados.sh" > "$tmp/inst.txt"
grep -q "teste.AppImage" "$tmp/inst.txt"
echo "--- diagnostico-memoria ---"
bash "$S/diagnostico-memoria.sh" >/dev/null
echo "--- brainniack-info ---"
bash "$S/brainniack-info.sh" >/dev/null
echo "TESTES OK"

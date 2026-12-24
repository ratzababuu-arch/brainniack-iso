#!/usr/bin/env bash
# Visão de instalados: Flatpaks, AppImages do usuário e deployment.
# Somente leitura. Inspirado no Installed View do LinuxToys, reimplementado.
set -euo pipefail
echo "== Flatpaks =="
if command -v flatpak >/dev/null 2>&1; then
  flatpak list --app --columns=application,version,origin 2>/dev/null || true
else echo "flatpak não encontrado"; fi
echo
echo "== AppImages em ~/Aplicativos =="
shopt -s nullglob
apps=("$HOME"/Aplicativos/*.AppImage "$HOME"/Aplicativos/*.appimage)
if [ "${#apps[@]}" -eq 0 ]; then echo "nenhum"; else printf '%s\n' "${apps[@]}"; fi
echo
echo "== Deployment =="
command -v rpm-ostree >/dev/null 2>&1 && rpm-ostree status | head -12 || echo "rpm-ostree não encontrado"

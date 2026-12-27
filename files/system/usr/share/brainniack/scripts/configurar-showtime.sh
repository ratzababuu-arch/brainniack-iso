#!/usr/bin/env bash
# Showtime AppImage de Leo como player padrão de vídeo (reversível).
set -euo pipefail
app="$(ls "$HOME"/Aplicativos/*[Ss]howtime*.AppImage 2>/dev/null | head -n1 || true)"
[ -n "$app" ] || { echo "Showtime não encontrado em ~/Aplicativos. Copie o AppImage para lá e rode de novo."; exit 1; }
chmod +x "$app"
mkdir -p "$HOME/.local/share/applications"
cat > "$HOME/.local/share/applications/showtime-brainniack.desktop" <<DESK
[Desktop Entry]
Type=Application
Name=Showtime (Brainniack)
Exec="$app" %U
Icon=org.gnome.Showtime
Categories=AudioVideo;Video;Player;
MimeType=video/mp4;video/x-matroska;video/webm;video/quicktime;video/x-msvideo;
DESK
for m in video/mp4 video/x-matroska video/webm video/quicktime video/x-msvideo; do
  xdg-mime default showtime-brainniack.desktop "$m" || true
done
echo "Showtime padrão de vídeo: $app"
echo "Para desfazer: apague ~/.local/share/applications/showtime-brainniack.desktop"

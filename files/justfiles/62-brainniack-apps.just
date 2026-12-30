# Brainniack ISO — apps no usuário (AppImage pinado, fora da imagem)

# Showtime AppImage como player padrão de vídeo (arquivo de Leo em ~/Aplicativos)
configurar-showtime:
    /usr/share/brainniack/scripts/configurar-showtime.sh

# PDFcraft 0.23.2 oficial pinado, SHA-256 conferido no download
instalar-pdfcraft:
    /usr/share/brainniack/scripts/instalar-pdfcraft.sh

# Gear Lever opcional (desenvolvimento suspenso, verificado 27/12/2026)
instalar-gearlever:
    @echo "Aviso: o desenvolvimento do Gear Lever está suspenso (4.6.2, jul/2026)."
    flatpak install -y flathub it.mijorus.gearlever

# Apps prontos: PDFcraft pinado + Showtime padrao + Janela (ja na imagem)
preparar-apps:
    /usr/share/brainniack/scripts/preparar-apps.sh

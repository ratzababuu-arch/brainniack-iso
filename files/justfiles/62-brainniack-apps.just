# Brainniack ISO — apps no usuário (AppImage pinado, fora da imagem)

# Showtime AppImage como player padrão de vídeo (arquivo de Leo em ~/Aplicativos)
configurar-showtime:
    @echo "Coloque o AppImage do Showtime em ~/Aplicativos, confira o SHA-256"
    @echo "registrado na entrega, e associe vídeo a ele em Configurações >"
    @echo "Aplicativos padrão. VLC fica instalado, mas não é o padrão."
    @echo "Nada foi alterado agora; hash/versão entram com o arquivo de Leo."

# PDFcraft oficial (AppImage pinado, checksum conferido)
instalar-pdfcraft:
    @echo "PDFcraft 0.23.2 (verificado em 24/12/2026): baixe de"
    @echo "  https://github.com/storytold/pdfcraft/releases"
    @echo "o arquivo pdfcraft-0.23.2-linux-x86_64.AppImage e o SHA256SUMS.txt,"
    @echo "confira o checksum, guarde em ~/Aplicativos e teste a abertura"
    @echo "(requisito de CPU antiga não publicado). Nada foi baixado agora."

# Gear Lever opcional (organizar AppImages; manutenção não confirmada)
instalar-gearlever:
    flatpak install -y flathub it.mijorus.gearlever

# Syncthing para o cofre Obsidian: só rede local/VPN, com backup por baixo
ligar-syncthing:
    @echo "Antes de ligar: na interface do Syncthing, desligue descoberta"
    @echo "global e relays públicos; deixe só rede local/VPN. Sincronização"
    @echo "não é backup: mantenha o backup do cofre por baixo."
    systemctl --user enable --now syncthing.service

desligar-syncthing:
    systemctl --user disable --now syncthing.service

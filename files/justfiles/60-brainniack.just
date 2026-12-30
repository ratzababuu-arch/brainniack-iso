# Brainniack ISO — receitas próprias (blujust enxuto)
# Regras: nada de curl|sh, confirmação antes de destrutivo, tudo reversível.

# Informações do sistema e do deployment
brainniack-info:
    /usr/share/brainniack/scripts/brainniack-info.sh

# Lista resíduos de Flatpak (somente leitura, não apaga)
flatpak-residuos:
    /usr/share/brainniack/scripts/flatpak-residuos.sh

# Visão de instalados (Flatpak, AppImages, deployment)
instalados:
    /usr/share/brainniack/scripts/instalados.sh

# Diagnóstico de memória (zram/oomd, somente leitura)
diagnostico-memoria:
    /usr/share/brainniack/scripts/diagnostico-memoria.sh

# Manifesto declarativo do setup
manifesto:
    /usr/share/brainniack/scripts/manifesto.sh

# Atualizar sistema (staged: aplica no próximo reboot) e Flatpaks
atualizar:
    rpm-ostree upgrade
    flatpak update -y
    @echo "Atualização preparada. Reinicie quando quiser para aplicar."

# Voltar para o deployment anterior (rollback)
rollback:
    @echo "Isto prepara o retorno à versão anterior no próximo reboot."
    rpm-ostree rollback

# Fixar o deployment atual (protege do descarte automático)
pin-atual:
    sudo ostree admin pin 0

# Pausar/retomar atualização automática staged
pausar-updates:
    systemctl --user mask rpm-ostreed-automatic.timer 2>/dev/null || sudo systemctl mask rpm-ostreed-automatic.timer
    @echo "Atualização automática pausada. Use 'blujust retomar-updates' para voltar."

retomar-updates:
    systemctl --user unmask rpm-ostreed-automatic.timer 2>/dev/null || sudo systemctl unmask rpm-ostreed-automatic.timer
    @echo "Atualização automática retomada."

# Checklist de primeiro uso (pós-instalação)
primeiro-uso:
    /usr/share/brainniack/scripts/primeiro-uso.sh

# OCR de região para a área de transferência (atalho Super+Shift+O)
ocr-regiao:
    /usr/share/brainniack/scripts/ocr-regiao.sh

# Saúde do SSD (SMART, somente leitura)
saude-disco:
    sudo smartctl -H /dev/sda || sudo smartctl -H /dev/nvme0n1

# Checklist mensal de seguranca (somente leitura)
seguranca-checklist:
    /usr/share/brainniack/scripts/seguranca-checklist.sh

# Permissoes basicas 700/600
permissoes-basicas:
    /usr/share/brainniack/scripts/permissoes-basicas.sh

# Cofre cifrado pequeno (gocryptfs), fechado por padrao
cofre-abrir:
    /usr/share/brainniack/scripts/cofre.sh abrir

cofre-fechar:
    /usr/share/brainniack/scripts/cofre.sh fechar

# Kargs de seguranca Tier 1 (local, reversivel, com pin antes)
aplicar-kargs-seguranca:
    /usr/share/brainniack/scripts/aplicar-kargs-seguranca.sh

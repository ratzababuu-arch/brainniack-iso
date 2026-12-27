# Decisões fechadas — Brainniack ISO

Data: 24/12/2026. Aprovadas por Leo item a item; compilação autorizada pelo
"prossiga" de 24/12/2026. Nada aqui muda sem aprovação dele.

## Base e distribuição
- Fedora Silverblue 45 oficial puro (sem base comunitária sobre base).
- BlueBuild: receita declarativa em git, módulos pinados, build em CI.
- Imagem assinada com cosign, publicada em GHCR público; cliente verifica.
- ISO + SHA-256 + SBOM/relatório no Google Drive, pasta **Brainniack ISO**.
- Atualização semanal staged (baixa e prepara, aplica no reboot, sem
  reiniciar sozinho), tags datadas, deployment bom pinado, rollback de um
  comando. Sem LUKS. Boot BIOS legada testado (G41MT-S2, Pentium E5700).
- Kernel do Fedora, nouveau. Sem kernel custom, sem NVIDIA proprietário,
  sem binário x86-64-v2/v3 (CPU sem SSE4.2/AVX/AVX2).

## Apps
- Flatpak pré-instalado (preinstall.d): LibreOffice, Zen (primário),
  Obsidian, Flatseal, Transmission, VLC (não padrão), Extension Manager,
  LocalSend, Warehouse, BoxBuddy.
- Firefox secundário/reserva; perfil bancário separado no Zen e no Firefox.
- Showtime AppImage no usuário, player padrão de vídeo, hash verificado.
- PDFcraft instalado por decisão de Leo (forma verificada na fase 1).
- LinuxToys: NÃO entra inteiro nem como layer COPR (decisão delegada a
  Brainniack em 24/12/2026 após auditoria). Receitas úteis reimplementadas
  no blujust próprio (ujust em Silverblue puro é blujust); GUI só como AppImage opcional pinado no home via
  receita, MCP e bug report automático desligados, nenhum tweak nativo
  sem revisão.
- Codecs completos via RPM Fusion Free, lista mínima.
- Ptyxis, Distrobox sem caixa pré-criada, GNOME Tweaks, um monitor
  (Resources), Gear Lever se manutenção confirmada.
- Starship + fish só no perfil do terminal; bash continua login.
- Homebrew só como receita opt-in, nunca pré-instalado.
- OnlyOffice: não. Tailscale e GSConnect: depois. COSMIC/Sway: não
  (GNOME roda bem na máquina). Teste Secureblue: depois da v1 estável.

## Desktop
- GNOME Software só no clique (não inicia com o sistema).
- GNOME Weather com Bom Jesus do Itabapoana por coordenadas.
- Just Perfection sem evento e sem relógio mundial; Blur My Shell fica.
- Locale pt-BR, teclado ABNT2, fuso America/Sao_Paulo.
- Fontes Liberation/Carlito/Caladea (clones métricos livres).

## Segurança e rede
- Firewall fechado por padrão; só Flathub verificado; permissões Flatpak
  revisadas; cherry-pick do Secureblue item a item documentado, nunca
  em bloco. DNS com validação, chronyd NTS, USBGuard e randomização de
  MAC só após teste (fase de teste, não v1 cega).
- WireGuard preparado e fechado: nenhuma porta, peer ou serviço até o
  inventário da rede decidir (CGNAT pendente).
- Hierarquia: Flatpak primeiro, Distrobox depois, pacote na base só
  driver/VPN/serviço de sistema.

## IA
- Zero IA residente na imagem. Receitas opt-in reversíveis: Codex CLI
  (testar login ChatGPT Go), Antigravity, Alpaca + Ollama em container,
  OCR/whisper local. MCP: nenhum no início. Hermes fora deste PC
  (CPU sem SSE4.2/AVX quebra o upstream hoje).
- Guardado do Omarchy para pós-v1: painel de limites de assinatura,
  agente padrão com atalho sem auto-aprovar, skill da Brainniack ISO,
  OCR de região com atalho.

## Nota de implementação fase 1 (24/12/2026)
- Flatpaks: mecanismo principal é o módulo `default-flatpaks` v2 do
  BlueBuild (sintaxe verificada na doc oficial), porque o remote Flathub
  e a instalação no boot vêm prontos. Efeito colateral conhecido: app
  desinstalado pode voltar no próximo boot; gerenciar com
  `bluebuild-flatpak-manager`. Os arquivos `preinstall.d` declarativos
  também vão na imagem como manifesto do primeiro boot. Se o efeito
  colateral incomodar no teste, migrar só para preinstall.d + remote
  Flathub embutido.
- Em Silverblue puro o comando de receitas é `blujust`, não `ujust`.
- Starship via COPR atim/starship (não existe no Fedora oficial).
- PDFcraft: AppImage oficial pinado via receita (versão e SHA256SUMS
  conferidos), fora da imagem; CPU antiga sem requisito oficial, testar.
- Gear Lever fora da pré-instalação (manutenção não confirmada).

## Rodada v3 — 27/12/2026 (liberdade dada por Leo)
Leo testou a v2 (funcionando bem) e autorizou completar tudo que faltava
para uso prolongado, com liberdade de pesquisa pelo perfil dele.
Entrou: Pika Backup, KeePassXC e Foliate (Flatpak, IDs conferidos no
Flathub em 27/12/2026); AppIndicator (bandeja p/ KeePassXC e afins);
fonte emoji colorida; wl-clipboard, ripgrep, fd-find, htop, unzip, p7zip,
smartmontools; dock com favoritos do uso dele; luz noturna automática;
privacidade usável (localização off, limpeza de lixo/temp, bloqueio de
tela); atalhos Super+Return (terminal), Super+Shift+O (OCR de região),
Super+Shift+B (Brainniack Janela em ~/Aplicativos); receitas reais
primeiro-uso, configurar-showtime, instalar-pdfcraft (0.23.2 pinado com
SHA-256 conferido), instalar-codex (binário oficial, confirmação),
instalar-ia-local/remover-ia, saude-disco.
Ficou fora: Gear Lever pré-instalado (desenvolvimento suspenso, 4.6.2
jul/2026 — só receita opt-in com aviso); mesa-va-drivers-freeworld (sem
evidência de ganho na GeForce 210); USBGuard/NTS/DNS custom (sem teste no
hardware, risco de atrito); overrides Flatpak apertados na imagem
(quebraria Obsidian/Transmission sem conhecer os caminhos dele);
Brainniack Janela embutida (sem AppImage ainda; atalho abre se estiver
em ~/Aplicativos); Antigravity pinado (sem binário verificável).
**Sincronização (decisão de Leo, 27/12/2026): Syncthing REMOVIDO da
imagem.** Leo arrumou um app pago de sincronização (ele acha que se chama
"In Sync"), vai instalá-lo ele mesmo na próxima versão e depois mandará
o instalador para Brainniack incluir nas versões seguintes. Não incluir
nem pesquisar/instalar esse app por conta própria até ele mandar.

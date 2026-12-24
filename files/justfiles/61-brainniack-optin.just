# Brainniack ISO — receitas opt-in (nada disto vem instalado/residente)
# Regras: versão pinada quando instalar, sem curl|sh cego, reversível,
# confirmação antes de baixar coisa grande. Preencher pins na fase de build.

# Homebrew (só se um dia precisar; não pré-instalado)
instalar-homebrew:
    @echo "Homebrew é opt-in. Leia o instalador oficial antes de executar:"
    @echo "  https://brew.sh — baixe, leia, só então rode. Nada foi instalado agora."

# Agente de código Codex CLI (login com a conta ChatGPT; testar plano Go)
instalar-codex:
    @echo "Instale o binário oficial pinado em ~/.local/bin (sem layer rpm-ostree)."
    @echo "Teste 'codex --version' antes do login (CPU sem AVX2) e faça login"
    @echo "com a conta ChatGPT. Não compre API key antes de testar o Go."
    @echo "Nada foi instalado agora; pin e URL entram na fase de build."

# Agente Antigravity CLI do Google (complemento gratuito)
instalar-antigravity:
    @echo "Binário oficial pinado em ~/.local/bin, cota gratuita semanal."
    @echo "Nada foi instalado agora; pin e URL entram na fase de build."

# IA local offline: Alpaca (Flatpak) + Ollama em container Podman rootless
instalar-ia-local:
    @echo "Alpaca via Flatpak + Ollama em container, modelo baixado depois,"
    @echo "serviço manual, bind só em 127.0.0.1, contexto curto (8 GB RAM)."
    @echo "Nada foi instalado agora; receita completa na fase de build."

# Remover tudo de IA local/agentes instalados pelas receitas opt-in
remover-ia:
    @echo "Remove Flatpaks de IA, modelos, containers e binários de agente"
    @echo "instalados pelas receitas opt-in. Confirme item a item na fase de build."

# LinuxToys GUI opcional: AppImage pinado no home, sem tweak nativo
instalar-linuxtoys-appimage:
    @echo "LinuxToys não entra na imagem. Se quiser a GUI: AppImage oficial"
    @echo "pinado em ~/Aplicativos, checksum conferido, atualização manual,"
    @echo "MCP e bug report automático DESLIGADOS, nenhum tweak nativo"
    @echo "sem revisão. Nada foi instalado agora."

# Brainniack ISO — receitas opt-in (nada disto vem instalado/residente)
# Regras: sem curl|sh cego, confirmação, reversível, CPU antiga testada antes.

# Homebrew (só se um dia precisar; baixa o instalador para ler antes)
instalar-homebrew:
    @echo "Baixando o instalador oficial para você LER antes de executar:"
    curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh -o /tmp/homebrew-install.sh
    @echo "Leia /tmp/homebrew-install.sh e só então rode: bash /tmp/homebrew-install.sh"

# Codex CLI oficial (binário do GitHub openai/codex, login ChatGPT Go)
instalar-codex:
    #!/usr/bin/env bash
    set -euo pipefail
    echo "Baixa o binário oficial x86_64 musl do Codex para ~/.local/bin."
    read -rp "Continuar? [s/N] " r; [ "$r" = "s" ] || exit 0
    mkdir -p ~/.local/bin; cd "$(mktemp -d)"
    curl -fL -o codex.tar.gz https://github.com/openai/codex/releases/latest/download/codex-x86_64-unknown-linux-musl.tar.gz
    tar -xzf codex.tar.gz
    install -m755 codex-x86_64-unknown-linux-musl ~/.local/bin/codex
    ~/.local/bin/codex --version || echo "Não executou nesta CPU (sem AVX2); apague ~/.local/bin/codex."
    echo "Login: codex login (conta ChatGPT; teste o plano Go antes de API key)."

# Antigravity CLI: sem binário pinável verificado; instrução honesta
instalar-antigravity:
    @echo "Sem download pinado verificado em 27/12/2026. Instale só pela página"
    @echo "oficial do Google Antigravity, em ~/.local/bin, e teste --version"
    @echo "antes do login (CPU sem AVX2). Nada foi instalado agora."

# IA local offline: Alpaca (Flatpak), modelo baixado depois, manual
instalar-ia-local:
    @echo "Alpaca é cliente local; modelo pequeno (ex. Qwen3 4B Q4) roda lento"
    @echo "em 8 GB e 2 núcleos. Nada residente: abre e fecha na mão."
    flatpak install -y flathub com.jeffser.Alpaca

# Remover IA local/agentes das receitas opt-in
remover-ia:
    -flatpak uninstall -y com.jeffser.Alpaca
    rm -f ~/.local/bin/codex
    @echo "Alpaca e Codex removidos. Modelos em ~/.local/share ficam: apague se quiser."

# LinuxToys GUI opcional: não entra na imagem
instalar-linuxtoys-appimage:
    @echo "LinuxToys não entra na imagem (auditoria 24/12/2026). Se quiser a GUI,"
    @echo "baixe o AppImage oficial de https://github.com/psygreg/linuxtoys/releases"
    @echo "para ~/Aplicativos, confira o checksum da release, MCP e bug report"
    @echo "automático DESLIGADOS, nenhum tweak nativo sem revisão."

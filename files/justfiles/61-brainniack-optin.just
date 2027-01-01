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

# LinuxToys GUI opcional: não entra na imagem; opt-in de Leo (01/01/2027),
# AppImage oficial pinado com SHA-256 conferido, MCP/bug report desligados
# na mão após abrir, nenhum tweak nativo sem revisão.
instalar-linuxtoys-appimage:
    #!/usr/bin/env bash
    set -euo pipefail
    ver="7.2027.0101.0"; file="LinuxToys-${ver}-x86_64.AppImage"
    sha="d3baa51b7348ca7758041254b292c9e7bfd186fb0e8092dec29fa52924846e07"
    echo "Baixa o LinuxToys $ver oficial (~69 MB) para ~/Aplicativos, checksum conferido."
    read -rp "Continuar? [s/N] " r; [ "$r" = "s" ] || exit 0
    mkdir -p "$HOME/Aplicativos"; cd "$(mktemp -d)"
    curl -fL -o "$file" "https://github.com/psygreg/linuxtoys/releases/download/$ver/$file"
    echo "$sha  $file" | sha256sum -c -
    install -m755 "$file" "$HOME/Aplicativos/$file"
    echo "Instalado. Ao abrir: MCP e bug report automatico DESLIGADOS."

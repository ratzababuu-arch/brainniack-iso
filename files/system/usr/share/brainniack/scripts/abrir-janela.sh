#!/usr/bin/env bash
# Brainniack Janela 0.2.0 (bioma fase 2): embutida na imagem (/usr/bin), zero residente.
# Cascata Groq->Z.AI->Cloudflare->OpenRouter; notas aprovadas gravam so
# em ~/Brainniack-Agente (bind rw abaixo), sempre apos diff+aprovacao.
# Sandbox bubblewrap em miniatura (identidade do agente): enxerga so
# ~/Brainniack-Agente + config/estado proprios. Sem home, sem .ssh, sem cofre.
# Rede: o sandbox COMPARTILHA a rede do host (sem --unshare-net, para o
# DNS funcionar); quem limita e o app, que so faz curl ao endpoint
# configurado. Restricao de rede de verdade (proxy com allowlist) fica
# para o harness futuro — nao prometer o que o bubblewrap nao entrega.
set -euo pipefail
BIN=/usr/bin/brainniack-janela
[ -x "$BIN" ] || BIN="$HOME/Aplicativos/brainniack-janela"
[ -x "$BIN" ] || { notify-send "Brainniack Janela" "Nao encontrada." 2>/dev/null || echo "Brainniack Janela nao encontrada."; exit 1; }
mkdir -p "$HOME/Brainniack-Agente" "$HOME/.config/brainniack-janela" "$HOME/.local/state/brainniack-janela" "$HOME/.local/share/brainniack-janela"
chmod 700 "$HOME/Brainniack-Agente" "$HOME/.config/brainniack-janela" 2>/dev/null || true
if command -v bwrap >/dev/null 2>&1; then
  RUNTIME="${XDG_RUNTIME_DIR:-/run/user/$(id -u)}"
  exec bwrap \
    --ro-bind /usr /usr --symlink usr/bin /bin --symlink usr/lib /lib \
    --symlink usr/lib64 /lib64 --symlink usr/sbin /sbin \
    --ro-bind /etc /etc --dev /dev --proc /proc --tmpfs /tmp \
    --ro-bind-try /run/systemd/resolve /run/systemd/resolve \
    --ro-bind-try /run/NetworkManager /run/NetworkManager \
    --bind "$RUNTIME" "$RUNTIME" \
    --bind "$HOME/Brainniack-Agente" /home/agente/Brainniack-Agente \
    --bind "$HOME/.config/brainniack-janela" /home/agente/.config/brainniack-janela \
    --bind "$HOME/.local/state/brainniack-janela" /home/agente/.local/state/brainniack-janela \
    --bind "$HOME/.local/share/brainniack-janela" /home/agente/.local/share/brainniack-janela \
    --setenv HOME /home/agente --setenv XDG_RUNTIME_DIR "$RUNTIME" \
    --die-with-parent --new-session \
    "$BIN"
fi
notify-send "Brainniack Janela" "bubblewrap ausente: abrindo sem sandbox." 2>/dev/null || true
exec "$BIN"

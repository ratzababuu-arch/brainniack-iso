#!/usr/bin/env bash
# Kargs baratos Tier 1 via rpm-ostree (local, reversivel).
# Nao usamos modulo kargs do BlueBuild: ele escreve bootc/kargs.d e o
# caminho de atualizacao do Leo e rpm-ostree — nao aplicar pela metade.
set -euo pipefail
echo "Kargs: slab_nomerge page_alloc.shuffle=1 randomize_kstack_offset=on"
echo "       hash_pointers=always vsyscall=none mitigations=auto"
echo "Antes: blujust pin-atual (rollback garantido)."
read -rp "Aplicar agora? [s/N] " r; [ "$r" = "s" ] || exit 0
sudo ostree admin pin 0 || true
rpm-ostree kargs --append-if-missing=slab_nomerge \
  --append-if-missing=page_alloc.shuffle=1 \
  --append-if-missing=randomize_kstack_offset=on \
  --append-if-missing=hash_pointers=always \
  --append-if-missing=vsyscall=none \
  --append-if-missing=mitigations=auto
echo "Aplicado no proximo reboot. Desfazer: rpm-ostree kargs --delete=<karg>"

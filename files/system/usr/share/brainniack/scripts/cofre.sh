#!/usr/bin/env bash
# Cofre gocryptfs pequeno para o sensivel (fechado por padrao).
# Uso: blujust cofre-abrir | cofre-fechar ; primeira vez cria com senha do Leo.
set -euo pipefail
CIPHER="$HOME/.cofre-brainniack-cifrado"; PLAIN="$HOME/Cofre-Brainniack"
case "${1:-}" in
  abrir)
    mkdir -p "$CIPHER" "$PLAIN"; chmod 700 "$CIPHER" "$PLAIN"
    if [ ! -f "$CIPHER/gocryptfs.conf" ]; then
      echo "Primeira vez: crie a senha do cofre (guarde fora do PC)."
      gocryptfs -init "$CIPHER"
    fi
    mountpoint -q "$PLAIN" || gocryptfs "$CIPHER" "$PLAIN"
    echo "Cofre aberto em $PLAIN — feche com: blujust cofre-fechar" ;;
  fechar)
    fusermount3 -u "$PLAIN" 2>/dev/null || fusermount -u "$PLAIN"
    echo "Cofre fechado." ;;
  *) echo "Uso: cofre.sh abrir|fechar"; exit 1 ;;
esac

#!/usr/bin/env bash
# Diagnóstico de memória: zram e systemd-oomd como o Fedora entrega.
# Somente leitura; não empilha earlyoom/nohang nem muda zram.
set -euo pipefail
echo "== Memória =="; free -h
echo; echo "== zram =="
command -v zramctl >/dev/null 2>&1 && zramctl || echo "zramctl não encontrado"
echo; echo "== systemd-oomd =="
systemctl is-active systemd-oomd 2>/dev/null || echo "inativo ou indisponível"
echo; echo "== Maiores processos (RSS) =="
ps -eo rss,comm --sort=-rss | head -8

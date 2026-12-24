#!/usr/bin/env bash
# Brainniack ISO — informações do sistema (somente leitura).
set -euo pipefail
echo "== Brainniack ISO =="
grep -E '^(NAME|VERSION|VARIANT)=' /etc/os-release 2>/dev/null || true
echo
echo "-- Deployment (rpm-ostree) --"
if command -v rpm-ostree >/dev/null 2>&1; then
  rpm-ostree status --json 2>/dev/null | python3 -c '
import json,sys
try:
    d=json.load(sys.stdin)
    for dep in d.get("deployments",[]):
        mark="*" if dep.get("booted") else " "
        print(mark, dep.get("container-image-reference") or dep.get("version","?"),
              "pinado" if dep.get("pinned") else "")
except Exception as e:
    print("sem dados:",e)
' || rpm-ostree status | head -20
else
  echo "rpm-ostree não encontrado (fora do sistema atômico?)"
fi
echo
echo "-- CPU / memória --"
grep -m1 'model name' /proc/cpuinfo || true
free -h | head -2

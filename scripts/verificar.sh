#!/usr/bin/env bash
# Validação local do projeto Brainniack ISO (sem rede, sem build).
set -euo pipefail
cd "$(dirname "$0")/.."
echo "== YAML =="
python3 - <<'PYEOF'
import glob, sys
try:
    import yaml
except ImportError:
    print("PyYAML ausente; pulando parse YAML"); sys.exit(0)
ok = True
for f in sorted(glob.glob("recipes/*.yml") + glob.glob(".github/workflows/*.yml") + glob.glob("*.yml")):
    try:
        yaml.safe_load(open(f)); print("OK  ", f)
    except Exception as e:
        ok = False; print("ERRO", f, e)
sys.exit(0 if ok else 1)
PYEOF
echo "== Shell (bash -n) =="
for f in files/system/usr/share/brainniack/scripts/*.sh scripts/*.sh tests/*.sh; do
  [ -e "$f" ] || continue
  bash -n "$f" && echo "OK   $f"
done
echo "== preinstall.d =="
found=0
for f in files/system/etc/flatpak/preinstall.d/*.preinstall; do
  [ -e "$f" ] || continue
  found=1
  grep -q '^\[Flatpak Preinstall' "$f" && echo "OK   $f" || { echo "ERRO formato $f"; exit 1; }
done
[ "$found" -eq 0 ] && echo "nenhum arquivo preinstall.d"
echo "Tudo válido."

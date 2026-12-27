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
echo "== consistência receita x preinstall.d e dconf =="
python3 - <<'PYEOF'
import pathlib, re, sys, collections
recipe = pathlib.Path("recipes/recipe.yml").read_text()
ids_recipe = set(re.findall(r"^\s+- ((?:[a-z]+\.)+[A-Za-z0-9_.-]+)$", recipe, re.M))
ids_pre = {f.name[:-len(".preinstall")] for f in pathlib.Path("files/system/etc/flatpak/preinstall.d").glob("*.preinstall")}
flat = {i for i in ids_recipe if i.count(".") >= 2}
missing = ids_pre - flat
if missing:
    print("ERRO preinstall sem receita:", missing); sys.exit(1)
print("OK   preinstall.d consistente com a receita:", len(ids_pre), "apps")
dconf = pathlib.Path("files/system/etc/dconf/db/distro.d/00-brainniack-desktop").read_text()
groups = [l for l in dconf.splitlines() if l.startswith("[")]
dup = [g for g, c in collections.Counter(groups).items() if c > 1]
if dup:
    print("ERRO grupos dconf duplicados:", dup); sys.exit(1)
print("OK   dconf sem grupos duplicados:", len(groups), "grupos")
PYEOF
echo "Tudo válido."

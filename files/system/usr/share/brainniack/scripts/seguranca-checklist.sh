#!/usr/bin/env bash
# Checklist mensal de seguranca (somente leitura, ~15 min). Tier 1 v4.
echo "== Brainniack: checklist mensal =="
echo "-- deployment --"; rpm-ostree status 2>/dev/null | head -20
echo "-- config diff /etc --"; ostree admin config-diff 2>/dev/null | head -30
echo "-- servicos de usuario habilitados --"; systemctl --user list-unit-files --state=enabled --no-legend 2>/dev/null
echo "-- autostart --"; ls -la "$HOME/.config/autostart" 2>/dev/null || echo "(nenhum)"
echo "-- cron do usuario --"; crontab -l 2>/dev/null || echo "(nenhum)"
echo "-- portas escutando --"; ss -tulpn 2>/dev/null | head -30
echo "-- logins recentes --"; last -n 10 2>/dev/null | head -12
echo "-- permissoes Flatpak (resumo) --"; flatpak list --app --columns=application 2>/dev/null
echo "Revise com Flatseal: filesystem=home/host, device=all, socket=x11 sem necessidade."
echo "-- SELinux / firewall --"; getenforce 2>/dev/null; firewall-cmd --get-default-zone 2>/dev/null || true
echo "-- anuncio de rede (esperado: masked/inactive) --"
for u in wsdd.service avahi-daemon.service avahi-daemon.socket; do
  echo "$u: enabled=$(systemctl is-enabled "$u" 2>/dev/null) active=$(systemctl is-active "$u" 2>/dev/null)"
done
echo "-- kargs de seguranca ativos --"
for k in slab_nomerge page_alloc.shuffle=1 randomize_kstack_offset=on hash_pointers=always vsyscall=none mitigations=auto; do
  grep -qw "$k" /proc/cmdline && echo "$k: presente" || echo "$k: AUSENTE (blujust aplicar-kargs-seguranca + reboot)"
done
echo "-- LUKS --"
if lsblk -o TYPE 2>/dev/null | grep -qw crypt; then echo "disco cifrado (LUKS) presente"; else echo "sem LUKS (esperado ate instalacao limpa apos backup externo)"; fi
echo "-- permissoes sensiveis (esperado 700/600) --"
for p in "$HOME" "$HOME/.ssh" "$HOME/.config/brainniack-janela" "$HOME/Brainniack-Agente"; do
  [ -e "$p" ] && stat -c '%a %n' "$p"
done
[ -f "$HOME/.config/brainniack-janela/config.toml" ] && stat -c '%a %n' "$HOME/.config/brainniack-janela/config.toml"
echo "Fim. Algo desconhecido aqui = investigar antes de ignorar."

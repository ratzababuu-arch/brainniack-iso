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
echo "Fim. Algo desconhecido aqui = investigar antes de ignorar."

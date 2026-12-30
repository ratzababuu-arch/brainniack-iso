# Brainniack ISO v4 — anotações do Leo (coleta aberta)

Leo, 29/12/2026: v3 instalada e funcionando, rápido, ~900 MB RAM, seleção de apps muito boa/completa. Ele vai testar mais um tempo e dizer o que é necessário; v4 deve vir completa — tudo que foi pensado, todos os extras, tudo direitinho — porque a base já está consolidada. NÃO construir v4 até Leo fechar a lista / dar prossiga.

## Já anotado (29/12/2026)
- Meteorologia: app gnome-weather não foi incluído (falha); painel sem clima de Bom Jesus. Corrigir.
- Editor de texto TXT: falta; incluir editor leve (gnome-text-editor).
- Terminal melhor: Ptyxis+fish+Starship já existem; Leo sentiu falta — confirmar o que falta (abas/divisão/aparência) antes de trocar. Ghostty não roda na GeForce 210.
- AppImages: PDFcraft/Showtime hoje são receita blujust; Leo esperava presentes — v4 avaliar pré-instalar/atalho pronto.
- LinuxToys: não está; decisão anterior = receitas próprias auditadas + GUI opt-in manual. Reavaliar com Leo na v4 sem quebrar update assinado.
- Automações de IA / Brainniack Janela: Leo lembrou — Janela 0.1.0 existe (GTK4+Rust, sem AppImage); v4 deve trazer empacotada/integrada (atalho Super+Shift+B já aponta para ela), zero residente, aprovação antes de agir.
- Flatpaks: instalação de primeiro boot funciona, mas demora e reinício interrompe; v4 melhorar comunicação/progresso se possível.
- Disco: smartd apontou 1 setor pendente/não corrigível em /dev/sda (29/12) — vigiar, backup Pika.

## Aguardando Leo
- Mais itens do uso real (apps necessários, automações).
- RESOLVIDO 29/12/2026: instalador criou LV root de 15 GB num disco de 298 GB (281 GB livres no VG); Leo expandiu com lvextend -l +100%FREE --resizefs -> 297 GB, 7% uso. v4: instalador/kickstart deve usar disco inteiro.
- Leo confirmou: sistema rápido, ~881 MB RAM, seleção de apps muito boa/completa; NVA8/nouveau correto (explicado).
- Segurança avançada (pesquisa 29/12/2026, ~/workspace/your_files/pesquisa-seguranca-avancada-brainniack-iso.md): v4 Tier 1 sem custo workflow (sysctl /usr/lib, blacklist cirúrgica, kargs baratos confirmando bootc×rpm-ostree, Flatseal, serviços mortos, permissões/journal, cofre gocryptfs, backup USB desconectado+teste, canários+inventário revogação, checklist mensal); Tier 2 um por vez (firewalld drop, chrony NTS, DoT, io_uring, init_on_alloc, lockdown, noexec /tmp+Downloads, só-verified); PQC já ligado TLS/SSH, PSK WireGuard futuro, age PQ backup longevo; NÃO mover pastas (obscuridade), NÃO ML-DSA beta cosign/passkey/DNSSEC. Empresa/intranet multi-agente (desenho): identidade por agente, credencial no executor fora do modelo, sandbox/bind mínimo, log de ação fora da máquina, canais stable/testing+inventário frota, gestão central sem chave-mestra offline-first. Intranet segue congelada p/ construir.

## Implementacao v4 (29/12/2026, prossiga do Leo 22:37/22:38)
Leo aprovou todas as recomendacoes de seguranca + LUKS por padrao se
desempenho ok + YubiKey futura; resto a criterio do Brainniack no escopo.
Meteorologia ele ja instalou no sistema atual; gnome-weather entra na
imagem mesmo assim (limpa nasce completa; camada manual removivel).
Entrou: gnome-weather, gnome-text-editor, ptyxis; sysctl Tier 1 completo
em /usr/lib, blacklist cirurgica, journal 500M/30d, LLMNR off, gocryptfs
+age+bubblewrap, scripts checklist/permissoes/cofre/preparar-apps/kargs
(opt-in local), Janela embutida /usr/bin (812 KB, sha256
9e11f6623380dcfdc71fd3815e3cfa506fb126d175448f7ac3f8e3fbaec77e43)
com sandbox bwrap so ~/Brainniack-Agente, ISO variante silverblue
(disco inteiro; kinoite gerou LV 15 GB), LUKS desenho+desempenho em
docs/luks-yubikey-v4.md (so instalacao limpa; update nao converte).
Fora (tabela depois/nao): firewalld drop, NTS, DoT, io_uring, lockdown,
noexec, verified-only, USBGuard, PQC beta, mover pastas. Servicos nao
mascarados sem confirmacao de nao-uso (cups/avahi/geoclue/bluetooth).
Showtime/PDFcraft: preparar-apps um comando; binario nao embutido.

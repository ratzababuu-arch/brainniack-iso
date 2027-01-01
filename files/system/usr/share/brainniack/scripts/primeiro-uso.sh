#!/usr/bin/env bash
cat <<'TXT'
Brainniack ISO — checklist de primeiro uso
1. Internet ligada: os Flatpaks do primeiro boot instalam sozinhos (notificação avisa).
2. Copie seus AppImages para ~/Aplicativos (Showtime, app de RPG) e rode:
     blujust configurar-showtime
3. Perfil bancário: no Zen e no Firefox, crie um perfil separado só para banco
   (Zen: about:profiles; Firefox: about:profiles) e use só ele para Pix/banco.
4. Senhas: abra o KeePassXC, crie o cofre e guarde a senha-mestra fora do PC.
5. Backup: abra o Pika Backup e aponte para disco externo/Drive montado;
   sincronização não é backup.
6. Obsidian: abra o cofre. A sincronização será pelo app pago que você
   instalará (instalador vem depois para as próximas versões).
7. Apps prontos: blujust preparar-apps  (PDFcraft pinado + Showtime padrao)
8. Fixe esta versão boa: blujust pin-atual
   Se uma atualização quebrar: blujust rollback e reinicie.
9. Atalhos: Super+Return terminal · Super+Shift+O OCR de região ·
   Super+Shift+B Brainniack Janela (vem na imagem, sandbox so na pasta
   ~/Brainniack-Agente; feche a janela e nada fica residente).
TXT

cat <<'TXT2'
10. Seguranca v4: blujust permissoes-basicas · blujust seguranca-checklist
    (mensal) · cofre: blujust cofre-abrir / cofre-fechar.
    Backup em USB desconectado depois, com teste de restauracao.
11. Cascata gratuita na Janela: crie conta gratuita no Groq
    (console.groq.com, sem cartao), gere uma chave de API e grave
    ~/.config/brainniack-janela/config.toml com endpoint/model/api_key,
    permissao 600. A chave NUNCA passa por chat nem print; cola direto
    no arquivo. Teste na aba Conversa (Super+Shift+B).
12. Fixe a Brainniack Janela na barra: abra pelo menu, botao direito no
    icone dela na barra, "Fixar na barra" (icone escudo grafite/ouro).
TXT2

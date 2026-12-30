# LUKS por padrao + YubiKey futura — desenho v4 (29/12/2026)

Decisao do Leo (29/12/2026): seguir as recomendacoes da pesquisa de
seguranca, inclusive LUKS por padrao com boa criptografia SE nao
derrubar o desempenho; YubiKey no futuro para iniciar sessao.

## Desempenho no Pentium E5700 (sem AES-NI) — evidencia
- AES-XTS-512 (= AES-256, duas chaves XTS) em software, CPUs da mesma
  geracao sem AES-NI: ~78-105 MiB/s (Core2Duo T7500: 100 MiB/s;
  Celeron 1007U: 79 MiB/s; laptop antigo Fedora: 84 MiB/s).
  Fontes: Arch Forums LUKS/AES; lista devel Fedora 2022; blivet #1108.
- O SSD do Leo (Kingston SA400) faz ~500 MB/s sequencial, mas o uso
  diario (boot, abrir app, navegador, Obsidian) e aleatorio/pequeno e
  muito abaixo de 80 MiB/s sustentados. Conclusao: LUKS limita copia
  grande sequencial a ~80-100 MiB/s e gasta CPU em I/O pesado; nao
  trava o workflow diario. E o preco conhecido e aceitavel.
- Alternativa mais rapida sem AES-NI seria xchacha12,aes-adiantum
  (~3x), mas foge do padrao do instalador Fedora e da recomendacao
  aprovada (AES-256-XTS); fica registrada, nao adotada.
- Argon2id: calibrar iter-time ~2000 ms e memoria ~256 MiB no
  instalador (padrao Fedora ja e LUKS2/Argon2id/AES-XTS); desbloqueio
  soma ~2 s ao boot, sem travar.

## Como entra (so instalacao nova)
- Atualizacao v4 no sistema atual NAO converte disco: traz hardening,
  apps e Janela. LUKS exige reinstalar limpo da ISO v4 com backup
  antes (Pika/USB) e restauracao depois. Leo decide quando.
- Na ISO v4 (variante silverblue, disco inteiro): tela de armazenamento
  do Anaconda -> marcar criptografia -> senha do LUKS criada pelo Leo
  no instalador (nunca em chat/repo). Parametros resultantes: LUKS2,
  AES-XTS-512, Argon2id. Kickstart de referencia em
  docs/kickstart-brainniack.ks (autopart --encrypted; sem passphrase
  embutida — o instalador pergunta).
- Senha do LUKS esquecida = dados perdidos. Guardar fora do PC
  (papel/KeePassXC no celular) antes de concluir a instalacao.
- /boot continua sem cifrar (BIOS legada, sem Secure Boot/TPM2):
  LUKS protege furto do disco/PC desligado, nao boot adulterado.

## YubiKey futura (desenho, sem compra agora)
1. Comprar 2 chaves (principal + reserva), USB-A+NFC, registrar as duas.
2. LUKS: systemd-cryptenroll --fido2-device=auto no volume LUKS2
   (slot FIDO2 alem da senha; senha continua como reserva).
   Exige dracut com suporte fido2 no initramfs — testar em instalacao
   limpa antes de confiar; manter slot de senha sempre.
3. Login/sudo: pam_u2f ou systemd-homed conforme o estado do Fedora
   na epoca; passkey classica ja entrega anti-phishing (ML-DSA beta,
   nao comprar hardware beta — pesquisa 29/12/2026).
4. SSH: chave ed25519-sk residente na YubiKey.

# Estado do projeto — atualizado 01/01/2027

- Repositório público: https://github.com/ratzababuu-arch/brainniack-iso
  (decisão de Leo: manter público; receita aberta, dados pessoais fora).
- Fase 1 enviada na branch `main` (commit inicial `3b5449a`).
- Primeiro build (run #1, push do commit inicial): **falhou em 28s**,
  antes de publicar imagem — faltava `cosign.pub` na raiz, exigido pelo
  módulo `signing`, e o secret de assinatura.
- Assinatura: keyless OIDC **não** serve aqui. A documentação oficial do
  BlueBuild (https://blue-build.org/how-to/cosign/) e o módulo `signing`
  usam par de chaves: política do cliente verifica com `keyPath`
  (`/etc/pki/containers/*.pub`), sem suporte a identidade Fulcio/OIDC.
  Por isso: par ECDSA P-256 gerado, `cosign.pub` commitado na raiz,
  chave privada **fora do repositório**, a cadastrar como secret
  `SIGNING_SECRET` pelo próprio Leo em Settings → Secrets and variables
  → Actions. Nunca enviar a chave privada por chat.
- Imagem GHCR `ghcr.io/ratzababuu-arch/brainniack-iso:latest`: publicada
  e assinada; build semanal segunda 06:00 UTC.
- SBOM/scan: workflow presente, roda após build com sucesso.

## Próximos passos

1. Leo cadastra `SIGNING_SECRET` (conteúdo da chave privada cosign) e
   confirma 2FA ativo com códigos de recuperação guardados fora do PC.
2. Build verde no Actions → imagem assinada no GHCR público.
3. Teste de rebase no PC de Leo: pin do deployment atual, rebase,
   dias de uso, rollback testado de verdade.
4. ISO gerada da mesma imagem, boot testado em BIOS legada (G41MT-S2).
5. Pasta **Brainniack ISO** no Drive: ISO + SHA-256 + SBOM por versão.
6. Inventário de rede (CGNAT decide WireGuard/Tailscale/VPS).

- 2026-12-25: SIGNING_SECRET cadastrado por Leo; chave rotacionada apos exposicao em print, cosign.pub novo.

- 2026-12-25 23:18: build verde (13m42s, run 51881479647). Imagem publicada ghcr.io/ratzababuu-arch/brainniack-iso:latest (digest sha256:f689c6f8...), tags 45/20261226, assinaturas .sig presentes. Chave cosign formato sigstore; systemd module removido (timers flatpak inexistentes na base).

- 2026-12-26: ISO v1 gerada e testada por Leo (boot e uso OK; Flatpaks só
  no sistema instalado, não na sessão live). ISO v2 com tema escuro
  padrão, clima de Bom Jesus no painel e notificação de Flatpaks
  (build-iso run 52004191740).
- 2026-12-27: Leo testou a v2, funcionando bem, e deu liberdade para a
  v3 completa (uso prolongado). Syncthing removido por decisão dele
  (app pago de sincronização virá pelo instalador que ele mandará).
- 2026-12-27: v3 enviada (commit 59480f6; build de imagem run
  52163791384 verde, 20:02–20:16 UTC). ISO v3 regenerada (commit
  42d188a; build-iso run 52165675208 verde, 20:17–20:33 UTC):
  artefato brainniack-iso de 4.215.970.042 bytes (~4,22 GB),
  digest do artefato sha256:c71151a72ec1ca05a8461f6aea22e9679157a7cc898786d36283b750410ec8e3,
  expira em 2027-01-26. SHA-256 da ISO vai dentro do artefato.
- 2026-12-29: v3 instalada por Leo, rapida (~881 MB RAM), Flatpaks ok
  apos nao reiniciar durante instalacao; LV root nasceu 15 GB (variante
  kinoite padrao do generate-iso) num disco de 298 GB — Leo expandiu
  para 297 GB com lvextend; meteorologia instalada por ele e funcionando
  (Bom Jesus no painel). Leo aprovou pesquisa de seguranca completa +
  LUKS por padrao (desempenho avaliado) + YubiKey futura e deu prossiga
  na v4 completa. Ver docs/v4-anotacoes-leo.md e docs/luks-yubikey-v4.md.
- 2026-12-29/30: v4 enviada (commit e42b16a); imagem verde run
  52656259629; ISO v4 regenerada apos imagem (commit 6818165), run
  52658586781 verde, artefato brainniack-iso 4.330.109.404 bytes,
  digest sha256:556ef00843f38f8b0002889c72d4ef46ab91ea6ccc6df4568261152c96fd439f,
  expira 2027-01-29. Variante silverblue (disco inteiro). LUKS so em
  instalacao limpa com backup; update do sistema atual nao converte.
- 2026-12-30: v4 em uso na maquina real; Janela abriu no sandbox
  bubblewrap no GNOME real (teste aprovado), editor/clima presentes.
- 2027-01-01: finalizacao com Leo no PC. Cascata viva: conta Groq
  gratuita criada por ele, chave so no PC (config.toml 600), Janela
  respondeu de dentro do sandbox apos correcao de DNS no lancador
  (binds /run/systemd/resolve + /run/NetworkManager). PDFcraft e
  Showtime AppImages instalados, LinuxToys instalado (opt-in dele).
  Pika ensaiado em destino local com restauracao testada OK.
  Endurecimento conferido pos-boot: wsdd/avahi desligados,
  permissoes-basicas, kargs aplicados, SELinux Enforcing, firewall
  ativo, maquina sem anunciar nada na rede. Icone da Janela escolhido
  por Leo (nº 2, escudo grafite/ouro) + .desktop "Brainniack Janela".
- 2027-01-01: auditoria final (8 refinamentos de fabrica aprovados por
  Leo e aplicados): wsdd/avahi mascarados na imagem, checklist cobre
  anuncio/kargs/LUKS/permissoes, comentario honesto de rede no
  lancador, StartupWMClass, LinuxToys pinado com checksum,
  primeiro-uso ensina cascata e fixar na barra, preparar-apps baixa
  Showtime pelo endereco direto com SHA-256.
- 2027-01-01 (noite): Janela 0.2.0 (bioma fase 2, parte B) preparada
  no repo local, SEM commit/push: cascata completa Groq->Z.AI->
  Cloudflare->OpenRouter (config atual do Groq segue primario; reservas
  em [provedores.<nome>]), aba Notas com proposta+diff+aprovacao
  restrita a ~/Brainniack-Agente, painel Limites real da sessao.
  Binario novo em files/system/usr/bin/brainniack-janela (990112 bytes,
  sha256 f930e951...), lancador sem mudanca de binds (ja cobriam a
  pasta rw), primeiro-uso atualizado. Chega ao PC so apos commit/push
  aprovado + build assinado + update.

- 2027-01-01 (noite, paridade Hidra): Janela 0.3.0 publicada na
  imagem: busca BM25 local nas notas com citacao nota:linha (aba
  propria + caixa na Conversa que lista os trechos enviados),
  descanso da cascata por classe de erro persistido (Retry-After,
  cota diaria ate meia-noite UTC, 5xx/rede, modelo morto 404),
  registro de cota por chamada (cota.jsonl) + painel Limites e cota
  (sessao/hoje/tokens/latencia/descanso), auditoria append-only com
  hash SHA-256 encadeado sem conteudo/chave (auditoria.jsonl,
  verificacao no painel), medidor de contexto com aviso 70/90%.
  Estado em ~/.local/state/brainniack-janela (bind ja existente do
  sandbox; icone escudo e rolagem da 0.2.1 intactos). 27 testes
  verdes. Binario 1186560 bytes, sha256 bb4af18b...

## Pendencias reais (dependem de Leo)

1. HD externo em prontidao -> backup real do Pika nele com restauracao
   testada -> so entao decisao de instalacao limpa com LUKS
   (frase-senha criada por ele no instalador).
2. Confirmar arquivos de chave apagados do celular + 2FA do GitHub.
3. Instalador do app pago de sincronizacao, quando ele enviar
   (Syncthing segue excluido).
4. Inventario de rede/CGNAT antes de VPN/YubiKey (congelado).
5. ISO consolidada no Drive so apos o fechamento acima.

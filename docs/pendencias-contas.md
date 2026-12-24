# Pendências que dependem de Leo (contas e hardware)

Atualizado em 24/12/2026: conta e repositório público criados
(ratzababuu-arch/brainniack-iso), projeto enviado. Sem senhas em chat.

1. **Conta GitHub** (se ainda não tiver) para hospedar este repositório e
   o GHCR público da imagem. Criar em github.com com e-mail dele, MFA
   ligado. Depois: criar repositório `brainniack-iso`, enviar este
   projeto, conferir Actions habilitado.
2. **Chave cosign**: gerada uma vez (`cosign generate-key-pair`), chave
   privada guardada fora do repositório e fora do PC (gerenciador de
   senhas + cópia offline), cadastrada como secret do GitHub Actions
   (`COSIGN_PRIVATE_KEY`/`COSIGN_PASSWORD`). Chave pública vai na imagem.
   Perder a privada = gerar outra e fazer um rebase manual de transição.
3. **Pasta no Drive**: criar **Brainniack ISO** na conta dele; ISO,
   SHA-256 e SBOM sobem para lá a cada versão que valer guardar.
4. **Teste de rebase** no PC dele, com backup já existente confirmado:
   pin do deployment atual, rebase para a imagem Brainniack, uso por
   dias, rollback testado de verdade antes de confiar.
5. **ISO em BIOS legada**: gerar ISO da mesma imagem, testar boot na
   G41MT-S2 (pendrive) sem instalar por cima antes do rebase aprovado.
6. **Inventário de rede** (intranet/VPN): provedor/plano, modem/roteador,
   IPv4 público ou CGNAT, IPv6, serviços desejados. Decide WireGuard
   puro vs Tailscale vs VPS.
7. **Showtime AppImage**: confirmar arquivo/hash da versão atual dele
   para a receita de instalação no usuário apontar para a cópia certa.
8. **PDFcraft**: forma de instalação conforme verificação da fase 1;
   se AppImage, Leo baixa do site oficial e confere o hash publicado.

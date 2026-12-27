# Brainniack ISO

Imagem pessoal de Leo derivada do **Fedora Silverblue 45 oficial puro**,
construída com [BlueBuild](https://blue-build.org), assinada com cosign e
publicada em GHCR. A ISO de instalação, o SHA-256 e o SBOM ficam no
Google Drive, pasta **Brainniack ISO**.

> Não é Fedora oficial nem endossada pelo Fedora Project. Ver `LICENSE.md`.

## Por que assim

- PC de destino: Pentium E5700 (sem SSE4.2/AVX/AVX2), 8 GB RAM,
  GeForce 210 (nouveau), SSD 240 GB, BIOS legada, GNOME.
- Base oficial pura + módulos próprios: nada de base comunitária sobre
  base, nada de kernel custom, nada que exija CPU/GPU moderna.
- Atualização semanal staged (baixa e prepara, aplica no reboot),
  rollback de um comando, deployment bom pinado.
- Apps em Flatpak; pacote na base só driver/VPN/serviço de sistema.
- Zero IA residente; agentes e IA local só por receita opt-in reversível.

## Estrutura

- `recipes/recipe.yml` — receita BlueBuild declarativa.
- `files/system/` — overlay copiado para a imagem (`/etc`, `/usr/share`).
- `files/justfiles/` — receitas `blujust` próprias e opt-in.
- `files/system/etc/flatpak/preinstall.d/` — Flatpaks do primeiro boot.
- `scripts/verificar.sh` — validação local (YAML, shell, preinstall).
- `tests/test-scripts.sh` — testes dos scripts somente-leitura.
- `docs/decisoes.md` — decisões aprovadas por Leo, item a item.
- `docs/pendencias-contas.md` — o que depende de contas/hardware dele.
- `.github/workflows/` — build semanal assinado + SBOM/scan relatório.

## Uso (depois do primeiro build publicado)

Rebase a partir do Silverblue atual, com o deployment atual pinado antes:

```bash
sudo ostree admin pin 0
rpm-ostree rebase ostree-image-signed:docker://ghcr.io/ratzababuu-arch/brainniack-iso:latest
```

Rollback se algo quebrar: `blujust rollback` e reiniciar.

ISO de instalação a partir da imagem publicada:

```bash
sudo bluebuild generate-iso --iso-name brainniack-iso.iso image ghcr.io/ratzababuu-arch/brainniack-iso
```

## Estado

Imagem publicada e assinada em GHCR, build semanal automático. ISO v1
testada por Leo em 26/12/2026, v2 (tema escuro, clima no painel,
notificação de Flatpaks) testada e aprovada em 27/12/2026; v3 completa
para uso prolongado na mesma data (ver `docs/decisoes.md`, rodada v3).
Depois de instalar, rode `blujust primeiro-uso`.

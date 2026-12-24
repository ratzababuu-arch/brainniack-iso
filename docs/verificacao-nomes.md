# Verificação de nomes — 24/12/2026

Fontes: blue-build.org, Fedora Packages, RPM Fusion, Flathub, páginas
oficiais. Nada foi baixado nem executado nesta verificação.

## BlueBuild
- Base pura: `base-image: quay.io/fedora-ostree-desktops/silverblue` +
  `image-version: 45` (tag separada). Doc recomenda base própria deles;
  puro é escolha de Leo, suportada, módulo `signing` existe para isso.
- Módulos usados: signing, files, bling (dconf-update-service), dnf,
  default-flatpaks v2, justfiles, systemd. Sintaxe conferida na doc.
- Receitas em `files/justfiles/`; comando no sistema é `blujust`.
- Workflow: `blue-build/github-action@v1`, secret `SIGNING_SECRET`,
  `registry_token: ${{ github.token }}`, cron semanal.
- ISO: `bluebuild generate-iso` (wrapper build-container-installer);
  ISO de 5–6 GB não cabe em artifact padrão do Actions: gerar local.
- SBOM/scan sem recomendação oficial BlueBuild: camada própria com
  anchore/sbom-action + scan-action, só relatório.

## RPMs confirmados Fedora 45
gnome-shell-extension-blur-my-shell, gnome-shell-extension-just-perfection,
gnome-tweaks, distrobox, ptyxis (já vem), fish, wireguard-tools, unbound,
chrony, usbguard, liberation-fonts-all, google-carlito-fonts,
google-crosextra-caladea-fonts, langpacks-core-pt_BR, tesseract,
tesseract-langpack-por, ocrmypdf, recoll, just, syncthing, grype.

## Só RPM Fusion Free
ffmpeg (completo; Fedora tem ffmpeg-free), libavcodec-freeworld,
gstreamer1-plugins-bad-freeworld, gstreamer1-plugins-ugly,
mesa-va-drivers-freeworld (fora por ora, testar vainfo antes).

## Não oficial / armadilhas
- starship: COPR atim/starship. cosign: binário/RPM upstream, não Fedora.
- syft: no Fedora 45 só em testing na checagem; SBOM roda no CI, não aqui.
- langpacks-pt_BR: nome esperado, só langpacks-core-pt_BR confirmado fc45.
- localsend/warehouse/boxbuddy/gearlever como RPM oficial: não confirmados;
  usar Flatpak. Syncthing sem Flatpak oficial: usar RPM Fedora.

## Flatpak IDs confirmados (Flathub)
org.libreoffice.LibreOffice, app.zen_browser.zen (não io.github.zen_browser.zen),
md.obsidian.Obsidian, com.github.tchx84.Flatseal,
com.transmissionbt.Transmission, org.videolan.VLC,
com.mattjakeman.ExtensionManager, org.localsend.localsend_app,
io.github.flattool.Warehouse, io.github.dvlv.boxbuddyrs,
com.jeffser.Alpaca (opt-in), it.mijorus.gearlever (opt-in),
net.nokyan.Resources, org.mozilla.firefox.
Verified confirmado: LibreOffice, Zen, Obsidian, LocalSend, Firefox.
Transmission/VLC comunitários; demais verified não confirmado.

## PDFcraft (getartcraft.com/apps/pdfcraft)
Editor de PDF open source em Rust, MIT OR Apache-2.0, sem conta/telemetria.
Versão 0.23.2 em 24/12/2026. Linux x86_64: AppImage, bundle .flatpak
(não é Flathub), .deb, .rpm, .tar.gz. SHA256SUMS.txt oficial publicado.
glibc 2.35+ (Fedora 45 ok). Requisito de CPU/AVX não publicado: testar
no Pentium antes de confiar. Forma escolhida: AppImage pinado no home.

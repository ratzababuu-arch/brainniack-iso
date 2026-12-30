# Brainniack ISO v4 — kickstart de REFERENCIA (nao embutido na ISO gerada
# pelo bluebuild; o Anaconda da ISO pergunta disco/senha na tela).
# Sem passphrase aqui de proposito: senha do LUKS e do Leo, no instalador.
# Uso manual avancado apenas, conferindo o ostreecontainer da ISO vigente.
text
zerombr
clearpart --all --initlabel
autopart --encrypted --type=btrfs --cipher=aes-xts-plain64 --luks-version=luks2 --pbkdf=argon2id --pbkdf-time=2000 --pbkdf-memory=262144
rootpw --lock

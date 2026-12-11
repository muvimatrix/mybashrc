
#!/bin/bash

set -e

# 1. Installazione dipendenze
sudo apt update
sudo apt install -y bash-completion curl

# 2. Backup configurazione utente
[ ! -f ~/.bashrc ] || cp -a ~/.bashrc ~/.bashrc.backup

# 3. Download configurazione centralizzata
TMPFILE=$(mktemp)

trap 'rm -f "$TMPFILE"' EXIT

curl -fsSL \
  https://raw.githubusercontent.com/muvimatrix/mybashrc/refs/heads/main/bashrc \
  -o "$TMPFILE"

# 4. Verifica sintassi
bash -n "$TMPFILE"

# 5. Installazione configurazione utente
install -m 644 "$TMPFILE" ~/.bashrc

# 6. Backup configurazione root
sudo cp -a /root/.bashrc /root/.bashrc.backup 2>/dev/null || true

# 7. Installazione configurazione root
sudo install -m 644 "$TMPFILE" /root/.bashrc

echo "Configurazione Bash aggiornata correttamente."
echo "Riavvia la sessione SSH oppure esegui: source ~/.bashrc"

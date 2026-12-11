# MyBashRC

Configurazione Bash centralizzata e condivisa per mantenere lo stesso ambiente di lavoro su tutti i propri dispositivi Linux.

Il progetto permette di installare e aggiornare automaticamente un file `.bashrc` personalizzato su Raspberry Pi OS, Debian, Ubuntu, OpenMediaVault e distribuzioni derivate.

## 📦 Contenuto del repository

| File | Descrizione |
|---|---|
| `bashrc` | Configurazione Bash universale |
| `setup.sh` | Script automatico di installazione e aggiornamento |

## ✨ Funzionalità

La configurazione include:

- Cronologia dei comandi personalizzata.
- Prompt colorato con nome utente, hostname e directory corrente.
- Alias per velocizzare i comandi più utilizzati.
- Alias di sicurezza per root (`rm -i`, `cp -i`, `mv -i`).
- Autocompletamento Bash, incluso `apt`, `apt-get` e `sudo`.
- Gestione dei colori di `ls` e `grep`.
- Configurazione automatica del PATH con `~/.local/bin`.
- Supporto per utenti normali e root.

## 🚀 Installazione e aggiornamento

Per installare la configurazione o aggiornarla all'ultima versione disponibile, eseguire il seguente comando nel terminale:

```bash
curl -fsSL https://raw.githubusercontent.com/muvimatrix/mybashrc/main/setup.sh | bash && source ~/.bashrc
```

**Importante:** eseguire il comando come utente normale, senza anteporre `sudo`.

Lo script `setup.sh` gestisce autonomamente le operazioni che richiedono privilegi amministrativi.

### Cosa fa il comando?

1. Scarica ed esegue lo script `setup.sh` dal repository GitHub.
2. Installa le dipendenze necessarie, incluso `bash-completion`.
3. Crea una copia di backup del `.bashrc` esistente.
4. Scarica l'ultima versione del file `bashrc`.
5. Verifica la sintassi della nuova configurazione.
6. Aggiorna il `.bashrc` dell'utente corrente.
7. Crea un backup e aggiorna anche `/root/.bashrc`.
8. Ricarica immediatamente la configurazione dell'utente corrente tramite `source ~/.bashrc`.

Non è necessario riavviare il dispositivo o chiudere la sessione SSH.

## 🔄 Aggiornamenti

Per aggiornare la configurazione su qualsiasi dispositivo è sufficiente eseguire nuovamente il comando di installazione:

```bash
curl -fsSL https://raw.githubusercontent.com/muvimatrix/mybashrc/main/setup.sh | bash && source ~/.bashrc
```

Lo script scaricherà sempre la versione più recente disponibile sul branch `main`.

## 💾 Backup e ripristino

Prima di sostituire la configurazione esistente vengono creati i seguenti backup:

- Utente corrente: `~/.bashrc.backup`
- Root: `/root/.bashrc.backup`

Per ripristinare la configurazione precedente dell'utente:

```bash
cp ~/.bashrc.backup ~/.bashrc
source ~/.bashrc
```

Per ripristinare quella di root:

```bash
sudo cp /root/.bashrc.backup /root/.bashrc
```

## 🖥️ Sistemi supportati

Progettato principalmente per:

- Raspberry Pi OS
- Debian
- Ubuntu
- OpenMediaVault
- Distribuzioni Linux derivate da Debian/Ubuntu

## 📌 Repository

GitHub: https://github.com/muvimatrix/mybashrc

---

**MyBashRC** – Una sola configurazione Bash, tutti i tuoi dispositivi.

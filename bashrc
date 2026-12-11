
# ~/.bashrc: eseguito da bash(1) per shell non-login.
# Versione universale: funziona per root e utenti normali,
# su Debian/Ubuntu/Raspberry Pi OS e derivate.

# ---------------------------------------------------------------------------
# 1. Se la shell non è interattiva, non fare nulla.
# ---------------------------------------------------------------------------
case $- in
    *i*) ;;
      *) return;;
esac

# ---------------------------------------------------------------------------
# 2. History
# ---------------------------------------------------------------------------
# Evita duplicati e comandi che iniziano con spazio
HISTCONTROL=ignoreboth

# Lunghezza history (rispetta eventuali valori già impostati da /etc/profile)
: "${HISTSIZE:=10000}"
: "${HISTFILESIZE:=20000}"
export HISTSIZE HISTFILESIZE

# ---------------------------------------------------------------------------
# 3. Opzioni shopt utili
# ---------------------------------------------------------------------------
shopt -s checkwinsize        # aggiorna LINES/COLUMNS dopo ogni comando
shopt -s histappend          # Aggiunge alla history invece di sovrascriverla
#shopt -s globstar           # ** ricorsivo (opzionale)
#shopt -s cdspell            # corregge piccoli typo su cd
#shopt -s direxpand          # espande le variabili nei path

# ---------------------------------------------------------------------------
# 4. debian_chroot (Debian/Ubuntu in chroot)
# ---------------------------------------------------------------------------
if [ -z "${debian_chroot:-}" ] && [ -r /etc/debian_chroot ]; then
    debian_chroot=$(cat /etc/debian_chroot)
fi

# ---------------------------------------------------------------------------
# 5. Colori
# ---------------------------------------------------------------------------
# Abilita colori se il terminale li supporta
color_prompt=

if [ -t 1 ] && [ -x /usr/bin/tput ] && tput setaf 1 >/dev/null 2>&1; then
    color_prompt=yes
fi

# ---------------------------------------------------------------------------
# 6. Prompt (schema colori: user verde, host rosso, dir blu)
# ---------------------------------------------------------------------------
if [ "$color_prompt" = yes ]; then
    PS1='${debian_chroot:+($debian_chroot)}\[\033[01;32m\]\u\[\033[00m\]@\[\033[01;31m\]\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
    PS1='${debian_chroot:+($debian_chroot)}\u@\h:\w\$ '
fi
unset color_prompt force_color_prompt

# Titolo finestra xterm/rxvt
case "$TERM" in
xterm*|rxvt*)
    PS1="\[\e]0;${debian_chroot:+($debian_chroot)}\u@\h: \w\a\]$PS1"
    ;;
esac

# ---------------------------------------------------------------------------
# 7. dircolors (colori di ls)
# ---------------------------------------------------------------------------
if [ -x /usr/bin/dircolors ]; then
    test -r ~/.dircolors && eval "$(dircolors -b ~/.dircolors)" || eval "$(dircolors -b)"
fi

# ---------------------------------------------------------------------------
# 8. Alias di base (sempre)
# ---------------------------------------------------------------------------
alias ls='ls --color=auto'
alias ll='ls -lh'
alias la='ls -lAh'
alias l='ls -CF'
alias grep='grep --color=auto'
alias fgrep='fgrep --color=auto'
alias egrep='egrep --color=auto'
alias ..='cd ..'
alias ...='cd ../..'
alias ....='cd ../../..'

# ---------------------------------------------------------------------------
# 9. Alias di sicurezza SOLO per root
# ---------------------------------------------------------------------------
if [ "${EUID:-$(id -u)}" -eq 0 ]; then
    alias rm='rm -i'
    alias cp='cp -i'
    alias mv='mv -i'
    # Prompt rosso quando sei root? Decommenta se ti piace:
    # PS1='\[\033[01;31m\][ROOT]\[\033[00m\] '"$PS1"
fi

# ---------------------------------------------------------------------------
# 10. GCC colors (opzionale)
# ---------------------------------------------------------------------------
#export GCC_COLORS='error=01;31:warning=01;35:note=01;36:caret=01;32:locus=01:quote=01'

# ---------------------------------------------------------------------------
# 11. Alias personali (se presenti)
# ---------------------------------------------------------------------------
if [ -f ~/.bash_aliases ]; then
    . ~/.bash_aliases
fi

# ---------------------------------------------------------------------------
# 12. lesspipe (per rendere `less` più smart)
# ---------------------------------------------------------------------------
[ -x /usr/bin/lesspipe ] && eval "$(SHELL=/bin/sh lesspipe)"
# ---------------------------------------------------------------------------
# 13. Autocompletamento Bash
# ---------------------------------------------------------------------------
if ! shopt -oq posix; then

    # Caricamento principale di bash-completion
    if [ -r /usr/share/bash-completion/bash_completion ]; then
        . /usr/share/bash-completion/bash_completion
    elif [ -r /etc/bash_completion ]; then
        . /etc/bash_completion
    elif [ -r /usr/local/etc/bash_completion ]; then
        . /usr/local/etc/bash_completion
    elif [ -r /opt/homebrew/etc/bash_completion ]; then
        . /opt/homebrew/etc/bash_completion
    elif [ -r "$HOME/.local/share/bash-completion/bash_completion" ]; then
        . "$HOME/.local/share/bash-completion/bash_completion"
    fi

    # Completamento specifico di sudo
    if [ -r /usr/share/bash-completion/completions/sudo ] &&
       ! complete -p sudo >/dev/null 2>&1; then
        . /usr/share/bash-completion/completions/sudo
    fi

fi

# ---------------------------------------------------------------------------
# 14. PATH: ~/.local/bin in testa
# ---------------------------------------------------------------------------
case ":$PATH:" in
    *":$HOME/.local/bin:"*) ;;
    *) export PATH="$HOME/.local/bin:$PATH" ;;
esac

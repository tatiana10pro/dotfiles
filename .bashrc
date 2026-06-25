# ==============================================================
# .bashrc — Configuration du terminal Bash
# Ce fichier est chargé à chaque ouverture d'un terminal Bash
# ==============================================================

# Ne rien faire si le shell n'est pas interactif
[ -z "$PS1" ] && return

# --- Historique des commandes ---
HISTSIZE=1000              # Nombre de commandes gardées en mémoire
HISTFILESIZE=2000          # Nombre de commandes gardées dans le fichier
HISTCONTROL=ignoredups     # Ne pas sauvegarder les doublons

# Mettre à jour la fenêtre après chaque commande
shopt -s checkwinsize

# --- Couleurs dans le terminal ---
export CLICOLOR=1
export LSCOLORS=GxFxCxDxBxegedabagaced

# Prompt coloré : affiche utilisateur@machine:dossier$
if [ -x /usr/bin/tput ] && tput setaf 1 &>/dev/null; then
  PS1='\[\033[01;32m\]\u@\h\[\033[00m\]:\[\033[01;34m\]\w\[\033[00m\]\$ '
else
  PS1='\u@\h:\w\$ '
fi

# --- Alias de base ---
alias ll='ls -alF'         # Liste détaillée avec types de fichiers
alias la='ls -A'           # Liste tous les fichiers (y compris cachés)
alias l='ls -CF'           # Liste compacte
alias ..='cd ..'           # Remonter d'un dossier
alias ...='cd ../..'       # Remonter de deux dossiers

# --- Mes alias personnels ---
# Charge le fichier ~/.aliases s'il existe
[[ -f "$HOME/.aliases" ]] && source "$HOME/.aliases"

# --- Encodage ---
export LANG=fr_FR.UTF-8
export LC_ALL=fr_FR.UTF-8

# --- Éditeur de texte par défaut ---
export EDITOR=code

# --- Autocomplétion ---
if [ -f /etc/bash_completion ] && ! shopt -oq posix; then
  source /etc/bash_completion
fi

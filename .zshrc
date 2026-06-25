# ==============================================================
# .zshrc — Configuration du terminal Zsh
# Ce fichier est chargé à chaque ouverture d'un terminal Zsh
# ==============================================================

# --- Oh-My-Zsh ---
# Chemin vers Oh-My-Zsh (framework qui améliore Zsh)
export ZSH="$HOME/.oh-my-zsh"

# Thème visuel du terminal (liste : https://github.com/ohmyzsh/ohmyzsh/wiki/Themes)
ZSH_THEME="robbyrussell"

# Plugins activés (ajoutent des fonctionnalités au terminal)
plugins=(
  git                      # Raccourcis pour Git (ex: gst = git status)
  gitfast                  # Git plus rapide
  common-aliases           # Alias courants (ex: ll, la)
  zsh-syntax-highlighting  # Colorie les commandes valides en vert
  history-substring-search # Recherche dans l'historique avec les flèches
  last-working-dir         # Retourne au dernier dossier ouvert
)

# Charger Oh-My-Zsh
source "${ZSH}/oh-my-zsh.sh"

# Supprimer certains alias par défaut qui peuvent gêner
unalias rm 2>/dev/null  # rm sans confirmation par défaut
unalias lt 2>/dev/null  # libère lt pour localtunnel

# --- Encodage ---
export LANG=fr_FR.UTF-8
export LC_ALL=fr_FR.UTF-8

# --- Éditeur de texte par défaut ---
export EDITOR=code        # VS Code s'ouvre pour éditer les fichiers
export BUNDLER_EDITOR=code

# --- Mes alias personnels ---
# Charge le fichier ~/.aliases s'il existe
[[ -f "$HOME/.aliases" ]] && source "$HOME/.aliases"

# --- Ruby (rbenv) ---
# Gère les différentes versions de Ruby
export PATH="${HOME}/.rbenv/bin:${PATH}"
type -a rbenv > /dev/null && eval "$(rbenv init -)"

# --- Python (pyenv) ---
# Gère les différentes versions de Python
export PYENV_VIRTUALENV_DISABLE_PROMPT=1
type -a pyenv > /dev/null && eval "$(pyenv init -)" && eval "$(pyenv virtualenv-init - 2>/dev/null)"

# --- Node.js (nvm) ---
# Gère les différentes versions de Node.js
export NVM_DIR="$HOME/.nvm"
[ -s "$NVM_DIR/nvm.sh" ] && source "$NVM_DIR/nvm.sh"
[ -s "$NVM_DIR/bash_completion" ] && source "$NVM_DIR/bash_completion"

# --- PATH personnalisé ---
# Ajoute les dossiers bin locaux au PATH pour éviter d'écrire ./bin/rails
export PATH="./bin:./node_modules/.bin:${PATH}:/usr/local/sbin"

# --- Python debugger ---
export PYTHONBREAKPOINT=ipdb.set_trace

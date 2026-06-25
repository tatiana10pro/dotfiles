" ==============================================================
" .vimrc — Configuration de Vim (éditeur de texte dans le terminal)
" ==============================================================

" --- Apparence ---
syntax on                    " Coloration syntaxique activée
set number                   " Afficher les numéros de ligne
set relativenumber           " Numéros relatifs (pratique pour naviguer)
set cursorline               " Surligner la ligne actuelle
set colorcolumn=80           " Ligne verticale à 80 caractères
set background=dark          " Thème sombre

" --- Indentation ---
set tabstop=2                " Un tab = 2 espaces
set shiftwidth=2             " Indentation = 2 espaces
set expandtab                " Convertir les tabs en espaces
set autoindent               " Indentation automatique
set smartindent              " Indentation intelligente

" --- Recherche ---
set hlsearch                 " Surligner les résultats de recherche
set incsearch                " Recherche en temps réel
set ignorecase               " Recherche insensible à la casse...
set smartcase                " ...sauf si tu mets une majuscule

" --- Confort ---
set mouse=a                  " Activer la souris
set clipboard=unnamedplus    " Copier/coller avec le presse-papier du système
set encoding=utf-8           " Encodage UTF-8
set scrolloff=8              " Garder 8 lignes visibles au-dessus/dessous du curseur
set wrap                     " Retour à la ligne automatique
set linebreak                " Couper aux mots, pas au milieu

" --- Raccourcis clavier (mappings) ---
" Utiliser l'espace comme touche leader
let mapleader = " "

" Sauvegarder avec Ctrl+S
nnoremap <C-s> :w<CR>
inoremap <C-s> <Esc>:w<CR>a

" Quitter avec Ctrl+Q
nnoremap <C-q> :q<CR>

" Effacer le surlignage de recherche avec Escape
nnoremap <Esc> :nohlsearch<CR>

" Naviguer entre les fenêtres avec Ctrl+Direction
nnoremap <C-h> <C-w>h
nnoremap <C-j> <C-w>j
nnoremap <C-k> <C-w>k
nnoremap <C-l> <C-w>l

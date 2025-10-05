alias dotfiles='$(which git) --git-dir=$HOME/.dotfiles/ --work-tree=$HOME'

# Load machine-specific overrides (PATH, secret tokens, ...)
[[ -f ~/.zshrc.local ]] && source ~/.zshrc.local

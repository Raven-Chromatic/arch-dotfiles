eval "$(starship init zsh)"
eval "$(zoxide init zsh)"

# Rust replacements
alias ls='eza --icons'
alias ll='eza -lah --icons --git'
alias lt='eza --tree --icons'
alias find='fd'
alias grep='rg'
alias cd='z'

# Navigation
alias ..='cd ..'
alias ...='cd ../..'

# System
alias update='sudo pacman -Syu'
alias yayup='yay -Syu'
alias cleanup='sudo pacman -Rns $(pacman -Qtdq)'

# Editors
alias v='nvim'
alias vi='nvim'

# Confirm destructive commands
alias rm='rm -i'
alias cp='cp -i'
alias mv='mv -i'

# Software
alias spotify='spotify_player'
alias about='macchina -t Beryllium'

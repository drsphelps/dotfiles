# Prompt and local environment
(( $+commands[starship] )) && eval "$(starship init zsh)"
[[ -r "$HOME/.local/bin/env" ]] && source "$HOME/.local/bin/env"

# Plugins; syntax highlighting must be loaded last
source "${${(%):-%N}:A:h}/plugins/z/z.sh"
source "${${(%):-%N}:A:h}/plugins/zsh-autosuggestions/zsh-autosuggestions.zsh"
source "${${(%):-%N}:A:h}/plugins/zsh-syntax-highlighting/zsh-syntax-highlighting.zsh"

# Lightweight entrypoint for the shared zsh configuration
ZSH_CONFIG="${ZDOTDIR:-$HOME}/zsh_config"
ZSH="${ZSH:-$HOME/.oh-my-zsh}"
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
ZSH_THEME=""  # defer prompt to starship/oh-my-posh
plugins=(git zsh-autosuggestions zsh-syntax-highlighting zsh-completions)

CONFIG_DIR="$ZSH_CONFIG/.zsh_scripts"

[[ -r "$CONFIG_DIR/00-env.zsh" ]] && source "$CONFIG_DIR/00-env.zsh"
[[ -r "$CONFIG_DIR/10-options.zsh" ]] && source "$CONFIG_DIR/10-options.zsh"

if [[ -f "$ZSH/oh-my-zsh.sh" ]]; then
    source "$ZSH/oh-my-zsh.sh"
fi

if [[ -d "$CONFIG_DIR" ]]; then
    for module in "$CONFIG_DIR"/[2345][0-9]-*.zsh; do
        [[ -e "$module" ]] || continue
        [[ -r "$module" ]] && source "$module"
    done
fi

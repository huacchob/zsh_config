# Lazy initialization for prompt, productivity, and smart navigation

if command -v direnv >/dev/null 2>&1; then
    eval "$(direnv hook zsh)"
fi

if command -v zoxide >/dev/null 2>&1; then
    eval "$(zoxide init --cmd cd zsh)"
fi

poetry_completion="$ZSH_CONFIG/completions/_poetry.zsh"
if [[ -o interactive ]] && [[ -r "$poetry_completion" ]]; then
    source "$poetry_completion"
fi

typeset -g __prompt_loaded=0
autoload -Uz add-zsh-hook

__load_prompt() {
    (( __prompt_loaded )) && return

    if command -v starship >/dev/null 2>&1; then
        eval "$(starship init zsh)"
    elif command -v oh-my-posh >/dev/null 2>&1; then
        eval "$(oh-my-posh init zsh --config \"$HOME/.config/oh-my-posh/zen.toml\")"
    fi

    __prompt_loaded=1
    add-zsh-hook -d precmd __load_prompt
}

add-zsh-hook precmd __load_prompt

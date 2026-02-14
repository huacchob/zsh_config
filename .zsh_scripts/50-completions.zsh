if [[ $- == *i* ]] && command -v fzf >/dev/null 2>&1 && command -v brew >/dev/null 2>&1; then
    fzf_prefix="$(brew --prefix fzf 2>/dev/null || true)"
    if [[ -n "$fzf_prefix" ]]; then
        [[ -r "$fzf_prefix/shell/key-bindings.zsh" ]] && source "$fzf_prefix/shell/key-bindings.zsh"
        [[ -r "$fzf_prefix/shell/completion.zsh" ]] && source "$fzf_prefix/shell/completion.zsh"
    fi
fi

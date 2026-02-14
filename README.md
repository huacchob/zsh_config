# zsh_config

Shared zsh configuration that is fast to load, modular, and easy to sync across machines.

## Setup
1. Run `./install.sh` to bootstrap Homebrew, productivity tools, fonts, fzf, direnv, ah-my-zsh, and language tooling.
2. Back up existing config: `mv ~/.zshrc ~/.zshrc.backup` and `mv ~/.zsh_scripts ~/.zsh_scripts.backup` if you need the old state.
3. Create symlinks from this repo into your home dir so zsh loads this version: `ln -sf ~/zsh_config/.zshrc ~/.zshrc` and `ln -sf ~/zsh_config/.zsh_scripts ~/.zsh_scripts`.
4. Source the new config once (`source ~/.zshrc`) and benchmark with `time zsh -i -c exit` to verify the ~150ms startup goal.

## Module layout
- `00-env.zsh`: PATH tweaks, history size, colors, and Homebrew header exports.
- `10-options.zsh`: zsh options, history sharing, and terminal color helpers.
- `20-lazy-load.zsh`: direnv hook, zoxide, poetry completions, and deferred starship/oh-my-posh prompt initialization.
- `30-aliases.zsh`: curated aliases for navigation, docker helpers, and common tooling shortcuts.
- `40-functions.zsh`: helpers for tmux/dockers/zoxide that are easier to extend than embedding raw aliases.
- `50-completions.zsh`: conditional fzf key bindings/completions so the shell stays fast when fzf is missing.

## Maintenance notes
- Keep `install.sh` executable (`chmod +x install.sh`) and rerun it when package changes are required; it now also refreshes `~/zsh_config/completions/_poetry.zsh` (the `poetry completions zsh` output is post-processed so `_tags` never runs during shell startup).
- `install_zsh.sh` is for systems that still need zsh/oh-my-zsh bootstrapping before running the main installer.
- If you tweak the prompt, adjust the lazy loader in `20-lazy-load.zsh` instead of `.zshrc` so the speed gains persist.

## Suggested next improvements (10x engineer moves)
1. Add `zsh-preexec` hooks that log slow commands to a file so you can iteratively optimize start-up and prompt performance.
2. Drop a `direnv` `.envrc` template and a README note on allowing project-specific environments safely.
3. Commit a `starship.toml` with custom modules (git status, time, jobs) and keep it under `~/.config/starship.toml` so the prompt stays expressive without repeated shell builds.

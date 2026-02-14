#!/usr/bin/env bash
# Zsh Configuration One-Time Installation Script
# Run this once to set up all dependencies

set -euo pipefail
ZSH_CONFIG="$HOME/zsh_config"

echo "🚀 Starting zsh configuration installation..."

# --- OS Detection ---
detect_os() {
    if [[ "$(uname -s)" == "Linux" ]]; then
        echo "Linux"
    elif [[ "$(uname -s)" == "Darwin" ]]; then
        echo "macOS"
    else
        echo "Unknown"
        exit 1
    fi
}

OS=$(detect_os)
echo "✓ Detected OS: $OS"

# --- Homebrew Setup ---
install_homebrew() {
    local brew_path

    if [[ "$OS" == "Linux" ]]; then
        brew_path="/home/linuxbrew/.linuxbrew/bin/brew"
    elif [[ "$OS" == "macOS" ]]; then
        if [[ "$(uname -m)" == "arm64" ]]; then
            brew_path="/opt/homebrew/bin/brew"
        else
            brew_path="/usr/local/bin/brew"
        fi
    fi

    if [[ ! -e "$brew_path" ]]; then
        echo "📦 Installing Homebrew..."
        NONINTERACTIVE=1 /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
        eval "$($brew_path shellenv)"
    else
        echo "✓ Homebrew already installed"
        eval "$($brew_path shellenv)"
    fi
}

install_homebrew

# --- Core Dependencies ---
CORE_PACKAGES=(
    gcc
    tree
    git
    curl
    wget
    gnupg
    htop
    bat
    lua
    ripgrep
    eza
    zoxide
    cmake
    gh
    neovim
    diff-so-fancy
)

# --- Modern Productivity Tools ---
MODERN_TOOLS=(
    fzf              # Fuzzy finder
    fd               # Modern find
    delta            # Better git diff
    starship         # Fast prompt (alternative to oh-my-posh)
    direnv           # Auto environment management
    yq               # YAML/JSON processor
    jless            # JSON viewer
    dust             # Better du
    procs            # Better ps
    sd               # Better sed
    bottom           # Better htop
    hyperfine        # Benchmarking tool
    tlrd             # Structured TLDR-style reference
)

# --- Python Versions ---
PYTHON_VERSIONS=(
    python@3.10
    python@3.11
    python@3.12
    python@3.13
)

# --- Network Tools ---
NETWORK_TOOLS=(
    ansible
    inetutils
    mtr
    whois
)

# --- Optional: Docker (skip if using Docker Desktop) ---
DOCKER_TOOLS=(
    docker-compose
)

# --- Combine all packages ---
ALL_PACKAGES=(
    "${CORE_PACKAGES[@]}"
    "${MODERN_TOOLS[@]}"
    "${PYTHON_VERSIONS[@]}"
    "${NETWORK_TOOLS[@]}"
)

# Add Docker tools only on Linux (macOS users likely use Docker Desktop)
if [[ "$OS" == "Linux" ]]; then
    ALL_PACKAGES+=("${DOCKER_TOOLS[@]}")
fi

echo "📦 Installing Homebrew packages..."
for pkg in "${ALL_PACKAGES[@]}"; do
    if brew list --formula "$pkg" &>/dev/null; then
        echo "  ✓ $pkg"
    else
        echo "  → Installing $pkg..."
        brew install "$pkg" || echo "  ⚠ Failed to install $pkg"
    fi
done

# --- Oh My Zsh ---
install_oh_my_zsh() {
    if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
        echo "📦 Installing Oh My Zsh..."
        RUNZSH=no CHSH=no sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)"
    else
        echo "✓ Oh My Zsh already installed"
    fi
}

install_oh_my_zsh

# --- Oh My Zsh Plugins ---
ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
OMZ_PLUGINS=(
    zsh-autosuggestions
    zsh-syntax-highlighting
    zsh-completions
)

echo "📦 Installing Oh My Zsh plugins..."
for plugin in "${OMZ_PLUGINS[@]}"; do
    plugin_dir="$ZSH_CUSTOM/plugins/$plugin"
    if [[ ! -d "$plugin_dir" ]]; then
        echo "  → Installing $plugin..."
        git clone --depth=1 "https://github.com/zsh-users/$plugin" "$plugin_dir"
    else
        echo "  ✓ $plugin"
    fi
done

# --- Oh-my-posh (or Starship - choose one) ---
install_oh_my_posh() {
    if ! command -v oh-my-posh &>/dev/null; then
        echo "📦 Installing oh-my-posh..."
        curl -s https://ohmyposh.dev/install.sh | bash -s
    else
        echo "✓ oh-my-posh already installed"
    fi
}

# Uncomment to use oh-my-posh instead of starship
# install_oh_my_posh

# Note: Starship is already installed via brew packages

# --- Poetry ---
install_poetry() {
    if ! command -v poetry &>/dev/null; then
        echo "📦 Installing Poetry..."
        curl -sSL https://install.python-poetry.org | python3 -
        "$HOME/.local/bin/poetry" self add poetry-plugin-shell 2>/dev/null || true
    else
        echo "✓ Poetry already installed"
    fi
}

install_poetry_completions() {
    if ! command -v poetry &>/dev/null; then
        echo "⚠ Poetry not available; skipping completions"
        return
    fi

    local completion_file="$ZSH_CONFIG/completions/_poetry.zsh"
    mkdir -p "$(dirname "$completion_file")"
    echo "📦 Generating Poetry completions to $completion_file"
    poetry completions zsh | perl -0pe 's/\n_poetry_[^\n]+"\$@"\n//' > "$completion_file"
    echo "✓ Poetry completions refreshed"
}

install_poetry
install_poetry_completions

# --- Containerlab (Network Automation) ---
install_containerlab() {
    if ! command -v clab &>/dev/null; then
        echo "📦 Installing Containerlab..."
        bash -c "$(curl -sL https://get.containerlab.dev)"
    else
        echo "✓ Containerlab already installed"
    fi
}

# Uncomment if you need containerlab
# install_containerlab

# --- Nerd Fonts (Meslo) ---
install_fonts() {
    local font_dir="$HOME/.local/share/fonts"
    local font_check="$font_dir/MesloLGLNerdFontMono-Regular.ttf"

    if [[ ! -f "$font_check" ]]; then
        echo "📦 Installing Meslo Nerd Font..."
        mkdir -p "$font_dir"
        local zip_url="https://github.com/ryanoasis/nerd-fonts/releases/download/v3.0.2/Meslo.zip"
        curl -fsSL "$zip_url" -o "$font_dir/Meslo.zip"
        unzip -o -q "$font_dir/Meslo.zip" -d "$font_dir"
        rm "$font_dir/Meslo.zip"

        # Refresh font cache (if available)
        if command -v fc-cache >/dev/null 2>&1; then
            fc-cache -fv "$font_dir" >/dev/null 2>&1
        fi
        echo "✓ Meslo Nerd Font installed"
    else
        echo "✓ Meslo Nerd Font already installed"
    fi
}

install_fonts

# --- fzf setup (key bindings and fuzzy completion) ---
setup_fzf() {
    if command -v fzf &>/dev/null; then
        echo "📦 Setting up fzf..."
        "$(brew --prefix)/opt/fzf/install" --key-bindings --completion --no-update-rc --no-bash --no-fish
        echo "✓ fzf configured"
    fi
}

setup_fzf

# --- direnv setup ---
setup_direnv() {
    if command -v direnv &>/dev/null; then
        echo "✓ direnv installed (will be hooked in .zshrc)"
    fi
}

setup_direnv

# --- Git Delta Configuration ---
setup_git_delta() {
    if command -v delta &>/dev/null; then
        echo "📦 Configuring git delta..."
        git config --global core.pager "delta"
        git config --global interactive.diffFilter "delta --color-only"
        git config --global delta.navigate "true"
        git config --global delta.light "false"
        git config --global delta.side-by-side "true"
        git config --global merge.conflictstyle "diff3"
        git config --global diff.colorMoved "default"
        echo "✓ Git delta configured"
    fi
}

setup_git_delta

install_tlrd() {
    if command -v tlrd >/dev/null 2>&1; then
        echo "✓ tlrd already installed"
        return 0
    fi

    if command -v brew >/dev/null 2>&1 && brew info tlrd >/dev/null 2>&1; then
        echo "📦 Installing tlrd via Homebrew..."
        brew install tlrd
        return 0
    fi

    if command -v cargo >/dev/null 2>&1; then
        echo "📦 Installing tlrd via cargo..."
        if cargo install --locked tlrd; then
            return 0
        fi
    fi

    echo "⚠ tlrd requires either Homebrew (tlrd formula) or cargo; install manually if needed"
}

install_tlrd

# --- Completion ---
echo ""
echo "✅ Installation complete!"
echo ""
echo "Next steps:"
echo "1. Review ~/zsh_config/.zshrc and adjust settings"
echo "2. Create symlinks:"
echo "   ln -sf ~/zsh_config/.zshrc ~/.zshrc"
echo "   ln -sf ~/zsh_config/.zsh_scripts ~/.zsh_scripts"
echo "3. Source new config: source ~/.zshrc"
echo "4. Benchmark startup: time zsh -i -c exit"
echo ""
echo "Recommended:"
echo "- Review starship config: starship config"
echo "- Test fzf: Ctrl+R (history), Ctrl+T (files), Alt+C (directories)"
echo "- Configure direnv: allow .envrc files with 'direnv allow'"
echo ""

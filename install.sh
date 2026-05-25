#!/usr/bin/env bash
# install.sh — Bootstrap a fresh macOS machine
# Usage: bash ~/.config/install.sh

set -euo pipefail

DOTFILES_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# ─── Colours ─────────────────────────────────────────────────
GREEN='\033[0;32m'; YELLOW='\033[1;33m'; RED='\033[0;31m'; NC='\033[0m'
info()    { echo -e "${GREEN}==>${NC} $*"; }
warn()    { echo -e "${YELLOW}[!]${NC} $*"; }
section() { echo -e "\n${GREEN}─────────────────────────────────────────${NC}"; echo -e "${GREEN} $*${NC}"; echo -e "${GREEN}─────────────────────────────────────────${NC}"; }

# ─── 1. Xcode Command Line Tools ─────────────────────────────
section "Xcode Command Line Tools"
if ! xcode-select -p &>/dev/null; then
  info "Installing Xcode Command Line Tools..."
  xcode-select --install
  echo "Press any key once the installer finishes, then this script will continue."
  read -n1 -s
else
  info "Xcode CLT already installed — skipping"
fi

# ─── 2. Homebrew ─────────────────────────────────────────────
section "Homebrew"
if ! command -v brew &>/dev/null; then
  info "Installing Homebrew..."
  /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"

  # Add brew to PATH for the rest of this script (Apple Silicon default path)
  eval "$(/opt/homebrew/bin/brew shellenv)"
else
  info "Homebrew already installed — updating"
  brew update
fi

# ─── 3. Brew Bundle ──────────────────────────────────────────
section "Installing packages from Brewfile"
info "Running: brew bundle --file=$DOTFILES_DIR/Brewfile"
brew bundle --file="$DOTFILES_DIR/Brewfile" --no-lock

# ─── 4. Shell: link zshrc ────────────────────────────────────
section "Zsh configuration"
ZDOTDIR_EXPORT='export ZDOTDIR="$HOME/.config/zsh"'

if [[ -f "$HOME/.zshenv" ]] && grep -q "ZDOTDIR" "$HOME/.zshenv"; then
  info "ZDOTDIR already set in ~/.zshenv — skipping"
else
  info "Setting ZDOTDIR in ~/.zshenv so zsh loads ~/.config/zsh/.zshrc"
  echo "$ZDOTDIR_EXPORT" >> "$HOME/.zshenv"
fi

# ─── 5. fzf keybindings & completions ────────────────────────
section "fzf"
if command -v fzf &>/dev/null; then
  info "Installing fzf shell integration..."
  "$(brew --prefix)/opt/fzf/install" --key-bindings --completion --no-update-rc
else
  warn "fzf not found — skipping shell integration"
fi

# ─── 6. TPM (Tmux Plugin Manager) ────────────────────────────
section "Tmux Plugin Manager (TPM)"
TPM_DIR="$HOME/.config/tmux/plugins/tpm"
if [[ -d "$TPM_DIR" ]]; then
  info "TPM already installed — skipping"
else
  info "Cloning TPM..."
  git clone https://github.com/tmux-plugins/tpm "$TPM_DIR"
  info "TPM installed. Open tmux and press prefix + I to install plugins."
fi

# ─── 7. NVM default Node ─────────────────────────────────────
section "NVM — install latest LTS"
export NVM_DIR="$HOME/.nvm"
if [[ -s "$(brew --prefix nvm)/nvm.sh" ]]; then
  # shellcheck disable=SC1090
  source "$(brew --prefix nvm)/nvm.sh"
  if ! nvm ls --no-colors 2>/dev/null | grep -q "lts"; then
    info "Installing Node LTS via nvm..."
    nvm install --lts
    nvm alias default lts/*
  else
    info "Node LTS already installed via nvm — skipping"
  fi
else
  warn "nvm not found — skipping Node LTS install"
fi

# ─── Done ────────────────────────────────────────────────────
section "All done! 🎉"
cat <<'EOF'

Next steps:
  1. Restart your terminal (or run: source ~/.zshenv)
  2. Open tmux and press  prefix + I  to install tmux plugins
  3. Open nvim — lazy.nvim will auto-install plugins on first launch

EOF

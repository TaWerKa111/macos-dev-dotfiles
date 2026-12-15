#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
TS="$(date +%Y%m%d-%H%M%S)"

DO_BREW=0
DO_ZSH=0
DO_GIT=0
DO_GHOSTTY=0
DO_ATUIN=0
DO_NVIM=0
ANY=0

for arg in "$@"; do
  case "$arg" in
    --all) DO_BREW=1; DO_ZSH=1; DO_GIT=1; DO_GHOSTTY=1; DO_ATUIN=1; DO_NVIM=1; ANY=1 ;;
    --brew) DO_BREW=1; ANY=1 ;;
    --zsh) DO_ZSH=1; ANY=1 ;;
    --git) DO_GIT=1; ANY=1 ;;
    --ghostty) DO_GHOSTTY=1; ANY=1 ;;
    --atuin) DO_ATUIN=1; ANY=1 ;;
    --nvim) DO_NVIM=1; ANY=1 ;;
    -h|--help)
      cat <<'EOF'
Usage: ./install.sh [options]

Options (default: --all):
  --all       Install Homebrew packages + all dotfiles below
  --brew      Run 'brew bundle' from Brewfile
  --zsh       Install Oh My Zsh plugins, ~/.zshrc, ~/.p10k.zsh
  --git       Install ~/.gitconfig (preserving existing user.name/email) and ~/.gitignore
  --ghostty   Install Ghostty config
  --atuin     Install Atuin config
  --nvim      Install modular Neovim config (~/.config/nvim)
EOF
      exit 0
      ;;
    *)
      echo "Unknown option: $arg" >&2
      exit 1
      ;;
  esac
done

if [[ "$ANY" -eq 0 ]]; then
  DO_BREW=1; DO_ZSH=1; DO_GIT=1; DO_GHOSTTY=1; DO_ATUIN=1; DO_NVIM=1
fi

backup_copy() {
  local src="$1"
  local dst="$2"
  mkdir -p "$(dirname "$dst")"
  if [[ -f "$dst" && ! -L "$dst" ]]; then
    cp "$dst" "${dst}.bak-${TS}"
    echo "[backup] $dst -> ${dst}.bak-${TS}"
  fi
  cp "$src" "$dst"
}

if [[ "$DO_BREW" -eq 1 ]]; then
  if ! command -v brew >/dev/null 2>&1; then
    echo "[brew] Installing Homebrew..."
    /bin/bash -c "$(curl -fsSL https://raw.githubusercontent.com/Homebrew/install/HEAD/install.sh)"
    eval "$(/opt/homebrew/bin/brew shellenv zsh)"
  fi
  echo "[brew] Installing packages from Brewfile..."
  brew bundle --file="$ROOT_DIR/Brewfile"
fi

if [[ "$DO_ZSH" -eq 1 ]]; then
  if [[ ! -d "$HOME/.oh-my-zsh" ]]; then
    RUNZSH=no CHSH=no KEEP_ZSHRC=yes sh -c "$(curl -fsSL https://raw.githubusercontent.com/ohmyzsh/ohmyzsh/master/tools/install.sh)" || true
  fi
  ZSH_CUSTOM="${ZSH_CUSTOM:-$HOME/.oh-my-zsh/custom}"
  [[ -d "$ZSH_CUSTOM/plugins/zsh-autosuggestions" ]] || \
    git clone https://github.com/zsh-users/zsh-autosuggestions "$ZSH_CUSTOM/plugins/zsh-autosuggestions"
  [[ -d "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting" ]] || \
    git clone https://github.com/zsh-users/zsh-syntax-highlighting "$ZSH_CUSTOM/plugins/zsh-syntax-highlighting"

  backup_copy "$ROOT_DIR/zsh/.zshrc" "$HOME/.zshrc"
  backup_copy "$ROOT_DIR/zsh/.p10k.zsh" "$HOME/.p10k.zsh"
fi

if [[ "$DO_GIT" -eq 1 ]]; then
  OLD_NAME="$(git config --global user.name 2>/dev/null || true)"
  OLD_EMAIL="$(git config --global user.email 2>/dev/null || true)"
  backup_copy "$ROOT_DIR/git/.gitconfig" "$HOME/.gitconfig"
  backup_copy "$ROOT_DIR/git/.gitignore" "$HOME/.gitignore"
  [[ -n "$OLD_NAME" ]] && git config --global user.name "$OLD_NAME"
  [[ -n "$OLD_EMAIL" ]] && git config --global user.email "$OLD_EMAIL"
fi

if [[ "$DO_GHOSTTY" -eq 1 ]]; then
  backup_copy "$ROOT_DIR/ghostty/config.ghostty" \
    "$HOME/Library/Application Support/com.mitchellh.ghostty/config.ghostty"
fi

if [[ "$DO_ATUIN" -eq 1 ]]; then
  backup_copy "$ROOT_DIR/atuin/config.toml" "$HOME/.config/atuin/config.toml"
fi

if [[ "$DO_NVIM" -eq 1 ]]; then
  if [[ -d "$HOME/.config/nvim" ]]; then
    mv "$HOME/.config/nvim" "$HOME/.config/nvim.bak-${TS}"
    echo "[backup] ~/.config/nvim -> ~/.config/nvim.bak-${TS}"
  fi
  mkdir -p "$HOME/.config/nvim"
  cp -R "$ROOT_DIR/nvim/." "$HOME/.config/nvim/"
fi

echo ""
echo "[done] Installation complete! Restart your terminal or run: exec zsh"

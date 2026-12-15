# Powerlevel10k instant prompt (must stay near top of ~/.zshrc)
if [[ -r "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh" ]]; then
  source "${XDG_CACHE_HOME:-$HOME/.cache}/p10k-instant-prompt-${(%):-%n}.zsh"
fi

if [[ ! -t 1 ]]; then
  POWERLEVEL9K_DISABLE_GITSTATUS=true
fi

export ZSH="$HOME/.oh-my-zsh"
ZSH_THEME="robbyrussell"
plugins=(git zsh-autosuggestions zsh-syntax-highlighting)

if [[ -r "$ZSH/oh-my-zsh.sh" ]]; then
  source "$ZSH/oh-my-zsh.sh"
fi

path_prepend() {
  [[ -d "$1" ]] || return
  case ":$PATH:" in
    *":$1:"*) ;;
    *) PATH="$1:$PATH" ;;
  esac
}

path_prepend "$HOME/.local/bin"
path_prepend "/opt/homebrew/bin"
export PATH

export EDITOR="nvim"
export VISUAL="nvim"
export PAGER="less"
export BAT_PAGER="less -R"
export LESS="-FRX"

# Powerlevel10k (Homebrew)
if [[ -t 1 && -r /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme ]]; then
  source /opt/homebrew/share/powerlevel10k/powerlevel10k.zsh-theme
  [[ ! -f ~/.p10k.zsh ]] || source ~/.p10k.zsh
fi

# Modern CLI aliases
command -v eza >/dev/null 2>&1 && {
  alias ls='eza --group-directories-first --icons'
  alias ll='eza -la --group-directories-first --icons --git'
  alias tree='eza --tree --level=2 --icons'
}
command -v bat >/dev/null 2>&1 && alias cat='bat'
command -v fd >/dev/null 2>&1 && alias find='fd'
command -v rg >/dev/null 2>&1 && alias grep='rg'
command -v nvim >/dev/null 2>&1 && { alias vim='nvim'; alias vi='nvim'; }
command -v lazygit >/dev/null 2>&1 && alias lg='lazygit'
command -v lazydocker >/dev/null 2>&1 && alias lzd='lazydocker'

alias gs='git status --short --branch'
alias gd='git diff'
alias gds='git diff --staged'
alias tldr='tldr --quiet'
alias ports='/usr/sbin/lsof -nP -iTCP -sTCP:LISTEN'

# Interactive tools
command -v zoxide >/dev/null 2>&1 && eval "$(zoxide init zsh)"
if [[ -t 0 && -t 1 ]] && command -v fzf >/dev/null 2>&1; then
  source <(fzf --zsh)
fi
command -v direnv >/dev/null 2>&1 && eval "$(direnv hook zsh)"
if [[ -t 0 && -t 1 ]] && command -v atuin >/dev/null 2>&1; then
  eval "$(atuin init zsh)"
fi
if [[ -t 0 && -t 1 ]] && command -v mise >/dev/null 2>&1; then
  eval "$(mise activate zsh)"
fi

# Interactive git worktree switcher using fzf
function wtgo() {
  local selected
  git rev-parse --git-dir >/dev/null || return 1
  selected=$(git worktree list --porcelain -z | while IFS= read -r -d "" record; do
    [[ "$record" == "worktree "* ]] && printf '%s\0' "${record#worktree }"
  done | fzf --read0 --no-multi --prompt='Worktree > ' --query="${1:-}") || return 1
  [[ -d "$selected" ]] && builtin cd -- "$selected"
}

# Optional machine-local overrides (keep secrets/tokens here, never in git)
[[ -r "$HOME/.zshrc.local" ]] && source "$HOME/.zshrc.local"

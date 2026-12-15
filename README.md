# macos-dev-dotfiles

Современная разработческая среда для **macOS (Apple Silicon)**: `Brewfile`, `Ghostty`, `Zsh` + `Powerlevel10k` + `fzf` worktree switcher, `Git` (`delta` + `difftastic`), `Atuin` и модульный `Neovim` (`lazy.nvim`).

> Clean, opinionated macOS developer starter kit — zero hardcoded usernames, tokens, or emails. Pairs well with **[handy-ru-mlx](https://github.com/TaWerKa111/handy-ru-mlx)** for 100% local Russian/English voice dictation on Apple Silicon.

## Что внутри

- **[`Brewfile`](Brewfile)** — подобранный набор CLI и GUI-утилит:
  - CLI: `eza`, `bat`, `fd`, `ripgrep`, `fzf`, `zoxide`, `atuin`, `git-delta`, `difftastic`, `lazygit`, `lazydocker`, `direnv`, `mise`, `uv`, `pnpm`, `gh`, `neovim`, `tmux`, `just`, `ast-grep`, `gitleaks`, `git-spice`, `hyperfine`, `shellcheck`, `shfmt`
  - GUI: `ghostty`, `handy`, `devtoys`, `db-browser-for-sqlite`, `maccy`, `monitorcontrol`, `stats`, `qlmarkdown`, `syntax-highlight`, `keka`, `iina`, `obsidian`, `pearcleaner`, `latest`, `lulu`
- **[`zsh/.zshrc`](zsh/.zshrc) & [`zsh/.p10k.zsh`](zsh/.p10k.zsh)** — Oh My Zsh, `zsh-autosuggestions`, `zsh-syntax-highlighting`, Powerlevel10k, современные алиасы (`ls`/`ll`/`tree`/`cat`/`find`/`grep`/`lg`/`lzd`/`ports`) и функция `wtgo` для быстрого переключения между `git worktree` через `fzf`. Поддерживает `~/.zshrc.local` для локальных секретов/переопределений.
- **[`git/.gitconfig`](git/.gitconfig) & [`git/.gitignore`](git/.gitignore)** — `delta` pager, структурный diff через `difftastic` (`git dft`, `git dlog`, `git dshow`), `zdiff3`, `rerere`, `histogram`, `autoSetupRemote`, `fetch.prune` и глобальный `.gitignore` с учётом локальных конфигов AI-агентов (`.claude`, `.codex`, `.env`, `.venv*`).
- **[`ghostty/config.ghostty`](ghostty/config.ghostty)** — Catppuccin Mocha, Menlo 14, левый Option как Alt (правый остаётся под macOS-ввод), `window-save-state = always`, 64 MB scrollback.
- **[`atuin/config.toml`](atuin/config.toml)** — настройка умной истории команд.
- **[`nvim/`](nvim/)** — модульная конфигурация Neovim на `lazy.nvim` (LSP, Treesitter, автодополнение, отладка, тесты, форматирование, AI-интеграция).

## Установка

```bash
git clone https://github.com/TaWerKa111/macos-dev-dotfiles.git
cd macos-dev-dotfiles
./install.sh
```

Установка выборочно (существующие файлы автоматически бэкапятся в `*.bak-YYYYMMDD-HHMMSS`, а `git user.name` и `user.email` сохраняются):

```bash
./install.sh --brew
./install.sh --zsh --git --ghostty --atuin --nvim
```

После установки на новом Mac задайте имя и email для Git:

```bash
git config --global user.name "Your Name"
git config --global user.email "you@example.com"
```

## См. также

- **[handy-ru-mlx](https://github.com/TaWerKa111/handy-ru-mlx)** — локальный голосовой ввод (Handy + GigaAM v2 + Qwen3-4B MLX + словарь IT-терминов для разработчиков).

## Лицензия

[MIT](LICENSE)

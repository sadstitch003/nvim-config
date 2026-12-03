# My Neovim IDE

Neovim 0.12+ setup for Windows and macOS, based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), using the built-in `vim.pack` plugin manager.
VS Code-like editor for Go, Rust, TypeScript (Next.js, React Native, Tailwind), Python, PHP, C/C++, C#, Swift and Kotlin, with terminals for CLI AI agents.

## Docs

| File | Use it for |
|---|---|
| [SETUP.md](SETUP.md) | Installing, checking, syncing devices, fixing problems |
| [GUIDE.md](GUIDE.md) | All features and how to use them |
| [CHEATSHEET.md](CHEATSHEET.md) | Quick answers, all keys, plugins, languages |

In Neovim: `Space ?`

## Quick install

```powershell
# Windows
git clone https://github.com/sadstitch003/nvim-config.git "$env:LOCALAPPDATA\nvim"
```
```sh
# macOS
git clone https://github.com/sadstitch003/nvim-config.git ~/.config/nvim
```
Install the requirements in [SETUP.md](SETUP.md) first. Run `nvim`, wait for installs, restart.

## Layout

```
init.lua                  core: options, search, code help, completion, formatting, syntax
lua/custom/languages.lua  languages
lua/custom/ide.lua        UI: theme, file tree, tabs, outline, start screen, docs
lua/custom/extra.lua      tools: terminals, sessions, database, git, debugger, AI
lua/kickstart/health.lua  :checkhealth kickstart
nvim-pack-lock.json       plugin versions
```

Kept on each machine, outside this repo: DB connections, sessions, undo history, installed tools.

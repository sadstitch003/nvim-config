# My Neovim IDE

Cross-platform (Windows + macOS) Neovim 0.12+ setup based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim), using the built-in `vim.pack` plugin manager.
It's a VS Code-like editor for Go, Rust, TypeScript (Next.js, React Native, Tailwind), Python, PHP, C/C++, C#, Swift and Kotlin, built to work alongside CLI AI agents.

## Docs

| File | Read it when... |
|---|---|
| [SETUP.md](SETUP.md) | Installing on a new PC/Mac, checking it works, fixing problems, syncing devices |
| [GUIDE.md](GUIDE.md) | Learning what's included and how to do things (open project, search, git, debug, DB, notes...) |
| [CHEATSHEET.md](CHEATSHEET.md) | Quickly looking up a key, or which plugin does what |

## Quick install

```powershell
# Windows
git clone https://github.com/sadstitch003/nvim-config.git "$env:LOCALAPPDATA\nvim"
```
```sh
# macOS
git clone https://github.com/sadstitch003/nvim-config.git ~/.config/nvim
```
Install the requirements in [SETUP.md](SETUP.md) first, run `nvim`, wait for installs to finish, then restart it.

## Layout

```
init.lua                  core: options, LSP, completion, formatting, treesitter, search
lua/custom/languages.lua  add / remove languages here
lua/custom/ide.lua        UI: theme, file tree, tabs, outline, editing helpers
lua/custom/extra.lua      tools: terminals, sessions, DB, git, debugger, AI
lua/kickstart/health.lua  :checkhealth kickstart
nvim-pack-lock.json       pinned plugin versions (same on every device)
```

Private data (DB connections, sessions, undo history, installed tools) stays in Neovim's data folder, outside this repo.

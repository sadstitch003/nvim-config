# Neovim IDE Configuration

This repository is a Neovim configuration that turns Neovim into a VS Code-style development environment. It runs on Windows and macOS from the same files, and is built for working alongside command-line AI agents in built-in terminals.

It supports Go, Rust, JavaScript and TypeScript (including Next.js, React Native and Tailwind CSS), Python, PHP, C and C++, C#, Swift, and Kotlin. Each language activates automatically on any machine where its toolchain is installed.

The configuration requires Neovim 0.12 or later. It is based on [kickstart.nvim](https://github.com/nvim-lua/kickstart.nvim) and uses Neovim's built-in plugin manager, `vim.pack`.

## Documentation

| Document | Contents |
|---|---|
| [SETUP.md](SETUP.md) | Installing the configuration on a new machine, verifying it, keeping machines in sync, and troubleshooting |
| [GUIDE.md](GUIDE.md) | What each feature does and how to use it day to day |
| [CHEATSHEET.md](CHEATSHEET.md) | Quick answers to common tasks, every key binding, and the full plugin and language reference |

Inside Neovim, press `Space ?` to open any of these documents.

## Installation

Install the required tools listed in [SETUP.md](SETUP.md), then clone this repository into Neovim's configuration folder:

```powershell
# Windows
git clone https://github.com/sadstitch003/nvim-config.git "$env:LOCALAPPDATA\nvim"
```

```sh
# macOS
git clone https://github.com/sadstitch003/nvim-config.git ~/.config/nvim
```

The first time Neovim starts, it installs all plugins and language tools. Restart Neovim once the installation finishes.

## Configuration files

| File | Purpose |
|---|---|
| `init.lua` | Core editor settings and the core plugins: search, language servers, autocompletion, formatting, and syntax highlighting |
| `lua/custom/languages.lua` | The list of supported languages. Each entry defines a language's server, formatter, tools, and the toolchain it requires |
| `lua/custom/ide.lua` | The interface: theme, file explorer, file tabs, outline, editing helpers, start screen, and the docs menu |
| `lua/custom/extra.lua` | Workflow tools: terminals, sessions, database client, Git, debugger, and AI autocompletion |
| `lua/kickstart/health.lua` | Extra system checks shown by `:checkhealth kickstart` |
| `nvim-pack-lock.json` | Exact plugin versions, so every machine installs the same versions |

Some data is stored per machine in Neovim's data folder and is never committed to this repository: database connections, sessions, undo history, and tools installed by Mason.

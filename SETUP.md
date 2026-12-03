# Setup Guide

Install on a new machine (Windows or macOS), check it works, fix problems.

---

## 1. Install the requirements

### Windows (PowerShell)
```powershell
# Required
winget install Neovim.Neovim Git.Git BurntSushi.ripgrep.MSVC sharkdp.fd tree-sitter.tree-sitter-cli
winget install OpenJS.NodeJS.LTS
winget install JesseDuffield.lazygit
winget install zig.zig
winget install ezwinports.make --scope user

# Languages (install what you use)
winget install GoLang.Go
winget install Rustlang.Rustup
winget install Python.Python.3.12
winget install Microsoft.OpenJDK.21         # Kotlin
winget install Microsoft.DotNet.SDK.9       # C#
winget install LLVM.LLVM                    # C / C++
# Swift: https://www.swift.org/install/windows/
```

Font: download JetBrainsMono Nerd Font from https://www.nerdfonts.com and install it.

Windows Terminal settings:
- Font: Settings, Defaults, Appearance, Font face: JetBrainsMono Nerd Font.
- Paste: Settings, Actions, Paste, delete the `Ctrl+V` key. Paste with `Ctrl+Shift+V`.

### macOS (Homebrew)
```sh
xcode-select --install
brew install neovim ripgrep fd tree-sitter-cli lazygit node
brew install --cask font-jetbrains-mono-nerd-font

# Languages (install what you use)
brew install go python
brew install rustup && rustup-init
brew install openjdk@21                   # Kotlin
brew install --cask dotnet-sdk            # C#
# Swift and C/C++ come with Xcode
```

Terminal settings (font and Option key):
- Terminal.app: Settings, Profiles, Text, Font: JetBrainsMono Nerd Font. Then Profiles, Keyboard: tick "Use Option as Meta key".
- iTerm2: Settings, Profiles, Text, Font: JetBrainsMono Nerd Font. Then Profiles, Keys: set "Left Option key" to Esc+.
- Ghostty: add to `~/.config/ghostty/config`:
  ```
  font-family = JetBrainsMono Nerd Font
  macos-option-as-alt = true
  ```

F keys: press `fn` with the F key, or use the `Space d` debug keys. To use `F11` in Neovim, turn off Show Desktop in System Settings, Keyboard, Keyboard Shortcuts, Mission Control.

---

## 2. Clone the config

Rename any existing config folder first (e.g. to `nvim.bak`).

**Windows**
```powershell
git clone https://github.com/sadstitch003/nvim-config.git "$env:LOCALAPPDATA\nvim"
```
**macOS**
```sh
git clone https://github.com/sadstitch003/nvim-config.git ~/.config/nvim
```

---

## 3. First launch

1. Run `nvim`. Plugins install.
2. Wait for Mason to install the language servers. Watch with `:Mason`.
3. Quit with `:qa` and run `nvim` again.

---

## 4. Checklist

| Check | How | Expected |
|---|---|---|
| Startup | Run `:messages` | Empty or info only |
| Health | `:checkhealth` | No ERROR lines. WARNING lines for Java, Ruby, PHP, make, trash are fine |
| Icons | `\` | File icons in the tree |
| Theme | Look | Catppuccin Mocha (dark) |
| Language servers | Open a `.go` or `.ts` file, run `:checkhealth vim.lsp` | `gopls` or `ts_ls` active |
| Tools | `:Mason` | Language servers installed |
| Format on save | Break the indentation in a `.go` / `.ts` file, `:w` | Fixed |
| Search | `Space s f` | File picker opens |
| Git UI | `Space g g` | LazyGit opens |
| Terminal | `Space t` | Terminal opens at the bottom |
| AI (optional) | Set a key (section 5), `Space a i`, type | Grey suggestions appear |

---

## 5. Optional: AI autocomplete keys

Set one provider, then restart the terminal. Keep keys out of this repo.

**Windows**
```powershell
setx MOONSHOT_API_KEY "sk-..."                                   # Kimi (default)
# Claude:
setx MINUET_PROVIDER "claude";      setx ANTHROPIC_API_KEY "sk-ant-..."
# OpenRouter:
setx MINUET_PROVIDER "openrouter";  setx OPENROUTER_API_KEY "sk-or-..."
```
**macOS** (add to `~/.zshrc`)
```sh
export MOONSHOT_API_KEY="sk-..."
# export MINUET_PROVIDER=claude      ANTHROPIC_API_KEY="sk-ant-..."
# export MINUET_PROVIDER=openrouter  OPENROUTER_API_KEY="sk-or-..."
```
Other model: set `MINUET_MODEL`.

---

## 6. Sync between devices

| Task | Do this |
|---|---|
| Get changes from another device | `git pull` in the config folder, restart Neovim, run `:lua vim.pack.update(nil, { target = 'lockfile' })`, confirm with `:write` |
| Update plugins | `:lua vim.pack.update()`, confirm with `:write`, commit `nvim-pack-lock.json` |
| Update language servers | `:Mason`, press `U` |
| After editing the config | Restart Neovim |

Synced by git: the config and plugin versions.
Local to each machine: installed plugins, Mason tools, DB connections, sessions, undo history.

---

## 7. Troubleshooting

| Problem | Fix |
|---|---|
| Icons show as boxes | Set the Nerd Font in your terminal (section 1) |
| A language has no autocomplete | Install its toolchain (`go version`, `node -v`, `cargo -V`), restart, check `:Mason` |
| `prettier` / `rustfmt` not found | Install Node / rustup, restart |
| No syntax colors for a file type | `:TSInstall <language>` |
| `Space g g` does nothing | Install lazygit |
| Broken after a plugin update | `git checkout nvim-pack-lock.json`, then `:lua vim.pack.update(nil, { target = 'lockfile' })` |
| Start fresh | Delete the data folder (Windows `%LOCALAPPDATA%\nvim-data`, Mac `~/.local/share/nvim`), open Neovim |
| See recent errors | `:messages` |

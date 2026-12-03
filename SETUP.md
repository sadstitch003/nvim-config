# Setup Guide

How to install this config on a new machine (Windows or macOS), check it works, and fix common problems.

---

## 1. Install the requirements

### Windows (PowerShell)
```powershell
# Required
winget install Neovim.Neovim Git.Git BurntSushi.ripgrep.MSVC sharkdp.fd tree-sitter.tree-sitter-cli
winget install OpenJS.NodeJS.LTS          # needed by Mason + JS/TS tools
winget install JesseDuffield.lazygit      # git UI (<leader>gg)
winget install zig.zig                    # C compiler for syntax parsers + fast search
winget install ezwinports.make --scope user   # builds the fast search sorter

# Languages you use (install only what you need)
winget install GoLang.Go
winget install Rustlang.Rustup            # then run: rustup default stable
winget install Python.Python.3.12
winget install Microsoft.OpenJDK.21         # Kotlin / KMP
winget install Microsoft.DotNet.SDK.9       # C# (the SDK, not just the runtime)
winget install LLVM.LLVM                    # C / C++ (clang)
# Swift on Windows: https://www.swift.org/install/windows/
```
- **C compiler:** syntax parsers need one. Install *Visual Studio Build Tools* (choose "Desktop development with C++") or run `winget install zig.zig`.
- **Nerd Font:** download *JetBrainsMono Nerd Font* from https://www.nerdfonts.com, install it, then choose it as the font in Windows Terminal (Settings, Defaults, Appearance, Font face).

### macOS (Homebrew)
```sh
xcode-select --install                    # C compiler + git
brew install neovim ripgrep fd tree-sitter-cli lazygit node
brew install --cask font-jetbrains-mono-nerd-font

# Languages you use
brew install go python
brew install rustup && rustup-init
brew install openjdk@21                   # Kotlin / KMP (Swift + C/C++ come with Xcode)
brew install --cask dotnet-sdk            # C#
```
Set the font in your terminal app as well. Neovim's icons only show with a Nerd Font, and the font is a setting of the terminal, not of this repo.

- Terminal.app: open Settings, go to Profiles, then Text, and set the font to JetBrainsMono Nerd Font.
- iTerm2: open Settings, go to Profiles, then Text, and set the font to JetBrainsMono Nerd Font.
- Ghostty: add `font-family = JetBrainsMono Nerd Font` to `~/.config/ghostty/config`.
- Windows Terminal: open Settings, go to Defaults, then Appearance, and set Font face to JetBrainsMono Nerd Font.

Mac only: turn on "Option as Meta" so the `Alt` keys (move lines, AI accept) work:

- Terminal.app: open Settings, go to Profiles, then Keyboard, and tick "Use Option as Meta key".
- iTerm2: open Settings, go to Profiles, then Keys, and set "Left Option key" to Esc+.
- Ghostty: add `macos-option-as-alt = true` to `~/.config/ghostty/config`.

Mac F keys: press `fn` with the F key, or use the `Space d` debug keys instead. macOS uses `F11` for Show Desktop; turn that off in System Settings, Keyboard, Keyboard Shortcuts, Mission Control if you want `F11` in Neovim.

Windows Terminal only: remove its `Ctrl+V` paste shortcut (Settings, Actions, find Paste, delete the `Ctrl+V` key) so `Ctrl-v` reaches Neovim for block selection, like on Mac. Paste in the terminal with `Ctrl+Shift+V` instead. Inside Neovim, `p` pastes from the system clipboard.

---

## 2. Clone the config

**Windows**
```powershell
git clone https://github.com/sadstitch003/nvim-config.git "$env:LOCALAPPDATA\nvim"
```
**macOS**
```sh
git clone https://github.com/sadstitch003/nvim-config.git ~/.config/nvim
```
If a config folder already exists, rename it first (for example to `nvim.bak`).

---

## 3. First launch

1. Run `nvim`. Plugins download on their own; this takes a minute.
2. Wait for Mason to finish installing language servers. Progress shows at the bottom right. Run `:Mason` to watch.
3. **Quit (`:qa`) and open `nvim` again.** Everything is active from now on.

---

## 4. Checklist: is everything working?

| Check | How | Expected |
|---|---|---|
| No startup errors | Open `nvim`, run `:messages` | Empty, or only info messages |
| Health | `:checkhealth` | No ERROR lines. WARNING lines about Java, Ruby, PHP, make or trash are fine |
| Icons | Press `\` | File tree shows file icons, not boxes |
| Theme | Look at it | Dark purple-ish Catppuccin Mocha |
| Language servers | Open a `.go` / `.ts` file, run `:checkhealth vim.lsp` | Lists `gopls` / `ts_ls` as active |
| Tools installed | `:Mason` | Your language servers show as installed |
| Format on save | Mess up indentation in a `.go`/`.ts` file, then `:w` | Gets fixed |
| Search | `Space s f` | File picker opens |
| Git UI | `Space g g` | LazyGit opens (if it says not found, install lazygit) |
| Terminal | `Space t` | Terminal opens at the bottom |
| AI (optional) | Set API key (below), `Space a i` in a code file, start typing | Grey suggestion text appears |

---

## 5. Optional: AI autocomplete keys

Set **one** provider. Restart your terminal afterwards.

**Windows**
```powershell
setx MOONSHOT_API_KEY "sk-..."                                   # Kimi (default)
# or Claude:
setx MINUET_PROVIDER "claude";      setx ANTHROPIC_API_KEY "sk-ant-..."
# or OpenRouter:
setx MINUET_PROVIDER "openrouter";  setx OPENROUTER_API_KEY "sk-or-..."
```
**macOS** (add to `~/.zshrc`)
```sh
export MOONSHOT_API_KEY="sk-..."
# export MINUET_PROVIDER=claude      ANTHROPIC_API_KEY="sk-ant-..."
# export MINUET_PROVIDER=openrouter  OPENROUTER_API_KEY="sk-or-..."
```
Optional: `MINUET_MODEL` picks a specific model. Never put keys inside this repo.

---

## 6. Keeping devices in sync

| Task | Do this |
|---|---|
| Pull changes made on another device | In the config folder run `git pull`. Restart nvim, run `:lua vim.pack.update(nil, { target = 'lockfile' })` and confirm with `:write`. This matches plugin versions to the other device |
| Update all plugins | Run `:lua vim.pack.update()`, review the list, confirm with `:write`, then commit `nvim-pack-lock.json` |
| Update language servers | Open `:Mason` and press `U` |
| After changing config | Restart nvim (simplest and safest) |

What syncs through git: all config + pinned plugin versions.
What stays local per machine (in Neovim's data folder): installed plugins, Mason tools, DB connections, sessions, undo history.

---

## 7. Troubleshooting

| Problem | Fix |
|---|---|
| Icons are boxes / `?` | Terminal isn't using a Nerd Font (step 1) |
| A language has no autocomplete / errors | Is the language installed (`go version`, `node -v`, `cargo -V`)? Restart nvim and check `:Mason` to confirm the server installed. Languages without their tool are skipped on purpose |
| `prettier` / `rustfmt` not found | Install Node / rustup, restart nvim |
| Syntax colors missing for a file type | `:TSInstall <language>` (needs tree-sitter CLI + C compiler) |
| `<leader>gg` does nothing | Install `lazygit` |
| Something broke after a plugin update | `git checkout nvim-pack-lock.json`, then `:lua vim.pack.update(nil, { target = 'lockfile' })` |
| Start completely fresh | Delete the data folder: Windows `%LOCALAPPDATA%\nvim-data`, macOS `~/.local/share/nvim`, then open nvim again |
| See recent errors | `:messages` |

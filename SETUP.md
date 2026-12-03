# Setup Guide

This guide covers installing the configuration on a new Windows or macOS machine, verifying that it works, keeping several machines in sync, and fixing common problems.

## Requirements

The configuration depends on a few programs outside Neovim. The core tools are required on every machine. Language toolchains are only needed for the languages you use; the configuration detects them at startup and enables each language automatically when its toolchain is present.

### Core tools

| Tool | Purpose |
|---|---|
| Neovim 0.12+ | The editor |
| Git | Downloads plugins and runs Git features |
| ripgrep and fd | Fast text and file search |
| tree-sitter CLI and a C compiler | Build the syntax highlighting parsers |
| Node.js | Required by several language servers and formatters |
| lazygit | The Git interface opened with `Space g g` |
| A Nerd Font | Provides the icons used in the file explorer, tabs, and status bar |
| make and Zig (optional, Windows) | Build a faster sorting engine for search results. On macOS, the Xcode command line tools provide everything needed |

### Language toolchains

| Language | Toolchain |
|---|---|
| Go | Go |
| Rust | Rust, installed with rustup |
| JavaScript / TypeScript | Node.js |
| Python | Python 3 |
| PHP | PHP |
| C / C++ | A C/C++ compiler (Clang, GCC or MSVC) or CMake |
| C# | .NET SDK (the runtime alone is not enough) |
| Swift | Swift toolchain (included with Xcode on macOS) |
| Kotlin | Java Development Kit (JDK) |

## Installing on Windows

Run these commands in PowerShell.

1. Install the core tools:

   ```powershell
   winget install Neovim.Neovim Git.Git BurntSushi.ripgrep.MSVC sharkdp.fd tree-sitter.tree-sitter-cli
   winget install OpenJS.NodeJS.LTS JesseDuffield.lazygit
   ```

2. Install a C compiler. Download Build Tools for Visual Studio from https://visualstudio.microsoft.com/downloads/ and select the "Desktop development with C++" workload during installation. If Visual Studio is already installed with that workload, skip this step. The compiler builds the syntax highlighting parsers and is also required by Rust.

3. Optional: install make and Zig to build the faster search sorter:

   ```powershell
   winget install zig.zig
   winget install ezwinports.make --scope user
   ```

4. Install the toolchains for the languages you use:

   ```powershell
   winget install GoLang.Go
   winget install Rustlang.Rustup
   winget install Python.Python.3.12
   winget install Microsoft.OpenJDK.21      # Kotlin
   winget install Microsoft.DotNet.SDK.9    # C#
   winget install LLVM.LLVM                 # C / C++
   ```

   For Swift, follow the installer at https://www.swift.org/install/windows/.

5. Download JetBrainsMono Nerd Font from https://www.nerdfonts.com and install it.

6. Configure Windows Terminal:
   - Set the font: open Settings, then Defaults, then Appearance, and set Font face to JetBrainsMono Nerd Font.
   - Free the `Ctrl+V` key for Neovim: open Settings, then Actions, find Paste, and delete its `Ctrl+V` shortcut. Neovim uses `Ctrl+V` for block selection. Paste in the terminal with `Ctrl+Shift+V` instead.

## Installing on macOS

Run these commands in a terminal. They use [Homebrew](https://brew.sh).

1. Install Apple's command line tools, which include Git and a C compiler:

   ```sh
   xcode-select --install
   ```

2. Install the core tools and the font:

   ```sh
   brew install neovim ripgrep fd tree-sitter-cli lazygit node
   brew install --cask font-jetbrains-mono-nerd-font
   ```

3. Install the toolchains for the languages you use:

   ```sh
   brew install go python
   brew install rustup && rustup-init
   brew install openjdk@21                # Kotlin
   brew install --cask dotnet-sdk         # C#
   ```

   Swift and C/C++ compilers come with Xcode.

4. Configure your terminal app. Set the font to JetBrainsMono Nerd Font, and make the Option key act as Alt so Neovim's `Alt` shortcuts work:

   | Terminal | Font | Option key as Alt |
   |---|---|---|
   | Terminal.app | Settings, Profiles, Text, Font | Settings, Profiles, Keyboard, enable "Use Option as Meta key" |
   | iTerm2 | Settings, Profiles, Text, Font | Settings, Profiles, Keys, set "Left Option key" to Esc+ |
   | Ghostty | Add `font-family = JetBrainsMono Nerd Font` to `~/.config/ghostty/config` | Add `macos-option-as-alt = true` to the same file |

5. Optional: macOS assigns `F11` to Show Desktop. To use `F11` in the debugger, disable that shortcut in System Settings, Keyboard, Keyboard Shortcuts, Mission Control. Otherwise, use the `Space d` debugger keys, which need no function keys.

## Installing the configuration

1. If a Neovim configuration already exists, rename its folder (for example to `nvim.bak`).

2. Clone the repository:

   ```powershell
   # Windows
   git clone https://github.com/sadstitch003/nvim-config.git "$env:LOCALAPPDATA\nvim"
   ```

   ```sh
   # macOS
   git clone https://github.com/sadstitch003/nvim-config.git ~/.config/nvim
   ```

3. Start Neovim with `nvim`. On the first launch, Neovim:
   - Installs every plugin at the version recorded in `nvim-pack-lock.json`.
   - Starts installing language servers, formatters, and debuggers through Mason, the built-in tool installer. Progress appears in the lower right corner, and `:Mason` shows the full list.
   - Opens this setup guide.

4. When Mason finishes, quit with `:qa` and start Neovim again. All features are active from this point.

## Verifying the installation

Use this checklist after the first restart.

| Check | How to check | Expected result |
|---|---|---|
| Startup | Run `:messages` | No error messages |
| Health | Run `:checkhealth` | No ERROR lines. Warnings about languages you do not use (Java, Ruby, PHP), `make`, or `trash` can be ignored |
| Icons | Press `\` to open the file explorer | File and folder icons appear instead of empty boxes |
| Language servers | Open a `.go` or `.ts` file and run `:checkhealth vim.lsp` | `gopls` or `ts_ls` is listed as active |
| Formatting | Break the indentation in a `.go` or `.ts` file and save with `:w` | The indentation is corrected on save |
| Search | Press `Space s f` | The file search window opens |
| Git | Press `Space g g` | lazygit opens |
| Terminal | Press `Space t` | A terminal opens at the bottom |

## Enabling AI autocompletion (optional)

The configuration includes inline AI suggestions through Minuet. They stay off until you enable them in a file, and they need an API key from one provider. Choose the provider with the `MINUET_PROVIDER` environment variable and set that provider's key:

| Provider | `MINUET_PROVIDER` value | API key variable | Default model |
|---|---|---|---|
| Kimi (Moonshot) | `kimi`, or leave unset | `MOONSHOT_API_KEY` | `kimi-k2-turbo-preview` |
| Claude (Anthropic) | `claude` | `ANTHROPIC_API_KEY` | `claude-haiku-5-5` |
| OpenRouter | `openrouter` | `OPENROUTER_API_KEY` | `moonshotai/kimi-k2` |

To use a different model, also set `MINUET_MODEL`, for example `MINUET_MODEL=claude-sonnet-5-5`.

On Windows, set the variables with `setx` and open a new terminal afterwards:

```powershell
setx MINUET_PROVIDER "claude"
setx ANTHROPIC_API_KEY "sk-ant-..."
```

On macOS, add them to `~/.zshrc` and open a new terminal:

```sh
export MINUET_PROVIDER=claude
export ANTHROPIC_API_KEY="sk-ant-..."
```

Store API keys only in environment variables, never in this repository.

## Keeping machines in sync

The repository holds the configuration and the exact plugin versions. Installed plugins, Mason tools, database connections, sessions, and undo history stay local to each machine.

| Task | Steps |
|---|---|
| Apply changes made on another machine | Run `git pull` in the configuration folder, restart Neovim, run `:lua vim.pack.update(nil, { target = 'lockfile' })`, and confirm with `:write` |
| Update all plugins | Run `:lua vim.pack.update()`, review the changes, confirm with `:write`, then commit `nvim-pack-lock.json` |
| Update language servers and tools | Open `:Mason` and press `U` |
| Apply your own configuration edits | Restart Neovim |

## Troubleshooting

| Problem | Solution |
|---|---|
| Icons appear as boxes or question marks | The terminal is not using a Nerd Font. Set JetBrainsMono Nerd Font in the terminal settings |
| A language has no autocompletion or error checking | Confirm its toolchain is installed (for example `go version`, `node -v`, `cargo -V`), restart Neovim, and check `:Mason` |
| A formatter such as `prettier` or `rustfmt` is not found | Install the language's toolchain (Node.js or rustup) and restart Neovim |
| A file type has no syntax highlighting | Run `:TSInstall <language>` |
| `Space g g` does nothing | Install lazygit |
| Something broke after a plugin update | Run `git checkout nvim-pack-lock.json`, then `:lua vim.pack.update(nil, { target = 'lockfile' })` to return to the previous versions |
| You want a completely clean reinstall | Delete Neovim's data folder (`%LOCALAPPDATA%\nvim-data` on Windows, `~/.local/share/nvim` on macOS) and start Neovim |
| You need to see recent errors | Run `:messages` |

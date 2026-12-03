# Cheat Sheet

This is a quick reference for the configuration: answers to common tasks, every key binding, and the plugins and languages it includes. For explanations of how each feature works, see [GUIDE.md](GUIDE.md).

The leader key is `Space`, written as `<leader>` in the key tables. Press `Space` and wait to see the available keys, or press `Space ?` to open the documentation. On macOS, `Ctrl` is the Control key and `Alt` is the Option key.

## Common tasks

| Task | Keys |
|---|---|
| Open a project | In a terminal: `cd my-project`, then `nvim .` |
| Reopen the files from last time | `Space q s` |
| Find a file | `Space s f` |
| Search text in the project | `Space s g` |
| Show or hide the file explorer | `\` |
| Create / rename / delete a file | In the file explorer: `a` / `r` / `d` |
| Switch between file tabs | `Shift-h` / `Shift-l`, or `Space Space` |
| Close the current file | `Space b d` |
| Save / quit | `:w` / `:qa` |
| Close a panel or popup | `q`, or `Esc` for search windows and the key popup |
| Undo / redo | `u` / `Ctrl-r` |
| Comment out a line | `gcc` |
| Replace text in the file | `:%s/old/new/g` |
| Rename a variable everywhere | `grn` |
| Go to a definition and back | `grd`, then `Ctrl-o` |
| Read the documentation of a function | `K` |
| See all errors | `Space x x` |
| Apply a quick fix | `gra` |
| Format the file | `:w` or `Space f` |
| Open a terminal / a second terminal | `Space t` / `2 Space t` |
| Leave a terminal / type in it again | `Esc Esc` / `i` |
| Commit and push | `Space g g`, then `space` to stage, `c` to commit, `P` to push |
| See what changed | `Space g e`, or `Space h p` on a changed line |
| Debug | `F9` to set a breakpoint, `F5` to start, `F10` to step |
| Query a database | `Space d b` |
| Open the notes | `Space n` |
| Turn on AI suggestions | `Space a i`, then `Alt-a` to accept |
| Diagnose a problem | `:messages`, then `:checkhealth` |
| Fix a language that is not working | Install its toolchain, restart Neovim, check `:Mason` |

## Key bindings

### Files, tabs and panels
| Key | Action |
|---|---|
| `\` | Show or hide the file explorer. `<` and `>` switch between its Files, Buffers and Git views |
| `<leader>ge` | Open the file explorer's Git view, which lists changed files |
| `<leader>o` | Show or hide the outline of functions and types |
| `<S-l>` / `<S-h>` | Next / previous file tab |
| `<leader>bd` | Close the current file tab |
| `<leader><leader>` | Pick an open file from a list |
| `<C-h>` `<C-j>` `<C-k>` `<C-l>` | Move to the window on the left, below, above, right |

### Search
| Key | Action |
|---|---|
| `<leader>sf` | Find a file by name |
| `<leader>sg` | Search text across the project |
| `<leader>sw` | Search for the word under the cursor |
| `<leader>/` | Search inside the current file |
| `<leader>s.` | Open a recently used file |
| `<leader>sd` or `<leader>xx` | List all errors and warnings |
| `<leader>st` | List TODO, FIXME and similar comments |
| `<leader>sk` | Search key bindings |
| `<leader>sh` | Search Neovim's help |
| `<leader>sn` | Search the configuration files |
| `<leader>sr` | Reopen the last search |
| `<leader>?` | Open the documentation menu |

### Code and language servers
| Key | Action |
|---|---|
| `K` | Show documentation for the symbol under the cursor |
| `grd` | Go to the definition |
| `grr` | List all references |
| `gri` | Go to the implementation |
| `grt` | Go to the type definition |
| `grD` | Go to the declaration |
| `grn` | Rename a symbol everywhere |
| `gra` | Show quick fixes and code actions |
| `gO` / `gW` | List symbols in the file / in the project |
| `]d` / `[d` | Next / previous error |
| `<leader>f` | Format the file |
| `<leader>uh` | Turn inline type hints on and off |
| `<C-Space>` | Open the completion list |
| `<C-y>` | Accept a completion |
| `<C-n>` / `<C-p>` | Next / previous completion |

### Editing
| Key | Action |
|---|---|
| `gcc` / `gc` | Comment or uncomment the line / the selection |
| `<A-j>` / `<A-k>` | Move the line or selection down / up |
| `sa` / `sd` / `sr` | Add / delete / replace surrounding characters, for example `saiw"` |
| `<C-v>` | Select a rectangular block |
| `<Esc>` | Clear search highlighting |

### Terminals
| Key | Action |
|---|---|
| `<leader>t` | Open or hide terminal 1 |
| `2<leader>t`, `3<leader>t` | Open or hide terminal 2, 3, and so on |
| `<leader>tf` | Open a floating terminal |
| `<leader>tl` | Choose from all open terminals |
| `<C-\>` | Open or hide terminals, also from inside a terminal |
| `<Esc><Esc>` | Leave terminal typing mode |

### Git
| Key | Action |
|---|---|
| `<leader>gg` | Open lazygit |
| `<leader>ge` | Show changed files in the file explorer |
| `]c` / `[c` | Next / previous change |
| `<leader>hp` | Preview the change on the current line |
| `<leader>hs` / `<leader>hr` | Stage / undo the change on the current line |
| `<leader>hS` / `<leader>hR` | Stage / undo all changes in the file |
| `<leader>hb` | Show who last changed the line |
| `<leader>ub` | Show that information on every line |
| `<leader>hd` / `<leader>hD` | Compare with the staged version / the last commit |

### Debugger
| Function key | Leader key | Action |
|---|---|---|
| `<F9>` | `<leader>b` | Set or remove a breakpoint |
| `<F5>` | `<leader>dc` | Start, or continue to the next breakpoint |
| `<F10>` | `<leader>dn` | Step over the current line |
| `<F11>` | `<leader>di` | Step into a function |
| `<S-F11>` | `<leader>do` | Step out of the current function |
| | `<leader>du` | Show or hide the debug panels |
| | `<leader>dq` | Stop debugging |

### AI autocompletion
| Key | Action |
|---|---|
| `<leader>ai` | Turn suggestions on or off for the current file |
| `<A-a>` | Accept the suggestion |
| `<A-]>` / `<A-[>` | Next / previous suggestion |
| `<A-e>` | Dismiss the suggestion |

The provider and API key are set with environment variables, as described in [SETUP.md](SETUP.md#enabling-ai-autocompletion-optional).

### Sessions, database and notes
| Key | Action |
|---|---|
| `<leader>qs` | Restore the session for the current folder and Git branch |
| `<leader>ql` | Restore the most recent session |
| `<leader>db` | Open the database panel. Press `A` in it to add a connection |
| `<leader>n` | Open `todo.md` in the notes folder (`~/notes`, or the folder set in `NOTES_DIR`) |

## Plugins

Plugins are installed by Neovim's built-in plugin manager, `vim.pack`, and their versions are recorded in `nvim-pack-lock.json`. Each table lists the plugins defined in one configuration file.

| Task | Steps |
|---|---|
| Add a plugin | Add `gh 'owner/repo'` to the `vim.pack.add` list in the relevant file, then call the plugin's `setup()` |
| Remove a plugin | Delete it from `vim.pack.add` along with its setup and key bindings, restart Neovim, and run `:lua vim.pack.del({ 'plugin-name' })` |
| Update all plugins | Run `:lua vim.pack.update()`, confirm with `:write`, and commit `nvim-pack-lock.json` |

### Core plugins (`init.lua`)
| Plugin | Purpose |
|---|---|
| `telescope.nvim`, with `plenary.nvim`, `telescope-ui-select.nvim` and `telescope-fzf-native.nvim` | Search for files, text, symbols and more |
| `nvim-lspconfig` | Configures the language servers |
| `mason.nvim`, `mason-lspconfig.nvim`, `mason-tool-installer.nvim` | Installs language servers, formatters and debuggers automatically |
| `conform.nvim` | Formats files on save |
| `blink.cmp` and `LuaSnip` | Autocompletion and code snippets |
| `nvim-treesitter` | Syntax highlighting and indentation |
| `gitsigns.nvim` | Git change markers and per-line Git actions |
| `which-key.nvim` | Popup listing the keys available after `Space` |
| `mini.nvim` | Text objects, surround editing, status bar and start screen |
| `fidget.nvim` | Shows language server progress |
| `guess-indent.nvim` | Detects the indentation style of each file |

### Interface plugins (`lua/custom/ide.lua`)
| Plugin | Purpose |
|---|---|
| `catppuccin` | Color theme (Mocha) |
| `neo-tree.nvim`, with `nui.nvim` and `nvim-web-devicons` | File explorer with Files, Buffers and Git views |
| `bufferline.nvim` | File tabs |
| `aerial.nvim` | Outline of functions and types |
| `nvim-autopairs` | Closes brackets and quotes automatically |
| `indent-blankline.nvim` | Indentation guides |

### Workflow plugins (`lua/custom/extra.lua`)
| Plugin | Purpose |
|---|---|
| `toggleterm.nvim` | Numbered and floating terminals |
| `persistence.nvim` | Saves and restores sessions |
| `lazygit.nvim` | Opens lazygit inside Neovim |
| `vim-dadbod` and `vim-dadbod-ui` | Database client |
| `todo-comments.nvim` | Highlights and lists TODO and similar comments |
| `nvim-dap`, `nvim-dap-ui` and `nvim-nio` | Debugger and its panels |
| `minuet-ai.nvim` | AI autocompletion |

Plugins that serve a single language are listed with that language below.

## Languages

Languages are defined in `lua/custom/languages.lua`. At startup, the configuration checks whether each language's toolchain is installed. When it is, the language's server is started for matching files, and Mason installs the listed tools. When it is not, the language is skipped without errors.

When a language has no dedicated formatter, its language server formats the file on save.

### Go
| Component | Tool |
|---|---|
| Language server | gopls |
| Formatter | goimports (formats and manages imports) |
| Debugger | delve, set up by the `nvim-dap-go` plugin |
| Requires | Go |

### Rust
| Component | Tool |
|---|---|
| Language server | rust-analyzer |
| Formatter | rustfmt |
| Debugger | codelldb |
| Requires | Rust (`cargo`, installed with rustup) |

### JavaScript and TypeScript
Covers Next.js, React, React Native and Tailwind CSS projects.

| Component | Tool |
|---|---|
| Language servers | ts_ls; eslint, in projects with an ESLint config file; tailwindcss, in projects that use Tailwind CSS |
| Formatter | prettier |
| Debugger | js-debug-adapter |
| Plugin | `nvim-ts-autotag`, which closes and renames HTML, JSX and TSX tags |
| Requires | Node.js |

### Python
| Component | Tool |
|---|---|
| Language servers | pyright and ruff |
| Formatter | ruff |
| Debugger | debugpy |
| Requires | Python 3 |

### PHP
| Component | Tool |
|---|---|
| Language server and formatter | intelephense, which also reads Composer dependencies |
| Requires | PHP |

### C and C++
| Component | Tool |
|---|---|
| Language server and formatter | clangd, which uses the project's `.clang-format` file when present |
| Debugger | codelldb |
| Requires | A C/C++ compiler (Clang, GCC or MSVC) or CMake |

### C#
| Component | Tool |
|---|---|
| Language server and formatter | roslyn_ls |
| Requires | .NET SDK |

### Swift
| Component | Tool |
|---|---|
| Language server | sourcekit-lsp |
| Formatter | swift format |
| Debugger | codelldb |
| Requires | Swift toolchain (included with Xcode on macOS) |

### Kotlin
Covers Kotlin, Kotlin Multiplatform and Android projects.

| Component | Tool |
|---|---|
| Language server | kotlin_lsp |
| Formatter | ktlint |
| Requires | Java Development Kit (JDK) |

### Lua
Used for this configuration itself, so it is always enabled.

| Component | Tool |
|---|---|
| Language server | lua_ls |
| Formatter | stylua |

### SQL
| Component | Tool |
|---|---|
| Plugin | `vim-dadbod-completion`, which suggests table and column names in database queries |

### Markdown
| Component | Tool |
|---|---|
| Plugin | `render-markdown.nvim`, which displays Markdown formatted, with headings, checkboxes and tables |

## Related tools

Go projects that use Swagger generate documentation with the `swag` command-line tool. Run it in a terminal (`Space t`), for example `swag init`.

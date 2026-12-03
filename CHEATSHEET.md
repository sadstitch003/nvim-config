# Neovim Cheat Sheet

`<leader>` is **Space**. Press Space and wait to see every key.
Search all keys: `<leader>sk`. Open the docs: `<leader>?` or `:Docs`.
Run `nvim` with no file to get the start screen.

**On Mac:** same keys. `Ctrl` is the `Control` key. `Alt` is the `Option` key (turn on "Option as Meta" in your terminal, see SETUP.md). For F keys, press `fn` with them, or use the `Space d` debug keys.

---

## How do I...?

| I want to... | Do this |
|---|---|
| Open a project | `cd my-project`, then `nvim .` |
| Reopen what I had open last time | `Space q s` |
| Find a file | `Space s f` |
| Find text in the project | `Space s g` |
| Show / hide the file tree | `\` |
| New / rename / delete a file | In the tree: `a` / `r` / `d` |
| Switch file tabs | `Shift-h` / `Shift-l`, or `Space Space` |
| Close the current file | `Space b d` |
| Save / quit | `:w` / `:q` |
| Save all / quit all | `:wa` / `:qa` |
| Undo / redo | `u` / `Ctrl-r` |
| Comment a line / selection | `gcc` / `gc` |
| Replace in file | `:%s/old/new/g` |
| Rename a variable everywhere | `grn` |
| Jump to definition / go back | `grd` / `Ctrl-o` |
| Read docs for a function | `K` |
| See all errors | `Space x x` |
| Fix an error | `gra` |
| Format the file | `:w` or `Space f` |
| Open a terminal / a 2nd one | `Space t` / `2 Space t` |
| Leave the terminal / go back in | `Esc Esc` / `i` |
| Commit / push | `Space g g`, then `space` stage, `c` commit, `P` push |
| See what I changed | `Space g e` (list), `Space h p` (preview line) |
| Debug | `F9` breakpoint, `F5` start, `F10` step |
| Query a database | `Space d b` |
| Write a note / todo | `Space n` |
| Turn AI suggestions on | `Space a i`, accept with `Alt-a` |
| Something looks broken | `:messages`, then `:checkhealth` |
| A language isn't working | Install its toolchain, restart, check `:Mason` |
| Forgot a key | `Space ?` or press `Space` and wait |

---

## Keybinds

### Files, Tabs & Panels
| Key | Action |
|---|---|
| `\` | File explorer (left). Tabs at its top: Files / Buffers / Git |
| `<leader>ge` | Changed-files panel |
| `<leader>o` | Outline of functions and structs (right) |
| `<S-l>` / `<S-h>` | Next / previous file tab |
| `<leader>bd` | Close current tab |
| `<leader><leader>` | Pick an open file |
| `<C-h/j/k/l>` | Move between split windows |

### Search
| Key | Action |
|---|---|
| `<leader>sf` | Find files |
| `<leader>sg` | Search text in the project |
| `<leader>sw` | Search the word under the cursor |
| `<leader>/` | Search in current file |
| `<leader>s.` | Recent files |
| `<leader>sd` / `<leader>xx` | Errors and warnings |
| `<leader>st` | TODO / FIXME / HACK comments |
| `<leader>sk` | Keymaps |
| `<leader>?` | Docs (Guide / Cheatsheet / Setup) |
| `<leader>sh` | Neovim help |
| `<leader>sn` | Files in this config |
| `<leader>sr` | Resume last search |

### Code
| Key | Action |
|---|---|
| `grd` | Go to definition |
| `grr` | References |
| `gri` | Implementation |
| `grt` | Type definition |
| `grD` | Declaration |
| `grn` | Rename |
| `gra` | Code action / quick fix |
| `gO` / `gW` | Symbols in file / in project |
| `K` | Hover docs |
| `[d` / `]d` | Previous / next error |
| `<leader>f` | Format |
| `<leader>uh` | Inlay hints on/off |
| `<C-Space>` / `<C-y>` / `<C-n>` `<C-p>` | Completion: open / accept / move |

### Editing
| Key | Action |
|---|---|
| `<A-j>` / `<A-k>` | Move line or selection down / up |
| `sa` / `sd` / `sr` | Surround add / delete / replace, e.g. `saiw"` |
| `ci(`, `da"`, `vaf`... | Text objects |
| `<Esc>` | Clear search highlight |
| `Ctrl-v` | Block select. Example: `Ctrl-v`, select lines, `I`, type `// `, `Esc` |
| (automatic) | 2-space indent for new files. Existing files keep their style |

### Terminals
| Key | Action |
|---|---|
| `<leader>t` | Terminal 1 |
| `2<leader>t`, `3<leader>t` | Terminal 2, 3... |
| `<C-\>` | Toggle terminal (also from inside it) |
| `<leader>tf` | Floating terminal |
| `<leader>tl` | List of terminals |
| `<Esc><Esc>` | Leave terminal typing mode |

### Git
| Key | Action |
|---|---|
| `<leader>gg` | LazyGit: stage, commit, push, branches, graph, conflicts |
| `<leader>ge` | Changed-files panel |
| `]c` / `[c` | Next / previous change |
| `<leader>hp` | Preview change |
| `<leader>hs` / `<leader>hr` | Stage / undo change |
| `<leader>hS` / `<leader>hR` | Stage / undo whole file |
| `<leader>hb` | Blame line |
| `<leader>ub` | Inline blame on/off |
| `<leader>hd` / `<leader>hD` | Diff vs staged / vs last commit |

### Debugger (Go, Rust, JS/TS, Python, Swift, C/C++)
| Key | Action |
|---|---|
| `<leader>b` or `<F9>` | Breakpoint |
| `<F5>` or `<leader>dc` | Start / continue |
| `<F10>` or `<leader>dn` | Step over |
| `<F11>` or `<leader>di` | Step into |
| `<S-F11>` or `<leader>do` | Step out |
| `<leader>du` | Debug panels on/off |
| `<leader>dq` | Stop |

### AI Autocomplete (off until you turn it on)
| Key | Action |
|---|---|
| `<leader>ai` | On/off for this file |
| `<A-a>` | Accept |
| `<A-]>` / `<A-[>` | Next / previous suggestion |
| `<A-e>` | Dismiss |

Provider settings (environment variables):

| `MINUET_PROVIDER` | API key variable | Default model |
|---|---|---|
| `kimi` (default) | `MOONSHOT_API_KEY` | `kimi-k2-turbo-preview` |
| `claude` | `ANTHROPIC_API_KEY` | `claude-haiku-5-5` |
| `openrouter` | `OPENROUTER_API_KEY` | `moonshotai/kimi-k2` |

Other model: set `MINUET_MODEL`, e.g. `MINUET_MODEL=claude-sonnet-5-5`.

### Sessions, Database, Notes
| Key | Action |
|---|---|
| `<leader>qs` | Restore session for this folder |
| `<leader>ql` | Restore last session |
| `<leader>db` | Database panel. Add a connection with `A` |
| `<leader>n` | Open `~/notes/todo.md`. Set `NOTES_DIR` for another folder |

---

## Plugin List

- **Remove a plugin:** delete its line from `vim.pack.add { ... }` and its setup/keymaps in the file shown, restart, then run `:lua vim.pack.del({'name'})`.
- **Add a plugin:** add `gh 'owner/repo'` to `vim.pack.add` in the right file and call its `setup()`.
- **Update plugins:** `:lua vim.pack.update()`, then commit `nvim-pack-lock.json`.

### Core: `init.lua`
| Plugin | Purpose |
|---|---|
| `guess-indent.nvim` | Detects each file's indentation |
| `gitsigns.nvim` | Git change marks, stage/undo changes, blame |
| `which-key.nvim` | Key help popup |
| `mini.nvim` | Text objects, surround, status bar, start screen |
| `telescope.nvim` (+ `plenary`, `ui-select`, `fzf-native`) | Search files, text, symbols |
| `nvim-lspconfig`, `mason.nvim`, `mason-lspconfig`, `mason-tool-installer` | Language servers, installed from `languages.lua` |
| `fidget.nvim` | Language server loading progress |
| `conform.nvim` | Format on save |
| `blink.cmp` + `LuaSnip` | Autocomplete and snippets |
| `nvim-treesitter` | Syntax colors and indentation |

### UI: `lua/custom/ide.lua`
| Plugin | Purpose |
|---|---|
| `catppuccin` | Theme (mocha) |
| `neo-tree.nvim` (+ `nui`, `nvim-web-devicons`) | File explorer and changed-files panel |
| `bufferline.nvim` | File tabs |
| `aerial.nvim` | Outline sidebar |
| `nvim-autopairs` | Closes `()`, `{}`, `""` |
| `indent-blankline.nvim` | Indent guides |

### Tools: `lua/custom/extra.lua`
| Plugin | Purpose |
|---|---|
| `toggleterm.nvim` | Terminals |
| `persistence.nvim` | Sessions |
| `vim-dadbod` + `vim-dadbod-ui` | Database client |
| `lazygit.nvim` | LazyGit |
| `todo-comments.nvim` | TODO / FIXME / HACK highlight and search |
| `nvim-dap` + `nvim-dap-ui` + `nvim-nio` | Debugger for all languages |
| `minuet-ai.nvim` | AI autocomplete |

### Languages
Mason installs the servers, formatters and debuggers from `lua/custom/languages.lua`. Each language turns on when its toolchain is installed.

**Go** (Fiber, Gin, swag...)
- Code: gopls
- Format: goimports
- Debug: delve + plugin `nvim-dap-go`
- Needs: `go`

**Rust**
- Code: rust-analyzer
- Format: rustfmt
- Debug: codelldb
- Needs: `cargo` (rustup)

**JavaScript / TypeScript** (Next.js, React, React Native, Tailwind)
- Code: ts_ls, eslint, tailwindcss
- Format: prettier
- Debug: js-debug-adapter
- Plugin: `nvim-ts-autotag` (closes and renames HTML/JSX tags)
- Needs: `node`

**Python**
- Code: pyright, ruff
- Format: ruff
- Debug: debugpy
- Needs: `python` or `python3`

**PHP** (Composer included)
- Code and format: intelephense
- Needs: `php`

**C / C++**
- Code and format: clangd
- Debug: codelldb
- Needs: `clang`, `gcc`, `cl` or `cmake`

**C# / .NET**
- Code and format: roslyn_ls
- Needs: .NET SDK

**Swift / iOS**
- Code: sourcekit-lsp
- Format: swift format
- Debug: codelldb
- Needs: `swift` (Xcode on Mac)

**Kotlin / KMP / Android**
- Code: kotlin_lsp
- Format: ktlint
- Needs: `java` (JDK)

**Lua**
- Code: lua_ls
- Format: stylua
- Always on

**SQL**
- Plugin: `vim-dadbod-completion` (table and column autocomplete)

**Markdown**
- Plugin: `render-markdown.nvim` (formatted view)

---

Install and check: [SETUP.md](SETUP.md). How to use each feature: [GUIDE.md](GUIDE.md).
Go Swagger: open a terminal with `<leader>t` and run `swag init`.

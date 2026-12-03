# Neovim Cheat Sheet

`<leader>` = **Space**. Press Space and wait to see every key in the which-key popup.
Search all keymaps: `<leader>sk`. Open the docs (Guide / Cheatsheet / Setup): `<leader>?` or `:Docs`.
Running `nvim` with no file shows a start screen with shortcuts.

---

## Keybinds

### Files, Tabs & Panels (VS Code-like)
| Key | Action |
|---|---|
| `\` | Toggle file explorer (left). Tabs at its top: Files / Buffers / Git |
| `<leader>ge` | Git panel: changed files (like VS Code's Source Control) |
| `<leader>o` | Toggle outline of functions/structs (right) |
| `<S-l>` / `<S-h>` | Next / previous file tab |
| `<leader>bd` | Close current tab |
| `<leader><leader>` | Pick an open file |
| `<C-h/j/k/l>` | Move between split windows |

### Search (Telescope)
| Key | Action |
|---|---|
| `<leader>sf` | Find files |
| `<leader>sg` | Grep the whole project |
| `<leader>sw` | Grep the word under the cursor |
| `<leader>/` | Fuzzy search in current file |
| `<leader>s.` | Recent files |
| `<leader>sd` / `<leader>xx` | Problems / diagnostics |
| `<leader>st` | TODO / FIXME / HACK comments |
| `<leader>sk` | Keymaps |
| `<leader>?` | Open docs (Guide / Cheatsheet / Setup) |
| `<leader>sh` | Help |
| `<leader>sn` | Files in this Neovim config |
| `<leader>sr` | Resume last search |

### Code / LSP
| Key | Action |
|---|---|
| `grd` | Go to definition |
| `grr` | References |
| `gri` | Implementation |
| `grt` | Type definition |
| `grD` | Declaration |
| `grn` | Rename symbol |
| `gra` | Code action (quick fix) |
| `gO` / `gW` | Document / workspace symbols |
| `K` | Hover docs |
| `[d` / `]d` | Previous / next diagnostic |
| `<leader>f` | Format (also runs automatically on save) |
| `<leader>uh` | Toggle inlay hints |
| `<C-Space>` / `<C-y>` / `<C-n>` `<C-p>` | Completion: open / accept / navigate |

### Editing
| Key | Action |
|---|---|
| `<A-j>` / `<A-k>` | Move line or selection down / up |
| `sa` / `sd` / `sr` | Surround add / delete / replace (e.g. `saiw"`) |
| `ci(`, `da"`, `vaf`... | Smart text objects (mini.ai) |
| `<Esc>` | Clear search highlight |

### Terminals (for CLI AI agents)
| Key | Action |
|---|---|
| `<leader>t` | Toggle terminal 1 |
| `2<leader>t`, `3<leader>t` | Toggle terminal 2, 3... (each one is separate) |
| `<C-\>` | Toggle terminal (works inside the terminal too) |
| `<leader>tf` | Floating terminal |
| `<leader>tl` | Pick a terminal from a list |
| `<Esc><Esc>` | Leave terminal mode (to scroll, copy, switch windows) |

### Git
| Key | Action |
|---|---|
| `<leader>gg` | LazyGit: stage, commit, push, branches, graph, merge conflicts |
| `<leader>ge` | Changed-files panel |
| `]c` / `[c` | Next / previous changed hunk |
| `<leader>hp` | Preview hunk |
| `<leader>hs` / `<leader>hr` | Stage / reset hunk |
| `<leader>hS` / `<leader>hR` | Stage / reset whole file |
| `<leader>hb` | Blame line |
| `<leader>ub` | Toggle inline blame |
| `<leader>hd` / `<leader>hD` | Diff vs index / vs last commit |

### Debugger (Go, Rust, JS/TS, Python)
| Key | Action |
|---|---|
| `<leader>b` or `<F9>` | Toggle breakpoint |
| `<F5>` | Start / continue |
| `<F10>` | Step over |
| `<F11>` / `<S-F11>` | Step into / step out |
| `<leader>du` | Toggle debugger UI |
| `<leader>dq` | Stop debugging |

### AI Autocomplete (off by default)
| Key | Action |
|---|---|
| `<leader>ai` | Turn inline AI suggestions on/off for this buffer |
| `<A-a>` | Accept suggestion |
| `<A-]>` / `<A-[>` | Next / previous suggestion |
| `<A-e>` | Dismiss |

Choose the provider with environment variables:

| `MINUET_PROVIDER` | API key env var | Default model |
|---|---|---|
| `kimi` (default) | `MOONSHOT_API_KEY` | `kimi-k2-turbo-preview` |
| `claude` | `ANTHROPIC_API_KEY` | `claude-haiku-5-5` |
| `openrouter` | `OPENROUTER_API_KEY` | `moonshotai/kimi-k2` |

To use a different model, set `MINUET_MODEL`, e.g. `MINUET_MODEL=claude-sonnet-5-5`.

### Sessions, Database, Notes
| Key | Action |
|---|---|
| `<leader>qs` | Restore session for this folder |
| `<leader>ql` | Restore last session |
| `<leader>db` | Database UI (add connections with `A`; they are saved outside the repo) |
| `<leader>n` | Open `~/notes/todo.md` (set `NOTES_DIR` to change the folder) |

---

## Plugin List (what each one is for & where it lives)

To **remove** a plugin, delete its line from `vim.pack.add { ... }` and its setup/keymaps in the file shown, restart, then run `:lua vim.pack.del({'name'})`.
To **add** one, add `gh 'owner/repo'` to the `vim.pack.add` list in the right file and call its `setup()`.
To **update** all plugins, run `:lua vim.pack.update()`, then commit `nvim-pack-lock.json`.

### Core: `init.lua`
| Plugin | Purpose |
|---|---|
| `guess-indent.nvim` | Detects tabs vs. spaces per file |
| `gitsigns.nvim` | Git +/~ markers in the gutter, hunk stage/reset/blame |
| `which-key.nvim` | Popup that shows available keys |
| `mini.nvim` | Text objects, surround, statusline |
| `telescope.nvim` (+ `plenary`, `ui-select`) | Fuzzy finder for files, grep, symbols |
| `nvim-lspconfig`, `mason.nvim`, `mason-lspconfig`, `mason-tool-installer` | Language servers; auto-installs tools from `languages.lua` |
| `fidget.nvim` | LSP progress spinner |
| `conform.nvim` | Format on save |
| `blink.cmp` + `LuaSnip` | Autocomplete + snippets |
| `nvim-treesitter` | Syntax highlighting / indentation |

### UI & Editing: `lua/custom/ide.lua`
| Plugin | Purpose |
|---|---|
| `catppuccin` | Theme (mocha) |
| `neo-tree.nvim` (+ `nui`, `nvim-web-devicons`) | File explorer + Git changed-files panel |
| `bufferline.nvim` | File tabs at the top |
| `aerial.nvim` | Function/struct outline sidebar |
| `nvim-autopairs` | Auto-closes `()`, `{}`, `""` |
| `nvim-ts-autotag` | Auto-closes and renames HTML/JSX/TSX tags |
| `indent-blankline.nvim` | Indent guides |

### Tools: `lua/custom/extra.lua`
| Plugin | Purpose |
|---|---|
| `toggleterm.nvim` | Multiple terminals (for AI CLI agents) |
| `persistence.nvim` | Per-folder sessions |
| `vim-dadbod` + `-ui` + `-completion` | Database client |
| `lazygit.nvim` | LazyGit inside Neovim |
| `todo-comments.nvim` | Highlights and searches TODO/FIXME/HACK |
| `render-markdown.nvim` | Nicely rendered Markdown for notes |
| `nvim-dap` + `nvim-dap-ui` + `nvim-nio` + `nvim-dap-go` | Visual debugger |
| `minuet-ai.nvim` | Inline AI autocomplete (Kimi / Claude / OpenRouter) |

### Languages: `lua/custom/languages.lua`
| Language | LSP | Formatter | Debugger | Turns on when found |
|---|---|---|---|---|
| Lua | lua_ls | stylua | – | always |
| Go (+ swag) | gopls | gofmt | delve | `go` |
| Rust | rust_analyzer | rustfmt | codelldb | `cargo` |
| JS / TS / React / RN / Next.js / Tailwind | ts_ls, tailwindcss | prettier | js-debug-adapter | `node` |
| Python | pyright, ruff | ruff | debugpy | `python3` / `python` |
| PHP | intelephense | (LSP) | – | `php` |
| Swift / iOS | sourcekit-lsp | swift format | codelldb | `swift` (Xcode on Mac, swift.org on Windows) |
| Kotlin / KMP / Android | kotlin_lsp (JetBrains) | ktlint | – | `java` (a JDK) |

If a language's tool isn't installed on a machine, that language is skipped quietly. Install the tool and restart, and Mason fills in the rest.

---

Installing on a new machine and checking it works: [SETUP.md](SETUP.md). Using every feature step by step: [GUIDE.md](GUIDE.md).
`swag` (Go Swagger) is a CLI. Run it from a terminal (`<leader>t` → `swag init`).

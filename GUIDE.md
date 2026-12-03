# User Guide

Everything this setup does and how to use it.

- `Space` is the leader key. `Space s f` means: press Space, then `s`, then `f`.
- Forgot a key: press `Space` and wait, or `Space s k` to search keys. All keys are in [CHEATSHEET.md](CHEATSHEET.md).
- Docs inside Neovim: `Space ?` or `:Docs`.
- Start screen: run `nvim` with no file.

---

## Features

| Feature | What it does | Key |
|---|---|---|
| File explorer | File tree on the left, with Files / Buffers / Git tabs | `\` |
| File tabs | Open files as tabs at the top | `Shift-h` / `Shift-l` |
| Search | Find files, text, symbols, recent files | `Space s ...` |
| Outline | Functions, structs and classes on the right | `Space o` |
| Code help | Autocomplete, go to definition, rename, inline errors | `grd`, `grn`, `K` |
| Format on save | goimports, rustfmt, prettier, ruff, stylua and more | `:w` or `Space f` |
| Problems list | All errors and warnings | `Space x x` |
| Terminals | Several terminals for AI agents and servers | `Space t`, `2 Space t` |
| Auto-reload | Files changed by AI agents refresh by themselves | automatic |
| Git | Change marks, LazyGit, changed-files panel | `Space g g` |
| Debugger | Breakpoints and stepping (Go, Rust, JS/TS, Python, Swift, C/C++) | `F9`, `F5` |
| Database | Connect to Postgres, MySQL, SQLite and run queries | `Space d b` |
| Sessions | Reopen a project as you left it | `Space q s` |
| Notes and TODOs | Markdown notes, TODO comment search | `Space n`, `Space s t` |
| AI autocomplete | Inline suggestions (Kimi, Claude, OpenRouter) | `Space a i` |

---

## Basics

### Modes
| Mode | For | Enter | Leave |
|---|---|---|---|
| Normal | Moving and commands | `Esc` | |
| Insert | Typing | `i` (before cursor), `a` (after), `o` (new line) | `Esc` |
| Visual | Selecting | `v` (characters), `V` (lines), `Ctrl-v` (block) | `Esc` |
| Command | `:` commands | `:` | `Esc` or `Enter` |

The mouse works too: click, scroll, select, resize panels.

### Mac and Windows keys
| In these docs | Windows | Mac |
|---|---|---|
| `Ctrl` | Ctrl | Control |
| `Alt` | Alt | Option (turn on "Option as Meta", see SETUP.md) |
| `F5`, `F9`, `F10`... | F keys | `fn` + F key, or the `Space d` keys |
| Copy / paste in the terminal | `Ctrl+C` / `Ctrl+Shift+V` | `Cmd+C` / `Cmd+V` |
| Copy / paste in Neovim | `y` / `p` | `y` / `p` |

### Save, quit, undo
| Do | Key |
|---|---|
| Save | `:w` |
| Save all | `:wa` |
| Close window | `:q` |
| Quit all | `:qa` |
| Quit without saving | `:qa!` |
| Undo / redo | `u` / `Ctrl-r` |
| Copy / paste | `y` / `p` |
| Comment line / selection | `gcc` / `gc` |

---

## Open a project

- From the terminal: `cd` into the folder, then `nvim .`
  - Windows: `cd C:\code\my-app; nvim .`
  - Mac: `cd ~/code/my-app && nvim .`
- Inside Neovim: `:cd C:/code/my-app` (Mac: `:cd ~/code/my-app`), then `\` for the tree.
- Reopen last layout: open Neovim in the folder, then `Space q s`. Sessions save when you quit.
- Last session from any folder: `Space q l`.

Search, grep and code help work from the folder you open.

---

## Find things

| To | Key |
|---|---|
| Open a file by name | `Space s f`, type part of the name, `Enter` |
| Search text in the project | `Space s g`, type the text |
| Search the word under the cursor | `Space s w` |
| Search in the current file | `Space /`, or `/text` then `n` / `N` |
| Recent files | `Space s .` |
| Switch open files | `Space Space` |
| Function in this file | `gO` or `Space o` |
| Function anywhere | `gW` |
| TODO / FIXME comments | `Space s t` |

In a search popup: type to filter, `Ctrl-n` / `Ctrl-p` to move, `Enter` to open, `Ctrl-v` for a side split, `Esc` to close.

### Find and replace
- Current file: `:%s/old/new/g`. To confirm each one: `:%s/old/new/gc`
- Whole project: `Space s g`, search, `Ctrl-q`, then `:cdo s/old/new/g | update`
- Rename a variable or function: cursor on it, `grn`

---

## Manage files (in the tree, `\`)

| Key | Action |
|---|---|
| `Enter` | Open file / expand folder |
| `a` | New file. End the name with `/` for a folder |
| `r` | Rename |
| `d` | Delete |
| `c` / `m` | Copy / move |
| `y`, then `p` | Copy a file, paste it in another folder |
| `H` | Show / hide hidden files |
| `/` | Filter |
| `s` / `S` | Open in vertical / horizontal split |
| `<` / `>` | Switch Files, Buffers, Git tabs |
| `?` | All tree keys |

### Splits
`:vsplit` / `:split` to split. `Ctrl-h/j/k/l` to move between windows. `Space b d` to close the current tab.

---

## Writing code

- Autocomplete: `Ctrl-y` accept, `Ctrl-n` / `Ctrl-p` move, `Ctrl-Space` open.
- Hover docs: `K`. Go to definition: `grd`. Back: `Ctrl-o`.
- References: `grr`. Quick fix: `gra`. Rename: `grn`.
- Errors: `]d` / `[d` to jump, `Space x x` for the list.
- Brackets, quotes and HTML/JSX tags close automatically.
- Move lines: `Alt-j` / `Alt-k`.
- Surround: `saiw"` add quotes around a word, `sd"` remove, `sr"'` change `"` to `'`.
- Format: `:w` or `Space f`.

---

## Terminals and AI agents

1. `Space t`: terminal 1. Run your AI CLI here (`claude`, `kimi`...).
2. `2 Space t`, `3 Space t`: more terminals (dev server, tests...).
3. `Space t f`: floating terminal. `Space t l`: list of terminals.
4. `Esc Esc`: leave terminal typing mode to scroll, copy or switch windows (`Ctrl-k`). `i` to type again.
5. Files the agent edits reload in your tabs automatically.

---

## Git

| Task | Key |
|---|---|
| See changes | `+ ~ _` marks on the left, `Space g e` for the list |
| Preview a change | `Space h p` |
| Undo a change | `Space h r` |
| Stage, commit, push, branches, graph | `Space g g`: `space` stage, `c` commit, `P` push, `p` pull, `?` help, `q` quit |
| Merge conflicts | `Space g g`, open the file, pick ours or theirs |
| Blame | `Space h b` (always on: `Space u b`) |

---

## Debugging

1. Breakpoint: `F9` or `Space b`.
2. Start: `F5` or `Space d c`. Pick a configuration.
3. Step over: `F10` or `Space d n`. Into: `F11` or `Space d i`. Out: `Shift-F11` or `Space d o`. Continue: `F5` or `Space d c`.
4. Panels: `Space d u`. Stop: `Space d q`.

| Language | Start |
|---|---|
| Go | Open a `.go` file, `F5`, "Debug" or "Debug test" |
| Rust | `cargo build`, `F5`, pick the binary in `target/debug/` |
| JS / TS file | `F5`, "Launch current file" |
| Next.js | Run `NODE_OPTIONS=--inspect next dev` (PowerShell: `$env:NODE_OPTIONS="--inspect"; npx next dev`), `F5`, "Attach to process" |
| Python | `F5`, "Launch current file" |
| Swift | `swift build`, `F5`, pick the binary in `.build/debug/` |
| C / C++ | Build with `-g` (or CMake Debug), `F5`, pick the program |
| React Native | Use the Expo / React Native dev tools (`j` in Metro) |

---

## Database

1. `Space d b`: open the panel.
2. `A`: add a connection URL, e.g.
   - `postgres://user:pass@localhost:5432/mydb`
   - `mysql://user:pass@localhost:3306/mydb`
   - `sqlite:C:/path/to/file.db`
3. Open a table and pick a query (List, Columns, etc.) or open a new query.
4. Write SQL, `:w` to run. Results open in a split.

Connections are saved on this machine only.

---

## Notes and todo lists

- `Space n`: open `~/notes/todo.md`.
- More notes: `:e ~/notes/ideas.md`. Browse: `:cd ~/notes`, then `\`.
- Synced notes: set `NOTES_DIR` to a OneDrive, iCloud or Dropbox folder.
- In code: write `TODO:`, `FIXME:` or `HACK:`. `Space s t` lists them.

---

## AI autocomplete

- `Space a i`: on/off for the current file.
- `Alt-a` accept, `Alt-]` / `Alt-[` next / previous, `Alt-e` dismiss.
- API keys: [SETUP.md, section 5](SETUP.md#5-optional-ai-autocomplete-keys).

---

## Customizing

| To change | Edit |
|---|---|
| Languages | `lua/custom/languages.lua` |
| UI (tree, tabs, theme...) | `lua/custom/ide.lua` |
| Tools (terminal, git, DB, debugger, AI) | `lua/custom/extra.lua` |
| Options and core plugins | `init.lua` |
| Open the config | `Space s n` |

After a change: restart Neovim, and update [CHEATSHEET.md](CHEATSHEET.md) if keys or plugins changed.

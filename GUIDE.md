# User Guide

What this setup can do and how to use it day to day.
`Space` is the **leader** key: `Space s f` means press Space, then `s`, then `f`.
**Forgot a key?** Press `Space` and wait for the popup, or `Space s k` to search all keys. The full key list is in [CHEATSHEET.md](CHEATSHEET.md).
**Docs inside Neovim:** `Space ?` (or `:Docs`) opens this guide, the cheatsheet, or the setup checklist. Running `nvim` with no file shows a **start screen** with the most common actions. The setup checklist opens by itself the very first time you launch on a new machine.

---

## Feature overview

| Feature | What it gives you | Main key |
|---|---|---|
| File explorer | VS Code-style tree on the left (Files / Buffers / Git tabs) | `\` |
| File tabs | Open files as tabs at the top | `Shift-h` / `Shift-l` |
| Fuzzy search | Find files, text in the project, symbols, recent files | `Space s ...` |
| Outline | List of functions/structs/classes on the right | `Space o` |
| Language smarts | Autocomplete, go-to-definition, rename, errors inline (Go, Rust, TS/JS/Next.js/React Native, Tailwind, Python, PHP, C/C++, C#, Swift, Kotlin/KMP, Lua) | `grd`, `grn`, `K` |
| Format on save | gofmt / rustfmt / prettier / ruff / stylua | automatic, or `Space f` |
| Problems list | All errors/warnings in the project | `Space x x` |
| Terminals | Several terminals for AI agents / servers | `Space t`, `2 Space t` |
| Auto-reload | Files changed by AI agents refresh by themselves | automatic |
| Git | Change markers in the gutter, LazyGit, changed-files panel | `Space g g` |
| Debugger | Breakpoints and stepping for Go / Rust / JS-TS / Python | `F9`, `F5` |
| Database client | Connect to Postgres/MySQL/SQLite..., run queries | `Space d b` |
| Sessions | Reopen a project exactly how you left it | `Space q s` |
| Notes & TODOs | Markdown notes with nice rendering; TODO comment search | `Space n`, `Space s t` |
| AI autocomplete | Optional inline suggestions (Kimi / Claude / OpenRouter) | `Space a i` |

---

## The basics

### Modes (the one thing to understand)
| Mode | For | Enter | Leave |
|---|---|---|---|
| Normal | Moving & commands (default) | `Esc` | (you are already here) |
| Insert | Typing text | `i` (before cursor), `a` (after), `o` (new line) | `Esc` |
| Visual | Selecting | `v` (chars), `V` (lines), `Ctrl-v` (block, for editing many lines at once) | `Esc` |
| Command | `:` commands | `:` | `Esc` / `Enter` |

The mouse also works: click, scroll, select, and resize panels.

### Mac vs Windows keys
| Key in these docs | Windows | Mac |
|---|---|---|
| `Ctrl` | Ctrl | Control (not Cmd) |
| `Alt` | Alt | Option (turn on "Option as Meta" in your terminal, see SETUP.md) |
| `F5`, `F9`, `F10`... | F keys | `fn` + F key, or use the `Space d` debug keys |
| Copy / paste in the terminal (outside Neovim) | `Ctrl+C` / `Ctrl+Shift+V` | `Cmd+C` / `Cmd+V` |
| Copy / paste inside Neovim | `y` / `p` | `y` / `p` |

### Save, quit, undo
| Do | Key |
|---|---|
| Save | `:w` |
| Save all | `:wa` |
| Close window | `:q` |
| Quit everything | `:qa` (`:qa!` = quit without saving) |
| Undo / redo | `u` / `Ctrl-r` |
| Copy / paste | `y` / `p` (uses the system clipboard) |
| Comment line / selection | `gcc` / `gc` |

---

## Open a project (folder)

- **From the terminal (best):** `cd` into the project folder, then run `nvim .`
  - Windows: `cd C:\code\my-app; nvim .`
  - Mac: `cd ~/code/my-app && nvim .`
- **Already inside nvim:** `:cd C:/code/my-app` (or `~/code/my-app`), then `\` to show the tree.
- **Reopen last time's layout:** open nvim in the folder, then `Space q s`. Sessions save automatically when you quit. `Space q l` restores the most recent session from any folder.

The folder you open becomes the project root. Search, grep and LSP all work from it.

---

## Find things

| I want to... | Key |
|---|---|
| Open a file by name | `Space s f`, type part of the name, `Enter` |
| Search text in the whole project | `Space s g`, type the text |
| Search the word under the cursor | `Space s w` |
| Search inside the current file | `Space /` (or `/text`, then `n` / `N` for next/prev) |
| Recently opened files | `Space s .` |
| Switch between open files | `Space Space` |
| Jump to a function in this file | `gO` or `Space o` (outline) |
| Find a function anywhere | `gW` |
| Find TODO / FIXME comments | `Space s t` |

Inside any search popup: type to filter, `Ctrl-n` / `Ctrl-p` to move, `Enter` to open, `Ctrl-v` to open in a side split, `Esc` to close.

### Find & replace
- In the current file: `:%s/old/new/g` (add `c` at the end to confirm each one: `/gc`)
- In the whole project: search with `Space s g`, press `Ctrl-q` to send the results to a list, then run `:cdo s/old/new/g | update`
- Rename a variable/function everywhere (safer): put the cursor on it and press `grn`

---

## Manage files (in the tree, `\`)

| Key | Action |
|---|---|
| `Enter` | Open file / expand folder |
| `a` | New file (end the name with `/` to make a folder) |
| `r` | Rename |
| `d` | Delete |
| `c` / `m` | Copy / move |
| `y` then `p` | Copy a file, then paste it into another folder |
| `H` | Show/hide hidden files |
| `/` | Filter the tree |
| `s` / `S` | Open in vertical / horizontal split |
| `<` / `>` | Switch between the Files, Buffers and Git tabs |
| `?` | Show all tree keys |

### Windows & splits
`:vsplit` / `:split` open a split. `Ctrl-h/j/k/l` move between windows. `Space b d` closes the current file tab.

---

## Writing code

- **Autocomplete** appears as you type. `Ctrl-y` accepts, `Ctrl-n` / `Ctrl-p` move, `Ctrl-Space` opens it manually.
- **Hover docs:** `K`. **Go to definition:** `grd`. **Back:** `Ctrl-o`.
- **References:** `grr`. **Quick fix / code action:** `gra`. **Rename:** `grn`.
- **Errors** show at the end of the line. `]d` / `[d` jumps between them; `Space x x` lists all of them.
- **Brackets, quotes and HTML/JSX tags** close themselves.
- **Move lines:** `Alt-j` / `Alt-k`.
- **Surround:** `saiw"` wraps a word in quotes, `sd"` removes them, `sr"'` changes `"` to `'`.
- **Format:** happens on save. `Space f` formats manually.

---

## Terminals & AI agents

1. `Space t` opens terminal 1 at the bottom. Run your AI CLI (e.g. `claude`, `kimi`...) there.
2. `2 Space t` opens a second, separate terminal (for a dev server, tests...). `3 Space t` opens a third, and so on.
3. `Space t f` opens a floating terminal. `Space t l` picks from a list of open terminals.
4. `Esc Esc` leaves typing mode in the terminal, so you can scroll, copy, or move to another window with `Ctrl-k`. Press `i` to type again.
5. Files the agent edits **reload automatically** in your tabs, and the file tree updates by itself.

---

## Git

| Task | How |
|---|---|
| See what changed | `+ ~ _` marks in the left gutter; `Space g e` lists changed files |
| Preview a change | `Space h p` on a changed line |
| Undo a change | `Space h r` |
| Stage / commit / push / branches / log graph | `Space g g` opens LazyGit: `space` stage, `c` commit, `P` push, `p` pull, `?` help, `q` quit |
| Merge conflicts | In LazyGit, open the conflicted file and pick ours or theirs for each conflict |
| Who wrote this line | `Space h b` (or `Space u b` for always-on blame) |

---

## Debugging

1. Put the cursor on a line and press `F9` (or `Space b`) to add a breakpoint.
2. `F5` to start. Pick a configuration if asked.
3. Step with `F10` (over), `F11` (into), `Shift-F11` (out). `F5` continues. Without F keys (easier on Mac): `Space d n` (over), `Space d i` (into), `Space d o` (out), `Space d c` (continue).
4. The debug panels (variables, stack, watches) open automatically. `Space d u` toggles them, `Space d q` stops.

| Language | How to start |
|---|---|
| Go | Open a `.go` file, press `F5`, choose "Debug" (or "Debug test") |
| Rust | Run `cargo build` first, press `F5`, pick the binary in `target/debug/` |
| JS / TS file | Press `F5`, choose "Launch current file" |
| Next.js | Start the server with `NODE_OPTIONS=--inspect next dev` (Windows PowerShell: `$env:NODE_OPTIONS="--inspect"; npx next dev`), then press `F5` and choose "Attach to process" |
| Python | Press `F5`, choose "Launch current file" |
| Swift | Run `swift build` first, press `F5`, pick the binary in `.build/debug/` |
| C / C++ | Build with debug info (`-g`, or CMake Debug), press `F5`, pick the program |
| React Native | Use the React Native / Expo dev tools (press `j` in Metro). Not set up inside Neovim |

---

## Database

1. `Space d b` opens the DB panel.
2. Press `A` to add a connection and paste a URL, e.g.
   - `postgres://user:pass@localhost:5432/mydb`
   - `mysql://user:pass@localhost:3306/mydb`
   - `sqlite:C:/path/to/file.db`
3. Open a table and pick a ready-made query (List, Columns, etc.) or open a new query buffer.
4. Write SQL, then **save (`:w`) to run it**. Results open in a split, and table/column names autocomplete.

Connections are stored on this machine only (never pushed to git).

---

## Notes & todo lists

- `Space n` opens `~/notes/todo.md` (the folder is created if missing). Markdown renders with headings, checkboxes and tables.
- Make more notes with `:e ~/notes/ideas.md`. Browse them with `:cd ~/notes` then `\`.
- Want notes synced? Point `NOTES_DIR` at a OneDrive/iCloud/Dropbox folder.
- In code, write `TODO:`, `FIXME:` or `HACK:` comments. They get highlighted, and `Space s t` lists them all.

---

## AI autocomplete

Off by default so it never gets in the way of your CLI agents.
`Space a i` turns it on for the current file. Grey suggestions appear while typing: `Alt-a` accepts, `Alt-]` / `Alt-[` cycle, `Alt-e` dismisses.
Setting up keys and providers: [the AI keys section of SETUP.md](SETUP.md#5-optional-ai-autocomplete-keys).

---

## Customizing

| I want to... | Edit |
|---|---|
| Add / remove a language | `lua/custom/languages.lua` (copy a block, restart) |
| Change UI plugins (tree, tabs, theme...) | `lua/custom/ide.lua` |
| Change tools (terminal, git, DB, debugger, AI) | `lua/custom/extra.lua` |
| Change basic options / core plugins | `init.lua` |
| Open the config quickly | `Space s n` |

After any change, restart nvim and update [CHEATSHEET.md](CHEATSHEET.md) if keys or plugins changed.

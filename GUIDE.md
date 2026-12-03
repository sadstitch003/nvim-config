# User Guide

This guide explains what each feature of the configuration does and how to use it in daily work. For a compact list of every key binding, see [CHEATSHEET.md](CHEATSHEET.md). For installation, see [SETUP.md](SETUP.md).

## Getting started

### Key notation

Most commands start with the **leader key**, which is `Space`. A sequence such as `Space s f` means: press `Space`, release it, then press `s`, then `f`. In key tables, the leader key is written as `<leader>`, so `<leader>sf` is the same as `Space s f`.

After pressing `Space`, a popup lists every key that can follow it. This makes it possible to find a command without memorizing it. `Space s k` searches all key bindings by name.

### Keys on Windows and macOS

The configuration uses the same keys on both systems. The table shows the physical key to press for each key name used in these documents.

| Key name | Windows | macOS |
|---|---|---|
| `Ctrl` | Ctrl | Control |
| `Alt` | Alt | Option. The terminal must be set to use Option as Alt, as described in [SETUP.md](SETUP.md) |
| `F5`, `F9`, `F10`, `F11` | Function keys | `fn` plus the function key. The `Space d` debugger keys work without function keys |
| Copy and paste in the terminal | `Ctrl+C` and `Ctrl+Shift+V` | `Cmd+C` and `Cmd+V` |
| Copy and paste inside Neovim | `y` and `p` | `y` and `p` |

### Start screen and built-in documentation

Running `nvim` without a file opens the start screen, which lists the most common actions: finding a file, searching text, opening recent files, restoring a session, opening notes, and opening these documents. Type the first letter of an item or move to it and press `Enter`.

`Space ?` opens a menu of these documents from anywhere in Neovim. The command `:Docs` does the same.

### Panels and how to close them

Panels are the windows that open next to your files, such as the file explorer, the outline, the database panel, terminals, and the debug panels. Each panel shows its most important keys in the bar at its bottom edge, including how to close it. Floating windows show the same bar at the top.

| Window | Close or hide with |
|---|---|
| File explorer | `q` or `\` |
| Outline | `q` or `Space o` |
| Database panel | `q` or `Space d b` |
| Database query results | `q` |
| Help pages, `:checkhealth` results, quickfix list | `q` |
| Search window | `Esc` |
| Key popup after `Space` | `Esc` |
| Terminal | `Space t` hides it and keeps it running |
| Debug panels | `Space d u` |
| lazygit and Mason | `q` |

If a window has no other way out, `:q` closes it.

### Editing modes

Neovim works in modes. Each mode gives keys a different meaning, which is why the same key can move the cursor in one mode and type a letter in another.

| Mode | Used for | Enter with | Return to Normal mode with |
|---|---|---|---|
| Normal | Moving around and running commands. Neovim starts in this mode | `Esc` | |
| Insert | Typing text | `i` (before the cursor), `a` (after the cursor), `o` (on a new line) | `Esc` |
| Visual | Selecting text | `v` (characters), `V` (whole lines), `Ctrl-v` (a rectangular block) | `Esc` |
| Command | Running `:` commands such as `:w` | `:` | `Enter` to run, `Esc` to cancel |

The mouse also works for clicking, scrolling, selecting text, and resizing panels.

### Saving and quitting

Files are saved only when you save them. Saving also formats the file, as described in [Formatting](#formatting).

| Action | Command |
|---|---|
| Save the current file | `:w` |
| Save all open files | `:wa` |
| Close the current window | `:q` |
| Quit Neovim | `:qa` |
| Quit without saving changes | `:qa!` |
| Undo / redo | `u` / `Ctrl-r` |

## Projects and sessions

A project is the folder Neovim is started in. Search, the file explorer, and language servers all work relative to that folder, so it should be the root of your repository.

To open a project, go to its folder in a terminal and start Neovim:

```sh
cd ~/code/my-app      # Windows: cd C:\code\my-app
nvim .
```

To switch to another project from inside Neovim, run `:cd` with the folder path and press `\` to show its files.

### Sessions

A session records which files and windows were open so a project can be reopened exactly as it was left. Sessions are saved automatically when you quit Neovim, as long as at least one file is open. Each session belongs to a folder and its current Git branch, so different branches of the same project keep separate layouts.

| Action | Key |
|---|---|
| Restore the session for the current folder and branch | `Space q s` |
| Restore the most recent session from any folder | `Space q l` |

## Finding files and text

Search is handled by Telescope, which opens a search window with a list of results and a preview. Results narrow as you type, and the typed text does not need to match exactly; letters only need to appear in order.

| Action | Key |
|---|---|
| Find a file by name | `Space s f` |
| Search text across the project | `Space s g` |
| Search for the word under the cursor | `Space s w` |
| Search inside the current file | `Space /` |
| Open a recently used file | `Space s .` |
| Switch between open files | `Space Space` |
| List functions and types in the current file | `gO` |
| Find a function or type anywhere in the project | `gW` |
| Find TODO, FIXME and similar comments | `Space s t` |
| Reopen the last search | `Space s r` |

Inside the search window, `Ctrl-n` and `Ctrl-p` move through results, `Enter` opens the selected file, `Ctrl-v` opens it in a split to the right, and `Esc` closes the window.

The plain Vim search also works within a file: type `/`, the text, and `Enter`, then use `n` and `N` to jump to the next and previous match.

### Find and replace

| Scope | How |
|---|---|
| Current file | `:%s/old/new/g`. Add `c` (`:%s/old/new/gc`) to confirm each replacement |
| Whole project | Search with `Space s g`, press `Ctrl-q` to send all results to the quickfix list, then run `:cdo s/old/new/g \| update` |
| A variable, function or type name | Place the cursor on the name and press `grn`. The language server renames every reference correctly, including in other files |

## File explorer, tabs and windows

### File explorer

The file explorer is a sidebar on the left that shows the project's folders and files. `\` opens and closes it. It highlights the file currently being edited and updates automatically when files are created or deleted outside Neovim, for example by an AI agent.

The top of the explorer has three views: **Files** (the folder tree), **Buffers** (files currently open), and **Git** (files with uncommitted changes). Switch between them with `<` and `>`. `Space g e` opens the Git view directly.

| Key in the explorer | Action |
|---|---|
| `Enter` | Open a file, or expand and collapse a folder |
| `a` | Create a file. End the name with `/` to create a folder |
| `r` | Rename |
| `d` | Delete |
| `c` / `m` | Copy / move to a path you type |
| `y`, then `p` | Copy a file, then paste it into the selected folder |
| `H` | Show or hide hidden files |
| `/` | Filter files by name |
| `s` / `S` | Open the file in a split to the right / below |
| `?` | Show all explorer keys |

### File tabs

Every open file appears as a tab along the top of the screen. Tabs show an error or warning count when the file has problems.

| Action | Key |
|---|---|
| Next / previous tab | `Shift-l` / `Shift-h` |
| Close the current tab | `Space b d` |
| Pick an open file from a list | `Space Space` |

### Outline

The outline is a sidebar on the right that lists the functions, methods, types and structs in the current file. `Space o` opens and closes it. Selecting an entry jumps to it, which is useful for moving around long files.

### Split windows

Splits show several files side by side. `:vsplit` splits to the right, `:split` splits below, and `Ctrl-h`, `Ctrl-j`, `Ctrl-k` and `Ctrl-l` move between windows.

## Writing code

### Language servers

A language server is a background program that understands one programming language. It provides autocompletion, error checking, go to definition, and renaming. The configuration starts the right language server automatically when a file of that language is opened, provided the language's toolchain is installed. The supported languages and their servers are listed in [CHEATSHEET.md](CHEATSHEET.md#languages).

Errors and warnings appear at the end of the affected line and as markers in the left margin.

| Action | Key |
|---|---|
| Show documentation for the symbol under the cursor | `K` |
| Go to the definition | `grd` |
| Return to where you were | `Ctrl-o` |
| List all references | `grr` |
| Go to the implementation | `gri` |
| Go to the type definition | `grt` |
| Rename a symbol everywhere | `grn` |
| Show quick fixes and code actions | `gra` |
| Jump to the next / previous error | `]d` / `[d` |
| List all errors and warnings in the project | `Space x x` |
| Turn inline type hints on and off, for languages that provide them | `Space u h` |

### Autocompletion

Completion suggestions appear while typing in Insert mode. They come from the language server, file paths, and snippets.

| Action | Key |
|---|---|
| Accept the selected suggestion | `Ctrl-y` |
| Move through suggestions | `Ctrl-n` / `Ctrl-p` |
| Open the suggestion list manually | `Ctrl-Space` |

Function signatures appear automatically while typing function arguments.

### Formatting

Saving a file formats it with the formatter configured for its language, for example `goimports` for Go and `prettier` for TypeScript. When a language has no dedicated formatter, its language server formats the file instead. `Space f` formats without saving.

New files are indented with 2 spaces. When an existing file uses a different style, such as tabs in Go, Neovim detects and keeps that style.

### Editing helpers

| Feature | How it works |
|---|---|
| Comment lines | `gcc` comments or uncomments the current line. In Visual mode, `gc` does the same for the selection |
| Move lines | `Alt-j` and `Alt-k` move the current line, or the selected lines, down and up |
| Auto-closing pairs | Typing `(`, `[`, `{` or a quote inserts the closing character |
| Auto-closing tags | In HTML, JSX and TSX, typing an opening tag inserts the closing tag, and renaming one tag renames its pair |
| Surround | `sa` adds, `sd` deletes and `sr` replaces surrounding characters. `saiw"` wraps the word under the cursor in quotes; `sr"'` changes surrounding `"` to `'` |
| Block editing | `Ctrl-v` selects a rectangular block. For example, select the start of several lines, press `I`, type `// `, and press `Esc` to add the text to every line |
| Indent guides | Vertical lines show indentation levels and highlight the current code block |

## Terminals and AI agents

The built-in terminals run any command-line program inside Neovim, such as an AI agent, a development server, or tests. Each terminal is numbered and keeps running in the background when hidden.

| Action | Key |
|---|---|
| Open or hide terminal 1 | `Space t` |
| Open or hide terminal 2, 3, and so on | `2 Space t`, `3 Space t` |
| Open a floating terminal | `Space t f` |
| Choose from all open terminals | `Space t l` |
| Open or hide terminals, also from inside a terminal | `Ctrl-\` |
| Leave terminal typing mode | `Esc Esc` |
| Return to typing in the terminal | `i` |

After leaving terminal typing mode, the terminal behaves like a normal window: you can scroll, copy text, and move to other windows with `Ctrl-h`, `Ctrl-j`, `Ctrl-k` and `Ctrl-l`.

When an AI agent edits files, the changes appear in Neovim automatically. Open files reload when you return to Neovim or switch files, and the file explorer updates on its own.

## Git

The configuration shows Git changes inside the editor and includes lazygit, a full Git interface.

Changed lines are marked in the left margin: `+` for added lines, `~` for changed lines, and `_` for deleted lines.

| Action | Key |
|---|---|
| Open lazygit | `Space g g` |
| Show changed files in the explorer | `Space g e` |
| Jump to the next / previous change | `]c` / `[c` |
| Preview the change on the current line | `Space h p` |
| Stage / undo the change on the current line | `Space h s` / `Space h r` |
| Stage / undo all changes in the file | `Space h S` / `Space h R` |
| Show who last changed the current line | `Space h b` |
| Show that information on every line | `Space u b` |
| Compare the file with the staged version / last commit | `Space h d` / `Space h D` |

### Using lazygit

lazygit handles staging, committing, pushing, branches, history, and merge conflicts in one window. Its main keys:

| Key | Action |
|---|---|
| `space` | Stage or unstage the selected file |
| `c` | Commit staged changes |
| `P` | Push |
| `p` | Pull |
| `?` | Show all keys |
| `q` | Close lazygit |

To resolve a merge conflict, select the conflicted file in lazygit, then choose which side to keep for each conflict.

## Debugging

The debugger runs a program step by step, pausing at breakpoints so you can inspect variables and the call stack. It supports Go, Rust, JavaScript and TypeScript, Python, Swift, and C/C++. Each language's debugger is installed automatically when its toolchain is present.

Every debugger action has a function key and a `Space d` key. The `Space d` keys work on any keyboard, including Macs where function keys need `fn`.

| Action | Function key | Leader key |
|---|---|---|
| Set or remove a breakpoint | `F9` | `Space b` |
| Start, or continue to the next breakpoint | `F5` | `Space d c` |
| Step over the current line | `F10` | `Space d n` |
| Step into a function | `F11` | `Space d i` |
| Step out of the current function | `Shift-F11` | `Space d o` |
| Show or hide the debug panels | | `Space d u` |
| Stop debugging | | `Space d q` |

The debug panels open when a session starts and close when it ends. They show variables, the call stack, breakpoints, and watched expressions.

### Starting a debug session

| Language | Steps |
|---|---|
| Go | Open a `.go` file, press `F5`, and choose "Debug" for the package or "Debug test" for tests |
| Rust | Build with `cargo build`, press `F5`, and select the program in `target/debug/` |
| JavaScript / TypeScript | Open the file, press `F5`, and choose "Launch current file" |
| Next.js | Start the server with debugging enabled, press `F5`, and choose "Attach to process". On macOS run `NODE_OPTIONS=--inspect npx next dev`; on Windows PowerShell run `$env:NODE_OPTIONS="--inspect"; npx next dev` |
| Python | Open the file, press `F5`, and choose "Launch current file" |
| Swift | Build with `swift build`, press `F5`, and select the program in `.build/debug/` |
| C / C++ | Build with debug information (the `-g` flag, or a CMake Debug build), press `F5`, and select the program |

React Native apps are debugged with the React Native and Expo developer tools. Press `j` in the Metro terminal to open them.

## Database client

The database client connects to databases such as PostgreSQL, MySQL and SQLite, browses their tables, and runs SQL queries. Saved connections are stored on the local machine only and are never added to the repository.

1. Press `Space d b` to open the database panel.
2. Press `A` and enter a connection URL, for example:
   - `postgres://user:password@localhost:5432/mydb`
   - `mysql://user:password@localhost:3306/mydb`
   - `sqlite:C:/path/to/file.db`
3. Expand a table to use a ready-made query such as List or Columns, or open a new query.
4. Write SQL and save with `:w` to run it. Results open in a split window.

While writing queries, table and column names are suggested automatically.

## Notes and TODO comments

### Notes

`Space n` opens `todo.md` in the notes folder, creating the folder if it does not exist. Notes are Markdown files, and Neovim displays them formatted, with headings, checkboxes and tables. Create more notes with `:e`, for example `:e ~/notes/ideas.md`.

The notes folder is `~/notes` by default. To keep notes in a synced location such as OneDrive, iCloud or Dropbox, set the `NOTES_DIR` environment variable to that folder.

### TODO comments

Comments that start with a keyword such as `TODO:`, `FIXME:`, `HACK:`, `NOTE:` or `WARN:` are highlighted in code. `Space s t` lists every one of them in the project.

## AI autocompletion

AI autocompletion shows inline code suggestions as grey text while typing. It is off by default so it does not compete with AI agents running in the terminals, and it requires an API key, as described in [SETUP.md](SETUP.md#enabling-ai-autocompletion-optional).

| Action | Key |
|---|---|
| Turn suggestions on or off for the current file | `Space a i` |
| Accept the suggestion | `Alt-a` |
| Show the next / previous suggestion | `Alt-]` / `Alt-[` |
| Dismiss the suggestion | `Alt-e` |

## Customizing the configuration

The configuration is split into files by purpose. `Space s n` searches the configuration files.

| To change | Edit |
|---|---|
| Supported languages, their servers and formatters | `lua/custom/languages.lua` |
| The interface: theme, explorer, tabs, outline, start screen | `lua/custom/ide.lua` |
| Workflow tools: terminals, Git, database, debugger, AI | `lua/custom/extra.lua` |
| Editor settings and core plugins | `init.lua` |

Restart Neovim after editing a configuration file. When key bindings or plugins change, update [CHEATSHEET.md](CHEATSHEET.md) to match.

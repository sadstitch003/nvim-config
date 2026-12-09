-- ============================================================================
-- ide.lua: VS Code-like UI and editing helpers
--   theme, file tree (+ git panel), file tabs, outline, autopairs/autotag,
--   indent guides, move lines, auto-reload files, notes, start screen, docs
-- ============================================================================

local function gh(repo) return 'https://github.com/' .. repo end

vim.pack.add {
  { src = gh 'catppuccin/nvim', name = 'catppuccin' },
  gh 'nvim-tree/nvim-web-devicons',
  gh 'MunifTanjim/nui.nvim',
  { src = gh 'nvim-neo-tree/neo-tree.nvim', version = vim.version.range '3' },
  gh 'akinsho/bufferline.nvim',
  gh 'stevearc/aerial.nvim',
  gh 'windwp/nvim-autopairs',
  gh 'windwp/nvim-ts-autotag',
  gh 'lukas-reineke/indent-blankline.nvim',
}

-- Theme: catppuccin mocha (auto-detects installed plugins for UI integrations)
require('catppuccin').setup { flavour = 'mocha', auto_integrations = true }
vim.cmd.colorscheme 'catppuccin'

-- File tree (left). Tabs at the top switch between Files / Buffers / Git.
require('neo-tree').setup {
  source_selector = { winbar = true },
  filesystem = {
    follow_current_file = { enabled = true },
    hijack_netrw_behavior = 'open_default',
    use_libuv_file_watcher = true, -- refresh when AI agents create/delete files
    filtered_items = {
      hide_dotfiles = false, -- show .env, .gitignore, etc.
      hide_gitignored = false,
      hide_by_name = { '.git' },
    },
  },
  window = { width = 32 },
}
vim.keymap.set('n', '\\', '<cmd>Neotree toggle left<CR>', { desc = 'Toggle File Explorer' })
vim.keymap.set('n', '<leader>ge', '<cmd>Neotree toggle left git_status<CR>', { desc = '[G]it [E]xplorer (changed files)' })

-- File tabs (top)
require('bufferline').setup {
  highlights = require('catppuccin.special.bufferline').get_theme(),
  options = {
    diagnostics = 'nvim_lsp',
    offsets = { { filetype = 'neo-tree', text = 'Explorer', text_align = 'left', separator = true } },
  },
}
vim.keymap.set('n', '<S-l>', '<cmd>BufferLineCycleNext<CR>', { desc = 'Next tab' })
vim.keymap.set('n', '<S-h>', '<cmd>BufferLineCyclePrev<CR>', { desc = 'Previous tab' })
vim.keymap.set('n', '<leader>bd', '<cmd>bdelete<CR>', { desc = '[B]uffer [D]elete (close tab)' })

-- Function / struct outline (right)
require('aerial').setup { layout = { min_width = 28 } }
vim.keymap.set('n', '<leader>o', '<cmd>AerialToggle!<CR>', { desc = 'Toggle [O]utline' })

-- Auto-pairs, HTML/JSX auto-close tags, indent guides
require('nvim-autopairs').setup {}
require('nvim-ts-autotag').setup {}
require('ibl').setup { indent = { char = '│' }, scope = { enabled = true } }

-- Move lines up/down (like VS Code Alt+Up/Down)
vim.keymap.set('n', '<A-j>', '<cmd>m .+1<CR>==', { desc = 'Move line down' })
vim.keymap.set('n', '<A-k>', '<cmd>m .-2<CR>==', { desc = 'Move line up' })
vim.keymap.set('v', '<A-j>', ":m '>+1<CR>gv=gv", { desc = 'Move selection down', silent = true })
vim.keymap.set('v', '<A-k>', ":m '<-2<CR>gv=gv", { desc = 'Move selection up', silent = true })

-- Reload files changed outside Neovim (e.g. by CLI AI agents)
vim.o.autoread = true
vim.api.nvim_create_autocmd({ 'FocusGained', 'BufEnter', 'CursorHold' }, {
  group = vim.api.nvim_create_augroup('auto-reload', { clear = true }),
  callback = function()
    if vim.fn.mode() ~= 'c' and vim.fn.getcmdwintype() == '' then vim.cmd 'checktime' end
  end,
})

-- Notes / todo lists: plain Markdown files in ~/notes (or $NOTES_DIR)
vim.keymap.set('n', '<leader>n', function()
  local dir = vim.env.NOTES_DIR or vim.fs.joinpath(vim.fn.expand '~', 'notes')
  vim.fn.mkdir(dir, 'p')
  vim.cmd.edit(vim.fs.joinpath(dir, 'todo.md'))
end, { desc = 'Open [N]otes / todo list' })

-- [[ Built-in help: docs picker, start screen, first-launch welcome ]] ------
local docs = {
  { name = 'Guide: features & how-to', file = 'GUIDE.md' },
  { name = 'Cheatsheet: all keys & plugins', file = 'CHEATSHEET.md' },
  { name = 'Setup: install, checklist, troubleshooting', file = 'SETUP.md' },
}
local function open_doc(file) vim.cmd.edit(vim.fs.joinpath(vim.fn.stdpath 'config', file)) end

vim.api.nvim_create_user_command('Docs', function()
  vim.ui.select(docs, { prompt = 'Open docs', format_item = function(d) return d.name end }, function(d)
    if d then open_doc(d.file) end
  end)
end, { desc = 'Open config docs' })
vim.keymap.set('n', '<leader>?', '<cmd>Docs<CR>', { desc = 'Docs: Guide / Cheatsheet / Setup' })

-- Start screen (shown when you run `nvim` with no file)
local starter = require 'mini.starter'
local function item(name, action, section) return { name = name, action = action, section = section } end
starter.setup {
  header = 'Neovim IDE',
  items = {
    item('Find file          Space s f', 'Telescope find_files', 'Project'),
    item('Grep project       Space s g', 'Telescope live_grep', 'Project'),
    item('Recent files       Space s .', 'Telescope oldfiles', 'Project'),
    item('Restore session    Space q s', function() require('persistence').load() end, 'Project'),
    item('Explorer           \\', 'Neotree toggle left', 'Project'),
    item('Notes / todo       Space n', function() vim.api.nvim_feedkeys(vim.keycode '<leader>n', 'm', false) end, 'Project'),
    item('Guide (how-to)     Space ?', function() open_doc 'GUIDE.md' end, 'Help'),
    item('Cheatsheet (keys)', function() open_doc 'CHEATSHEET.md' end, 'Help'),
    item('Setup guide', function() open_doc 'SETUP.md' end, 'Help'),
    item('Mason (tools)', 'Mason', 'Help'),
    item('Quit', 'qa', 'Help'),
  },
  footer = 'Keys: press Space and wait. Docs: Space ?',
  content_hooks = { starter.gen_hook.adding_bullet(), starter.gen_hook.aligning('center', 'center') },
}

-- First launch on a new machine: open the setup checklist once
local welcome_marker = vim.fs.joinpath(vim.fn.stdpath 'state', 'welcome-shown')
if not vim.uv.fs_stat(welcome_marker) then
  vim.api.nvim_create_autocmd('VimEnter', {
    once = true,
    callback = vim.schedule_wrap(function()
      vim.fn.mkdir(vim.fn.stdpath 'state', 'p')
      vim.fn.writefile({}, welcome_marker)
      open_doc 'SETUP.md'
      vim.notify('Restart Neovim when Mason finishes installing, then follow "Verifying the installation". Docs: Space ?', vim.log.levels.INFO)
    end),
  })
end

-- [[ Panel key hints ]] ------------------------------------------------------
-- Panels show their main keys in their status line (or top bar when floating),
-- so it is always visible how to use and close them.
local panel_hints = {
  ['neo-tree'] = { { 'Enter', 'open' }, { 'a', 'new' }, { 'r', 'rename' }, { 'd', 'delete' }, { '< >', 'switch view' }, { '?', 'all keys' }, { 'q', 'close' } },
  aerial = { { 'Enter', 'jump' }, { 'o', 'fold' }, { '?', 'all keys' }, { 'q', 'close' } },
  dbui = { { 'Enter', 'open' }, { 'A', 'add connection' }, { 'r', 'rename' }, { 'd', 'delete' }, { '?', 'all keys' }, { 'q', 'close' } },
  dbout = { { 'vic', 'copy cell' }, { 'Ctrl-]', 'follow foreign key' }, { 'q', 'close' } },
  dbui_query = { { ':w', 'run query' }, { 'Space S', 'run selection' }, { 'Space W', 'save query' }, { 'Space d b', 'database panel' } },
  toggleterm = { { 'Esc Esc', 'stop typing' }, { 'i', 'type' }, { 'Space t', 'hide' }, { 'Space t l', 'list terminals' } },
  dapui_scopes = { { 'F5', 'continue' }, { 'F10', 'step over' }, { 'F11', 'step into' }, { 'Space d u', 'hide panels' }, { 'Space d q', 'stop' } },
  help = { { 'Ctrl-]', 'follow link' }, { 'Ctrl-o', 'back' }, { 'q', 'close' } },
  qf = { { 'Enter', 'open' }, { 'q', 'close' } },
  checkhealth = { { 'q', 'close' } },
}

local function hint_line(items)
  local parts = {}
  for _, it in ipairs(items) do
    parts[#parts + 1] = '%#Special#' .. it[1] .. '%#Comment# ' .. it[2]
  end
  return ' ' .. table.concat(parts, '   ')
end

local function hint_for(buf)
  local ft = vim.bo[buf].filetype
  if ft == 'sql' and vim.b[buf].dbui_db_key_name then return panel_hints.dbui_query end
  return panel_hints[ft]
end

local function apply_hints(buf)
  if not vim.api.nvim_buf_is_valid(buf) then return end
  local items = hint_for(buf)
  for _, win in ipairs(vim.fn.win_findbuf(buf)) do
    local floating = vim.api.nvim_win_get_config(win).relative ~= ''
    local opt = floating and 'winbar' or 'statusline'
    if items then
      vim.wo[win][opt] = hint_line(items)
      vim.w[win].panel_hint = opt
    elseif vim.w[win].panel_hint then
      vim.wo[win][vim.w[win].panel_hint] = '' -- window now shows a normal file
      vim.w[win].panel_hint = nil
    end
  end
end

vim.api.nvim_create_autocmd({ 'FileType', 'BufWinEnter', 'TermOpen' }, {
  group = vim.api.nvim_create_augroup('panel-hints', { clear = true }),
  callback = function(args)
    vim.schedule(function() apply_hints(args.buf) end)
  end,
})

-- `q` closes read-only windows that have no close key of their own
vim.api.nvim_create_autocmd('FileType', {
  group = vim.api.nvim_create_augroup('close-with-q', { clear = true }),
  pattern = { 'help', 'qf', 'checkhealth', 'dbout', 'man', 'notify' },
  callback = function(args)
    vim.bo[args.buf].buflisted = false
    vim.keymap.set('n', 'q', '<cmd>close<CR>', { buffer = args.buf, silent = true, desc = 'Close window' })
  end,
})

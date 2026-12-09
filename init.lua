-- ============================================================================
-- init.lua: core editor setup (based on kickstart.nvim, Neovim 0.12+ vim.pack)
--
--   lua/custom/languages.lua  -> add/remove languages (LSP, formatter, parsers)
--   lua/custom/ide.lua        -> VS Code-like UI (theme, tree, tabs, outline...)
--   lua/custom/extra.lua      -> tools (terminals, git, DB, debugger, AI...)
--   CHEATSHEET.md             -> every keybind + plugin list
-- ============================================================================

vim.loader.enable()

-- [[ Options ]] -------------------------------------------------------------
vim.g.mapleader = ' '
vim.g.maplocalleader = ' '
vim.g.have_nerd_font = true -- needs a Nerd Font in your terminal (see CHEATSHEET)

-- Disable language providers we don't use (silences :checkhealth warnings)
vim.g.loaded_node_provider = 0
vim.g.loaded_perl_provider = 0
vim.g.loaded_python3_provider = 0
vim.g.loaded_ruby_provider = 0

vim.o.number = true
vim.o.relativenumber = true -- other lines show distance from the cursor (for 5j, 3k...)
vim.o.wrap = false -- long code lines scroll sideways (Markdown wraps, see below)
vim.o.mouse = 'a'
vim.o.showmode = false
vim.schedule(function() vim.o.clipboard = 'unnamedplus' end)
vim.o.breakindent = true
vim.o.undofile = true
vim.o.ignorecase = true
vim.o.smartcase = true
vim.o.signcolumn = 'yes'
vim.o.updatetime = 250
vim.o.timeoutlen = 300
vim.o.splitright = true
vim.o.splitbelow = true
vim.o.list = true
vim.opt.listchars = { tab = '» ', trail = '·', nbsp = '␣' }
vim.o.inccommand = 'split'
vim.o.cursorline = true
vim.o.scrolloff = 10
vim.o.confirm = true
vim.o.termguicolors = true

-- Indent with 2 spaces by default (guess-indent keeps a file's existing style)
vim.o.expandtab = true
vim.o.tabstop = 2
vim.o.shiftwidth = 2
vim.o.softtabstop = 2

vim.filetype.add { extension = { gotmpl = 'gotmpl' } }

-- [[ Basic keymaps & diagnostics ]] -----------------------------------------
vim.keymap.set('n', '<Esc>', '<cmd>nohlsearch<CR>')
vim.keymap.set('n', '<C-h>', '<C-w><C-h>', { desc = 'Move focus to the left window' })
vim.keymap.set('n', '<C-l>', '<C-w><C-l>', { desc = 'Move focus to the right window' })
vim.keymap.set('n', '<C-j>', '<C-w><C-j>', { desc = 'Move focus to the lower window' })
vim.keymap.set('n', '<C-k>', '<C-w><C-k>', { desc = 'Move focus to the upper window' })

vim.diagnostic.config {
  update_in_insert = false,
  severity_sort = true,
  float = { border = 'rounded', source = 'if_many' },
  underline = { severity = { min = vim.diagnostic.severity.WARN } },
  virtual_text = true,
  jump = {
    on_jump = function(_, bufnr) vim.diagnostic.open_float { bufnr = bufnr, scope = 'cursor', focus = false } end,
  },
}

vim.api.nvim_create_autocmd('FileType', {
  desc = 'Wrap long lines in prose files',
  pattern = { 'markdown', 'text', 'gitcommit' },
  callback = function()
    vim.opt_local.wrap = true
    vim.opt_local.linebreak = true
  end,
})

vim.api.nvim_create_autocmd('TextYankPost', {
  desc = 'Highlight when yanking text',
  group = vim.api.nvim_create_augroup('highlight-yank', { clear = true }),
  callback = function() vim.hl.on_yank() end,
})

-- [[ Plugin build hooks (run after install/update) ]] -----------------------
vim.api.nvim_create_autocmd('PackChanged', {
  callback = function(ev)
    local name, kind = ev.data.spec.name, ev.data.kind
    if kind ~= 'install' and kind ~= 'update' then return end
    local function build(cmd)
      local r = vim.system(cmd, { cwd = ev.data.path }):wait()
      if r.code ~= 0 then vim.notify(('Build failed for %s:\n%s'):format(name, r.stderr ~= '' and r.stderr or r.stdout), vim.log.levels.ERROR) end
    end
    if name == 'telescope-fzf-native.nvim' and vim.fn.executable 'make' == 1 then
      -- Windows without gcc: use zig as the C compiler if available
      local use_zig = vim.fn.has 'win32' == 1 and vim.fn.executable 'gcc' == 0 and vim.fn.executable 'zig' == 1
      build(use_zig and { 'make', 'CC=zig cc' } or { 'make' })
    elseif name == 'LuaSnip' and vim.fn.has 'win32' ~= 1 and vim.fn.executable 'make' == 1 then
      build { 'make', 'install_jsregexp' }
    elseif name == 'nvim-treesitter' then
      if not ev.data.active then vim.cmd.packadd 'nvim-treesitter' end
      vim.cmd 'TSUpdate'
    end
  end,
})

local function gh(repo) return 'https://github.com/' .. repo end

-- [[ Languages (read from lua/custom/languages.lua) ]] ----------------------
local servers, mason_tools, formatters, parsers = {}, {}, {}, {}
for _, lang in pairs(require 'custom.languages') do
  vim.list_extend(parsers, lang.parsers or {})
  local req = type(lang.requires) == 'string' and { lang.requires } or lang.requires
  local available
  if type(req) == 'function' then
    available = req()
  else
    available = not req or vim.iter(req):any(function(exe) return vim.fn.executable(exe) == 1 end)
  end
  if available then
    servers = vim.tbl_extend('force', servers, lang.lsp or {})
    vim.list_extend(mason_tools, lang.mason or {})
    formatters = vim.tbl_extend('force', formatters, lang.formatters or {})
  end
end

-- [[ Core plugins ]] ---------------------------------------------------------
do -- Git signs in the gutter + hunk actions
  vim.pack.add { gh 'NMAC427/guess-indent.nvim', gh 'lewis6991/gitsigns.nvim' }
  require('guess-indent').setup {}
  local gitsigns = require 'gitsigns'
  gitsigns.setup {
    signs = {
      add = { text = '+' }, ---@diagnostic disable-line: missing-fields
      change = { text = '~' }, ---@diagnostic disable-line: missing-fields
      delete = { text = '_' }, ---@diagnostic disable-line: missing-fields
      topdelete = { text = '‾' }, ---@diagnostic disable-line: missing-fields
      changedelete = { text = '~' }, ---@diagnostic disable-line: missing-fields
    },
    on_attach = function(bufnr)
      local function map(mode, l, r, desc) vim.keymap.set(mode, l, r, { buffer = bufnr, desc = desc }) end
      map('n', ']c', function()
        if vim.wo.diff then return vim.cmd.normal { ']c', bang = true } end
        gitsigns.nav_hunk 'next'
      end, 'Jump to next git [c]hange')
      map('n', '[c', function()
        if vim.wo.diff then return vim.cmd.normal { '[c', bang = true } end
        gitsigns.nav_hunk 'prev'
      end, 'Jump to previous git [c]hange')
      map('v', '<leader>hs', function() gitsigns.stage_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'git [s]tage hunk')
      map('v', '<leader>hr', function() gitsigns.reset_hunk { vim.fn.line '.', vim.fn.line 'v' } end, 'git [r]eset hunk')
      map('n', '<leader>hs', gitsigns.stage_hunk, 'git [s]tage hunk')
      map('n', '<leader>hr', gitsigns.reset_hunk, 'git [r]eset hunk')
      map('n', '<leader>hS', gitsigns.stage_buffer, 'git [S]tage buffer')
      map('n', '<leader>hR', gitsigns.reset_buffer, 'git [R]eset buffer')
      map('n', '<leader>hp', gitsigns.preview_hunk, 'git [p]review hunk')
      map('n', '<leader>hb', function() gitsigns.blame_line { full = true } end, 'git [b]lame line')
      map('n', '<leader>hd', gitsigns.diffthis, 'git [d]iff against index')
      map('n', '<leader>hD', function() gitsigns.diffthis '~' end, 'git [D]iff against last commit')
      map('n', '<leader>ub', gitsigns.toggle_current_line_blame, 'Toggle git [b]lame line')
      map({ 'o', 'x' }, 'ih', gitsigns.select_hunk, 'inside git hunk')
    end,
  }
end

do -- which-key: shows pending keybinds
  vim.pack.add { gh 'folke/which-key.nvim' }
  require('which-key').setup {
    delay = 0,
    icons = { mappings = vim.g.have_nerd_font },
    spec = {
      { '<leader>a', group = '[A]I' },
      { '<leader>b', group = '[B]uffer / Breakpoint' },
      { '<leader>d', group = '[D]ebug / [D]atabase' },
      { '<leader>g', group = '[G]it' },
      { '<leader>h', group = 'Git [H]unk', mode = { 'n', 'v' } },
      { '<leader>q', group = 'Session' },
      { '<leader>s', group = '[S]earch', mode = { 'n', 'v' } },
      { '<leader>t', group = '[T]erminal' },
      { '<leader>u', group = '[U]I toggles' },
      { '<leader>x', group = 'Diagnostics' },
      { 'gr', group = 'LSP Actions' },
    },
  }
end

do -- mini.nvim: better text objects, surround, statusline
  vim.pack.add { gh 'nvim-mini/mini.nvim' }
  require('mini.ai').setup { mappings = { around_next = 'aa', inside_next = 'ii' }, n_lines = 500 }
  require('mini.surround').setup()
  local statusline = require 'mini.statusline'
  statusline.setup { use_icons = vim.g.have_nerd_font }
  statusline.section_location = function() return '%2l:%-2v' end
end

do -- Telescope: fuzzy finder
  local plugins = { gh 'nvim-lua/plenary.nvim', gh 'nvim-telescope/telescope.nvim', gh 'nvim-telescope/telescope-ui-select.nvim' }
  if vim.fn.executable 'make' == 1 then table.insert(plugins, gh 'nvim-telescope/telescope-fzf-native.nvim') end
  vim.pack.add(plugins)
  require('telescope').setup {
    -- A single Esc closes the search window
    defaults = { mappings = { i = { ['<Esc>'] = require('telescope.actions').close } } },
    extensions = { ['ui-select'] = { require('telescope.themes').get_dropdown() } },
  }
  pcall(require('telescope').load_extension, 'fzf')
  pcall(require('telescope').load_extension, 'ui-select')

  local builtin = require 'telescope.builtin'
  vim.keymap.set('n', '<leader>sh', builtin.help_tags, { desc = '[S]earch [H]elp' })
  vim.keymap.set('n', '<leader>sk', builtin.keymaps, { desc = '[S]earch [K]eymaps' })
  vim.keymap.set('n', '<leader>sf', function() builtin.find_files { hidden = true, file_ignore_patterns = { '^%.git[/\\]' } } end, { desc = '[S]earch [F]iles' })
  vim.keymap.set('n', '<leader>ss', builtin.builtin, { desc = '[S]earch [S]elect Telescope' })
  vim.keymap.set({ 'n', 'v' }, '<leader>sw', builtin.grep_string, { desc = '[S]earch current [W]ord' })
  vim.keymap.set('n', '<leader>sg', builtin.live_grep, { desc = '[S]earch by [G]rep' })
  vim.keymap.set('n', '<leader>sd', builtin.diagnostics, { desc = '[S]earch [D]iagnostics' })
  vim.keymap.set('n', '<leader>xx', builtin.diagnostics, { desc = 'Workspace Problems' })
  vim.keymap.set('n', '<leader>sr', builtin.resume, { desc = '[S]earch [R]esume' })
  vim.keymap.set('n', '<leader>s.', builtin.oldfiles, { desc = '[S]earch Recent Files' })
  vim.keymap.set('n', '<leader>sc', builtin.commands, { desc = '[S]earch [C]ommands' })
  vim.keymap.set('n', '<leader><leader>', builtin.buffers, { desc = 'Find open buffers' })
  vim.keymap.set(
    'n',
    '<leader>/',
    function() builtin.current_buffer_fuzzy_find(require('telescope.themes').get_dropdown { winblend = 10, previewer = false }) end,
    { desc = 'Fuzzy search in current buffer' }
  )
  vim.keymap.set(
    'n',
    '<leader>s/',
    function() builtin.live_grep { grep_open_files = true, prompt_title = 'Live Grep in Open Files' } end,
    { desc = '[S]earch in Open Files' }
  )
  vim.keymap.set('n', '<leader>sn', function() builtin.find_files { cwd = vim.fn.stdpath 'config', follow = true } end, { desc = '[S]earch [N]eovim config' })

  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('telescope-lsp-attach', { clear = true }),
    callback = function(event)
      local buf = event.buf
      vim.keymap.set('n', 'grr', builtin.lsp_references, { buffer = buf, desc = '[G]oto [R]eferences' })
      vim.keymap.set('n', 'gri', builtin.lsp_implementations, { buffer = buf, desc = '[G]oto [I]mplementation' })
      vim.keymap.set('n', 'grd', builtin.lsp_definitions, { buffer = buf, desc = '[G]oto [D]efinition' })
      vim.keymap.set('n', 'grt', builtin.lsp_type_definitions, { buffer = buf, desc = '[G]oto [T]ype Definition' })
      vim.keymap.set('n', 'gO', builtin.lsp_document_symbols, { buffer = buf, desc = 'Document Symbols' })
      vim.keymap.set('n', 'gW', builtin.lsp_dynamic_workspace_symbols, { buffer = buf, desc = 'Workspace Symbols' })
    end,
  })
end

do -- LSP + Mason (servers come from languages.lua)
  vim.pack.add {
    gh 'j-hui/fidget.nvim',
    gh 'neovim/nvim-lspconfig',
    gh 'mason-org/mason.nvim',
    gh 'mason-org/mason-lspconfig.nvim',
    gh 'WhoIsSethDaniel/mason-tool-installer.nvim',
  }
  require('fidget').setup {}
  require('mason').setup {}
  require('mason-lspconfig').setup { automatic_enable = false }
  require('mason-tool-installer').setup { ensure_installed = mason_tools }

  vim.api.nvim_create_autocmd('LspAttach', {
    group = vim.api.nvim_create_augroup('lsp-attach', { clear = true }),
    callback = function(event)
      local function map(keys, func, desc, mode) vim.keymap.set(mode or 'n', keys, func, { buffer = event.buf, desc = 'LSP: ' .. desc }) end
      map('grn', vim.lsp.buf.rename, '[R]e[n]ame')
      map('gra', vim.lsp.buf.code_action, 'Code [A]ction', { 'n', 'x' })
      map('grD', vim.lsp.buf.declaration, '[G]oto [D]eclaration')

      local client = vim.lsp.get_client_by_id(event.data.client_id)
      if client and client:supports_method('textDocument/documentHighlight', event.buf) then
        local hl = vim.api.nvim_create_augroup('lsp-highlight', { clear = false })
        vim.api.nvim_create_autocmd({ 'CursorHold', 'CursorHoldI' }, { buffer = event.buf, group = hl, callback = vim.lsp.buf.document_highlight })
        vim.api.nvim_create_autocmd({ 'CursorMoved', 'CursorMovedI' }, { buffer = event.buf, group = hl, callback = vim.lsp.buf.clear_references })
        vim.api.nvim_create_autocmd('LspDetach', {
          group = vim.api.nvim_create_augroup('lsp-detach', { clear = true }),
          callback = function(ev2)
            vim.lsp.buf.clear_references()
            vim.api.nvim_clear_autocmds { group = 'lsp-highlight', buffer = ev2.buf }
          end,
        })
      end
      if client and client:supports_method('textDocument/inlayHint', event.buf) then
        map('<leader>uh', function() vim.lsp.inlay_hint.enable(not vim.lsp.inlay_hint.is_enabled { bufnr = event.buf }) end, 'Toggle Inlay [H]ints')
      end
    end,
  })

  for name, config in pairs(servers) do
    vim.lsp.config(name, config)
    vim.lsp.enable(name)
  end
end

do -- conform: format on save (formatters come from languages.lua)
  vim.pack.add { gh 'stevearc/conform.nvim' }
  require('conform').setup {
    notify_on_error = false,
    format_on_save = { timeout_ms = 1000 },
    default_format_opts = { lsp_format = 'fallback' },
    formatters_by_ft = formatters,
  }
  vim.keymap.set({ 'n', 'v' }, '<leader>f', function() require('conform').format { async = true } end, { desc = '[F]ormat buffer' })
end

do -- blink.cmp: autocompletion
  vim.pack.add {
    { src = gh 'L3MON4D3/LuaSnip', version = vim.version.range '2.*' },
    { src = gh 'saghen/blink.cmp', version = vim.version.range '1.*' },
  }
  require('luasnip').setup {}
  require('blink.cmp').setup {
    keymap = { preset = 'default' },
    appearance = { nerd_font_variant = 'mono' },
    completion = { documentation = { auto_show = false, auto_show_delay_ms = 500 } },
    sources = {
      default = { 'lsp', 'path', 'snippets' },
      per_filetype = { sql = { 'snippets', 'dadbod', 'buffer' } },
      providers = { dadbod = { name = 'Dadbod', module = 'vim_dadbod_completion.blink' } },
    },
    snippets = { preset = 'luasnip' },
    fuzzy = { implementation = 'prefer_rust' }, -- downloads a prebuilt binary, falls back to Lua
    signature = { enabled = true },
  }
end

do -- Treesitter: syntax highlighting / indentation
  vim.pack.add { { src = gh 'nvim-treesitter/nvim-treesitter', version = 'main' } }
  require('nvim-treesitter').install(parsers)

  local function try_attach(buf, language)
    if not vim.api.nvim_buf_is_valid(buf) then return end
    if not vim.treesitter.language.add(language) then return end
    vim.treesitter.start(buf, language)
    if vim.treesitter.query.get(language, 'indents') ~= nil then vim.bo[buf].indentexpr = "v:lua.require'nvim-treesitter'.indentexpr()" end
  end

  local available = require('nvim-treesitter').get_available()
  vim.api.nvim_create_autocmd('FileType', {
    callback = function(args)
      local buf, language = args.buf, vim.treesitter.language.get_lang(args.match)
      if not language then return end
      if vim.tbl_contains(require('nvim-treesitter').get_installed 'parsers', language) then
        try_attach(buf, language)
      elseif vim.tbl_contains(available, language) then
        require('nvim-treesitter').install(language):await(function() try_attach(buf, language) end)
      else
        try_attach(buf, language)
      end
    end,
  })
end

-- [[ Custom modules ]] -------------------------------------------------------
require 'custom.ide'
require 'custom.extra'

-- vim: ts=2 sts=2 sw=2 et
